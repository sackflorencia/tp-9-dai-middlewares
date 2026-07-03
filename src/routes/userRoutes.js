import { Router } from "express";
import UserController from "../controllers/userController.js";
import authMiddleware from "../middlewares/authMiddleware.js";

const router = Router();
const userController = new UserController();

router.get(
    "/perfil",
    authMiddleware,
    userController.getProfile
);

export default router;