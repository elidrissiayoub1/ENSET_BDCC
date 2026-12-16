<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8"/>
    <xsl:template match="/releve">
        <html lang="fr">
            <head>
                <title>Relevé bancaire</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 40px; color: #183047; }
                    table { border-collapse: collapse; width: 100%; }
                    th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
                    th { background-color: #193b58; color: white; }
                </style>
            </head>
            <body>
                <h1>Relevé bancaire</h1>
                <p>RIB : <xsl:value-of select="@RIB"/></p>
                <p>Date du relevé : <xsl:value-of select="dateReleve"/></p>
                <p>Solde : <xsl:value-of select="solde"/></p>
                <p>Période : <xsl:value-of select="operations/@dateDebut"/> au <xsl:value-of select="operations/@dateFin"/></p>
                <table>
                    <tr><th>Type</th><th>Date</th><th>Montant</th><th>Description</th></tr>
                    <xsl:for-each select="operations/operation">
                        <tr>
                            <td><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@montant"/></td>
                            <td><xsl:value-of select="@description"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                <p>Total débit : <xsl:value-of select="sum(operations/operation[@type='DEBIT']/@montant)"/></p>
                <p>Total crédit : <xsl:value-of select="sum(operations/operation[@type='CREDIT']/@montant)"/></p>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
