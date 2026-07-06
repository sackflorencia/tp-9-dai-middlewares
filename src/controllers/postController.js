import PostService from "../services/postService.js";

class PostController {

    constructor() {
        this.postService = new PostService();
    }

    getAllPosts = async (req, res) => {

        try {

            const posts = await this.postService.getAllPosts();

            res.status(200).json(posts);

        } catch (error) {

            console.error(error);

            res.status(500).json({
                message: "Error interno del servidor."
            });

        }

    };

    createPost = async (req, res) => {

        try {
            const usuario_id = req.user.id;

            const { url_imagen, descripcion } = req.body;

            const post = await this.postService.createPost({
                usuario_id,
                url_imagen,
                descripcion
            });

            res.status(201).json(post);

        } catch (error) {

            console.error(error);

            res.status(500).json({
                message: error.message
            });

        }

    };

}

export default PostController;