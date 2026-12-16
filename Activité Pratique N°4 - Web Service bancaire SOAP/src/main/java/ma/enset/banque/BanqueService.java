package ma.enset.banque;

import jakarta.jws.WebService;
import java.util.List;

@WebService(endpointInterface = "ma.enset.banque.BanquePort",
            serviceName = "BanqueWS", portName = "BanquePort",
            targetNamespace = BanquePort.NS)
public class BanqueService implements BanquePort {
    private static final double TAUX_EUR_DH = 11.0;

    @Override public double conversion(double mt) {
        return mt * TAUX_EUR_DH;
    }

    @Override public Compte getCompte() {
        return new Compte(1, 5000.0);
    }

    @Override public List<Compte> getComptes() {
        return List.of(getCompte(), new Compte(2, 12500.0),
                      new Compte(3, 3000.0));
    }
}
