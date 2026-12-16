extends Node

signal entry_added(title: String)

var has_key: bool = false
var journal: Array[Dictionary] = []


func add_entry(title: String, text: String) -> void:
	for entry in journal:
		if entry["title"] == title:
			return
	journal.append({"title": title, "text": text})
	entry_added.emit(title)
