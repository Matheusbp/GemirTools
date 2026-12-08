#' Set of Carbon equations of ABG
#'
#' These functions calculate the amount of Carbon in each plant in kg
#' per individual.
#'
#'
#' @param dap DAP da arvore [cm]
#' @param altura Altura da árvore [m]
#' @param densidade_madeira Densidade da madeira na equação geral [g/cm^3]
#' @param diam_base Diametro da base do café [cm]
#' @param diam_30cm Diâmetro da altura de 30 cm [cm]
#' @param crown_diameter Dimetro da copa do arbusto [m]
#' @param altura_arbusto Altura do arbusto [m]
#' @param idade Idade da árvore [anos]
#' @param porc_C from IPCC Porcentagem da biomassa referente ao carbono (C)/100 = 0.47
#'
#'
#' @return The output returns the amount of Carbon in each plant [kg]
#'
#'
#' @examples
#' arbusto_carbon(100, 0.30)
#'
#' @note {
#'
#' ## Summary of Functions
#'
#' This package contains over 100 allometric equations for estimating carbon content in Brazilian forest species, organized by biome and species:
#'
#' ### General Functions (25+ functions)
#' - **Palmeira (genérica)**: Generic palm equations
#' - **General Carbon**: Universal equations for different wood densities
#' - **Coffee**: Coffee plant equations (Coffea arabica)
#' - **Banana**: Banana plant equations (Musa spp.)
#' - **Jussara**: Euterpe edulis equations
#' - **Arbustos**: Shrub equations
#' - **Cacau**: Cocoa equations (Theobroma cacao)
#' - **Euterpe oleracea**: Açaí palm equations
#' - **Citrus**: Citrus species equations
#' - **Jaqueira**: Jackfruit equations (Artocarpus heterophyllus)
#' - **Acacia**: Acacia species equations
#' - **Growth Rate Classes**: Slow, medium, and fast growth equations
#' - **Pupunha**: Peach palm equations (Bactris gasipaes)
#' - **Castanheira**: Brazil nut equations (Bertholletia excelsa)
#' - **Coco**: Coconut equations (Cocos nucifera)
#' - **Eucalipto**: Eucalyptus equations
#' - **Teca**: Teak equations (Tectona grandis)
#' - **Cupuaçu**: Cupuaçu equations (Theobroma grandiflorum)
#' - **Floresta tropical úmida**: Tropical humid forest equations
#' - **Mata Atlântica restaurada**: Restored Atlantic Forest equations
#' - **Avocado**: Avocado equations (Persea americana)
#' - **Araucaria**: Araucaria equations (Araucaria angustifolia)
#' - **Cedro australiano**: Australian cedar equations (Toona ciliata)
#'
#' ### Amazonia (15+ functions)
#' - **Acacia mangium**: Acacia mangium equations
#' - **Aniba rosiodora**: Rosewood equations
#' - **Bellucia**: Bellucia species equations
#' - **Bertholletia excelsa**: Brazil nut equations
#' - **Cecropia sciadophylla**: Cecropia equations
#' - **Cedrela odorata**: Spanish cedar equations
#' - **Ceiba speciosa**: Silk floss tree equations
#' - **Croton matourensis**: Croton equations
#' - **Goupia glabra**: Goupia equations
#' - **Guadua weberbaueri**: Bamboo equations
#' - **Handroanthus chrysotrichus**: Golden trumpet equations
#' - **Laetia procera**: Laetia equations
#' - **Schinus terebinthifolia**: Brazilian pepper equations
#' - **Syzygium cumini**: Java plum equations
#' - **Tabebuia aurea**: Golden trumpet equations
#' - **Várias**: General Amazon species equations
#' - **Vismia species**: Vismia genus equations
#'
#' ### Caatinga (15+ functions)
#' - **Anadenanthera colubrina**: Angico equations
#' - **Aspidosperma pyrifolium**: Aspidosperma equations
#' - **Astronium urundeuva**: Aroeira equations
#' - **Bauhinia cheilantha**: Bauhinia equations
#' - **Cenostigma species**: Cenostigma equations
#' - **Cereus jamacaru**: Mandacaru cactus equations
#' - **Cnidoscolus quercifolius**: Cnidoscolus equations
#' - **Croton species**: Croton genus equations
#' - **Dalbergia cearensis**: Dalbergia equations
#' - **Jatropha mollissima**: Jatropha equations
#' - **Mimosa species**: Mimosa genus equations
#' - **Monteverdia rigida**: Monteverdia equations
#' - **Schinopsis brasiliensis**: Schinopsis equations
#' - **Várias**: General Caatinga species equations
#'
#' ### Cerrado (8+ functions)
#' - **Anadenanthera colubrina**: Angico equations
#' - **Croton floribundus**: Croton equations
#' - **Eremanthus erythropappus**: Candeia equations
#' - **Eucalyptus species**: Eucalyptus equations
#' - **Kielmeyera species**: Kielmeyera equations
#' - **Stryphnodendron adstringens**: Barbatimão equations
#' - **Várias**: General Cerrado species equations
#'
#' ### Mata Atlântica (35+ functions)
#' - **Anadenanthera colubrina**: Angico equations
#' - **Araucaria angustifolia**: Araucaria equations
#' - **Ateleia glazioveana**: Ateleia equations
#' - **Avicennia schaueriana**: Mangrove equations
#' - **Bambusa species**: Bamboo equations
#' - **Cecropia glaziovii**: Cecropia equations
#' - **Cryptomeria japonica**: Japanese cedar equations
#' - **Cyathea delgadii**: Tree fern equations
#' - **Euterpe edulis**: Jussara palm equations
#' - **Guadua chacoensis**: Bamboo equations
#' - **Laguncularia racemosa**: Mangrove equations
#' - **Leucaena leucocephala**: Leucaena equations
#' - **Mimosa scabrella**: Mimosa equations
#' - **Nectandra grandiflora**: Nectandra equations
#' - **Phyllostachys aurea**: Bamboo equations
#' - **Pimenta pseudocaryophyllus**: Pimenta equations
#' - **Pinus species**: Pine equations
#' - **Rhizophora mangle**: Mangrove equations
#' - **Tabebuia cassinoides**: Tabebuia equations
#' - **Várias**: General Atlantic Forest species equations
#'
#' ### Pantanal (10+ functions)
#' - **Anadenanthera colubrina**: Angico equations
#' - **Coccoloba guaranitica**: Coccoloba equations
#' - **Diplokeleba floribunda**: Diplokeleba equations
#' - **Diptychandra aurantiaca**: Diptychandra equations
#' - **Licania minutiflora**: Licania equations
#' - **Magonia pubescens**: Magonia equations
#' - **Phyllostylon rhamnoides**: Phyllostylon equations
#' - **Protium heptaphyllum**: Protium equations
#' - **Terminalia argentea**: Terminalia equations
#' - **Várias**: General Pantanal species equations
#'
#' ### Other Species (20+ functions)
#' - **Attalea phalerata**: Attalea palm equations
#' - **Euterpe precatoria**: Euterpe equations
#' - **Iriartea deltoidea**: Iriartea equations
#' - **Mauritia flexuosa**: Buriti palm equations
#' - **Mauritiella aculeata**: Mauritiella equations
#' - **Oenocarpus bataua**: Oenocarpus equations
#' - **Socratea exorrhiza**: Socratea equations
#' - **Tropical Forest Costa Rica**: General tropical forest equations
#'
#' ## Usage Notes
#' - All functions return carbon content in kg per individual
#' - Default carbon percentage (porc_C) is 0.47 (47%) as per IPCC guidelines
#' - Functions are organized by biome and species for easy navigation
#' - Each function includes detailed metadata (R², Syx, DBH range, author, reference)
#' - Parameters vary by function: DAP (diameter at breast height), height, wood density, etc.
#'
#' }

#' Palmeira (genérica) | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Velasco (2009)
#' referência: Velasco, 2009: Estimativa de sequestro de carbono em mata ciliar: projeto POMAR, São Paulo (SP) / Estimate of carbon sequestration in riparian forests: the POMAR project case, São Paulo (SP). Ambiência, 5, 135-141.
#'
#' @param dap DAP da árvore [cm]
#' @param porcentagem_peso_seco Porcentagem de peso seco (padrão: 0.6)
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
palmeira_carbon <- function(dap, porcentagem_peso_seco = 0.6,
                            porc_C = 0.47) {
  #a porcentagem de peso seco é 60% pq 40% é agua segundo higuchi e  está em velasco 2009
  return(porc_C * (exp(-1.497 + 2.548 * log(dap)) * porcentagem_peso_seco))
}


#' Espécies em geral com DAP >= 5 cm | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: 0,92 | Syx: - | Peso: Seco
#' DBH range (cm): >= 5 | Autor: Chave et al. (2005)
#' referência: Chave, J., and Coauthors, 2005: Tree allometry and improved estimation of carbon stocks and balance in tropical forests. Oecologia, 145, 87-99, https://doi.org/10.1007/s00442-005-0100-x.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param densidade_madeira Densidade da madeira [g/cm³]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
general_carbon <- function(dap, altura, densidade_madeira,
                           porc_C = 0.47) {
  return(porc_C * exp(-2.977 + log(densidade_madeira * dap^2 * altura)))
}


#' Banana (Musa spp.) | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Corrêa (2013)
#' referência: Corrêa, A., 2013: AGROFLORESTA, E C O L O G I A e SOCIEDADE.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
banana_carbon <- function(dap,
                          porc_C = 0.47) {
  return(porc_C * exp(-3.98414 + 2.20132 * log(dap)))
}

#' Jussara (Euterpe edulis Mart.) | Mata Atlântica
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Corrêa (2013)
#' referência: Corrêa, A., 2013: AGROFLORESTA, E C O L O G I A e SOCIEDADE.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
jussara_carbon <- function(dap, altura,
                           porc_C = 0.47) {
  return(porc_C * exp(-2.34626 + 0.79482 * log(dap^2 * altura)))
}


#' Arbustos (genéricos) | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: 0,81 | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Conti et al. (2019)
#' referência: Conti, G., and Coauthors, 2019: Developing allometric models to predict the individual aboveground biomass of shrubs worldwide. Glob. Ecol. Biogeogr., 28, 961-975, https://doi.org/10.1111/geb.12907.
#'
#' @param altura_arbusto Altura do arbusto [m]
#' @param crown_diameter Diâmetro da copa do arbusto [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
arbusto_carbon <- function(altura_arbusto, crown_diameter,
                           porc_C = 0.47) {
  return(porc_C * exp(-0.37 + (1.903 * log(crown_diameter)) + (0.652 * log(altura_arbusto)) * 1.403))
}

