import jwt from "jsonwebtoken";
import bcrypt from "bcrypt";
import DBConfig from "../config/db.js";
import pkg from "pg";

const { Client } = pkg;
class AuthService {


    async login(email, password) {

        const usuario = await this.getUserByEmail(email);

        if (!usuario) {
            throw new Error("Credenciales inválidas");
        }

        const passwordCorrecta = await bcrypt.compare(
            password,
            usuario.password
        );

        if (!passwordCorrecta) {
            throw new Error("Credenciales inválidas");
        }

        return this.generateToken(usuario);
    }

    async register(data) {

        const {
            nombre_usuario,
            nombre_completo,
            email,
            password
        } = data;

        await this.checkUserExists(email, nombre_usuario);

        const hashedPassword = await bcrypt.hash(password, 10);

        return await this.createUser({
            nombre_usuario,
            nombre_completo,
            email,
            password: hashedPassword
        });
    }

    async checkUserExists(email, nombre_usuario) {

        const usuarioEmail = await this.getUserByEmail(email);

        if (usuarioEmail) {
            throw new Error("El email ya está registrado");
        }

        const usuarioNombre = await this.getUserByUsername(nombre_usuario);

        if (usuarioNombre) {
            throw new Error("El nombre de usuario ya está registrado");
        }

    }

    generateToken(usuario) {

        const payload = {
            id: usuario.id,
            email: usuario.email,
            nombre_usuario: usuario.nombre_usuario
        };

        return jwt.sign(
            payload,
            process.env.JWT_SECRET,
            {
                expiresIn: "2h",
                issuer: "instagram-clone-api"
            }
        );

    }

    async getUserByEmail(email) {

        const client = new Client(DBConfig);

        try {
            await client.connect();

            const sql = `
            SELECT *
            FROM usuarios
            WHERE email = $1
        `;

            const result = await client.query(sql, [email]);

            await client.end();

            return result.rows[0];
        } catch (error) {
            await client.end();
            throw error;
        }
    }

    async getUserByUsername(nombre_usuario) {

        const client = new Client(DBConfig);

        try {
            await client.connect();

            const sql = `
            SELECT *
            FROM usuarios
            WHERE nombre_usuario = $1
        `;

            const result = await client.query(sql, [nombre_usuario]);

            await client.end();

            return result.rows[0];
        } catch (error) {
            await client.end();
            throw error;
        }
    }

    async createUser(usuario) {

        const client = new Client(DBConfig);

        try {
            await client.connect();

            const sql = `
            INSERT INTO usuarios
            (nombre_usuario, nombre_completo, email, password)
            VALUES ($1, $2, $3, $4)
            RETURNING *
        `;

            const values = [
                usuario.nombre_usuario,
                usuario.nombre_completo,
                usuario.email,
                usuario.password
            ];

            const result = await client.query(sql, values);

            await client.end();

            return result.rows[0];
        } catch (error) {
            await client.end();
            throw error;
        }
    }
}

export default AuthService;