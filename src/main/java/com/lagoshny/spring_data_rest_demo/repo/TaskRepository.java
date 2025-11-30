package com.lagoshny.spring_data_rest_demo.repo;

import com.lagoshny.spring_data_rest_demo.db.Task;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.rest.core.annotation.RepositoryRestResource;

@RepositoryRestResource(path = "tasks")
public interface TaskRepository extends CrudRepository<Task, Long> {
}
