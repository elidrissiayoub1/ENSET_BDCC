package ma.enset.banque;

import jakarta.xml.ws.Service;
import javax.xml.namespace.QName;
import java.net.URI;

public class ClientJava {
    public static void main(String[] args) throws Exception {
        String address = args.length > 0 ? args[0] : "http://localhost:8080/BanqueWS";
        Service service = Service.create(URI.create(address + "?wsdl").toURL(),
                                        new QName(BanquePort.NS, "BanqueWS"));
        BanquePort proxy = service.getPort(new QName(BanquePort.NS, "BanquePort"), BanquePort.class);
        System.out.println("100 EUR = " + proxy.conversion(100) + " DH");
        System.out.println("Compte : " + proxy.getCompte());
        proxy.getComptes().forEach(System.out::println);
    }
}
