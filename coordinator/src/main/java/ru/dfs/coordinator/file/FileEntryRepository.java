package ru.dfs.coordinator.file;

import org.springframework.data.jpa.repository.JpaRepository;

public interface FileEntryRepository extends JpaRepository<FileEntry, Long> {
}
