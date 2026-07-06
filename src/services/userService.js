import DBConfig from "../config/db.js";
import pkg from "pg";

const { Client } = pkg;
export default class UserService {

    async getProfile(id) {

    const client = new Client(DBConfig);

    try {

        await client.connect();

        const sql = `
            SELECT
                u.id,
                u.nombre_usuario,
                u.nombre_completo,
                u.email,
                u.foto_perfil,
                u.biografia,
                p.id AS publicacion_id,
                p.url_imagen,
                p.descripcion,
                p.likes,
                p.fecha_creacion
            FROM usuarios u
            LEFT JOIN publicaciones p
                ON u.id = p.usuario_id
            WHERE u.id = $1
            ORDER BY p.fecha_creacion DESC
        `;

        const result = await client.query(sql, [id]);

        if (result.rows.length === 0) {
            return null;
        }

        const usuario = {
            id: result.rows[0].id,
            nombre_usuario: result.rows[0].nombre_usuario,
            nombre_completo: result.rows[0].nombre_completo,
            email: result.rows[0].email,
            foto_perfil: result.rows[0].foto_perfil,
            biografia: result.rows[0].biografia,
            publicaciones: []
        };

        result.rows.forEach(row => {
            if (row.publicacion_id) {
                usuario.publicaciones.push({
                    id: row.publicacion_id,
                    url_imagen: row.url_imagen,
                    descripcion: row.descripcion,
                    likes: row.likes,
                    fecha_creacion: row.fecha_creacion
                });
            }
        });
        await client.end();
        return usuario;

    } catch (error) {
        await client.end();
        throw error;
    }

}

    async updateProfile(id, datos) {

        const client = new Client(DBConfig);

        try {

            await client.connect();

            const sql = `
            UPDATE usuarios
            SET
                nombre_completo = COALESCE($1, nombre_completo),
                biografia = COALESCE($2, biografia),
                foto_perfil = COALESCE($3, foto_perfil)
            WHERE id = $4
            RETURNING *
        `;

            const values = [
                datos.nombre_completo,
                datos.biografia,
                datos.foto_perfil,
                id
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