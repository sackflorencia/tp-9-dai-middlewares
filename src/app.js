import express from "express";
import cors from "cors";
import AuthRouter from "./routes/authRoutes.js"
import UserRouter from "./routes/userRoutes.js"
//import PostRouter from "./routes/postRoutes.js"
import dotenv from "dotenv";

dotenv.config();
console.log(process.env.JWT_SECRET);

const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

app.use("/api/auth", AuthRouter);
// app.use("/api/users", UserRouter);
// app.use("/api/posts", PostRouter)

app.listen(port, () => { console.log(`Example app listening on port ${port}`) }) 