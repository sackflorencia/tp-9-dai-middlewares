import { Router } from "express";
import UserController from "../controllers/userController.js";
import authMiddleware from "../middlewares/authMiddleware.js";
import { validateProfileUpdate } from "../middlewares/validationMiddleware.js";

const router = Router();
const userController = new UserController();

router.get(
    "/profile",
    authMiddleware,
    userController.getProfile
);

router.put(
    "/profile",
    authMiddleware,
    validateProfileUpdate,
    userController.updateProfile
);

export default router;