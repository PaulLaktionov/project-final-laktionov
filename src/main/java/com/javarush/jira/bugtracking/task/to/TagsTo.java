package com.javarush.jira.bugtracking.task.to;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.Set;

@Getter
@Setter
@NoArgsConstructor
public class TagsTo {
    @NotEmpty
    private Set<@NotBlank @Size(min = 2, max = 32) String> tags;
}
