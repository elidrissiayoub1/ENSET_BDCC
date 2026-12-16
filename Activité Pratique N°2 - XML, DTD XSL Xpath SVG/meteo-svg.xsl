<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/meteo">
    <svg xmlns="http://www.w3.org/2000/svg" width="840" height="{count(mesure)*300}" viewBox="0 0 840 {count(mesure)*300}" font-family="Arial,sans-serif">
      <title>Histogrammes animés des températures</title>
      <rect width="840" height="{count(mesure)*300}" fill="#f3f6fa"/>
      <xsl:for-each select="mesure">
        <g transform="translate(0,{(position()-1)*300})">
          <rect x="12" y="8" width="816" height="284" rx="12" fill="white"/>
          <text x="420" y="31" text-anchor="middle" font-size="18" font-weight="bold" fill="#183047">Températures — <xsl:value-of select="@date"/></text>
          <text x="15" y="42" font-size="11" fill="#475569">°C</text>
          <g stroke="#dbe4ec" stroke-width="1"><path d="M52 50H815 M52 110H815 M52 170H815 M52 230H815"/></g>
          <g text-anchor="end" font-size="12" fill="#475569"><text x="45" y="54">30</text><text x="45" y="114">20</text><text x="45" y="174">10</text><text x="45" y="234">0</text></g>
          <path d="M52 50V230H815" stroke="#64748b" fill="none"/>
          <xsl:for-each select="ville">
            <xsl:variable name="x" select="70+(position()-1)*94"/>
            <xsl:variable name="h" select="number(@temperature)*6"/>
            <rect x="{$x}" y="{230-$h}" width="55" height="{$h}" rx="3" fill="#0d9488">
              <animate attributeName="height" from="0" to="{$h}" begin="{(position()-1)*0.08}s" dur="1.2s" fill="freeze"/>
              <animate attributeName="y" from="230" to="{230-$h}" begin="{(position()-1)*0.08}s" dur="1.2s" fill="freeze"/>
            </rect>
            <text x="{$x+27.5}" y="{224-$h}" font-size="13" text-anchor="middle" fill="#183047"><xsl:value-of select="@temperature"/>°</text>
            <text x="{$x+27.5}" y="252" font-size="11" text-anchor="middle" fill="#183047"><xsl:value-of select="@nom"/></text>
          </xsl:for-each>
        </g>
      </xsl:for-each>
    </svg>
  </xsl:template>
</xsl:stylesheet>
