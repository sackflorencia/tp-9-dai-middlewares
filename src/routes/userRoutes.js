import { Router } from 'express';
import UserService from './../services/userService.js';

const router = Router();
const svc = new UserService();

router.get(
    "/perfil",
    authMiddleware,
    userController.getProfile
);

export default router;