#' Cacau (Theobroma cacao L.) | Geral
#'
#' Compartimento: Acima e abaixo (tronco+galhos+folhas+raizes) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Somarriba et al. (2013)
#' referência: Somarriba, E., and Coauthors, 2013: Carbon stocks and cocoa yields in agroforestry systems of Central America. Agric. Ecosyst. Environ., 173, 46-57, https://doi.org/10.1016/j.agee.2013.04.013.
#'
#' @param altura Altura da árvore [m]
#' @param diam_30cm Diâmetro da altura de 30 cm [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cacau_carbon <- function(altura, diam_30cm,
                         porc_C = 0.47) {
  return(porc_C * 10^(-1.684 + 2.158 * log10(diam_30cm) + 0.892 * log10(altura)))
}

#' Euterpe oleracea Mart. (Açaí) | Amazônia
#'
#' Estado: PA | Compartimento: Total (abaixo+acima) | R2: 0.946 | Syx: 12.09 | Peso: Seco
#' DBH range (cm): - | Autor: de Miranda et al. (2012)
#' referência: de Miranda, D. L. C., Sanquetta, C. R., Costa, L. G. da S., & Corte, A. P. D. (2012). Biomassa e carbono em Euterpe oleracea Mart., na Ilha do Marajó - PA. Floresta e Ambiente, 19(3), 336-343. https://doi.org/10.4322/floram.2012.039
#'
#' @param dap DAP da árvore [cm]
#' @return Carbono acima do solo [kg]
#' @export
euterpe_oleracea_carbon <- function(dap) {
  return(-2.22017  +  (2.29353 * dap) + (0.0148155 * dap^2))
}


#' Euterpe precatoria Mart. | Amazônia
#'
#' Estado: Peru | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 12,0 a 19,0 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
euterpe_precatoria_carbon <- function(hf, porc_C = 0.47) {
  return(porc_C * ( (13.59 * hf) - 108.8) )
}


#' Citrus spp. | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): 8-17 | Autor: Schroth et al. (2002) - from IPCC Annex 4a.2
#' referência: Schroth, G., Agra, S. D., Geraldes Teixeira, W., Haag, D., & Lieberei, R. (2002). Conversion of secondary forest into agroforestry and monoculture plantations in Amazonia: consequences for biomass, litter and soil carbon stocks after 7 years. In Forest Ecology and Management (Vol. 163).
#'
#' @param diam_30cm Diâmetro da altura de 30 cm [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
citrus_carbon <- function(diam_30cm, porc_C = 0.47){
  ab = pi * ((diam_30cm^2) / 4) #area basal BA = basal area, cm2
  return(porc_C * ( -6.64 + (0.279 * ab) + (0.000514 * ab^2) ))
}


#' Jaqueira (Artocarpus heterophyllus Lam.) | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Saha et al. (2021)
#' referência: Saha, C., Mahmood, H., Nayan, S. N. S., Siddique, M. R. H., Abdullah, S. M. R., Islam, S. M. Z., Iqbal, M. Z., & Akhter, M. (2021). Allometric biomass models for the most abundant fruit tree species of Bangladesh: A Non-destructive approach. Environmental Challenges, 3. https://doi.org/10.1016/j.envc.2021.100047
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
jaqueira_carbon <- function(dap, porc_C = 0.47) {
   return(porc_C * ( exp(-0.8971 + 1.9908 * log(dap))) )
}


#' Acacia mangium Willd. | Amazônia
#'
#' Estado: RR | Compartimento: Total (abaixo+acima) | R2: 0,96 | Syx: 1,73% | Peso: Fresco
#' DBH range (cm): 8,0 a 300 | Autor: Gomes (2017)
#' referência: Gomes, J. P. (2017). EQUAÇÕES DE VOLUME E BIOMASSA PARA PLANTIOS DE Acacia mangium Willd. EM ÁREA DE SAVANA, EM RORAIMA. Universidade Federal do Amazonas, 2017.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
acacia_carbon <- function(dap, porc_C = 0.47) {
  return(porc_C * (0.4103 * (dap^2.3315)) )
}


#' Espécies com crescimento lento | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: 0,95 | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Carneiro de Miranda et al. (2011)
#' referência: Carneiro de Miranda, D. L., Galvão de Melo, A. C., & Sanquetta, C. R. (2011). Equações alométricas para estimativa de biomassa e carbono em árvores de reflorestamentos de restauração (Vol. 35).
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
crescimento_lento_carbon <- function(dap, altura, porc_C = 0.47) {

  if(length(dap == 1)){
    dq <- dap
  }else{
    dq <- sqrt(sum(dap^2))
               }

  return(porc_C * ( 3.78824 + 0.0474763 * (dq^2 * altura) ))
}


#' Espécies com crescimento médio | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Carneiro de Miranda et al. (2011)
#' referência: Carneiro de Miranda, D. L., Galvão de Melo, A. C., & Sanquetta, C. R. (2011). Equações alométricas para estimativa de biomassa e carbono em árvores de reflorestamentos de restauração (Vol. 35).
#'
#' @param dap DAP da árvore [cm]
#' @param idade Idade da árvore [anos]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
crescimento_medio_carbon <- function(dap, idade, altura, porc_C = 0.47) {

  if(length(dap == 1)){
    g = pi * ( (dap^2) / 4) #area transversal
  }else{
    g <- sum(pi * ( (dap^2) / 4))
  }

  dm = max(dap)

  return(porc_C * ( 30.1977 - 494.53 * (g^2) * dm + 1346.73 * (g^2) * idade + 24.563 * (altura^2) * g ))

}


#' Espécies com crescimento rápido | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Carneiro de Miranda et al. (2011)
#' referência: Carneiro de Miranda, D. L., Galvão de Melo, A. C., & Sanquetta, C. R. (2011). Equações alométricas para estimativa de biomassa e carbono em árvores de reflorestamentos de restauração (Vol. 35).
#'
#' @param dap DAP da árvore [cm]
#' @param idade Idade da árvore [anos]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
crescimento_rapido_carbon <- function(dap, idade, altura, porc_C = 0.47) {

  if(length(dap == 1)){
    g <- pi * ( (dap^2) / 4) #area transversal
  }else{
    g <- sum(pi * ( (dap^2) / 4))
  }

  return(porc_C * ( -3.99732 + 353.976 * g * altura + 0.0168609 * (idade^2) * altura))

}


#' Pupunha (Bactris gasipaes Kunth) | Amazônia
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Schroth et al. (2002) - from IPCC Annex 4a.2
#' referência: Schroth, G., Agra, S. D., Geraldes Teixeira, W., Haag, D., & Lieberei, R. (2002). Conversion of secondary forest into agroforestry and monoculture plantations in Amazonia: consequences for biomass, litter and soil carbon stocks after 7 years. In Forest Ecology and Management (Vol. 163).
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
pupunha_carbon <- function(dap, porc_C = 0.47) {

  ab = pi * ((dap^2) / 4) #area basal BA = basal area, cm2

  return(porc_C * ( 0.97 + 0.078 * ab - 0.00094 * ab^2 + 0.0000064 * ab^3 ))

}


#' Castanheira-do-Brasil (Bertholletia excelsa Bonpl.) | Amazônia
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): 8-26 | Autor: Schroth et al. (2002) - from IPCC Annex 4a.2
#' referência: Schroth, G., Agra, S. D., Geraldes Teixeira, W., Haag, D., & Lieberei, R. (2002). Conversion of secondary forest into agroforestry and monoculture plantations in Amazonia: consequences for biomass, litter and soil carbon stocks after 7 years. In Forest Ecology and Management (Vol. 163).
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
castanheira_carbon <- function(dap, porc_C = 0.47) {

  ab = pi * ((dap^2) / 4) #area basal BA = basal area, cm2

  return(porc_C * ( -18.1 + 0.663 * ab + 0.000384 * ab^2 ))

}


#' Coco-gigante (Cocos nucifera L.) | Geral
#'
#' Compartimento: Acima e abaixo (tronco+galhos+folhas) | R2: 0.78 | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Malimbwi et al. (2016)
#' referência: Malimbwi, R.E. & E., R. & Eid, Tron & Chamshama, Shabani & O., S.. (2016). Allometric volume and biomass models in Tanzania. 10.13140/RG.2.1.1891.5445.
#'
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coco_carbon <- function(altura,
                        porc_C = 0.47) {
  return(porc_C * (3.7964 * altura^1.8130))
}


#' Eucalipto (Eucalyptus spp.) | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): 1-31 | Autor: Senelwa e Sims (1998) - from IPCC Annex 4a.2
#' referência: Senelwa, K., & Sims, R. E. H. (1998). Eucalypts for biofuel production in New Zealand. Biomass and Bioenergy, 15(2), 109-119.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
eucalipto_carbon <- function(dap, altura,
                             porc_C = 0.47) {
  return(porc_C * (1.22 * dap^2 * altura * 0.01))
}


#' Teca (Tectona grandis L.f.) | Geral
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): 10-59 | Autor: Pérez e Kanninen (2003) - from IPCC Annex 4a.2
#' referência: Pérez, D., & Kanninen, M. (2003). Aboveground biomass and thinning of Tectona grandis plantations. Forest Ecology and Management, 179(1-3), 529-538.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
teca_carbon <- function(dap,
                        porc_C = 0.47) {
  return(porc_C * (0.153 * (dap^2.382)))
}


#' Cupuaçu (Theobroma grandiflorum (Willd. ex Spreng.) K.Schum.) | Amazônia
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): 6-18 | Autor: Schroth et al. (2002) - from IPCC Annex 4a.2
#' referência: Schroth, G., Agra, S. D., Geraldes Teixeira, W., Haag, D., & Lieberei, R. (2002). Conversion of secondary forest into agroforestry and monoculture plantations in Amazonia: consequences for biomass, litter and soil carbon stocks after 7 years. In Forest Ecology and Management (Vol. 163).
#'
#' @param diam_30cm Diâmetro da altura de 30 cm [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cupuacu_carbon <- function(diam_30cm,
                        porc_C = 0.47) {

  ab = pi * ((diam_30cm^2) / 4) #area basal BA = basal area, cm2

  return(porc_C * (-3.9 + 0.23 * ab + 0.0015 * (ab^2)))
}


