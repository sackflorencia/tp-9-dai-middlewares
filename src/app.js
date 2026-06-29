import express from "express";
import cors from "cors";
import AuthRouter from "./controllers/authController.js"
import UserRouter from "./controllers/userController.js"
import PostRouter from "./controllers/postController.js"


const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

app.use("/api/auth", AuthRouter);
app.use("/api/users", UserRouter);
app.use("/api/posts", PostRouter)

app.listen(port, () => { console.log(`Example app listening on port ${port}`) }) 