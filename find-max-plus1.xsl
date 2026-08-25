<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" encoding="utf-8"/>

  <xsl:template match="/">
    <result>
      <xsl:variable name="nums" select="//record/value[translate(normalize-space(.), '0123456789', '') = '']"/>
      <xsl:choose>
        <xsl:when test="count($nums) &gt; 0">
          <xsl:for-each select="$nums">
            <xsl:sort select="number(normalize-space(.))" data-type="number" order="descending"/>
            <xsl:if test="position() = 1">
              <maxPlusOne>
                <xsl:value-of select="number(normalize-space(.)) + 1"/>
              </maxPlusOne>
            </xsl:if>
          </xsl:for-each>
        </xsl:when>
        <xsl:otherwise>
          <maxPlusOne/>
        </xsl:otherwise>
      </xsl:choose>
    </result>
  </xsl:template>
</xsl:stylesheet>