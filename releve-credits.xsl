<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:decimal-format name="fr"
        decimal-separator=","
        grouping-separator=" "/>
    
    <xsl:output method="html"
        encoding="UTF-8"
        indent="yes"/>
    
    <xsl:template match="/">
        
        <html lang="fr">
            
            <head>
                
                <meta charset="UTF-8"/>
                
                <title>Opérations de crédit</title>
                
                <style>
                    
                    body {
                    font-family: Arial, sans-serif;
                    background-color: #f3f6fa;
                    padding: 30px;
                    color: #263445;
                    }
                    
                    .container {
                    max-width: 950px;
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
                    }
                    
                    .account {
                    background: #f2f5f7;
                    padding: 15px;
                    border-radius: 8px;
                    margin: 20px 0;
                    }
                    
                    table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 20px;
                    }
                    
                    th, td {
                    border: 1px solid #dce3ea;
                    padding: 13px;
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
                    
                    .summary {
                    margin-top: 25px;
                    padding: 20px;
                    background: #eaf5ee;
                    border-radius: 8px;
                    text-align: center;
                    }
                    
                    .amount {
                    font-size: 27px;
                    font-weight: bold;
                    color: #16834a;
                    }
                    
                    .footer {
                    text-align: center;
                    margin-top: 25px;
                    color: #777;
                    font-size: 12px;
                    }
                    
                </style>
                
            </head>
            
            <body>
                
                <div class="container">
                    
                    <h1>OPÉRATIONS DE CRÉDIT</h1>
                    
                    <div class="account">
                        
                        <p>
                            <strong>RIB :</strong>
                            <xsl:value-of select="/releve/@RIB"/>
                        </p>
                        
                        <p>
                            <strong>Date du relevé :</strong>
                            <xsl:value-of select="/releve/dateReleve"/>
                        </p>
                        
                    </div>
                    
                    <h2>Liste des opérations CREDIT</h2>
                    
                    <table>
                        
                        <tr>
                            <th>Type</th>
                            <th>Date</th>
                            <th>Montant</th>
                            <th>Description</th>
                        </tr>
                        
                        <xsl:for-each
                            select="/releve/operations/operation[@type='CREDIT']">
                            
                            <tr>
                                
                                <td class="credit">
                                    <xsl:value-of select="@type"/>
                                </td>
                                
                                <td>
                                    <xsl:value-of select="@date"/>
                                </td>
                                
                                <td>
                                    <xsl:value-of
                                        select="format-number(@montant,
                                        '# ##0,00', 'fr')"/>
                                </td>
                                
                                <td>
                                    <xsl:value-of select="@description"/>
                                </td>
                                
                            </tr>
                            
                        </xsl:for-each>
                        
                    </table>
                    
                    <div class="summary">
                        
                        <h2>Récapitulatif des crédits</h2>
                        
                        <p>
                            Nombre d'opérations :
                            
                            <xsl:value-of
                                select="count(/releve/operations/operation[@type='CREDIT'])"/>
                        </p>
                        
                        <p>Total des crédits</p>
                        
                        <div class="amount">
                            
                            <xsl:value-of
                                select="format-number(
                                sum(/releve/operations/operation[@type='CREDIT']/@montant),
                                '# ##0,00', 'fr')"/>
                            
                        </div>
                        
                    </div>
                    
                    <div class="footer">
                        Affichage exclusif des opérations de type CREDIT.
                    </div>
                    
                </div>
                
            </body>
            
        </html>
        
    </xsl:template>
    
</xsl:stylesheet>
