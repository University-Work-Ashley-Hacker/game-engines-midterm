class_name Subject extends Node

var _observers: Array[SubjectObserver]

static func create_subject(subject_name: String) -> Subject:
	var sub: Subject = Subject.new()
	sub.name = subject_name
	return sub

func attach(ob: SubjectObserver) -> void:
	_observers.append(ob)

func detach(ob: SubjectObserver) -> void:
	_observers.erase(ob)

func notify_observers(args: Array = []) -> void:
	for o in _observers:
		o.notify(args)
