import UserService from "../services/userService.js";

class UserController {
    constructor() {
        this.userService = new UserService();
    }

    getProfile = async (req, res) => {
        try {
            const userId = req.user.id;

            const user = await this.userService.getProfile(userId);

            if (!user) {
                return res.status(404).json({
                    message: "Usuario no encontrado."
                });
            }

            res.status(200).json(user);

        } catch (error) {
            console.error(error);

            res.status(500).json({
                message: "Error interno del servidor."
            });
        }
    };
    updateProfile = async (req, res) => {

        try {

            const userId = req.user.id;

            const usuario = await this.userService.updateProfile(
                userId,
                req.body
            );

            res.status(200).json(usuario);

        } catch (error) {

            res.status(500).json({
                message: error.message
            });

        }

    };
}

export default UserController;