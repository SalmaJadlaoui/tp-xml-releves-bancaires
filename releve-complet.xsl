<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html"
        encoding="UTF-8"
        indent="yes"/>
    
    <xsl:template match="/">
        
        <html lang="fr">
            
            <head>
                <meta charset="UTF-8"/>
                <title>Relevé bancaire</title>
                
                <style>
                    body {
                    font-family: Arial, sans-serif;
                    background-color: #f3f6fa;
                    margin: 0;
                    padding: 30px;
                    color: #263445;
                    }
                    
                    .container {
                    max-width: 1100px;
                    margin: auto;
                    background: white;
                    padding: 30px;
                    border-radius: 12px;
                    box-shadow: 0 3px 12px #00000015;
                    }
                    
                    h1 {
                    color: #173653;
                    text-align: center;
                    }
                    
                    h2 {
                    color: #2878a8;
                    margin-top: 30px;
                    }
                    
                    .info {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 15px;
                    margin: 25px 0;
                    }
                    
                    .info div {
                    background: #f2f5f7;
                    padding: 15px;
                    border-radius: 7px;
                    }
                    
                    table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 15px;
                    }
                    
                    th, td {
                    border: 1px solid #dce3ea;
                    padding: 12px;
                    text-align: left;
                    }
                    
                    th {
                    background: #173653;
                    color: white;
                    }
                    
                    tr:nth-child(even) {
                    background: #f5f8fb;
                    }
                    
                    .credit {
                    color: #16834a;
                    font-weight: bold;
                    }
                    
                    .debit {
                    color: #c0392b;
                    font-weight: bold;
                    }
                    
                    .totals {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 15px;
                    margin-top: 25px;
                    }
                    
                    .total-box {
                    padding: 20px;
                    border-radius: 8px;
                    background: #eef3f8;
                    text-align: center;
                    }
                    
                    .amount {
                    font-size: 25px;
                    font-weight: bold;
                    }
                    
                    .footer {
                    text-align: center;
                    margin-top: 30px;
                    color: #777;
                    font-size: 12px;
                    }
                </style>
                
            </head>
            
            <body>
                
                <div class="container">
                    
                    <h1>RELEVÉ BANCAIRE</h1>
                    
                    <h2>Informations du compte</h2>
                    
                    <div class="info">
                        
                        <div>
                            <strong>RIB :</strong>
                            <xsl:value-of select="/releve/@RIB"/>
                        </div>
                        
                        <div>
                            <strong>Solde :</strong>
                            <xsl:value-of
                                select="format-number(/releve/solde, '#,##0.00')"/>
                        </div>
                        
                        <div>
                            <strong>Date du relevé :</strong>
                            <xsl:value-of select="/releve/dateReleve"/>
                        </div>
                        
                        <div>
                            <strong>Période :</strong>
                            <xsl:value-of
                                select="/releve/operations/@dateDebut"/>
                            -
                            <xsl:value-of
                                select="/releve/operations/@dateFin"/>
                        </div>
                        
                    </div>
                    
                    <h2>Détail des opérations</h2>
                    
                    <table>
                        
                        <tr>
                            <th>Type</th>
                            <th>Date</th>
                            <th>Montant</th>
                            <th>Description</th>
                        </tr>
                        
                        <xsl:for-each
                            select="/releve/operations/operation">
                            
                            <tr>
                                
                                <td>
                                    <xsl:choose>
                                        <xsl:when test="@type='CREDIT'">
                                            <span class="credit">
                                                <xsl:value-of select="@type"/>
                                            </span>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <span class="debit">
                                                <xsl:value-of select="@type"/>
                                            </span>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </td>
                                
                                <td>
                                    <xsl:value-of select="@date"/>
                                </td>
                                
                                <td>
                                    <xsl:value-of
                                        select="format-number(@montant, '#,##0.00')"/>
                                </td>
                                
                                <td>
                                    <xsl:value-of select="@description"/>
                                </td>
                                
                            </tr>
                            
                        </xsl:for-each>
                        
                    </table>
                    
                    <h2>Récapitulatif des opérations</h2>
                    
                    <div class="totals">
                        
                        <div class="total-box">
                            
                            <h3>Total des crédits</h3>
                            
                            <div class="amount credit">
                                <xsl:value-of
                                    select="format-number(
                                    sum(/releve/operations/operation[@type='CREDIT']/@montant),
                                    '#,##0.00')"/>
                            </div>
                            
                        </div>
                        
                        <div class="total-box">
                            
                            <h3>Total des débits</h3>
                            
                            <div class="amount debit">
                                <xsl:value-of
                                    select="format-number(
                                    sum(/releve/operations/operation[@type='DEBIT']/@montant),
                                    '#,##0.00')"/>
                            </div>
                            
                        </div>
                        
                    </div>
                    
                    <div class="footer">
                        Document généré automatiquement à partir d'un fichier XML.
                    </div>
                    
                </div>
                
            </body>
            
        </html>
        
    </xsl:template>
    
</xsl:stylesheet>
