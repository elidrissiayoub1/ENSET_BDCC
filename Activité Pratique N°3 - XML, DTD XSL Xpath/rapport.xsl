<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/rapport">
    <html lang="fr"><head><title>Rapport des mandats</title><style>body{font-family:Arial,sans-serif;margin:32px;color:#183047;background:#f4f7fa} table{border-collapse:collapse;width:100%;background:white} th,td{border:1px solid #cbd5e1;padding:10px;text-align:left} th{background:#164e63;color:white} .recu{color:#15803d;font-weight:bold} .attente{color:#b45309;font-weight:bold} .summary{padding:16px;background:white;margin-top:20px}</style></head>
      <body><h1>Rapport des mandats</h1>
        <table>
          <tr><th>Numéro</th><th>Date</th><th>Montant</th><th>État</th><th>Expéditeur</th><th>Destinataire</th></tr>
          <xsl:for-each select="mandat">
            <tr>
              <td><xsl:value-of select="@num"/></td>
              <td><xsl:value-of select="@date"/></td>
              <td><xsl:value-of select="@montant"/></td>
              <td><xsl:attribute name="class"><xsl:choose><xsl:when test="normalize-space(@etat)='reçu'">recu</xsl:when><xsl:otherwise>attente</xsl:otherwise></xsl:choose></xsl:attribute><xsl:value-of select="normalize-space(@etat)"/></td>
              <td><xsl:value-of select="expediteur/@prenom"/><xsl:text> </xsl:text><xsl:value-of select="expediteur/@nom"/><br/>CIN : <xsl:value-of select="expediteur/@cin"/><br/>Ville : <xsl:value-of select="expediteur/@ville"/></td>
              <td><xsl:value-of select="destinataire/@prenom"/><xsl:text> </xsl:text><xsl:value-of select="destinataire/@nom"/><br/>CIN : <xsl:value-of select="destinataire/@cin"/><br/>Ville : <xsl:value-of select="destinataire/@ville"/></td>
            </tr>
          </xsl:for-each>
        </table>
        <div class="summary">
          <p>Nombre de mandats : <xsl:value-of select="count(mandat)"/></p>
          <p>Montant total : <xsl:value-of select="sum(mandat/@montant)"/></p>
          <p>Montant reçu : <xsl:value-of select="sum(mandat[normalize-space(@etat)='reçu']/@montant)"/></p>
          <p>Montant non reçu : <xsl:value-of select="sum(mandat[normalize-space(@etat)='non reçu']/@montant)"/></p>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
