SELECT
  SQLDATE AS Date,

  -- ==========================================
  -- 1. LOGISTIC INTERACTIONS (Codes 06, 07)
  -- ==========================================

  -- China -> Russia
  COUNTIF(Actor1Code = 'CHN' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07')) AS com_logistic_china_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'CHN' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_logistic_china_rus,

  -- DPRK -> Russia
  COUNTIF(Actor1Code = 'PRK' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07')) AS com_logistic_dprk_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'PRK' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_logistic_dprk_rus,

  -- Belarus -> Russia
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07')) AS com_logistic_belarus_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_logistic_belarus_rus,

  -- Iran -> Russia
  COUNTIF(Actor1Code = 'IRN' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07')) AS com_logistic_iran_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'IRN' AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_logistic_iran_rus,

  -- Central Asia (Aggregated) -> Russia
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07')) AS com_logistic_centralAsia_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'RUS' AND EventRootCode IN ('06','07') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_logistic_centralAsia_rus,

  -- ==========================================
  -- 2. ESCALATION SIGNALING (Codes 13, 15)
  -- ==========================================

  -- Russia -> Ukraine
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15')) AS com_escalationsignal_rus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_rus_ua,

  -- DPRK -> Ukraine
  COUNTIF(Actor1Code = 'PRK' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15')) AS com_escalationsignal_dprk_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'PRK' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_dprk_ua,

  -- China -> Ukraine
  COUNTIF(Actor1Code = 'CHN' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15')) AS com_escalationsignal_china_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'CHN' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_china_ua,

  -- Belarus -> Ukraine
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15')) AS com_escalationsignal_belarus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_belarus_ua,

  -- Central Asia -> Ukraine
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15')) AS com_escalationsignal_centralAsia_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_centralAsia_ua,

  -- Ukraine -> Russia
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15')) AS com_escalationsignal_ua_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_ua_rus,

  -- NATO -> Russia
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15')) AS com_escalationsignal_nato_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_nato_rus,

  -- US -> Russia
  COUNTIF(Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15')) AS com_escalationsignal_us_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_us_rus,

  -- EU -> Russia
  COUNTIF(Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15')) AS com_escalationsignal_eu_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_eu_rus,

  -- Russia -> NATO
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND EventRootCode IN ('13','15')) AS com_escalationsignal_rus_nato,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_rus_nato,

  -- Russia -> US
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'USA' AND EventRootCode IN ('13','15')) AS com_escalationsignal_rus_us,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'USA' AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_rus_us,

  -- Russia -> EU
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code IN ('EUR','EEC','IGOEUREEC') AND EventRootCode IN ('13','15')) AS com_escalationsignal_rus_eu,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code IN ('EUR','EEC','IGOEUREEC') AND EventRootCode IN ('13','15') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_escalationsignal_rus_eu,

  -- ==========================================
  -- 3. RESTRICTIVE MEASURES (Codes 16, 17)
  -- ==========================================

  -- Russia -> Ukraine
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17')) AS com_restrictive_rus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_rus_ua,

  -- DPRK -> Ukraine
  COUNTIF(Actor1Code = 'PRK' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17')) AS com_restrictive_dprk_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'PRK' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_dprk_ua,

  -- China -> Ukraine
  COUNTIF(Actor1Code = 'CHN' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17')) AS com_restrictive_china_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'CHN' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_china_ua,

  -- Belarus -> Ukraine
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17')) AS com_restrictive_belarus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_belarus_ua,

  -- Central Asia -> Ukraine
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17')) AS com_restrictive_centralAsia_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_centralAsia_ua,

  -- Ukraine -> Russia
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17')) AS com_restrictive_ua_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_ua_rus,

  -- NATO -> Russia
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17')) AS com_restrictive_nato_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_nato_rus,

  -- US -> Russia
  COUNTIF(Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17')) AS com_restrictive_us_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_us_rus,

  -- EU -> Russia
  COUNTIF(Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17')) AS com_restrictive_eu_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_eu_rus,

  -- NATO -> Central Asia
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND EventRootCode IN ('16','17')) AS com_restrictive_nato_centralAsia,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_nato_centralAsia,

  -- NATO -> China
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'CHN' AND EventRootCode IN ('16','17')) AS com_restrictive_nato_china,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'CHN' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_nato_china,

  -- NATO -> Belarus
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'BLR' AND EventRootCode IN ('16','17')) AS com_restrictive_nato_belarus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'BLR' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_nato_belarus,

  -- NATO -> Iran
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'IRN' AND EventRootCode IN ('16','17')) AS com_restrictive_nato_iran,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'IRN' AND EventRootCode IN ('16','17') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_restrictive_nato_iran,

  -- ==========================================
  -- 4. DIPLOMATIC ALIGNMENT (Codes 03, 04)
  -- ==========================================

  -- China -> Russia
  COUNTIF(Actor1Code = 'CHN' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_china_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'CHN' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_china_rus,

  -- Iran -> Russia
  COUNTIF(Actor1Code = 'IRN' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_iran_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'IRN' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_iran_rus,

  -- DPRK -> Russia
  COUNTIF(Actor1Code = 'PRK' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_dprk_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'PRK' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_dprk_rus,

  -- Belarus -> Russia
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_belarus_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_belarus_rus,

  -- Central Asia -> Russia
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_centralAsia_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_centralAsia_rus,

  -- Russia -> Ukraine
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04')) AS com_diplo_rus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_rus_ua,

  -- NATO -> Russia
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_nato_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_nato_rus,

  -- NATO -> Ukraine
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04')) AS com_diplo_nato_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_nato_ua,

  -- US -> Russia
  COUNTIF(Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_us_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_us_rus,

  -- US -> Ukraine
  COUNTIF(Actor1Code = 'USA' AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04')) AS com_diplo_us_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'USA' AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_us_ua,

  -- EU -> Ukraine
  COUNTIF(Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04')) AS com_diplo_eu_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_eu_ua,

  -- EU -> Russia
  COUNTIF(Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_eu_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_eu_rus,

  -- Ukraine -> Russia
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04')) AS com_diplo_ua_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_ua_rus,

  -- Belarus -> Ukraine
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04')) AS com_diplo_belarus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_belarus_ua,

  -- Central Asia -> Ukraine
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04')) AS com_diplo_centralAsia_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('03','04') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_diplo_centralAsia_ua,

  -- ==========================================
  -- 5. VERBAL CONFLICT (Codes 11, 12)
  -- ==========================================

  -- Russia -> Ukraine
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_ua,

  -- Ukraine -> Russia
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_ua_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_ua_rus,

  -- NATO -> Russia
  COUNTIF(Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_nato_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_nato_rus,

  -- Russia -> NATO
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_nato,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code IN ('NATO','IGOWSTNAT','USA','EUR','EEC','IGOEUREEC') AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_nato,

  -- US -> Russia
  COUNTIF(Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_us_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'USA' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_us_rus,

  -- Russia -> US
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'USA' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_us,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'USA' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_us,

  -- EU -> Russia
  COUNTIF(Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_eu_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('EUR','EEC','IGOEUREEC') AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_eu_rus,

  -- Russia -> EU
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code IN ('EUR','EEC','IGOEUREEC') AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_eu,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code IN ('EUR','EEC','IGOEUREEC') AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_eu,

  -- China -> Ukraine
  COUNTIF(Actor1Code = 'CHN' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_china_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'CHN' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_china_ua,

  -- Ukraine -> China
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'CHN' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_ua_china,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'CHN' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_ua_china,

  -- Iran -> Ukraine
  COUNTIF(Actor1Code = 'IRN' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_iran_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'IRN' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_iran_ua,

  -- Ukraine -> Iran
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'IRN' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_ua_iran,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'IRN' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_ua_iran,

  -- DPRK -> Ukraine
  COUNTIF(Actor1Code = 'PRK' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_DPRK_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'PRK' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_DPRK_ua,

  -- Ukraine -> DPRK
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'PRK' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_ua_DPRK,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'PRK' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_ua_DPRK,

  -- Ukraine -> Central Asia
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND EventRootCode IN ('11','12')) AS com_verbal_conflict_ua_centralAsia,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_ua_centralAsia,

  -- Central Asia -> Ukraine
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_centralAsia_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_centralAsia_ua,

  -- Ukraine -> Belarus
  COUNTIF(Actor1Code = 'UKR' AND Actor2Code = 'BLR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_ua_belarus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'UKR' AND Actor2Code = 'BLR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_ua_belarus,

  -- Belarus -> Ukraine
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_belarus_ua,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'UKR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_belarus_ua,

  -- Central Asia -> Russia
  COUNTIF(Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_centralAsia_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_centralAsia_rus,

  -- Russia -> Central Asia
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_centralAsia,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code IN ('KAZ','KGZ','TJK','TKM','UZB') AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_centralAsia,

  -- DPRK -> Russia
  COUNTIF(Actor1Code = 'PRK' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_dprk_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'PRK' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_dprk_rus,

  -- Russia -> DPRK
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'PRK' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_dprk,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'PRK' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_dprk,

  -- China -> Russia
  COUNTIF(Actor1Code = 'CHN' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_china_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'CHN' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_china_rus,

  -- Russia -> China
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'CHN' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_china,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'CHN' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_china,

  -- Belarus -> Russia
  COUNTIF(Actor1Code = 'BLR' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_Belarus_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'BLR' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_Belarus_rus,

  -- Russia -> Belarus
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'BLR' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_Belarus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'BLR' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_Belarus,

  -- Iran -> Russia
  COUNTIF(Actor1Code = 'IRN' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_Iran_rus,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'IRN' AND Actor2Code = 'RUS' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_Iran_rus,

  -- Russia -> Iran
  COUNTIF(Actor1Code = 'RUS' AND Actor2Code = 'IRN' AND EventRootCode IN ('11','12')) AS com_verbal_conflict_rus_Iran,
  STRING_AGG(DISTINCT CASE WHEN Actor1Code = 'RUS' AND Actor2Code = 'IRN' AND EventRootCode IN ('11','12') THEN SOURCEURL END, ' | ' LIMIT 5) AS src_verbal_conflict_rus_Iran

FROM
  `gdelt-bq.gdeltv2.events`
WHERE
  SQLDATE BETWEEN 20220101 AND 20260301
GROUP BY
  SQLDATE
ORDER BY
  SQLDATE DESC