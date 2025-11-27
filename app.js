const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');
const { Sequelize, DataTypes } = require('sequelize');
require('dotenv').config();

const app = express();

// Middlewares de segurança
const userRoutes = require('./routes/user.routes');
app.use(helmet());
app.use(cors({
    origin: [
        process.env.CLIENT_DOMAIN,
        process.env.ADMIN_DOMAIN,
        'http://localhost:3000'
    ],
    credentials: true
}));

// Rate limiting
const limiter = rateLimit({
    windowMs: 15 * 60 * 1000,
    max: 100
});
app.use(limiter);

app.use(express.json());
app.use(express.urlencoded({ extended: true }));
const authRoutes = require('./routes/auth.routes');
app.use('/api', authRoutes);

// Configuração do banco
const sequelize = new Sequelize(
    process.env.DB_NAME,
    process.env.DB_USER,
    process.env.DB_PASS,
    {
        host: process.env.DB_HOST,
        dialect: 'mysql',
        logging: false,
        pool: {
            max: 5,
            min: 0,
            acquire: 30000,
            idle: 10000
        }
    }
);

// Modelos
const AdminUser = sequelize.define('AdminUser', {
    username: { 
        type: DataTypes.STRING(50), 
        unique: true, 
        allowNull: false 
    },
    password_hash: { 
        type: DataTypes.STRING(255), 
        allowNull: false 
    },
    email: { 
        type: DataTypes.STRING(150), 
        allowNull: false 
    },
    is_active: { 
        type: DataTypes.BOOLEAN, 
        defaultValue: true 
    }
}, { 
    tableName: 'admin_users',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at'
});

const Demanda = sequelize.define('Demanda', {
    titulo: { 
        type: DataTypes.STRING(255), 
        allowNull: false 
    },
    descricao: DataTypes.TEXT,
    orgao: { 
        type: DataTypes.STRING(150), 
        allowNull: false 
    },
    banca: { 
        type: DataTypes.STRING(100), 
        allowNull: false 
    },
    data_prova: { 
        type: DataTypes.DATEONLY, 
        allowNull: false 
    },
    cargo: { 
        type: DataTypes.STRING(200), 
        allowNull: false 
    },
    status: { 
        type: DataTypes.ENUM('ATIVA', 'CONCLUIDA', 'CANCELADA'), 
        defaultValue: 'ATIVA' 
    },
    whatsapp_link: { 
        type: DataTypes.STRING(500), 
        allowNull: false 
    }
}, { 
    tableName: 'demandas',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at'
});

const Ticket = sequelize.define('Ticket', {
    ticket_number: { 
        type: DataTypes.STRING(20), 
        unique: true, 
        allowNull: false 
    },
    demanda_id: { 
        type: DataTypes.INTEGER, 
        allowNull: false 
    },
    cliente_nome: { 
        type: DataTypes.STRING(150), 
        allowNull: false 
    },
    cliente_email: { 
        type: DataTypes.STRING(150), 
        allowNull: false 
    },
    cliente_telefone: { 
        type: DataTypes.STRING(20), 
        allowNull: false 
    },
    posicao_fila: { 
        type: DataTypes.INTEGER, 
        allowNull: false 
    },
    status: { 
        type: DataTypes.ENUM('AGUARDANDO', 'EM_ATENDIMENTO', 'CONCLUIDO', 'CANCELADO'), 
        defaultValue: 'AGUARDANDO' 
    },
    atendido_at: DataTypes.DATE,
    concluido_at: DataTypes.DATE
}, { 
    tableName: 'tickets',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at'
});

// Relacionamentos
Demanda.hasMany(Ticket, { foreignKey: 'demanda_id', as: 'tickets' });
Ticket.belongsTo(Demanda, { foreignKey: 'demanda_id', as: 'demanda' });

// Funções auxiliares
async function gerarTicket() {
    const hoje = new Date();
    const dia = hoje.getDate().toString().padStart(2, '0');
    const mes = (hoje.getMonth() + 1).toString().padStart(2, '0');
    const ano = hoje.getFullYear().toString().slice(-2);
    const dataStr = dia + mes + ano;
    
    const ultimoTicket = await Ticket.findOne({
        where: sequelize.literal('DATE(created_at) = CURDATE()'),
        order: [['id', 'DESC']]
    });
    
    let proximoNumero = 1;
    if (ultimoTicket) {
        const ultimoNumero = parseInt(ultimoTicket.ticket_number.substring(0, 4));
        proximoNumero = ultimoNumero + 1;
    }
    
    const numeroFormatado = proximoNumero.toString().padStart(4, '0');
    return numeroFormatado + dataStr;
}

async function calcularPosicaoFila(demandaId) {
    const ticketsNaFila = await Ticket.count({
        where: {
            demanda_id: demandaId,
            status: ['AGUARDANDO', 'EM_ATENDIMENTO']
        }
    });
    return ticketsNaFila + 1;
}

// Rotas
app.get('/api/health', (req, res) => {
    res.json({
        status: 'healthy',
        timestamp: new Date().toISOString(),
        version: '1.0.0',
        environment: process.env.NODE_ENV
    });
});

app.get('/api/demandas', async (req, res) => {
    try {
        const demandas = await Demanda.findAll({
            where: { status: 'ATIVA' },
            order: [['created_at', 'DESC']]
        });
        res.json({ success: true, data: demandas });
    } catch (error) {
        console.error('Erro ao buscar demandas:', error);
        res.status(500).json({ error: 'Erro interno do servidor' });
    }
});

