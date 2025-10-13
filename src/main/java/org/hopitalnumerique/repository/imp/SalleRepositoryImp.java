package org.hopitalnumerique.repository.imp;

import org.hopitalnumerique.repository.SalleRepository;

import java.util.List;
import java.util.Optional;

public class SalleRepositoryImp implements SalleRepository {
    @Override
    public Optional findById(Object o) {
        return Optional.empty();
    }

    @Override
    public List findAll() {
        return List.of();
    }

    @Override
    public Object save(Object entity) {
        return null;
    }

    @Override
    public void delete(Object o) {

    }
}
