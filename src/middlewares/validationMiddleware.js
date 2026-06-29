export const validateRegister = (req, res, next) => {
    const {
        nombre_usuario,
        nombre_completo,
        email,
        password
    } = req.body;
    if (!nombre_usuario || !nombre_completo || !email || !password) {
        return res.status(400).json({
            message: "Todos los campos obligatorios deben estar completos."
        });
    }
    if (!email.includes("@")) {
        return res.status(400).json({
            message: "El email no es válido."
        });
    }
    if (password.length < 6) {
        return res.status(400).json({
            message: "La contraseña debe tener al menos 6 caracteres."
        });
    }
    next();
};
export const validateLogin = (req, res, next) => {
    const { email, password } = req.body;
    if (!email || !password) {
        return res.status(400).json({
            message: "Email y contraseña son obligatorios."
        });
    }
    next();
};

export const validatePost = (req, res, next) => {
    const { url_imagen } = req.body;
    if (!url_imagen) {
        return res.status(400).json({
            message: "Debe enviar una URL de imagen."
        });
    }
    next();
};

export const validateProfileUpdate = (req, res, next) => {
    const {
        nombre_completo,
        biografia,
        foto_perfil
    } = req.body;
    if (
        nombre_completo === undefined &&
        biografia === undefined &&
        foto_perfil === undefined
    ) {
        return res.status(400).json({
            message: "Debe enviar al menos un campo para actualizar."
        });
    }
    next();
};