app.post('/api/tickets', async (req, res) => {
    try {
        const { demanda_id, cliente_nome, cliente_email, cliente_telefone } = req.body;
        
        if (!demanda_id || !cliente_nome || !cliente_email || !cliente_telefone) {
            return res.status(400).json({ error: 'Todos os campos são obrigatórios' });
        }
        
        const demanda = await Demanda.findOne({
            where: { id: demanda_id, status: 'ATIVA' }
        });
        
        if (!demanda) {
            return res.status(404).json({ error: 'Demanda não encontrada ou inativa' });
        }
        
        const ticketNumber = await gerarTicket();
        const posicaoFila = await calcularPosicaoFila(demanda_id);
        const status = posicaoFila === 1 ? 'EM_ATENDIMENTO' : 'AGUARDANDO';
        
        const novoTicket = await Ticket.create({
            ticket_number: ticketNumber,
            demanda_id: demanda_id,
            cliente_nome: cliente_nome,
            cliente_email: cliente_email,
            cliente_telefone: cliente_telefone,
            posicao_fila: posicaoFila,
            status: status,
            atendido_at: status === 'EM_ATENDIMENTO' ? new Date() : null
        });
        
        res.json({
            success: true,
            ticket: {
                id: novoTicket.id,
                ticket_number: ticketNumber,
                posicao_fila: posicaoFila,
                status: status,
                demanda: {
                    id: demanda.id,
                    titulo: demanda.titulo,
                    whatsapp_link: status === 'EM_ATENDIMENTO' ? demanda.whatsapp_link : null
                }
            }
        });
        
    } catch (error) {
        console.error('Erro ao criar ticket:', error);
        res.status(500).json({ error: 'Erro interno do servidor' });
    }
});

app.post('/api/auth/login', async (req, res) => {
    try {
        const { username, password } = req.body;
        
        if (!username || !password) {
            return res.status(400).json({ error: 'Usuário e senha são obrigatórios' });
        }
        
        const admin = await AdminUser.findOne({
            where: { username: username, is_active: true }
        });
        
        if (!admin) {
            return res.status(401).json({ error: 'Credenciais inválidas' });
        }
        
        const isValidPassword = await bcrypt.compare(password, admin.password_hash);
        
        if (!isValidPassword) {
            return res.status(401).json({ error: 'Credenciais inválidas' });
        }
        
        const token = jwt.sign(
            { adminId: admin.id, username: admin.username },
            process.env.JWT_SECRET,
            { expiresIn: '8h' }
        );
        
        res.json({
            success: true,
            token: token,
            admin: {
                id: admin.id,
                username: admin.username,
                email: admin.email
            }
        });
        
    } catch (error) {
        console.error('Erro no login:', error);
        res.status(500).json({ error: 'Erro interno do servidor' });
    }
});

// Middleware de autenticação
const authenticateToken = async (req, res, next) => {
    const authHeader = req.headers['authorization'];
    const token = authHeader && authHeader.split(' ')[1];
    
    if (!token) {
        return res.status(401).json({ error: 'Token de acesso requerido' });
    }
    
    try {
        const decoded = jwt.verify(token, process.env.JWT_SECRET);
        const admin = await AdminUser.findByPk(decoded.adminId);
        
        if (!admin || !admin.is_active) {
            return res.status(403).json({ error: 'Token inválido' });
        }
        
        req.admin = admin;
        next();
    } catch (error) {
        return res.status(403).json({ error: 'Token inválido' });
    }
};

app.get('/api/admin/dashboard', authenticateToken, async (req, res) => {
    try {
        const stats = {
            demandas_ativas: await Demanda.count({ where: { status: 'ATIVA' } }),
            tickets_pendentes: await Ticket.count({ 
                where: { status: ['AGUARDANDO', 'EM_ATENDIMENTO'] } 
            }),
            total_tickets: await Ticket.count()
        };
        
        res.json({ success: true, estatisticas: stats });
    } catch (error) {
        console.error('Erro no dashboard:', error);
        res.status(500).json({ error: 'Erro interno do servidor' });
    }
});

// Inicializar servidor
const PORT = process.env.PORT || 3000;

async function iniciarServidor() {
    try {
        await sequelize.authenticate();
        console.log('✅ Conexão com banco de dados estabelecida');
        
        await sequelize.sync();
        console.log('✅ Modelos sincronizados com o banco');
        
        const adminExistente = await AdminUser.findOne({ where: { username: 'admin' } });
        if (!adminExistente) {
            const senhaCriptografada = await bcrypt.hash('Comcursando2024!', 12);
            await AdminUser.create({
                username: 'admin',
                password_hash: senhaCriptografada,
                email: 'admin@sistema.com'
            });
            console.log('✅ Admin padrão criado: admin/Comcursando2024!');
            console.log('⚠️  IMPORTANTE: Mude esta senha após o primeiro acesso!');
        }
             // Rotas principais
             app.use('/api/users', userRoutes);

        
        app.listen(PORT, '0.0.0.0', () => {
            console.log('');
            console.log('🚀 ================================');
            console.log('🚀  Servidor rodando na porta ' + PORT);
            console.log('🚀 ================================');
            console.log('');
            console.log('📡 Health check: http://localhost:' + PORT + '/api/health');
            console.log('🔐 Login admin: admin/Comcursando2024!');
            console.log('');
        });
        
    } catch (error) {
        console.error('❌ Erro ao iniciar servidor:', error);
        process.exit(1);
    }
}

iniciarServidor();
