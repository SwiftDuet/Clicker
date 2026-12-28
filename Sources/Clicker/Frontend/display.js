import { DisplayWindow } from "./DisplayWindow.js"

DisplayWindow.listen("count", count => document.getElementById("count").textContent = String(count))
DisplayWindow.listen("stride", stride => document.getElementById("stride").textContent = String(stride))
document.getElementById("toggle").onclick = () => DisplayWindow.toggleStride()
DisplayWindow.listen("canShare", canShare => document.getElementById("share").hidden = !canShare)
document.getElementById("share").onclick = () => DisplayWindow.share()
DisplayWindow.answer("canClose", () => DisplayWindow.state.count === 0)
