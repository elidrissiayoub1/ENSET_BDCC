package ma.enset.banque;

import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import jakarta.jws.WebResult;
import jakarta.jws.WebService;
import jakarta.jws.soap.SOAPBinding;
import java.util.List;

@WebService(name = "BanquePortType", targetNamespace = BanquePort.NS)
@SOAPBinding(style = SOAPBinding.Style.DOCUMENT, use = SOAPBinding.Use.LITERAL, parameterStyle = SOAPBinding.ParameterStyle.WRAPPED)
public interface BanquePort {
    String NS = "http://ws.banque.tp4/";
    @WebMethod(action = "urn:banque:conversion")
    @WebResult(name = "return")
    double conversion(@WebParam(name = "mt") double mt);

    @WebMethod(action = "urn:banque:getCompte")
    @WebResult(name = "return")
    Compte getCompte();

    @WebMethod(action = "urn:banque:getComptes")
    @WebResult(name = "return")
    List<Compte> getComptes();
}
