<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:key name="by-teacher" match="teacher" use="."/>
  <xsl:key name="by-keyword" match="keyword" use="."/>

  <xsl:template match="/">
    <html>
      <head>
        <title>Наши курсы</title>
      </head>
      <body>
        <h1>Наши курсы</h1>

        <h3>Курсы, которые читает Борисов И.О.</h3>
        <ul>
          <xsl:for-each select="key('by-teacher', 'Борисов И.О.')/../../title">
            <li><xsl:value-of select="."/></li>
          </xsl:for-each>
        </ul>

        <h3>Курсы, в которых рассматривается тема XML</h3>
        <ul>
          <xsl:for-each select="key('by-keyword', 'XML')/../../title">
            <li><xsl:value-of select="."/></li>
          </xsl:for-each>
        </ul>

        <h3>Курсы Борисова И.О. с темой XSLT</h3>
        <ul>
          <xsl:variable name="borisov-courses"
            select="key('by-teacher', 'Борисов И.О.')/../.."/>
          <xsl:for-each select="$borisov-courses[keywords/keyword = 'XSLT']/title">
            <li><xsl:value-of select="."/></li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>