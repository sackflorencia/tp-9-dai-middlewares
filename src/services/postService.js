import DBConfig from "../config/db.js";
import pkg from "pg";

const { Client } = pkg;

class PostService {

    async getAllPosts() {

        const client = new Client(DBConfig);

        try {

            await client.connect();

            const sql = `
                SELECT
                    p.id,
                    p.url_imagen,
                    p.descripcion,
                    p.likes,
                    p.fecha_creacion,
                    u.id AS usuario_id,
                    u.nombre_usuario,
                    u.nombre_completo,
                    u.foto_perfil
                FROM publicaciones p
                INNER JOIN usuarios u
                    ON p.usuario_id = u.id
                ORDER BY p.fecha_creacion DESC
            `;

            const result = await client.query(sql);

            await client.end();

            return result.rows;

        } catch (error) {

            await client.end();
            throw error;

        }

    }

    async createPost(post) {

        const client = new Client(DBConfig);

        try {

            await client.connect();

            const sql = `
                INSERT INTO publicaciones
                (usuario_id, url_imagen, descripcion)
                VALUES ($1, $2, $3)
                RETURNING *
            `;

            const values = [
                post.usuario_id,
                post.url_imagen,
                post.descripcion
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

export default PostService;