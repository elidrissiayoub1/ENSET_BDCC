from pathlib import Path
from lxml import etree
p = Path(__file__).resolve().parent
etree.parse(str(p / 'releve-dtd.xml'), etree.XMLParser(dtd_validation=True))
print('DTD : valide')
schema = etree.XMLSchema(etree.parse(str(p / 'releve.xsd')))
schema.assertValid(etree.parse(str(p / 'releve-xsd.xml')))
print('XSD : valide')
for name in ('releve', 'credit'):
    transform = etree.XSLT(etree.parse(str(p / (name + '.xsl'))))
    result = transform(etree.parse(str(p / 'releve.xml')))
    assert len(result.xpath('//table/tr')) == (5 if name == 'releve' else 3)
    assert '79000' in str(result)
    if name == 'releve':
        assert '3520' in str(result)
    (p / (name + '.html')).write_bytes(bytes(result))
    print(name + ' : transformation OK')
