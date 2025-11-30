package com.lagoshny.spring_data_rest_demo.repo;

import com.lagoshny.spring_data_rest_demo.db.User;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.rest.core.annotation.RepositoryRestResource;

@RepositoryRestResource(path = "users")
public interface UserRepository extends CrudRepository<User, Long> {
}
