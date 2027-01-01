// Launcher Search List: read an app's name and icon from its .desktop file.
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
.pragma library

var cache = {}

// { name, icon, hidden } for a .desktop file path; name falls back to the file name
function read(path, localeName) {
    var key = path + "|" + localeName
    if (cache[key]) {
        return cache[key]
    }
    var result = { name: "", icon: "", hidden: false }
    var text = ""
    try {
        var xhr = new XMLHttpRequest()
        xhr.open("GET", "file://" + path, false)
        xhr.send()
        text = xhr.responseText || ""
    } catch (e) {
        text = ""
    }
    var lang = localeName.split("_")[0]
    var names = {}
    var inEntry = false
    var lines = text.split("\n")
    for (var i = 0; i < lines.length; ++i) {
        var line = lines[i].trim()
        if (line.charAt(0) === "[") {
            inEntry = line === "[Desktop Entry]"
            continue
        }
        if (!inEntry) continue
        var eq = line.indexOf("=")
        if (eq < 0) continue
        var k = line.substring(0, eq).trim()
        var v = line.substring(eq + 1).trim()
        if (k.indexOf("Name") === 0) names[k] = v
        else if (k === "Icon") result.icon = v
        else if ((k === "NoDisplay" || k === "Hidden") && v === "true") result.hidden = true
    }
    result.name = names["Name[" + localeName + "]"] || names["Name[" + lang + "]"] || names["Name"]
                  || path.substring(path.lastIndexOf("/") + 1).replace(/\.desktop$/, "")
    cache[key] = result
    return result
}