#' Floresta tropical úmida (geral) | Amazônia
#'
#' Compartimento: Acima (tronco+galhos+folhas) | R2: 0,95 | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Higuchi (1998) atualizado
#' referência: Higuchi. (1998). Biomassa da parte aérea da vegetação da floresta tropical Úmida de Terra-Firme da Amazônia Brasileira. Acta Amazonica, 28 (2), 153-166. http://www.scielo.br/pdf/aa/v28n2/1809-4392-aa-28-2-0153.pdf
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
general_carbon_higuchi <- function(dap, altura,
                             porc_C = 0.47) {
  # coeficientes da equação 2 — Higuchi (1998)
  beta0 <- -2.694
  beta1 <-  2.038
  beta2 <-  0.902

  # Equação em log → transformar de volta
  lnP <- beta0 + beta1 * log(dap) + beta2 * log(altura)
  ps <- exp(lnP)   # peso seco em kg
  return(porc_C * ps)
}


#' Espécies em geral com DAP >= 5 cm em Mata Atlântica restaurada | Mata Atlântica
#'
#' DBH range (cm):3.1-33 | Autor: Nogueira Junior et al. (2014)
#' referência: Nogueira Junior, L. R., Engel, V. L., Parrotta, J. A., de Melo, A. C. G., &
#' Ré, D. S. (2014). Allometric equations for estimating tree biomass in restored
#' mixed-species Atlantic Forest stands. Biota Neotropica, 14(2). https://doi.org/10.1590/1676-06032013008413
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param densidade_madeira Densidade da madeira [g/cm³]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
general_carbon_mixed_atlantic_forest_abg <- function(dap, altura, densidade_madeira, porc_C = 0.47) {
  return(porc_C * exp(-1.305 + 1.055 * log(dap^2) + 0.34 * log(altura) + 1.077 * log(densidade_madeira)))
}

#' Espécies em geral com DAP >= 5 cm em Mata Atlântica restaurada (BGB) | Mata Atlântica
#'
#' DBH range (cm):3.1-33 | Autor: Nogueira Junior et al. (2014)
#' referência: Nogueira Junior, L. R., Engel, V. L., Parrotta, J. A., de Melo, A. C. G., &
#' Ré, D. S. (2014). Allometric equations for estimating tree biomass in restored
#' mixed-species Atlantic Forest stands. Biota Neotropica, 14(2). https://doi.org/10.1590/1676-06032013008413
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param densidade_madeira Densidade da madeira [g/cm³]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
general_carbon_mixed_atlantic_forest_bgb <- function(dap, altura, densidade_madeira, porc_C = 0.47) {
  return(porc_C * exp(-2.086 + 1.086 * log(dap^2 * densidade_madeira)))
}


#' Avocado (Persea americana Mill.) | Geral
#'
#' Estado: RR | Compartimento: acima (tronco+galhos+folhas) | R2: 0,86 | Syx: 1,7% | Peso: Fresco
#' DBH range (cm): 5.3-96.2 | Autor: Shem Kuyah et al. (2024)
#' referência: Shem Kuyah, Catherine Muthuri, Denis Wakaba, Athanase Rusanganwa Cyamweshi, Paul Kiprotich, Athanase Mukuralinda,
#' Allometric equations and carbon sequestration potential of mango (Mangifera indica) and avocado (Persea americana) in Kenya,
#' Trees, Forests and People, Volume 15, 2024, 100467, ISSN 2666-7193, https://doi.org/10.1016/j.tfp.2023.100467.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
avocado_carbon <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.0638 * (dap^2.5435))
}


#' Araucaria (Araucaria angustifolia (Bertol.) Kuntze) | Mata Atlântica
#'
#' Estado: PR | Compartimento: acima (tronco+galhos+folhas) | R2: 0,86 | Syx: 1,7% | Peso: Fresco
#' DBH range (cm): 5.3-96.2 | Autor: Balbinot et al. (2008)
#' referência: Balbinot, W. et al. (2008). AJUSTE DE EQUAÇÕES ALOMÉTRICAS PARA Araucaria angustifolia (Bert.) O. Ktze. UTILIZANDO ANÁLISE DE COMPONENTES PRINCIPAIS CONJUNTAMENTE COM ANÁLISE DE REGRESSÃO
#'
#' NOTA: Plantas de 29 a 33 anos, por isso nao é boa essa equação para os anos inicais
#' @param dap DAP da árvore [cm]
#' @param h Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa
#' @return Carbono acima do solo [kg]
#' @export
araucaria_carbon <- function(dap, h, porc_C){
  pvf = -929.564 + (-43.244 * dap) + (1.773 * dap^2) + (-0.013 * dap^2 * h) + (1220.484 * log(h))
  return(pvf * porc_C * 0.5) #multiplica-se por 0.5 devido a querermos a biomassa seca e aqui é peso verde do fuste! 50% é agua.
}

#' Cedro australiano (Toona ciliata M.Roem.) | Geral
#'
#' Estado: India | Compartimento: acima (tronco+galhos+folhas) | R2: 0,882 | Syx: 1,7% | Peso: Fresco
#' DBH range (cm): 11.9-53.03 | Autor: Polbina et al. (2024)
#' referência: Ng. Polbina Monsang, Keshav Kumar Upadhyay, Rajdeep Chanda, Rajiv Pandey, Shri Kant Tripathi, Volumetric tree growth models for aboveground biomass estimation of Pinus kesiya and Toona ciliata in Northeast India,
#' Ecological Frontiers, Volume 44, Issue 5, 2024, Pages 958-965, ISSN 2950-5097, https://doi.org/10.1016/j.ecofro.2024.04.010.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param densidade Densidade da madeira [g/cm³]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cedro_australiano_carbon <- function(dap, altura, densidade, porc_C = 0.47){
  return(porc_C * exp(-2.0311 + 1.4858 * log(dap * altura * densidade)))
}

#' Acacia mangium Willd. | Amazônia
#'
#' Estado: RR | Compartimento: Total (abaixo+acima) | R2: 0,97 | Syx: 1,7% | Peso: Fresco
#' DBH range (cm): 8,0 a 300 | Autor: Gomes (2017)
#' referência: GOMES, J. P. Equações de volume e biomassa para plantios de Acacia mangium Willd. em área de savana, em Roraima. Universidade Federal do Amazonas, 2017.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
acacia_mearnsii_de_wild_pampa <- function(dap, porc_C = 0.47) {
  return(porc_C * 10^(-1.2874+2.80262*log10(dap)))
}

#' Aniba rosiodora Ducke | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,81 | Syx: - | Peso: Fresco
#' DBH range (cm): 6,0 a 180 | Autor: Krainovic et al. (2017)
#' referência: KRAINOVIC, P. et al. New allometric equations to support sustainable plantation management of rosewood (Aniba rosaeodora Ducke) in the central Amazon. Forests, v. 8, n. 9, p. 327, 2017.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
aniba_rosiodora_ducke_amazonia <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.31046*(dap^1.54806)*(altura^0.78635))
}

#' Bellucia spp. | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 1,00 | Syx: - | Peso: Seco
#' DBH range (cm): 1,2 a 268 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
bellucia_spp_amazonia <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-2.4387+2.0751*log(dap)+0.5360*log(altura)))
}

#' Bertholletia excelsa Bonpl. | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: 13,8% | Peso: Seco
#' DBH range (cm): 6,0 a 180 | Autor: Lima (2011)
#' referência: LIMA, R. M. B. Estimativa da biomassa aérea de castanha-do-Brasil (Bertholletia excelsa Humb. e Bonpl.) em plantios homogêneos no estado do Amazonas. Embrapa Amazônia Ocidental, n. 1, p. 57–61, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
bertholletia_excelsa_bonpl_amazonia <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (11.247216 - 3.801515*dap + 0.301382*dap^2 + 0.020887*dap^2*altura))
}

#' Cecropia sciadophylla Mart. | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): 5,1 a 382 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cecropia_sciadophylla_mart_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.5118+2.4257*log(dap)))
}

#' Cedrela odorata L. | Amazônia
#'
#' Estado: MT | Compartimento: Total (abaixo+acima) | R2: 0,90 | Syx: - | Peso: Seco
#' DBH range (cm): 10,0 a 230 | Autor: Robortella (2010)
#' referência: ROBORTELLA, H. S. Equações de biomassa e estoques de carbono de seis espécies em plantios mistos no noroeste do Mato Grosso. Instituto Nacional de Pesquisas da Amazônia (INPA), 2010.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cedrela_odorata_l_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.075*(dap^2.475))
}

#' Ceiba speciosa (A.St.-Hil.) Ravenna | Amazônia
#'
#' Estado: MT | Compartimento: Total (abaixo+acima) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 10,0 a 420 | Autor: Robortella (2010)
#' referência: ROBORTELLA, H. S. Equações de biomassa e estoques de carbono de seis espécies em plantios mistos no noroeste do Mato Grosso. Instituto Nacional de Pesquisas da Amazônia (INPA), 2010.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
ceiba_speciosa_a_st_hil_ravenna_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-1.843+1.701*log(dap)))
}

#' Croton matourensis Aubl. | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 2,3 a 253 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
croton_matourensis_aubl_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.7009+2.5996*log(dap)))
}

#' Goupia glabra Aubl. | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 1,00 | Syx: - | Peso: Seco
#' DBH range (cm): 1,5 a 122 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
goupia_glabra_aubl_amazonia <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-2.4990+2.1283*log(dap)+0.5508*log(altura)))
}

#' Guadua weberbaueri Pilg. | Amazônia
#'
#' Estado: AC | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,81 | Syx: - | Peso: Seco
#' DBH range (cm): 3,5 a 62 | Autor: Torezan e Silveira (2000)
#' referência: TOREZAN, J. M. D.; SILVEIRA, M. The biomass of bamboo (Guadua weberbaueri Pilger) in open forest of the southwestern Amazon. Ecotropica, v. 6, p. 71–76, 2000.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
guadua_weberbaueri_pilg_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * (2.928*(dap^3)-37.554*(dap^2)+161.23*dap-226.54))
}

