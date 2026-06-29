import jwt from "jsonwebtoken"
class AuthService {

    async login(email, password) {

        // Buscar usuario

        // Comparar contraseña

        // Generar JWT

        return token;

    }

    async register(data) {
        const payload = {
           
        }
        const secretKey = ''
        const options = {
            expiresIn: '',
            issuer: ''
        }
        const token = jwt.sign(payload, secretKey, options)
        console.log(token)
        return usuario;
    }

}

export default AuthService;