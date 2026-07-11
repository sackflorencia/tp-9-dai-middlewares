# API REST - Clon de Instagram

## Descripción

Este proyecto consiste en el desarrollo del backend de un clon de Instagram utilizando Node.js, Express y PostgreSQL.

El objetivo es reemplazar los datos simulados utilizados previamente en el frontend por una API REST conectada a una base de datos relacional. Además, se implementó autenticación mediante JSON Web Token (JWT), validaciones mediante middlewares y protección de rutas privadas.

---

# Tecnologías utilizadas

- Node.js
- Express
- DBeaver
- PostgreSQL
- Postman
- pg
- JSON Web Token (JWT)
- bcrypt
- dotenv
- CORS

---

# Arquitectura del proyecto

El proyecto sigue una arquitectura por capas para separar responsabilidades.

```
src/
│
├── config/
│   └── db.js
│       Configuración de la conexión a PostgreSQL.
│
├── controllers/
│   ├── authController.js
│   ├── userController.js
│   └── postController.js
│       Reciben las peticiones HTTP, llaman a los servicios y envían la respuesta.
│
├── middlewares/
│   ├── authMiddleware.js
│   └── validationMiddleware.js
│       Validación de datos y autenticación mediante JWT.
│
├── routes/
│   ├── authRoutes.js
│   ├── userRoutes.js
│   └── postRoutes.js
│       Definición de los endpoints.
│
├── services/
│   ├── authService.js
│   ├── userService.js
│   └── postService.js
│       Contienen toda la lógica de acceso a la base de datos.
│
└── app.js
        Configuración de Express y registro de las rutas.
```

### Flujo de una petición

```
Cliente
   │
   ▼
Routes
   │
   ▼
Middlewares
   │
   ▼
Controllers
   │
   ▼
Services
   │
   ▼
PostgreSQL
```

---

# Base de datos

Se desarrolló una base de datos PostgreSQL compuesta por dos tablas relacionadas mediante una relación Uno a Muchos.

## Tabla usuarios

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| id | SERIAL | PK |
| nombre_usuario | VARCHAR(50) | UNIQUE |
| nombre_completo | VARCHAR(100) | NOT NULL |
| email | VARCHAR(100) | UNIQUE |
| password | VARCHAR(255) | NOT NULL |
| foto_perfil | VARCHAR(255) | DEFAULT |
| biografia | TEXT | Opcional |

---

## Tabla publicaciones

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| id | SERIAL | PK |
| usuario_id | INT | FK usuarios(id) |
| url_imagen | VARCHAR(255) | NOT NULL |
| descripcion | TEXT | Opcional |
| likes | INT | DEFAULT 0 |
| fecha_creacion | TIMESTAMP | CURRENT_TIMESTAMP |

Relación:

```
usuarios (1)
      │
      │
      └──────── publicaciones (N)
```

Cada usuario puede tener múltiples publicaciones.

---

# Autenticación con JWT

Al iniciar sesión correctamente se genera un JSON Web Token con una duración de 2 horas.

Dentro del payload del token se almacenan los siguientes datos:

```json
{
    "id": 1,
    "email": "usuario@email.com",
    "nombre_usuario": "usuario"
}
```

Las rutas privadas utilizan un middleware que:

- Lee el header Authorization.
- Extrae el token con formato Bearer Token.
- Verifica la firma utilizando JWT_SECRET.
- Si el token es válido agrega el usuario en `req.user`.
- Si no es válido responde con código 401 Unauthorized.

---

# Endpoints

## Públicas

### POST /api/auth/register

Registra un nuevo usuario.

Body

```json
{
    "nombre_usuario": "flor",
    "nombre_completo": "Florencia Sack",
    "email": "flor@test.com",
    "password": "123456"
}
```

Respuesta

```json
{
    "id": 6,
    "nombre_usuario": "flor",
    "email": "flor@test.com"
}
```

---

### POST /api/auth/login

Inicia sesión y devuelve un JWT.

Body

```json
{
    "email": "flor@test.com",
    "password": "123456"
}
```

Respuesta

```json
{
    "token": "eyJhbGc..."
}
```

**Captura de Postman**

![Login](docs/post-auth-login.png)

---

### GET /api/posts

Obtiene todas las publicaciones.

Respuesta

```json
[
    {
        "id": 1,
        "descripcion": "...",
        "likes": 42
    }
]
```

---

## Protegidas

Todas requieren:

```
Authorization: Bearer <token>
```

en los headers del endpoint.

---

### GET /api/users/profile

Obtiene el perfil del usuario autenticado junto con sus publicaciones.

Respuesta

```json
{
    "id": 1,
    "nombre_usuario": "gato_programador",
    "nombre_completo": "Matias Gomez",
    "email": "...",
    "foto_perfil": "...",
    "biografia": "...",
    "publicaciones": [
        {
            "id": 1,
            "descripcion": "...",
            "likes": 42
        }
    ]
}
```

---

### PUT /api/users/profile

Actualiza el perfil del usuario autenticado.

Body

```json
{
    "biografia": "Estudiante de Bioingeniería"
}
```

Respuesta

```json
{
    "id": 1,
    "biografia": "Estudiante de Bioingeniería"
}
```

**Captura de Postman**

![User](docs/put-users-profile.png)

---

### POST /api/posts

Crea una nueva publicación.

Body

```json
{
    "url_imagen": "https://cataas.com/cat/cute",
    "descripcion": "Mi primer post desde la API"
}
```

Respuesta

```json
{
    "id": 14,
    "usuario_id": 1,
    "url_imagen": "...",
    "descripcion": "...",
    "likes": 0
}
```

**Captura de Postman**

![Post](docs/post-posts.png)

---

# Configuración

## Base de datos

La configuración de la conexión a PostgreSQL se encuentra en:

```
src/config/db.js
```

```javascript
const DBConfig = {
    host: "localhost",
    database: "postgres",
    user: "postgres",
    password: "root",
    port: 5432
};
export default DBConfig;
```

---

## Variables de entorno

El proyecto utiliza un archivo `.env` únicamente para almacenar la clave secreta utilizada por JSON Web Token.

```env
JWT_SECRET=mi_clave_super_secreta_123
```

Esta clave se utiliza para firmar y verificar los tokens generados durante el proceso de autenticación.

Para ejecutar el proyecto correctamente es necesario crear un archivo `.env` con una clave secreta propia.

---

# Ejecución

Instalar dependencias:

```bash
npm install
```

Iniciar el servidor:

```bash
npm start
```

Servidor:

```
http://localhost:3000
```