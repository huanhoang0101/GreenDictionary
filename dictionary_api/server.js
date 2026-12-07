
require("dotenv").config();

const express = require("express");
const cors = require("cors");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json({ limit: "1mb" }));

// Dictionary
app.use("/api/dictionary", require("./routes/dictionary"));
app.use("/api/dictionary", require("./routes/random"));
app.use("/api/dictionary", require("./routes/detail"));

// Examples and meanings
app.use("/api/examples", require("./routes/examples"));
app.use("/api/meanings", require("./routes/meanings"));

// Grammar
app.use("/api/grammar", require("./routes/grammar"));

// Translation
app.use("/api/translate", require("./routes/translator"));

// Japanese Romaji
app.use("/api/romaji", require("./routes/romaji"));

// API information
app.get("/", require("./routes/home"));

app.listen(PORT, "0.0.0.0");
