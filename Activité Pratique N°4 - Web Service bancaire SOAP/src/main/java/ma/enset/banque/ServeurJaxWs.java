package ma.enset.banque;

import jakarta.xml.ws.Endpoint;
import java.util.concurrent.CountDownLatch;

public class ServeurJaxWs {
    public static void main(String[] args) throws InterruptedException {
        String address = args.length > 0 ? args[0] : "http://localhost:8080/BanqueWS";
        Endpoint endpoint = Endpoint.publish(address, new BanqueService());
        Runtime.getRuntime().addShutdownHook(new Thread(endpoint::stop));
        System.out.println("WSDL : " + address + "?wsdl");
        try {
            new CountDownLatch(1).await();
        } finally {
            endpoint.stop();
        }
    }
}
