import AuthService from "../services/authService.js";

class AuthController {
    constructor() {
        this.authService = new AuthService();
    }
     login =async (req, res) => {

        try {

            const { email, password } = req.body;

            const token = await this.authService.login(email, password);

            res.status(200).json({
                token
            });

        } catch (error) {

            res.status(401).json({
                message: error.message
            });

        }

    }

     register = async (req, res) => {

        try {

            const user = await this.authService.register(req.body);

            res.status(201).json(user);

        } catch (error) {

            res.status(400).json({
                message: error.message
            });

        }

    }

}

export default AuthController;