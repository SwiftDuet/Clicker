import { DisplayWindow } from "./DisplayWindow.js"

DisplayWindow.listen("count", count => document.getElementById("count").textContent = String(count))
DisplayWindow.listen("stride", stride => document.getElementById("stride").textContent = String(stride))
document.getElementById("toggle").onclick = () => DisplayWindow.toggleStride()
DisplayWindow.answer("canClose", () => DisplayWindow.state.count === 0)