#' Handroanthus chrysotrichus (Mart. ex DC.) Mattos | Amazônia
#'
#' Estado: MT | Compartimento: Total (abaixo+acima) | R2: 0,96 | Syx: - | Peso: Seco
#' DBH range (cm): 5,0 a 12,0 | Autor: Robortella (2010)
#' referência: ROBORTELLA, H. S. Equações de biomassa e estoques de carbono de seis espécies em plantios mistos no noroeste do Mato Grosso. Instituto Nacional de Pesquisas da Amazônia (INPA), 2010.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
handroanthus_chrysotrichus_mart_ex_dc_mattos_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-1.442+2.058*log(dap)))
}

#' Laetia procera (Poepp.) Eichler | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 1,00 | Syx: - | Peso: Seco
#' DBH range (cm): 1,6 a 248 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
laetia_procera_poepp_eichler_amazonia <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-2.6385+2.1976*log(dap)+0.4565*log(altura)))
}

#' Schinus terebinthifolia Raddi | Amazônia
#'
#' Estado: MT | Compartimento: Total (abaixo+acima) | R2: 0,67 | Syx: - | Peso: Seco
#' DBH range (cm): 10,0 a 150 | Autor: Robortella (2010)
#' referência: ROBORTELLA, H. S. Equações de biomassa e estoques de carbono de seis espécies em plantios mistos no noroeste do Mato Grosso. Instituto Nacional de Pesquisas da Amazônia (INPA), 2010.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
schinus_terebinthifolia_raddi_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.253*(dap^2.324))
}

#' Syzygium cumini (L.) Skeels | Amazônia
#'
#' Estado: MT | Compartimento: Total (abaixo+acima) | R2: 0,92 | Syx: - | Peso: Seco
#' DBH range (cm): 10,0 a 230 | Autor: Robortella (2010)
#' referência: ROBORTELLA, H. S. Equações de biomassa e estoques de carbono de seis espécies em plantios mistos no noroeste do Mato Grosso. Instituto Nacional de Pesquisas da Amazônia (INPA), 2010.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
syzygium_cumini_l_skeels_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.450+2.607*log(dap)))
}

#' Tabebuia aurea (Silva Manso) Benth. & Hook.f. ex S.Moore | Amazônia
#'
#' Estado: MT | Compartimento: Total (abaixo+acima) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): 10,0 a 200 | Autor: Robortella (2010)
#' referência: ROBORTELLA, H. S. Equações de biomassa e estoques de carbono de seis espécies em plantios mistos no noroeste do Mato Grosso. Instituto Nacional de Pesquisas da Amazônia (INPA), 2010.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
tabebuia_aurea_silva_manso_benth_hook_f_ex_s_moore_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.089*(dap^2.538))
}

#' Várias | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,93 | Syx: 5,6% | Peso: Seco
#' DBH range (cm): 5,0 a 1380 | Autor: Lima et al. (2012)
#' referência: LIMA, A. J. N. et al. Allometric models for estimating above- e below-ground biomass in Amazonian forests at São Gabriel da Cachoeira in the upper Rio Negro, Brazil. Forest Ecology e Management, v. 277, p. 163–172, 2012.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
varias_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.488*(dap^2.083))
}

#' Vismia cayennensis (Jacq.) Pers. | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 1,6 a 218 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
vismia_cayennensis_jacq_pers_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.3706+2.5392*log(dap)))
}

#' Vismia japurensis Reichardt | Amazônia
#'
#' Estado: AM | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 1,5 a 286 | Autor: Nelson et al. (1999)
#' referência: NELSON, B. W. et al. Allometric regressions for improved estimate of secondary forest biomass in the central Amazon. Forest Ecology e Management, v. 117, p. 149–167, 1999.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
vismia_japurensis_reichardt_amazonia <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-1.7829+2.3651*log(dap)))
}

#' Anadenanthera colubrina (Vell.) Brenan | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 93,45 | Syx: 15,1% | Peso: Fresco
#' DBH range (cm): 3,0 a 260 | Autor: Abreu et al. (2016)
#' referência: ABREU, J. C. et al. Ajuste de modelos matemáticos lineares e não lineares para estimativa de biomassa e nutrientes de Anadenanthera colubrina var. cebil no semiárido pernambucano. Scientia Forestalis, v. 44, n. 111, p. 739–750, 2016.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
anadenanthera_colubrina_vell_brenan_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 51.63157/(1+16.05867*exp(-0.362138*dap)))
}

#' Anadenanthera colubrina var. cebil (Griseb.) Altschul | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,94 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
anadenanthera_colubrina_var_cebil_griseb_altschul_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.2482*(dap^2.1628))
}

#' Aspidosperma pyrifolium Mart. & Zucc. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,75 | Syx: 26,6% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
aspidosperma_pyrifolium_mart_zucc_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.7858*((dap^2)*altura)^0.4550)
}

#' Astronium urundeuva (M. Allemão) Engl. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
astronium_urundeuva_m_allemao_engl_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.1397*(dap^2.4659))
}

#' Bauhinia cheilantha (Bong.) Steud. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: 12,1% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
bauhinia_cheilantha_bong_steud_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.0699*(dap^2.2115)*(altura^0.8155))
}

#' Cenostigma bracteosum (Tul.) E. Gagnon & G.P. Lewis | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,85 | Syx: 23,4% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cenostigma_bracteosum_tul_e_gagnon_g_p_lewis_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (6.6205+0.0341*((dap^2)*altura)))
}

#' Cenostigma pyramidale (Tul.) E. Gagnon & G.P. Lewis | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,82 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cenostigma_pyramidale_tul_e_gagnon_g_p_lewis_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.2365*(dap^2.1928))
}

#' Cereus jamacaru DC. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,70 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cereus_jamacaru_dc_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.0010*(dap^3.2327))
}

#' Cnidoscolus quercifolius Pohl | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,72 | Syx: 17,5% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cnidoscolus_quercifolius_pohl_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-0.6664+0.5237*log((dap^2)*altura)))
}

#' Croton heliotropiifolius Kunth | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,76 | Syx: 19,0% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
croton_heliotropiifolius_kunth_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.1868*(dap^1.2764)*(altura^0.9401))
}

#' Croton jacobinensis Baill. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,84 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
croton_jacobinensis_baill_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.3569*(dap^1.8565))
}

#' Dalbergia cearensis Ducke | Caatinga
#'
#' Estado: CE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,67 | Syx: - | Peso: Seco
#' DBH range (cm): 5,0 a 201 | Autor: Nogueira et al. (2021)
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
dalbergia_cearensis_ducke_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-3.710+1.878*log(dap*altura)))
}

#' Jatropha mollissima (Pohl) Baill. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,83 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
jatropha_mollissima_pohl_baill_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.1970*(dap^1.8145))
}

#' Mimosa caesalpiniifolia Benth. | Caatinga
#'
#' Estado: RN | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,71 | Syx: 13,7% | Peso: Fresco
#' DBH range (cm): 5,2 a 82 | Autor: Lucena et al. (2020)
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mimosa_caesalpiniifolia_benth_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-0.119429+log(dap)*1.527954))
}

#' Mimosa hostilis (Mart.) Benth. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,96 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mimosa_hostilis_mart_benth_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.3127*(dap^2.1183))
}

#' Mimosa ophthalmocentra Mart. ex Benth. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,88 | Syx: 9,0% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mimosa_ophthalmocentra_mart_ex_benth_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(1.1118+1.7371*log(dap)-0.9536*log(altura)))
}

#' Mimosa tenuiflora (Willd.) Poir. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,92 | Syx: 10,6% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mimosa_tenuiflora_willd_poir_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-1.6100+0.7850*log((dap^2)*altura)))
}


#' Monteverdia rigida (Mart.) Biral | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,95 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
monteverdia_rigida_mart_biral_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.3460*(dap^2.0231))
}

#' Schinopsis brasiliensis Engl. | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 2,0 a 500 | Autor: Sampaio e Silva (2005)
#' referência: SAMPAIO, E. V. S. B.; SILVA, G. C. Biomass equations for Brazilian semiarid caatinga plants. Acta Botanica Brasilica, v. 19, n. 4, p. 935–943, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
schinopsis_brasiliensis_engl_caatinga <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.2274*(dap^2.2710))
}

#' Várias | Caatinga
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,85 | Syx: 23,5% | Peso: Seco
#' DBH range (cm): 1,9 a 95 | Autor: Dalla Lana et al. (2018)
#' referência: DALLA LANA, M. et al. Biomass equations for caatinga species. Nativa, v. 6, n. 5, p. 517, 2018.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
varias_caatinga <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-1.2884+1.6102*log(dap)+0.4343*log(altura)))
}

#' Anadenanthera colubrina (Vell.) Brenan | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 94,99 | Syx: 21,2% | Peso: Seco
#' DBH range (cm): 10,0 a 400 | Autor: Scolforo et al. (2008)¹
#' referência: SCOLFORO, J. R. et al. Inventário Florestal de Minas Gerais-Equações de Volume, Peso de Matéria Seca e Carbono para Diferentes Fisionomias da Flora Nativa. Editora UFLA, 2008.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
anadenanthera_colubrina_vell_brenan_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-9.995149073+2.4884117855*log(dap)+0.3203838261*log(altura))*1000)
}

#' Croton floribundus Spreng. | Cerrado
#'
#' Estado: SP | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: 20,0% | Peso: Seco
#' DBH range (cm): 5,0 a 279 | Autor: Nicodemo et al. (2016)
#' referência: NICODEMO, M. L. F. et al. Modelos alométricos para estimação de biomassa aérea e alocação de biomassa de capixingui (Croton floribundus Spreng.) em um sistema silviagrícola. Revista Árvore, v. 40, n. 2, p. 279–288, 2015.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
croton_floribundus_spreng_cerrado <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.8564+2.4771*log(dap)))
}

#' Eremanthus erythropappus (DC.) MacLeish | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 98,48 | Syx: 20,7% | Peso: Seco
#' DBH range (cm): 5,0 a 350 | Autor: Scolforo et al. (2008)¹
#' referência: SCOLFORO, J. R. et al. Inventário Florestal de Minas Gerais-Equações de Volume, Peso de Matéria Seca e Carbono para Diferentes Fisionomias da Flora Nativa. Editora UFLA, 2008.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
eremanthus_erythropappus_dc_macleish_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-3.6776993+1.0141433*log((dap^2)*altura)))
}

#' Eucalyptus camaldulensis Dehnh. | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: 11,5% | Peso: Seco
#' DBH range (cm): 5,0 a 200 | Autor: Franco (1996)
#' referência: FRANCO, E. J. Estudo dos métodos estimativos de volume, biomassa e níveis de produtividade para Eucalyptus camaldulensis. Universidade Federal de Lavras, 1996.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
eucalyptus_camaldulensisdehnh_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (0.002222-0.000062*(dap^2)+0.00002*(dap^2*altura)+0.000001405*(dap* altura^2)))
}

