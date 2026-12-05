class_name JobCounter

signal done

var count := 0
var jobs: Array[Callable] = []

func add_job(job: Callable) -> void:
	count += 1
	jobs.push_back(func():
		await job.call()
		count -= 1
		if count <= 0:
			done.emit()
	)

func start_jobs() -> void:
	for job in jobs:
		job.call()
	await done
