extends Node

signal entry_added(title: String)

var has_key: bool = false
var opened_doors: Array[String] = []  # IDs of doors that are already unlocked
var journal: Array[Dictionary] = []
var has_badge: bool = false  # Set once the Meridian badge is found
func add_entry(title: String, text: String) -> void:
	for entry in journal:
		if entry["title"] == title:
			return
	journal.append({"title": title, "text": text})
	entry_added.emit(title)
	
func reset() -> void:
	has_key = false
	has_badge = false
	opened_doors.clear()
	journal.clear()
