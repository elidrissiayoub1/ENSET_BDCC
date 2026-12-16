from pathlib import Path
from lxml import etree

p = Path(__file__).resolve().parent
etree.parse(str(p / 'meteo-dtd.xml'), etree.XMLParser(dtd_validation=True))
print('DTD : valide')
schema = etree.XMLSchema(etree.parse(str(p / 'meteo.xsd')))
schema.assertValid(etree.parse(str(p / 'meteo-xsd.xml')))
print('XSD : valide')
source = etree.parse(str(p / 'meteo.xml'))
html = etree.XSLT(etree.parse(str(p / 'meteo.xsl')))(source)
assert len(html.xpath('//table')) == 2
assert len(html.xpath('//table/tr[td]')) == 16
(p / 'meteo.html').write_bytes(bytes(html))
print('HTML : 2 tableaux, 16 villes')
svg = etree.XSLT(etree.parse(str(p / 'meteo-svg.xsl')))(source)
ns = {'s': 'http://www.w3.org/2000/svg'}
assert len(svg.xpath('//s:rect[s:animate]', namespaces=ns)) == 16
assert len(svg.xpath('//s:animate', namespaces=ns)) == 32
(p / 'meteo.svg').write_bytes(bytes(svg))
print('SVG : 16 barres, 32 animations')
