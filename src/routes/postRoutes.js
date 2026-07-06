import { Router } from "express";
import PostController from "../controllers/postController.js";
import authMiddleware from "../middlewares/authMiddleware.js";
import { validatePost } from "../middlewares/validationMiddleware.js";

const router = Router();
const postController = new PostController();

router.get(
    "/",
    postController.getAllPosts
);

router.post(
    "/",
    authMiddleware,
    validatePost,
    postController.createPost
);

export default router;