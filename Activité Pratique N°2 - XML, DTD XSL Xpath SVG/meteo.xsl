<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/meteo">
    <html lang="fr"><head><title>Mesures météorologiques</title>
      <style>body{font-family:Arial,sans-serif;margin:32px;color:#183047;background:#f3f6fa} table{border-collapse:collapse;width:100%;max-width:640px;background:white} th,td{padding:10px;border:1px solid #cbd5e1;text-align:left} th{background:#164e63;color:white} h2{margin-top:28px}</style>
    </head><body>
      <h1>Mesures météorologiques</h1>
      <p>Températures par ville et par date (°C).</p>
      <xsl:for-each select="mesure">
        <h2>Mesure du <xsl:value-of select="@date"/></h2>
        <table><tr><th>Ville</th><th>Température (°C)</th></tr>
          <xsl:for-each select="ville"><tr><td><xsl:value-of select="@nom"/></td><td><xsl:value-of select="@temperature"/></td></tr></xsl:for-each>
        </table>
      </xsl:for-each>
    </body></html>
  </xsl:template>
</xsl:stylesheet>
