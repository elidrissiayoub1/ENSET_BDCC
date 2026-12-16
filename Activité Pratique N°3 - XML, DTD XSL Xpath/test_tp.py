from pathlib import Path
from lxml import etree

p = Path(__file__).resolve().parent
etree.parse(str(p / 'rapport-dtd.xml'), etree.XMLParser(dtd_validation=True))
print('DTD : valide')
schema = etree.XMLSchema(etree.parse(str(p / 'rapport.xsd')))
schema.assertValid(etree.parse(str(p / 'rapport-xsd.xml')))
print('XSD : valide')
source = etree.parse(str(p / 'rapport.xml'))
assert source.xpath('count(/rapport/mandat)') == 3
assert source.xpath('sum(/rapport/mandat/@montant)') == 4700
assert source.xpath("sum(/rapport/mandat[normalize-space(@etat)='reçu']/@montant)") == 1500
assert source.xpath("sum(/rapport/mandat[normalize-space(@etat)='non reçu']/@montant)") == 3200
result = etree.XSLT(etree.parse(str(p / 'rapport.xsl')))(source)
assert len(result.xpath('//table/tr[td]')) == 3
assert result.xpath('normalize-space(//div[@class="summary"]/p[2])') == 'Montant total : 4700'
(p / 'rapport.html').write_bytes(bytes(result))
print('XSLT : 3 mandats, totaux corrects')
