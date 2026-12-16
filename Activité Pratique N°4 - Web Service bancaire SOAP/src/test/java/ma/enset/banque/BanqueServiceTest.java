package ma.enset.banque;

import com.sun.net.httpserver.HttpServer;
import jakarta.xml.ws.Endpoint;
import jakarta.xml.ws.Service;
import org.junit.jupiter.api.Test;
import javax.xml.namespace.QName;
import java.net.InetSocketAddress;
import java.net.URI;
import static org.junit.jupiter.api.Assertions.*;

class BanqueServiceTest {
    @Test void operationsLocales() {
        BanqueService service = new BanqueService();
        assertEquals(1100.0, service.conversion(100), 0.001);
        assertEquals(1, service.getCompte().getCode());
        assertEquals(5000.0, service.getCompte().getSolde(), 0.001);
        assertEquals(3, service.getComptes().size());
    }

    @Test void allerRetourSoap() throws Exception {
        HttpServer http = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        Endpoint endpoint = Endpoint.create(new BanqueService());
        try {
            endpoint.publish(http.createContext("/BanqueWS"));
            http.start();
            String url = "http://127.0.0.1:" + http.getAddress().getPort() + "/BanqueWS";
            Service service = Service.create(URI.create(url + "?wsdl").toURL(),
                new QName(BanquePort.NS, "BanqueWS"));
            BanquePort proxy = service.getPort(new QName(BanquePort.NS, "BanquePort"), BanquePort.class);
            assertEquals(1100.0, proxy.conversion(100), 0.001);
            assertEquals(1, proxy.getCompte().getCode());
            assertEquals(3, proxy.getComptes().size());
        } finally {
            if (endpoint.isPublished()) endpoint.stop();
            http.stop(0);
        }
    }
}