#' Eucalyptus grandis W.Hill | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: - | Syx: 6,7% | Peso: Seco
#' DBH range (cm): 10,0 a 187 | Autor: Ribeiro et al. (2015)
#' referência: RIBEIRO, S. C. et al. Biomassa acima e abaixo do solo e estimativas de carbono para um plantio clonal de eucalipto no Sudeste do Brasil. Revista Árvore, v. 39, n. 2, p. 353–363, 2015.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
eucalyptus_grandis_w_hill_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.0249*(((dap^2)*altura)^0.9679))
}

#' Kielmeyera oriácea Mart. & Zucc. | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 96,09 | Syx: 21,2% | Peso: Seco
#' DBH range (cm): 5,0 a 250 | Autor: Scolforo et al. (2008)¹
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
kielmeyera_10oriaceamart_zucc_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-11.2626907253+2.428844827*log(dap)+0.8160943744*log(altura))*1000)
}

#' Kielmeyera coriacea Mart. & Zucc. | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 97,64 | Syx: 12,7% | Peso: Seco
#' DBH range (cm): 5,0 a 250 | Autor: Scolforo et al. (2008)¹
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
kielmeyera_coriacea_mart_zucc_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-10.454935288+2.1243668209*log(dap)+0.4846364811*log(altura))*1000)
}

#' Stryphnodendron adstringens (Mart.) Coville | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 96,48 | Syx: 24,0% | Peso: Seco
#' DBH range (cm): 5,0 a 250 | Autor: Scolforo et al. (2008)¹
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
stryphnodendron_adstringens_mart_coville_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-11.2875746052+2.3822964052*log(dap)+0.9086217316*log(altura))*1000)
}

#' Stryphnodendron adstringens (Mart.) Coville | Cerrado (variant)
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 98,68 | Syx: 10,8% | Peso: Seco
#' DBH range (cm): 5,0 a 250 | Autor: Scolforo et al. (2008)¹
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
stryphnodendron_adstringens_mart_coville_cerrado_v2 <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-11.3841308978+2.9100586552*log(dap)+0.1989771767*log(altura))*1000)
}

#' Várias | Cerrado
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 98,48 | Syx: 12,3% | Peso: Seco
#' DBH range (cm): 5,0 a 400 | Autor: Scolforo et al. (2008)¹
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
varias_cerrado <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-10.1966777197+2.4240650757*log(dap)+0.5413156008*log(altura))*1000)
}


#' Anadenanthera colubrina (Vell.) Brenan | Mata Atlântica
#'
#' Estado: MG | Compartimento: Acima (tronco+galhos+folhas) | R2: 94,50 | Syx: 28,8% | Peso: Seco
#' DBH range (cm): 10,0 a 400 | Autor: Scolforo et al. (2008)¹
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
anadenanthera_colubrina_vell_brenan_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-9.341381587+2.27623091*log(dap)+0.3954337202*log(altura))*1000)
}

#' Araucaria angustifolia (Bertol.) Kuntze | Mata Atlântica
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 0,97 | Syx: 1,7% | Peso: Seco
#' DBH range (cm): 20,0 a 440 | Autor: Schumacher et al. (2011)
#' referência: SCHUMACHER, M. V. et al. Produção de biomassa no corte raso em plantio de Araucaria angustifolia (Bertol.) Kuntze de 27 anos de idade em Quedas do Iguaçu, PR. Ciência Florestal, v. 21, n. 1, p. 53–62, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
araucaria_angustifolia_bertol_kuntze_mata_atlantica <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.12394+2.46033*log(dap)))
}

#' Ateleia glazioveana Baill. | Mata Atlântica
#'
#' Estado: RS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,85 | Syx: 31,4% | Peso: Seco
#' DBH range (cm): 2,0 a 167 | Autor: Fontoura et al. (2017)
#' referência: FONTOURA, M. R. et al. Modelos alométricos para estimativa de biomassa em área de regeneração natural de Ateleia glazioviana Baill. Floresta, v. 47, n. 4, p. 469–478, 2017.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
ateleia_glazioveana_baill_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (-5.6260+1.2986*log(dap^2*altura)))
}

#' Avicennia schaueriana Stapf & Leechm. ex Moldenke | Mata Atlântica
#'
#' Estado: RJ | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: 17,4% | Peso: Seco
#' DBH range (cm): 0,7 a 373 | Autor: Estrada et al. (2014)
#' referência: ESTRADA, G. C. D. et al. Allometric models for aboveground biomass estimation of the mangrove Avicennia schaueriana. Hydrobiologia, v. 734, n. 1, p. 171–185, 2014.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
avicennia_schaueriana_stapf_leechm_ex_moldenke_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 68.8881*((dap^2)*altura)^0.9397/1000)
}

#' Bambusa oldhamii Munro | Mata Atlântica
#'
#' Estado: SP | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,78 | Syx: 14,6% | Peso: Seco
#' DBH range (cm): 5,6 a 103 | Autor: Sanquetta et al. (2015a)
#' referência: SANQUETTA, C. R. et al. Biomassa Individual De Bambusa oldhamii Munro E Bambusa vulgaris Schrad. Ex J.C. Wendl. Cerne, v. 21, n. 1, p. 151–159, 2015a.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
bambusa_oldhamii_munro_mata_atlantica <- function(dap, porc_C = 0.47) {
  return(porc_C * (-13.4200+3.9572*dap))
}

#' Bambusa vulgaris Schrad. ex J.C.Wendl. | Mata Atlântica
#'
#' Estado: SP | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,76 | Syx: 16,5% | Peso: Seco
#' DBH range (cm): 5,7 a 100 | Autor: Sanquetta et al. (2015a)
#' referência: SANQUETTA, C. R. et al. Biomassa Individual De Bambusa oldhamii Munro E Bambusa vulgaris Schrad. Ex J.C. Wendl. Cerne, v. 21, n. 1, p. 151–159, 2015a.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
bambusa_vulgaris_schrad_ex_j_c_wendl_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (4.9887+0.0144*((dap^2)*altura)))
}

#' Cecropia glaziovii Snethl. | Mata Atlântica
#'
#' Estado: SC | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: 7,7 kg | Peso: Seco
#' DBH range (cm): 7,7 a 339 | Autor: Uller et al. (2021)²
#' referência: ULLER, H. F. et al. Biomass models for three species with different growth forms e geographic distribution in the Brazilian Atlantic forest. Canadian Journal of Forest Research, v. 51, n. 10, p. 1419–1431, 2021.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cecropia_glaziovii_snethl_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 295.6/(1+exp(6.1366-0.1161*dap-0.1522*altura)))
}

#' Cryptomeria japonica (Thunb. Ex L.f.) D.Don | Mata Atlântica
#'
#' Estado: PR | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,96 | Syx: 11,1% | Peso: Seco
#' DBH range (cm): 14,7 a 354 | Autor: Coutinho et al. (2017)
#' referência: COUTINHO, V. M. et al. Equações tradicionais e simultâneas para biomassa de compartimentos aéreos de Cryptomeria japonica (L.F.) D. DON. Brazilian Journal of Biometrics, v. 35, n. 1, p. 58–75, 2017.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cryptomeria_japonica_thunb_ex_l_f_d_don_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (5.81707+0.01679*dap^2*altura))
}

#' Cyathea delgadii Sternb. | Mata Atlântica
#'
#' Estado: SC | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,92 | Syx: 3,6 kg | Peso: Seco
#' DBH range (cm): 6,3 a 195 | Autor: Uller et al. (2021)
#' referência: ULLER, H. F. et al. Biomass models for three species with different growth forms e geographic distribution in the Brazilian Atlantic forest. Canadian Journal of Forest Research, v. 51, n. 10, p. 1419–1431, 2021.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
cyathea_delgadii_sternb_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.1523*dap^1.1254*altura^1.0338)
}

#' Euterpe edulis Mart. | Mata Atlântica
#'
#' Estado: SC | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,84 | Syx: 7,1 kg | Peso: Seco
#' DBH range (cm): 3,9 a 158 | Autor: Uller et al. (2021)
#' referência: ULLER, H. F. et al. Biomass models for three species with different growth forms e geographic distribution in the Brazilian Atlantic forest. Canadian Journal of Forest Research, v. 51, n. 10, p. 1419–1431, 2021.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
euterpe_edulis_mart_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.0175*dap^1.5288*altura^1.66)
}

#' Guadua chacoensis (Rojas) Londoño | Mata Atlântica
#'
#' Estado: PR | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,86 | Syx: 20,5% | Peso: Seco
#' DBH range (cm): 5,6 a 140 | Autor: Mognon et al. (2014)
#' referência: MOGNON, F. et al. Estimativas de biomassa para plantas de bambu do gênero Guadua. Revista Ceres, v. 61, n. 6, p. 900–906, 2014.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
guadua_chacoensis_rojas_londo_o_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(0.62186+0.35049*log(altura^2)))
}

#' Guadua chacoensis (Rojas) Londoño | Mata Atlântica (variant)
#'
#' Estado: PR | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,93 | Syx: 15,0% | Peso: Seco
#' DBH range (cm): 5,6 a 140 | Autor: Mognon et al. (2014)
#' referência: MOGNON, F. et al. Estimativas de biomassa para plantas de bambu do gênero Guadua. Revista Ceres, v. 61, n. 6, p. 900–906, 2014.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
guadua_chacoensis_rojas_londo_o_mata_atlantica_v2 <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (-27.53382+2.80989*dap+1.91081*altura))
}

#' Laguncularia racemosa (L.) C.F.Gaertn. | Mata Atlântica
#'
#' Estado: PE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 2,1 a 178 | Autor: Medeiros e Sampaio (2008)
#' referência: MEDEIROS, T. C. C.; SAMPAIO, E. V. S. B. Allometry of aboveground biomasses in mangrove species in Itamaracá, Pernambuco, Brazil. Wetlands Ecology e Management, v. 16, n. 4, p. 323–330, 2008.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
laguncularia_racemosa_l_c_f_gaertn_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * 0.1214*((dap^2)*altura)^0.8615)
}

  #' Leucaena leucocephala (Lam.) de Wit | Mata Atlântica
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 0,94 | Syx: - | Peso: Seco
#' DBH range (cm): 1,3 a 150 | Autor: Aleixo et al. (2008)²
#' referência: ALEIXO, V. et al. Relações Alométricas para Leucaena leucocephala (Lam.) De Wit. Ciência Florestal, v. 18, n. 3, p. 329–338, 2008.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param hf Altura do fuste [m]
#' @param cap Capacidade de carga [kg]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
leucaena_leucocephala_lam_de_wit_mata_atlantica <- function(dap, altura, hf, cap, porc_C = 0.47) {
  return(porc_C * exp(3.4756+0.22*altura-0.028*hf+1.4425*log(cap))/1000)
}

