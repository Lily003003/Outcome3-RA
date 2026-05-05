<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/records">
<html>
<body>
    <h1>Guided Learning Records</h1>
    <hr/>
    <xsl:for-each select="record[@type='guided']">
        <xsl:sort select="language" order="ascending"/>
        <div style="margin: 15px 0;">
            <h2><xsl:value-of select="language"/></h2>
            <p><xsl:value-of select="description"/></p>
            
            <p>Level A: 
            <xsl:choose>
                <xsl:when test="grades/result[@level='A']='ACHIEVED'">ACHIEVED</xsl:when>
                <xsl:otherwise>UNATTAINED</xsl:otherwise>
            </xsl:choose>
            </p>

            <p>Level B: 
            <xsl:choose>
                <xsl:when test="grades/result[@level='B']='ACHIEVED'">ACHIEVED</xsl:when>
                <xsl:otherwise>UNATTAINED</xsl:otherwise>
            </xsl:choose>
            </p>

            <p>Level C: 
            <xsl:choose>
                <xsl:when test="grades/result[@level='C']='ACHIEVED'">ACHIEVED</xsl:when>
                <xsl:otherwise>UNATTAINED</xsl:otherwise>
            </xsl:choose>
            </p>
            <hr/>
        </div>
    </xsl:for-each>

    <p><i>© College Productions Ltd</i></p>
</body>
</html>
</xsl:template>

</xsl:stylesheet>