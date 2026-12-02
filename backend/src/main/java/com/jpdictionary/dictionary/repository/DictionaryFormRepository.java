package com.jpdictionary.dictionary.repository;

import com.jpdictionary.dictionary.entity.DictionaryForm;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;

@Repository
public interface DictionaryFormRepository extends JpaRepository<DictionaryForm, Long> {

    List<DictionaryForm> findByWrittenForm(String writtenForm);

    @Query("SELECT f.writtenForm AS term, e.id AS entryId "
            + "FROM DictionaryForm f JOIN f.entry e "
            + "WHERE f.writtenForm IN :terms "
            + "ORDER BY f.isPrimary DESC, COALESCE(e.frequencyRank, 999999) ASC, e.id ASC")
    List<TermEntryProjection> findEntryMappingsByWrittenForms(@Param("terms") Collection<String> terms);

    interface TermEntryProjection {
        String getTerm();

        Long getEntryId();
    }
}