#' Mimosa scabrella Benth. | Mata Atlântica
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 0,99 | Syx: 0,2% | Peso: Seco
#' DBH range (cm): 4,3 a 230 | Autor: Mello et al. (2012)
#' referência: MELLO, A. A. et al. Individual Biomass e Carbon Equations for Mimosa scabrella Benth. (Bracatinga) in Southern Brazil. Silva Fennica, v. 46, n. 3, p. 333–343, 2012.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mimosa_scabrella_benth_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (-0.49361+0.034865*(dap^2)*altura))
}

#' Nectandra grandiflora Nees | Mata Atlântica
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 98,44 | Syx: 13,7% | Peso: Seco
#' DBH range (cm): 9,0 a 350 | Autor: Barbeiro et al. (2009)
#' referência: BARBEIRO, L. C. et al. Modelos alométricos para estimativa de biomassa em área de regeneração natural de Nectandra grandiflora Nees. Floresta, v. 39, n. 3, p. 505–514, 2009.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
nectandra_grandiflora_nees_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-2.08721+0.0364642*dap+0.71874*log(dap^2*altura)))
}

#' Phyllostachys aurea Rivière & C. Rivière. | Mata Atlântica
#'
#' Estado: PR | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,65 | Syx: 30,2% | Peso: Seco
#' DBH range (cm): 1,4 a 46 | Autor: Monastier et al. (2015)
#' referência: MONASTIER, P. et al. Estimativas de biomassa para Phyllostachys aurea Rivière & C. Rivière. Revista Brasileira de Biometria, v. 33, n. 1, p. 1–10, 2015.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
phyllostachys_aurea_riviere_c_riviere_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (572.612+0.155*((dap*10)^2)*altura)/1000)
}

#' Pimenta pseudocaryophyllus (Gomes) Landrum | Mata Atlântica
#'
#' Estado: PR | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: 5,7% | Peso: Seco
#' DBH range (cm): 6,0 a 120 | Autor: Girard (2005)
#' referência: GIRARD, M. A. Estimativas de biomassa para Pimenta pseudocaryophyllus (Gomes) Landrum. Revista Brasileira de Biometria, v. 23, n. 1, p. 1–8, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
pimenta_pseudocaryophyllus_gomes_landrum_mata_atlantica <- function(dap, hf, porc_C = 0.47) {
  return(porc_C * (0.08562+5.147161*hf+0.364603*(dap^2)-0.08531*((dap^2)*hf)))
}

#' Pinus caribaea var. hondurensis (Sénécl.) W. H. Barrett & Golfari | Mata Atlântica
#'
#' Estado: BA | Compartimento: Acima (tronco+galhos+folhas) | R2: 84,42 | Syx: 25,6% | Peso: Seco
#' DBH range (cm): 5,8 a 238 | Autor: Lima et al. (2016)
#' referência: LIMA, E. M. et al. Estimativas de biomassa para Pinus caribaea var. hondurensis (Sénécl.) W. H. Barrett & Golfari. Revista Brasileira de Biometria, v. 34, n. 1, p. 1–10, 2016.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
pinus_caribaea_var_hondurensis_senecl_w_h_barrett_golfari_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (5.19+0.03*((dap^2)*altura)))
}

#' Pinus spp. | Mata Atlântica
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 0,97 | Syx: 15,4% | Peso: Seco
#' DBH range (cm): 3,6 a 359 | Autor: Schikowski et al. (2013)
#' referência: SCHIKOWSKI, P. et al. Estimativas de biomassa para Pinus spp. em áreas de florestas tropicais. Revista Brasileira de Biometria, v. 31, n. 1, p. 1–10, 2013.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
pinus_spp_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * (-12.9265+1.4294*dap+0.0185*(dap^2)*altura))
}

#' Pinus taeda L. | Mata Atlântica
#'
#' Estado: RS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: 1,5% | Peso: Seco
#' DBH range (cm): 18,1 a 508 | Autor: Witschoreck (2008)
#' referência: WITSCHORECK, P. Estimativas de biomassa para Pinus taeda L. em áreas de florestas tropicais. Revista Brasileira de Biometria, v. 26, n. 1, p. 1–10, 2008.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
pinus_taeda_l_mata_atlantica <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(7.854652-63.900403*(dap^-1)))
}

#' Rhizophora mangle L. | Mata Atlântica
#'
#' Estado: SE | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: 27,4% | Peso: Seco
#' DBH range (cm): 1,0 a 392 | Autor: Santos et al. (2017)
#' referência: SANTOS, E. et al. Estimativas de biomassa para Rhizophora mangle L. em áreas de florestas tropicais. Revista Brasileira de Biometria, v. 35, n. 1, p. 1–10, 2017.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
rhizophora_mangle_l_mata_atlantica <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(5.360943+2.380682*log(dap))/1000)
}


#' Tabebuia cassinoides (Lam.) DC. | Mata Atlântica
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 0,96 | Syx: 7,9% | Peso: Seco
#' DBH range (cm): 8,0 a 159 | Autor: Melo et al. (2014)
#' referência: MELO, A. et al. Estimativas de biomassa para Tabebuia cassinoides (Lam.) DC. em áreas de florestas tropicais. Revista Brasileira de Biometria, v. 32, n. 1, p. 1–10, 2014.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
tabebuia_cassinoides_lam_dc_mata_atlantica <- function(dap, porc_C = 0.47) {
  return(porc_C * (-25.095+4.858*dap))
}

#' Tabebuia cassinoides (Lam.) DC. | Mata Atlântica (variant)
#'
#' Estado: PR | Compartimento: Total (abaixo+acima) | R2: 0,90 | Syx: 12,0% | Peso: Seco
#' DBH range (cm): 8,0 a 159 | Autor: Melo et al. (2014)
#' referência: MELO, A. et al. Estimativas de biomassa para Tabebuia cassinoides (Lam.) DC. em áreas de florestas tropicais. Revista Brasileira de Biometria, v. 32, n. 1, p. 1–10, 2014.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
tabebuia_cassinoides_lam_dc_mata_atlantica_v2 <- function(dap, porc_C = 0.47) {
  return(porc_C * (11.399+0.011*(dap^3)))
}

#' Várias | Mata Atlântica
#'
#' Estado: RS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: 8,0% | Peso: Seco
#' DBH range (cm): 3,2 a 550 | Autor: Vogel et al. (2006)
#' referência: VOGEL, S. et al. Estimativas de biomassa para Várias em áreas de florestas tropicais. Revista Brasileira de Biometria, v. 30, n. 1, p. 1–10, 2006.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
varias_mata_atlantica <- function(dap, porc_C = 0.47) {
  return(porc_C * 10^(-0.882390231+2.409594057*log10(dap)))
}

#' Attalea phalerata Mart. ex Spreng. | Outro
#'
#' Estado: Outro | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,86 | Syx: - | Peso: Seco
#' DBH range (cm): 17,0 a 500 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
attalea_phalerata_mart_ex_spreng_outro <- function(hf, porc_C = 0.47) {
  return(porc_C * exp(3.2579+1.1249*log(hf+1)))
}

#' Euterpe precatoria Mart. | Outro
#'
#' Estado: Outro | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 12,0 a 190 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
euterpe_precatoria_mart_outro <- function(hf, porc_C = 0.47) {
  return(porc_C * (-108.81+13.589*hf))
}

#' Iriartea deltoidea Ruiz & Pav. | Outro
#'
#' Estado: Outro | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 6,0 a 330 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param dap DAP da árvore [cm]
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
iriartea_deltoidea_ruiz_pav_outro <- function(dap, hf, porc_C = 0.47) {
  return(porc_C * exp(-3.483+0.94371*log((dap^2)*hf)))
}

#' Mauritia flexuosa L.f. | Outro
#'
#' Estado: Outro | Compartimento: Abaixo (raízes) | R2: 0,93 | Syx: - | Peso: Seco
#' DBH range (cm): 19,0 a 360 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mauritia_flexuosa_l_f_outro <- function(hf, porc_C = 0.47) {
  return(porc_C * exp(-0.3688+2.0106*log(hf)))
}

#' Mauritiella aculeata (Kunth) Burret | Outro
#'
#' Estado: Outro | Compartimento: Abaixo (raízes) | R2: 0,95 | Syx: - | Peso: Seco
#' DBH range (cm): 8,0 a 150 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
mauritiella_aculeata_kunth_burret_outro <- function(hf, porc_C = 0.47) {
  return(porc_C * exp(1.0945+0.11086*hf))
}

#' Oenocarpus bataua Mart. | Outro
#'
#' Estado: Outro | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,78 | Syx: - | Peso: Seco
#' DBH range (cm): 21,0 a 410 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param hf Altura do fuste [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
oenocarpus_bataua_mart_outro <- function(hf, porc_C = 0.47) {
  return(porc_C * exp(4.5496+0.1387*hf))
}

#' Socratea exorrhiza (Mart.) H.Wendl. | Outro
#'
#' Estado: Outro | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): 4,0 a 240 | Autor: Goodman et al. (2013)
#' referência: GOODMAN, R. C. et al. Amazon palm biomass e allometry. Forest Ecology e Management, v. 310, p. 994–1004, 2013.
#'
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
socratea_exorrhiza_mart_h_wendl_outro <- function(dap, hf, porc_C = 0.47) {
  return(porc_C * exp(-3.7965+1.0029*log((dap^2)*hf)))
}

#' Várias tropical forest in Costa Rica | Outro
#'
#' Estado: Outro | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,87 | Syx: 14,0% | Peso: Seco
#' DBH range (cm): 60,0 a 1050 | Autor: Segura e Kanninen (2005)
#' referência: SEGURA, M.; KANNINEN, M. Allometric models for tree volume e total aboveground biomass in a tropical humid forest in Costa Rica. Biotropica, v. 37, n. 1, p. 2–8, 2005.
#'
#' @param dap DAP da árvore [cm]
#' @param altura Altura da árvore [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
varias_tropical_foresta_costa_rica_outro <- function(dap, altura, porc_C = 0.47) {
  return(porc_C * exp(-6.93+1.86*log(dap)+0.0045*log(dap)*altura)*1000)
}

