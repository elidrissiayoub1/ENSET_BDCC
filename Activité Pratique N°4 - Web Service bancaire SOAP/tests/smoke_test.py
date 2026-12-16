from urllib.request import Request, urlopen
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

address = sys.argv[1] if len(sys.argv) > 1 else "http://localhost:8080/BanqueWS"
root = Path(__file__).resolve().parents[1]
soap = "{http://schemas.xmlsoap.org/soap/envelope/}"
wsdl_ns = "{http://schemas.xmlsoap.org/wsdl/}"
ns = "{http://ws.banque.tp4/}"
with urlopen(address + "?wsdl", timeout=10) as response:
    wsdl = ET.fromstring(response.read())
assert {x.attrib["name"] for x in wsdl.findall(f".//{wsdl_ns}portType/{wsdl_ns}operation")} >= {"conversion", "getCompte", "getComptes"}
print("WSDL : OK")

def call(operation):
    req = Request(address, data=(root / "soap-requests" / (operation + ".xml")).read_bytes(),
                  headers={"Content-Type": "text/xml; charset=utf-8", "SOAPAction": '"urn:banque:' + operation + '"'}, method="POST")
    with urlopen(req, timeout=10) as response:
        envelope = ET.fromstring(response.read())
    body = envelope.find(soap + "Body")
    assert body is not None and body.find(soap + "Fault") is None
    result = body.find(ns + operation + "Response")
    assert result is not None
    return result.findall("return")

assert float(call("conversion")[0].text) == 1100.0
compte = call("getCompte")[0]
assert int(compte.findtext("code")) == 1
assert float(compte.findtext("solde")) == 5000.0
comptes = call("getComptes")
assert [(int(c.findtext("code")), float(c.findtext("solde"))) for c in comptes] == [(1, 5000.0), (2, 12500.0), (3, 3000.0)]
print("SOAP : 3 opérations OK")
