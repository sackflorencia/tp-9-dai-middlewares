export default class UserService {

    async register(data) {

        const {
            nombre_usuario,
            nombre_completo,
            email,
            password
        } = data;

        await this.checkUserExists(email, nombre_usuario);

        const hashedPassword = await bcrypt.hash(password, 10);

        return await this.createUser({
            nombre_usuario,
            nombre_completo,
            email,
            password: hashedPassword
        });
    }

    async checkUserExists(email, nombre_usuario) {
        //...
    }

    async getUserByEmail(email) {
        //...
    }

    async getUserByUsername(nombre_usuario) {
        //...
    }

    async createUser(usuario) {
        //...
    }

    async getProfile(id) {
        //...
    }

    async updateProfile(id, datos) {
        //...
    }

}