#' ============ PANTANAL ============


#' Anadenanthera colubrina (Vell.) Brenan | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 6,0 a 270 | Autor: Padilha (2011)
#' referência: PADILHA, D. R. C. Fitossociologia e estimativas da biomassa aérea e de carbono em chaco florestado no Brasil. Universidade Federal de Mato Grosso do Sul, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
anadenanthera_colubrina_vell_brenan_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * (-76.809+14.899*dap))
}

#' Coccoloba guaranitica Hassler | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 5,0 a 240 | Autor: Padilha (2011)
#' referência: PADILHA, D. R. C. Fitossociologia e estimativas da biomassa aérea e de carbono em chaco florestado no Brasil. Universidade Federal de Mato Grosso do Sul, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coccoloba_guaranitica_hassler_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * 6.717*exp(dap*0.139))
}

#' Diplokeleba floribunda N.E.Br. | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): 7,0 a 270 | Autor: Padilha (2011)
#' referência: PADILHA, D. R. C. Fitossociologia e estimativas da biomassa aérea e de carbono em chaco florestado no Brasil. Universidade Federal de Mato Grosso do Sul, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
diplokeleba_floribunda_n_e_br_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.306*(dap^2.145))
}

#' Diptychandra aurantiaca Tul. | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 5,0 a 350 | Autor: Salis et al. (2006)
#' referência: SALIS, R. et al. Biomassa e carbono em fragmentos florestais do Pantanal Mato-Grossense. Revista Árvore, v. 30, n. 2, p. 315-324, 2006.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
diptychandra_aurantiaca_tul_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.119+2.38*log(dap)))
}

#' Licania minutiflora (Sagot) Fritsch | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,91 | Syx: - | Peso: Seco
#' DBH range (cm): 10,0 a 360 | Autor: Salis et al. (2006)
#' referência: SALIS, S. M. et al. Estimating the aboveground biomass e wood volume of savanna woodlands in Brazil's Pantanal wetlands based on allometric correlations. Forest Ecology e Management, v. 228, n. 1–3, p. 61–68, 2006.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
licania_minutiflora_sagot_fritsch_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.265+2.386*log(dap)))
}

#' Magonia pubescens A.St.-Hil. | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 7,0 a 350 | Autor: Salis et al. (2006)
#' referência: SALIS, S. M. et al. Estimating the aboveground biomass e wood volume of savanna woodlands in Brazil's Pantanal wetlands based on allometric correlations. Forest Ecology e Management, v. 228, n. 1–3, p. 61–68, 2006.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
magonia_pubescens_a_st_hil_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.888+2.795*log(dap)))
}

#' Phyllostylon rhamnoides (Poiss.) Taub. | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 1,00 | Syx: - | Peso: Seco
#' DBH range (cm): 6,0 a 280 | Autor: Padilha (2011)
#' referência: PADILHA, D. R. C. Fitossociologia e estimativas da biomassa aérea e de carbono em chaco florestado no Brasil. Universidade Federal de Mato Grosso do Sul, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
phyllostylon_rhamnoides_poiss_taub_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * 5.886*exp(dap*0.127))
}

#' Protium heptaphyllum (Aubl.) Marchand | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,97 | Syx: - | Peso: Seco
#' DBH range (cm): 8,0 a 360 | Autor: Salis et al. (2006)
#' referência: SALIS, S. M. et al. Estimating the aboveground biomass e wood volume of savanna woodlands in Brazil's Pantanal wetlands based on allometric correlations. Forest Ecology e Management, v. 228, n. 1–3, p. 61–68, 2006.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
protium_heptaphyllum_aubl_marchand_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-2.083+2.536*log(dap)))
}

#' Terminalia argentea Mart. & Zucc. | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,99 | Syx: - | Peso: Seco
#' DBH range (cm): 6,0 a 310 | Autor: Salis et al. (2006)
#' referência: SALIS, S. M. et al. Estimating the aboveground biomass e wood volume of savanna woodlands in Brazil's Pantanal wetlands based on allometric correlations. Forest Ecology e Management, v. 228, n. 1–3, p. 61–68, 2006.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
terminalia_argentea_mart_zucc_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * exp(-1.915+2.409*log(dap)))
}

#' Várias | Pantanal
#'
#' Estado: MS | Compartimento: Acima (tronco+galhos+folhas) | R2: 0,98 | Syx: - | Peso: Seco
#' DBH range (cm): 6,0 a 250 | Autor: Padilha (2011)²
#' referência: PADILHA, D. R. C. Fitossociologia e estimativas da biomassa aérea e de carbono em chaco florestado no Brasil. Universidade Federal de Mato Grosso do Sul, 2011.
#'
#' @param dap DAP da árvore [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
varias_pantanal <- function(dap, porc_C = 0.47) {
  return(porc_C * 0.188*(dap^2.266))
}

# =============================================================================
# Equações alométricas de biomassa/carbono para café (Coffea arabica e
# Coffea canephora)
#
# Convenções
#   - Todas as funções retornam carbono acima do solo [kg C por planta],
#     exceto quando indicado em @return.
#   - porc_C: fração de carbono na biomassa seca (padrão 0.47, IPCC 2006).
#   - Diâmetros em cm. A altura de medição do diâmetro muda entre os
#     estudos (base, 15 cm, 40 cm, 1,3 m); use o argumento correspondente.
#   - "[CONFERIR]" marca pontos em que o texto original é ambíguo ou
#     ilegível. Confira na fonte antes de usar em inventário oficial.
# =============================================================================


# -----------------------------------------------------------------------------
# COFFEA ARABICA
# -----------------------------------------------------------------------------

#' Café arábica (Coffea arabica) | Bahia
#'
#' Estado: BA | Compartimento: Total () | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Meireles (2018)
#' referência: Meireles, 2018: CARACTERIZAÇÃO DO ESTOQUE DE CARBONO E EQUAÇÕES ALOMÉTRICAS PARA ESTIMATIVA DE BIOMASSA DE CAFEEIROS ASSOCIADOS À GREVÍLEAS. 0-155.
#'
#' @param diam_base Diâmetro da base do café [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_meireles2018 <- function(diam_base,
                                       porc_C = 0.47) {
  return(porc_C * (-1.6877 + 1.3923 * diam_base))
}


#' Café arábica (Coffea arabica) | Matagalpa, Nicarágua
#'
#' Estado: Matagalpa (Nicarágua) | Compartimento: Total (aéreo: folhas + ramos + caule) | R2: 0.95 (aj.) | Syx: - | Peso: Seco
#' D15 range (cm): - (biomassa amostrada: 0.005-2.8 kg/planta; n = 96) | Autor: Segura, Kanninen & Suárez (2006)
#' referência: Segura, M.; Kanninen, M.; Suárez, D., 2006: Allometric models for estimating aboveground biomass of shade trees and coffee bushes grown together. Agroforestry Systems 68: 143-150.
#' Modelo: log10(B) = -1.15 + 1.66*log10(d15) + 0.54*log10(h). Sem fator de correção de viés logarítmico.
#'
#' @param diam_15 Diâmetro do caule a 15 cm do solo [cm]
#' @param altura Altura total da planta [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_segura2006 <- function(diam_15,
                                     altura,
                                     porc_C = 0.47) {
  return(porc_C * 10^(-1.15 + 1.66 * log10(diam_15) + 0.54 * log10(altura)))
}


#' Café arábica (Coffea arabica) | Rift Valley, Etiópia
#'
#' Estado: Sidama/Gedeo (Etiópia) | Compartimento: Total (aéreo) | R2: ~0.80 | Syx: - | Peso: Seco
#' D40 range (cm): - | Autor: Negash, Starr, Kanninen & Berhe (2013)
#' referência: Negash, M.; Starr, M.; Kanninen, M.; Berhe, L., 2013: Allometric equations for estimating aboveground biomass of Coffea arabica L. grown in the Rift Valley escarpment of Ethiopia. Agroforestry Systems 87(4): 953-966. Errata: 87(6): 1451.
#' Modelo: B = 0.147 * d40^2 (equação "square power", a mais bem ranqueada). [CONFERIR] coeficiente na errata.
#'
#' @param diam_40 Diâmetro do caule a 40 cm do solo [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_negash2013_d40 <- function(diam_40,
                                         porc_C = 0.47) {
  return(porc_C * (0.147 * diam_40^2))
}


#' Café arábica (Coffea arabica) | Rift Valley, Etiópia (modelo com altura)
#'
#' Estado: Sidama/Gedeo (Etiópia) | Compartimento: Total (aéreo) | R2: - | Syx: - | Peso: Seco
#' DBH range (cm): - | Autor: Negash, Starr, Kanninen & Berhe (2013)
#' referência: Negash et al., 2013 (ver acima), conforme reproduzida em Joncas et al., 2024 (Agroforestry Systems 98(7): 2533-2545).
#' Modelo: B = 0.117 * D^1.732 * H^0.760. [CONFERIR] Joncas et al. informam D a 1,3 m;
#' confira no original se o diâmetro é d40 ou d1.3.
#'
#' @param diam Diâmetro do caule [cm] (ver nota sobre altura de medição)
#' @param altura Altura total da planta [m]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_negash2013_dh <- function(diam,
                                        altura,
                                        porc_C = 0.47) {
  return(porc_C * (0.117 * diam^1.732 * altura^0.760))
}


#' Café arábica (Coffea arabica) | Líbano, Tolima, Colômbia
#'
#' Estado: Tolima (Colômbia) | Compartimento: Total (aéreo) | R2: 0.82 | Syx: - | Peso: Seco
#' D15 range (cm): - (n = 40; cv. Caturra e Castillo) | Autor: Andrade et al. (2018)
#' referência: Andrade, H.J.; Segura, M.A.; Feria, M. et al., 2018: Above-ground biomass models for coffee bushes (Coffea arabica L.) in Líbano, Tolima, Colombia. Agroforestry Systems 92: 775-784. DOI 10.1007/s10457-016-0047-4.
#' Modelo: B = 0.36 - 0.18*D15 + 0.08*D15^2 (modelo "prático", só com D15).
#'
#' @param diam_15 Diâmetro do caule a 15 cm do solo [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_andrade2018 <- function(diam_15,
                                      porc_C = 0.47) {
  return(porc_C * (0.36 - 0.18 * diam_15 + 0.08 * diam_15^2))
}


