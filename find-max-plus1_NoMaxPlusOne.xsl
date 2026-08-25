<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="utf-8"/>

  <xsl:template match="/">
    <!-- select value nodes that are digits-only -->
    <xsl:variable name="nums"
      select="//record/value[translate(normalize-space(.), '0123456789', '') = '']"/>

    <xsl:choose>
      <xsl:when test="count($nums) &gt; 0">
        <!-- sort numerically descending and output the first numeric value + 1 -->
        <xsl:for-each select="$nums">
          <xsl:sort select="number(normalize-space(.))" data-type="number" order="descending"/>
          <xsl:if test="position() = 1">
            <xsl:value-of select="number(normalize-space(.)) + 1"/>
          </xsl:if>
        </xsl:for-each>
      </xsl:when>
      <xsl:otherwise>
        <xsl:text>No numeric-only values found</xsl:text>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>