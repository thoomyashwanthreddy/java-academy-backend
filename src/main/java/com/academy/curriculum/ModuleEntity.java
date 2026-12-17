package com.academy.curriculum;
import jakarta.persistence.*;
import java.util.UUID;
@Entity @Table(name="modules")
public class ModuleEntity {
 @Id private UUID id;
 private String slug;
 private String title;
 @Column(columnDefinition="TEXT") private String description;
 @Column(name="sort_order") private int sortOrder;
 private String level;
 private String accent;
 protected ModuleEntity(){}
 public UUID getId(){return id;}
 public String getSlug(){return slug;}
 public String getTitle(){return title;}
 public String getDescription(){return description;}
 public int getSortOrder(){return sortOrder;}
 public String getLevel(){return level;}
 public String getAccent(){return accent;}
}