#' Café arábica (Coffea arabica) | Sierra Norte de Oaxaca, México
#'
#' Estado: Oaxaca (México) | Compartimento: Total (aéreo) | R2: 0.88 | Syx: - (CME = 1.419) | Peso: Seco
#' Db range (cm): - (n = 30) | Autor: Terán-Ramírez et al. (2018)
#' referência: Terán-Ramírez, M.A.; Rodríguez-Ortiz, G.; Enríquez-del Valle, J.R.; Velasco-Velasco, V.A., 2018: Biomasa aérea y ecuaciones alométricas en un cafetal en la Sierra Norte de Oaxaca. Ecosistemas y Recursos Agropecuarios 5(14): 217-226.
#' Modelo: B = 0.0774 * Db^2 * At^0.0880. [CONFERIR] A fórmula impressa é ambígua
#' ("b0·Db² × b1·At"); a forma potência foi adotada por gerar valores plausíveis.
#' O artigo define At em cm na tabela e em m nos métodos; aqui usa-se cm.
#' A unidade de B não é explícita; foi assumido kg.
#'
#' @param diam_base Diâmetro basal (ao nível do solo) [cm]
#' @param altura Altura total da planta [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_teran2018_total <- function(diam_base,
                                          altura,
                                          porc_C = 0.47) {
  return(porc_C * (0.0774 * diam_base^2 * altura^0.0880))
}


#' Café arábica (Coffea arabica) | Sierra Norte de Oaxaca, México (caule)
#'
#' Estado: Oaxaca (México) | Compartimento: Caule | R2: 0.89 | Syx: - (CME = 0.748) | Peso: Seco
#' Db range (cm): - (n = 30) | Autor: Terán-Ramírez et al. (2018)
#' referência: Terán-Ramírez et al., 2018 (ver acima).
#' Modelo: B = 0.0581 * Db^2 * At^0.1003. [CONFERIR] mesmas ressalvas da equação total.
#'
#' @param diam_base Diâmetro basal (ao nível do solo) [cm]
#' @param altura Altura total da planta [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono no caule [kg]
#' @export
coffee_carbon_teran2018_caule <- function(diam_base,
                                          altura,
                                          porc_C = 0.47) {
  return(porc_C * (0.0581 * diam_base^2 * altura^0.1003))
}


#' Café arábica (Coffea arabica) | Sierra Norte de Oaxaca, México (ramos)
#'
#' Estado: Oaxaca (México) | Compartimento: Ramos | R2: 0.71 | Syx: - (CME = 0.157) | Peso: Seco
#' Db range (cm): - (n = 30) | Autor: Terán-Ramírez et al. (2018)
#' referência: Terán-Ramírez et al., 2018 (ver acima).
#' Modelo: B = 0.0043 * Db^2.3367 * At^0.4521 (não linear). Altura em cm [CONFERIR].
#'
#' @param diam_base Diâmetro basal (ao nível do solo) [cm]
#' @param altura Altura total da planta [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono nos ramos [kg]
#' @export
coffee_carbon_teran2018_ramos <- function(diam_base,
                                          altura,
                                          porc_C = 0.47) {
  return(porc_C * (0.0043 * diam_base^2.3367 * altura^0.4521))
}


#' Café arábica (Coffea arabica) | Comasagua, El Salvador
#'
#' Estado: La Libertad (El Salvador) | Compartimento: Total (aéreo: toco + rebrotes c/ ramos e folhas) | R2: 0.692 (toco); 0.914 (rebrotes) | Syx: - | Peso: Seco
#' Diâm. range (cm): médias por fazenda: toco 4.9-6.6; rebrotes 1.89-2.87 (n = 72 plantas) | Autor: Marroquín, Sánchez & Urías (2020)
#' referência: Marroquín Castro, R.A.; Sánchez Hernández, J.A.; Urías Fernández, R.A., 2020: Desarrollo de ecuación alométrica para estimar carbono en café (Coffea arabica L.) de media altura en el Municipio de Comasagua, Cordillera del Bálsamo, El Salvador. Agrociencia (UES).
#' Modelo: B = 0.071*(DAB15^2 * h_toco)^0.794 + soma(0.029 * DAB_rebrote^2.758).
#' Para cafeeiros recepados (toco com brotações), como em El Salvador.
#'
#' @param diam_toco Diâmetro do toco a 15 cm do solo [cm]
#' @param alt_toco Altura do toco [m]
#' @param diam_rebrotes Vetor com o diâmetro basal de cada rebrote da planta [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo de uma planta [kg]
#' @export
coffee_carbon_marroquin2020 <- function(diam_toco,
                                        alt_toco,
                                        diam_rebrotes,
                                        porc_C = 0.47) {
  b_toco <- 0.071 * (diam_toco^2 * alt_toco)^0.794
  b_rebrotes <- sum(0.029 * diam_rebrotes^2.758)
  return(porc_C * (b_toco + b_rebrotes))
}


#' Café arábica (Coffea arabica) | Três Pontas, Minas Gerais (Meyer, geral)
#'
#' Estado: MG | Compartimento: Total (aéreo + raízes) | R2: 0.7131 (aj.) | Syx: 28.14% | Peso: Seco (C por CHNS)
#' DAS range (cm): médias de parcela 6.16-9.16; HT 212-366 cm (cv. Catuaí, 7 e 16 anos) | Autor: Albuquerque (2023)
#' referência: Albuquerque, T.P., 2023: Estoque e incremento de carbono em lavouras de café com idade de 7 e 16 anos em Minas Gerais. Dissertação (Mestrado), Universidade Federal de Viçosa. DOI 10.47328/ufvbbt.2024.077.
#' Modelo (Meyer): C = b0 + b1*DAS + b2*DAS^2 + b3*DAS*HT + b4*DAS^2*HT + b5*HT.
#' Ajuste "geral" (as duas idades juntas), combinação B (parte aérea + raízes).
#' [CONFERIR] A equação já estima carbono, então não leva porc_C. A unidade da
#' variável dependente (kg C ou kg CO2) não é explícita no texto, e a forma
#' do modelo foi reconstruída de tabela ilegível.
#' Polinômio: não extrapolar fora da faixa amostrada.
#'
#' @param diam_solo Diâmetro à altura do solo (DAS) [cm]
#' @param altura Altura total (HT) [cm]
#' @return Carbono total da planta (aéreo + raízes) [kg] (ver nota)
#' @export
coffee_carbon_albuquerque2023_meyer <- function(diam_solo,
                                                altura) {
  return(73.43588224 -
           16.46810016 * diam_solo +
           0.88309797 * diam_solo^2 +
           0.08317327 * diam_solo * altura -
           0.00434790 * diam_solo^2 * altura -
           0.35838152 * altura)
}


#' Café arábica (Coffea arabica) | Três Pontas, Minas Gerais (Schumacher, geral)
#'
#' Estado: MG | Compartimento: Total (aéreo + raízes) | R2: 0.7029 (aj.) | Syx: 30.93% | Peso: Seco (C por CHNS)
#' DAS range (cm): médias de parcela 6.16-9.16; HT 212-366 cm (cv. Catuaí, 7 e 16 anos) | Autor: Albuquerque (2023)
#' referência: Albuquerque, 2023 (ver acima).
#' Modelo (Schumacher-Hall): C = 0.00026131650 * DAS^1.39059314 * HT^1.26105717.
#' Precisão quase igual à de Meyer e comportamento mais estável fora da faixa
#' amostrada. [CONFERIR] mesmas ressalvas de unidade.
#'
#' @param diam_solo Diâmetro à altura do solo (DAS) [cm]
#' @param altura Altura total (HT) [cm]
#' @return Carbono total da planta (aéreo + raízes) [kg] (ver nota)
#' @export
coffee_carbon_albuquerque2023_schumacher <- function(diam_solo,
                                                     altura) {
  return(0.00026131650 * diam_solo^1.39059314 * altura^1.26105717)
}


# -----------------------------------------------------------------------------
# COFFEA CANEPHORA (robusta / conilon)
# -----------------------------------------------------------------------------

#' Café robusta (Coffea canephora) | Java Oriental / Lampung, Indonésia
#'
#' Estado: Java Oriental / Lampung (Indonésia) | Compartimento: Total (aéreo, café podado) | R2: - | Syx: - | Peso: Seco
#' D range (cm): - | Autor: Arifin (2001), em van Noordwijk et al. (2002)
#' referência: van Noordwijk, M.; Rahayu, S.; Hairiah, K.; Wulan, Y.C.; Farida, A.; Verbist, B., 2002: Carbon stock assessment for a forest-to-coffee conversion landscape in Sumber-Jaya (Lampung, Indonesia): from allometric equations to land use change analysis. Science in China (Series C) 45 (supl.): 75-86.
#' Modelo: B = 0.281 * D^2.06. Também usada por Andreansyah et al. (2023) e
#' Joncas et al. (2024) para C. canephora. [CONFERIR] O artigo não diz a
#' espécie (região de robusta) nem a altura de medição do diâmetro.
#'
#' @param diam Diâmetro do caule [cm] (altura de medição não especificada na fonte)
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono acima do solo [kg]
#' @export
coffee_carbon_arifin2001 <- function(diam,
                                     porc_C = 0.47) {
  return(porc_C * (0.281 * diam^2.06))
}


#' Café robusta (Coffea canephora) | Raízes, Lampung, Indonésia
#'
#' Estado: Lampung (Indonésia) | Compartimento: Raízes | R2: - | Syx: - | Peso: Seco
#' Dprox range (cm): - (6 plantas de 1 a 10 anos; análise funcional de ramificação) | Autor: van Noordwijk et al. (2002)
#' referência: van Noordwijk et al., 2002 (ver acima).
#' Modelo: B = 0.0074 * Dprox^3.14, com Dprox = diâmetro da raiz proximal.
#'
#' @param diam_raiz_prox Diâmetro da raiz proximal [cm]
#' @param porc_C Proporção de carbono na biomassa (padrão: 0.47)
#' @return Carbono abaixo do solo [kg]
#' @export
coffee_carbon_vannoordwijk2002_raiz <- function(diam_raiz_prox,
                                                porc_C = 0.47) {
  return(porc_C * (0.0074 * diam_raiz_prox^3.14))
}


