package org.hopitalnumerique.service.imp;

import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Salle;
import org.hopitalnumerique.model.enums.Statut;
import org.hopitalnumerique.repository.ConsultationRepository;
import org.hopitalnumerique.repository.SalleRepository;
import org.hopitalnumerique.repository.imp.ConsultationRepositoryImp;
import org.hopitalnumerique.repository.imp.SalleRepositoryImp;
import org.hopitalnumerique.service.SalleService;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public class SalleServiceImp implements SalleService {

    private final SalleRepository salleRepository = new SalleRepositoryImp();
    private final ConsultationRepository consultationRepository = new ConsultationRepositoryImp();

    @Override
    public List<Salle> findAllSallesActives() {
        List<Salle> allSalles = salleRepository.findAll();
        // Filtrer pour ne retourner que les salles actives
        return allSalles.stream()
                .filter(Salle::getActive)
                .toList();
    }

    @Override
    public Optional<Salle> findById(Long id) {
        return salleRepository.findById(id);
    }

    @Override
    public Salle save(Salle salle) {
        return salleRepository.save(salle);
    }

    @Override
    public void desactiverSalle(Long salleId) throws Exception {
        Salle salle = salleRepository.findById(salleId)
                .orElseThrow(() -> new Exception("Salle non trouvée"));

        List<Consultation> consultationsFutures = consultationRepository.findConsultationsFuturesBySalle(salleId);
        if (!consultationsFutures.isEmpty()) {
            throw new Exception("Impossible de desactiver la salle : " + consultationsFutures.size() + " consultation(s) future(s) programmee(s)");
        }

        salle.setActive(false);
        salleRepository.save(salle);
    }

    @Override
    public void activerSalle(Long salleId) throws Exception {
        Salle salle = salleRepository.findById(salleId)
                .orElseThrow(() -> new Exception("Salle non trouvée"));

        salle.setActive(true);
        salleRepository.save(salle);
    }

    @Override
    public void delete(Long id) {
        salleRepository.delete(id);
    }
}