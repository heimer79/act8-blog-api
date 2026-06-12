# act8-blog-api

API REST con Express.js y MySQL para gestión de un Blog.

## UNIR — Actividad 8

### Tecnologías
- Node.js + Express.js
- MySQL2
- dotenv

### Estructura
```
blog-api/
├── index.js           # Punto de entrada
├── db.js              # Conexión a MySQL
├── schema.sql         # Estructura de la base de datos
├── .env.example       # Variables de entorno de ejemplo
└── routes/
    ├── autores.js     # Rutas /api/autores
    └── posts.js       # Rutas /api/posts
```

### Instalación
```bash
npm install
cp .env.example .env   # Configura tus credenciales MySQL
node index.js
```
