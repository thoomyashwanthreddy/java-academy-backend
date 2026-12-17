package com.academy.curriculum;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.*;
public interface ModuleRepository extends JpaRepository<ModuleEntity,UUID> {
 List<ModuleEntity> findAllByOrderBySortOrderAsc();
 Optional<ModuleEntity> findBySlug(String slug);
}
