const express = require("express");

const app = express();
const PORT = 9000;


app.get("/areyouok", (req, res) => {
    res.status(200).json({
        staus : "ok",
        message : "healty"
    })
})

app.listen(PORT, () => {
    console.log(`server is running on port : ${PORT}`)
})