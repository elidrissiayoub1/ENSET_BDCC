package ma.enset.banque;

import jakarta.xml.ws.Endpoint;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class BanqueApplication {
    public static void main(String[] args) {
        SpringApplication.run(BanqueApplication.class, args);
    }

    @Bean
    public BanqueService banqueService() {
        return new BanqueService();
    }

    @Bean(destroyMethod = "stop")
    public Endpoint banqueEndpoint(BanqueService service,
            @Value("${banque.soap.address:http://localhost:8081/BanqueWS}") String address) {
        Endpoint endpoint = Endpoint.publish(address, service);
        System.out.println("WSDL Spring Boot : " + address + "?wsdl");
        return endpoint;
    }
}
