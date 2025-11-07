package com.example.laba_11.repository;


import org.springframework.data.jpa.repository.JpaRepository;
import com.example.laba_11.entity.Task;

public interface TaskRepository extends JpaRepository<Task, Long> {}
