# Syntax Delta Report: 1.7.6 → 1.10.6
Generated: 2025-11-07T10:32:35Z

## common/achievement_groups.txt
```diff
--- 1.7.6/common/achievement_groups.txt

+++ 1.10.6/common/achievement_groups.txt

@@ -24,7 +24,14 @@

 		"achievement_declaration_of_independence"
 		"achievement_for_twelve_years_you_have_been_asking"
 		"achievement_hyperpeace"
-	}	
+		"achievement_be_prepared"
+		"achievement_prolecorp"
+		"achievement_its_a_blockade"
+		"achievement_systembolaget"
+		"achievement_neo_absolutist"
+		"achievement_im_feeling_hungary"
+		"achievement_biedermeier"
+	}
 }
 
 group = {
@@ -74,7 +81,22 @@

 		"achievement_standard_oil"
 		"achievement_diplomatic_victory"
 		"achievement_cult_of_reason"
-	}	
+		"achievement_cosmopolitan"
+		"achievement_folkhemmet"
+		"achievement_caste_away"
+		"achievement_on_the_edge"
+		"achievement_the_real_movement"
+		"achievement_venice_vidi_vici"
+		"achievement_yes_we_have_bananas"
+		"achievement_exactly_100"
+		"achievement_wall_of_text"
+		"achievement_franchising"
+		"achievement_champagne_socialist"
+		"achievement_all_quiet_on_the_western_front"
+		"achievement_teamkiller"
+		"achievement_brotherhood_and_unity"
+		"achievement_usga"
+	}
 }
 
 group = {
@@ -102,7 +124,13 @@

 		"achievement_devils_railroad"
 		"achievement_iranzamin"
 		"achievement_cant_touch_this"
-	}	
+		"achievement_our_words_are_backed"
+		"achievement_azadi"
+		"achievement_fordlandia"
+		"achievement_swiss_bank_account"
+		"achievement_sorbia_is_serbia"
+		"achievement_prussia_of_the_balkans"
+	}
 }
 
 group = {
@@ -114,5 +142,7 @@

 		"achievement_not_yet_lost"
 		"achievement_duran_duran"
 		"achievement_honor_and_life"
-	}	
+		"achievement_the_man_who_would_be_king"
+		"achievement_david_slays_goliath"
+	}
 }
```

## common/achievements/cots_achievements.txt
```diff
--- 1.7.6/common/achievements/cots_achievements.txt

+++ 1.10.6/common/achievements/cots_achievements.txt

@@ -11,7 +11,7 @@

 			text = achievement_magnanimous_tt
 			has_variable = brz_enduring_empire
 		}
-		has_law = law_type:law_monarchy
+		has_law_or_variant = law_type:law_monarchy
 	}
 }
 
@@ -109,6 +109,10 @@

 		custom_tooltip = {
 			text = achievement_piratini_not_piratiny_tt
 			OR = {
+				c:PNI ?= THIS
+				c:PRA ?= THIS
+			}
+			OR = {
 				NOT = {
 					exists = c:BRZ
 				}
@@ -141,8 +145,8 @@

 	happened = {
 		hidden_trigger = {
 			any_company = {
-				type = company_type:company_united_fruit
-				prosperity >= 200
+				is_company_type = company_type:company_united_fruit
+				prosperity >= 100
 			}
 			country_has_building_group_levels = {
 				type = bg_banana_plantations
@@ -168,17 +172,24 @@

 
 achievement_spqr = {
 	possible = {
-		c:PAP ?= THIS
-	}
-	happened = {
-		OR = {
-			has_law = law_type:law_parliamentary_republic
-			has_law = law_type:law_presidential_republic
-			has_law = law_type:law_council_republic
+		OR = {
+			c:PAP ?= THIS
+			AND = {
+				c:ITA ?= this
+				was_formed_from = PAP
+			}
+		}
+	}
+	happened = {
+		OR = {
+			has_law_or_variant = law_type:law_parliamentary_republic
+			has_law_or_variant = law_type:law_presidential_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 		custom_tooltip = {
 			text = achievement_spqr_tt
 			c:ITA ?= THIS
+			was_formed_from = PAP
 		}
 	}
 }
```

## common/achievements/sphereofinfluenceachievements.txt
```diff
--- 1.7.6/common/achievements/sphereofinfluenceachievements.txt

+++ 1.10.6/common/achievements/sphereofinfluenceachievements.txt

@@ -37,7 +37,7 @@

 }
 
 achievement_hyperpeace = {
-	possible = {		
+	possible = {
 		always = yes
 	}
 	happened = {
@@ -52,7 +52,7 @@

 }
 
 achievement_bootlicker = {
-	possible = {		
+	possible = {
 		always = yes
 	}
 	happened = {
@@ -139,6 +139,8 @@

 				is_building_group = bg_military
 				is_building_group = bg_urban_facilities
 				is_building_group = bg_canals
+				is_building_group = bg_monuments_hidden
+				is_building_group = bg_service
 			}
 			level > 0
 			private_ownership_fraction = 1
@@ -207,7 +209,7 @@

 		}
 	}
 }
-	
+
 achievement_hermit_kingdom = {
 	possible = {
 		has_dlc_feature = ep1_cosmetics
@@ -219,7 +221,7 @@

 		}
 	}
 }
-	
+
 achievement_cult_of_reason = {
 	possible = {
 		has_dlc_feature = ep1_cosmetics
@@ -234,11 +236,11 @@

 					count >= 10
 				}
 			}
-			has_law = law_type:law_state_atheism
-		}
-	}
-}
-	
+			has_law_or_variant = law_type:law_state_atheism
+		}
+	}
+}
+
 achievement_declaration_of_independence = {
 	possible = {
 		hidden_trigger = {
@@ -247,6 +249,9 @@

 	}
 	happened = {
 		is_subject = no
-	}
-}
-	
+		hidden_trigger = {
+			has_variable = declaration_of_independence_ach_possible
+		}
+	}
+}
+
```

## common/achievements/standard_achievments.txt
```diff
--- 1.7.6/common/achievements/standard_achievments.txt

+++ 1.10.6/common/achievements/standard_achievments.txt

@@ -8,10 +8,13 @@

     happened = {
         owns_entire_state_region = STATE_SINDH
         owns_entire_state_region = STATE_PUNJAB
-    }
-}
-
-perkeletankki = { 
+        hidden_trigger = {
+            has_variable = peccavi_ach_possible
+        }
+    }
+}
+
+perkeletankki = {
     possible = {
         has_variable = perkeletankki_ach_possible
     }
@@ -22,11 +25,12 @@

                     market_goods_production >= 100
                 }
             }
-        }
-    }
-}
-
-luxurious_luxembourg = { 
+            has_variable = perkeletankki_ach_possible
+        }
+    }
+}
+
+luxurious_luxembourg = {
     possible = {
         has_variable = luxurious_luxembourg_ach_possible
     }
@@ -34,6 +38,9 @@

         leading_producer_of = g:luxury_clothes
         leading_producer_of = g:luxury_furniture
         leading_producer_of = g:porcelain
+        hidden_trigger = {
+            has_variable = luxurious_luxembourg_ach_possible
+        }
     }
 }
 
@@ -42,9 +49,8 @@

 		has_variable = anarchy_in_the_uk_ach_possible
 	}
 	happened = {
-		exists = c:GBR
-		this = c:GBR
-		has_law = law_type:law_anarchy
+        c:GBR ?= this
+		has_law_or_variant = law_type:law_anarchy
 	}
 }
 
@@ -53,9 +59,11 @@

         has_variable = muhammed_alis_ambition_ach_possible
     }
     happened = {
-        exists = c:ARA
-        this = c:ARA
+        c:ARA ?= this
         owns_entire_state_region = STATE_EASTERN_THRACE
+        hidden_trigger = {
+            has_variable = muhammed_alis_ambition_ach_possible
+        }
     }
 }
 
@@ -65,9 +73,10 @@

     }
     happened = {
         hidden_trigger = {
-            c:GBR = {
+            c:GBR ?= {
                 is_subject_of = ROOT
             }
+            has_variable = an_empire_under_the_pun_ach_possible
         }
     }
 }
@@ -77,13 +86,12 @@

         has_variable = i_didnt_vote_for_pedro_ach_possible
     }
     happened = {
-        exists = c:BRZ
-        this = c:BRZ
+        c:BRZ ?= this
         OR = {
-            has_law = law_type:law_presidential_republic
-            has_law = law_type:law_parliamentary_republic
-        }
-        has_law = law_type:law_universal_suffrage
+            has_law_or_variant = law_type:law_presidential_republic
+            has_law_or_variant = law_type:law_parliamentary_republic
+        }
+        has_law_or_variant = law_type:law_universal_suffrage
     }
 }
 
@@ -92,8 +100,7 @@

         has_variable = go_west_young_man_ach_possible
     }
     happened = {
-        exists = c:USA
-        this = c:USA
+        c:USA ?= this
         hidden_trigger = {
             s:STATE_CALIFORNIA= {
                 exists = region_state:USA
@@ -135,6 +142,9 @@

                 iberian_treaty_ports = yes
             }
         }
+        hidden_trigger = {
+            has_variable = the_western_protectorate_ach_possible
+        }
     }
 }
 
@@ -143,10 +153,9 @@

         has_variable = the_paris_commune_ach_possible
     }
     happened = {
-        exists = c:FRA
-        this = c:FRA
-        has_law = law_type:law_command_economy
-        has_law = law_type:law_council_republic
+        c:FRA ?= this
+        has_law_or_variant = law_type:law_command_economy
+        has_law_or_variant = law_type:law_council_republic
     }
 }
 
@@ -157,6 +166,9 @@

     happened = {
         owns_entire_state_region = STATE_ALGIERS
         country_rank >= rank_value:major_power
+        hidden_trigger = {
+            has_variable = barbarys_back_ach_possible
+        }
     }
 }
 
@@ -166,6 +178,7 @@

     }
     happened = {
         hidden_trigger = {
+            has_variable = miners_and_minors_ach_possible
             owns_entire_state_region = STATE_EAST_BORNEO
             any_scope_state = {
                 state_region = s:STATE_EAST_BORNEO
@@ -181,7 +194,7 @@

                 state_region = s:STATE_WEST_BORNEO
                 is_incorporated = yes
             }
-            has_law = law_type:law_compulsory_primary_school
+            has_law_or_variant = law_type:law_compulsory_primary_school
         }
     }
 }
@@ -191,7 +204,7 @@

         has_variable = healthy_man_of_europe_ach_possible
     }
     happened = {
-        this = c:TUR
+        c:TUR ?= this
         institution_investment_level = {
             institution = institution_health_system
             value = 5
@@ -205,18 +218,18 @@

         has_variable = habsburg_resurgence_ach_possible
     }
     happened = {
-        exists = c:AUS
-        this = c:AUS
-        hidden_trigger = {
-            owns_entire_state_region = STATE_SILESIA
+        c:AUS ?= this
+        hidden_trigger = {
+            owns_entire_state_region = STATE_LOWER_SILESIA
+            owns_entire_state_region = STATE_UPPER_SILESIA
             or = {
-                NOT = { 
+                NOT = {
                     c:PRU = {
                         is_country_alive = yes
                     }
                 }
-                c:PRU = { 
-                    country_rank < rank_value:major_power 
+                c:PRU = {
+                    country_rank < rank_value:major_power
                 }
             }
```

## common/achievements/voiceofthepeopleachievements.txt
```diff
--- 1.7.6/common/achievements/voiceofthepeopleachievements.txt

+++ 1.10.6/common/achievements/voiceofthepeopleachievements.txt

@@ -12,10 +12,10 @@

 			text = achievement_amish_paradise.tt
 			has_variable = achievement_amish_paradise_var
 		}
-		has_law = law_type:law_industry_banned
+		has_law_or_variant = law_type:law_industry_banned
 		country_has_primary_culture = cu:yankee
 		average_sol > 20
-		
+
 	}
 }
 
@@ -24,8 +24,8 @@

 		always = yes
 	}
 	happened = {
-		has_law = law_type:law_state_atheism
-		ig:ig_intelligentsia = {
+		has_law_or_variant = law_type:law_state_atheism
+		ig:ig_intelligentsia ?= {
 			is_powerful = yes
 			is_in_government = yes
 		}
@@ -45,7 +45,7 @@

 			text = bonaparte_cemented_tt
 			has_variable = bonapartist_restoration_var
 		}
-		has_law = law_type:law_presidential_republic
+		has_law_or_variant = law_type:law_presidential_republic
 		custom_tooltip = {
 			text = stamped_out_monarchy_tt
 			has_variable = stamped_out_monarchy_var
@@ -108,7 +108,7 @@

 	happened = {
 		exists = c:USA
 		THIS = c:USA
-		has_law = law_type:law_monarchy
+		has_law_or_variant = law_type:law_monarchy
 		custom_tooltip = {
 			text = achievement_emperor_norton.tt
 			ruler = {
@@ -143,7 +143,7 @@

 				}
 			}
 		}
-		has_law = law_type:law_closed_borders
+		has_law_or_variant = law_type:law_closed_borders
 	}
 }
 
@@ -181,7 +181,7 @@

 	}
 	happened = {
 		exists = c:GER
-		THIS = c:GER
+		c:GER ?= this
 		ruler = {
 			custom_tooltip = {
 				text = achievement_huge_ego_sorry.tt
@@ -197,9 +197,9 @@

 		always = yes
 	}
 	happened = {
-		has_law = law_type:law_single_party_state
-		has_law = law_type:law_militarized_police
-		has_law = law_type:law_outlawed_dissent
+		has_law_or_variant = law_type:law_single_party_state
+		has_law_or_variant = law_type:law_militarized_police
+		has_law_or_variant = law_type:law_outlawed_dissent
 	}
 }
 
@@ -208,7 +208,7 @@

 		always = yes
 	}
 	happened = {
-		has_law = law_type:law_homesteading
+		has_law_or_variant = law_type:law_homesteading
 		leading_producer_of = g:grain
 		leading_producer_of = g:groceries
 	}
```

## common/ai_strategies/00_default_strategy.txt
```diff
--- 1.7.6/common/ai_strategies/00_default_strategy.txt

+++ 1.10.6/common/ai_strategies/00_default_strategy.txt

@@ -13,13 +13,13 @@

 	desired_tax_level = medium
 	max_tax_level = high
 	min_tax_level = low
-	
+
 	# The AI will avoid getting this much infamy unless it's a wargoal it really wants
 	# Using a different value in a strategy will override this value
 	undesirable_infamy_level = {
 		value = 50
 	}
-	
+
 	# The AI will never deliberately add wargoals that will bring its infamy this high
 	# Using a different value in a strategy will override this value
 	unacceptable_infamy_level = {
@@ -30,29 +30,36 @@

 	# Using a different value in a strategy will override this value
 	ideological_opinion_effect_mult = {
 		value = 1.0
-	}	
-	
+	}
+
 	# Chance each day that the AI will stop enacting a law that is going to spark a civil war (1 aversion should translate into ~25% chance of avoiding a civil war)
 	# Using a different value in a strategy will override this value
 	revolution_aversion = {
-		value = 5 
-		
+		value = 5
+
 		# Ottomans should avoid getting into revolutions before they deal with Egypt
 		if = {
-			limit = { 
-				has_journal_entry = je_sick_man_syria 
+			limit = {
+				has_journal_entry = je_sick_man_syria
 				game_date < 1845.1.1
 			}
 			add = 100
-		}	
-		
+		}
+
+		if = {
+			limit = {
+				has_journal_entry = je_the_grand_collapse
+			}
+			add = 100
+		}
+
 		# Revolution aversion for July Monarchy
 		if = {
 			limit = { has_journal_entry = je_divided_monarchists }
 			add = 100
 		}
 	}
-	
+
 	# If base chance for law to pass is below this, don't enact it
 	# Using a different value in a strategy will override this value
 	min_law_chance_to_pass = {
@@ -63,15 +70,15 @@

 	# Using a different value in a strategy will override this value
 	max_progressiveness = {
 		value = 25
-	}  
-	
+	}
+
 	# How regressive is the AI willing to be when passing laws
 	# Using a different value in a strategy will override this value
 	max_regressiveness = {
-		value = 25 
+		value = 25
 	}
-	
-	# Added to willingness to support a country in diplomatic plays	
+
+	# Added to willingness to support a country in diplomatic plays
 	# Using this value in other strategies will function additively
 	# root = supporting country doing the AI evaluation
 	# scope:country = country we're evaluating support for (either initiator or target)
@@ -81,7 +88,7 @@

 	# NOTE: You need to include a description when adding values here so there are correct tooltips, this is different from most of ai strategy data!
 	diplomatic_play_support = {
 		value = 0
-		
+
 		### German Leadership War
 		if = {
 			# Non-Germans should stay out of the leadership war unless they have a good reason to intervene
@@ -90,32 +97,38 @@

 				NOR = {
 					country_has_primary_culture = cu:north_german
 					country_has_primary_culture = cu:south_german
-				}				
-			}
-			
-			if = {
-				limit = {				
+				}
+			}
+
+			if = {
+				limit = {
 					NOR = {
-						has_diplomatic_pact = {
-							who = scope:country
-							type = alliance
+						any_scope_treaty = {
+							binds = scope:country
+							any_scope_article = {
+								has_type = alliance
+							}
 						}
 						AND = {
 							NOT = { exists = scope:is_initiator }
 							OR = {
-								has_diplomatic_pact = {
-									who = scope:country
-									type = defensive_pact
+								any_scope_treaty = {
+									binds = scope:country
+									any_scope_article = {
+										has_type = defensive_pact
+									}
 								}
-								has_diplomatic_pact = {
-									who = scope:country
-									type = guarantee_independence
-								}								
-							}
-						}							
-					}
-				
-					scope:enemy_country = { 
+								any_scope_treaty = {
+									binds = scope:country
+									any_scope_article = {
+										has_type = guarantee_independence
+									}
+								}
+							}
+						}
+					}
+
+					scope:enemy_country = {
 						NOR = {
 							play_participant_has_war_goal_of_type_against = {
 								type = conquer_state
@@ -124,7 +137,7 @@

 							play_participant_has_war_goal_of_type_against = {
 								type = make_protectorate
 								target = scope:country
-							}								
+							}
 							play_participant_has_war_goal_of_type_against = {
 								type = liberate_country
 								target = scope:country
@@ -132,7 +145,7 @@

 							play_participant_has_war_goal_of_type_against = {
 								type = liberate_subject
 								target = scope:country
-							}		
+							}
 							play_participant_has_war_goal_of_type_against = {
 								type = transfer_subject
 								target = scope:country
@@ -140,18 +153,105 @@

 							play_participant_has_war_goal_of_type_against = {
 								type = take_treaty_port
 								target = scope:country
-							}								
-						}
-					}
-				}
-				
+							}
+						}
+					}
+				}
+
+				add = {
+					value = -200
+					desc = "german_leadership_neutrality"
+				}
+			}
+		}
+
+		### Schleswig War
+		if = {
+			limit = {
+				NOR = {
+					country_has_primary_culture = cu:north_german
+					country_has_primary_culture = cu:south_german
+				}
+				OR = {
```

## common/ai_strategies/01_admin_strategies.txt
```diff
--- 1.7.6/common/ai_strategies/01_admin_strategies.txt

+++ 1.10.6/common/ai_strategies/01_admin_strategies.txt

@@ -1,6 +1,6 @@

 ﻿ai_strategy_agricultural_expansion = {
 	icon = "gfx/interface/icons/ai_strategy_icons/agricultural_expansion.dds"
-	
+
 	type = administrative
 
 	building_group_weights = {
@@ -10,7 +10,7 @@

 		bg_plantations = 1.5
 		bg_manufacturing = 0.5
 	}
-	
+
 	goods_stances = {
 		grain = { stance = wants_export }
 		meat = { stance = wants_export }
@@ -19,13 +19,13 @@

 		liquor = { stance = wants_export }
 		wine = { stance = wants_export }
 		fabric = { stance = wants_export }
-		fertilizer = { 
+		fertilizer = {
 			stance = wants_high_supply
 			trigger = {
 				has_technology_researched = intensive_agriculture
 			}
 		}
-		tools = { 
+		tools = {
 			stance = wants_high_supply
 			trigger = {
 				has_technology_researched = intensive_agriculture
@@ -36,12 +36,12 @@

 	possible = {
 		always = yes
 	}
-	
+
 	weight = {
-		value = 10		
-
-		if = {
-			limit = { 
+		value = 10
+
+		if = {
+			limit = {
 				OR = {
 					country_is_in_europe = yes
 					country_is_in_north_america = yes
@@ -55,7 +55,7 @@

 		}
 
 		if = {
-			limit = { 
+			limit = {
 				exists = c:FRA
 				c:FRA = this
 				ruler = {
@@ -64,52 +64,59 @@

 			}
 			add = 20
 		}
-		
-		if = { 
+
+		if = {
+			limit = {
+				is_princely_state = yes
+			}
+			add = 10
+		}
+
+		if = {
 			limit = { literacy_rate < 0.25 }
 			multiply = 1.5
 		}
-		
-		if = { 
+
+		if = {
 			limit = { literacy_rate < 0.35 }
 			multiply = 1.5
 		}
 
-		if = { 
+		if = {
 			limit = { literacy_rate >= 0.50 }
 			multiply = 0.5
-		}			
-
-		if = {
-			limit = { 
+		}
+
+		if = {
+			limit = {
 				exists = ig:ig_landowners
-				ig:ig_landowners = { is_powerful = yes } 
-			}
-			multiply = 1.5
-		}
-
-		if = {
-			limit = {
-				exists = overlord				
-				overlord = { 
-					OR = { 
+				ig:ig_landowners ?= { is_powerful = yes }
+			}
+			multiply = 1.5
+		}
+
+		if = {
+			limit = {
+				exists = overlord
+				overlord = {
+					OR = {
 						AND = {
 							is_ai = no
-							NOT = { has_law = law_type:law_traditionalism }				
-						}						
+							NOT = { has_law_or_variant = law_type:law_traditionalism }
+						}
 						has_strategy = ai_strategy_resource_expansion
 						has_strategy = ai_strategy_industrial_expansion
-					}		
-				}
-			}
-			multiply = 0.5
-		}		
+					}
+				}
+			}
+			multiply = 0.5
+		}
 	}
 }
 
 ai_strategy_plantation_economy = {
 	icon = "gfx/interface/icons/ai_strategy_icons/agricultural_expansion.dds"
-	
+
 	type = administrative
 
 	goods_stances = {
@@ -122,7 +129,7 @@

 		tobacco = { stance = wants_export }
 		dye = { stance = wants_export }
 		silk = { stance = wants_export }
-	}	
+	}
 
 	building_group_weights = {
 		bg_plantations = 2.0
@@ -136,17 +143,17 @@

 			country_is_in_central_america = yes
 			country_is_in_india = yes
 			country_is_in_southeast_asia = yes
-			country_is_in_africa = yes	
-			country_is_in_east_asia = yes	
-			country_is_in_middle_east = yes	
-		}
-	}
-	
+			country_is_in_africa = yes
+			country_is_in_east_asia = yes
+			country_is_in_middle_east = yes
+		}
+	}
+
 	weight = {
-		value = 10			
-		
-		if = {
-			limit = { 
+		value = 10
+
+		if = {
+			limit = {
 				OR = {
 					country_is_in_south_america = yes
 					country_is_in_central_america = yes
@@ -164,13 +171,20 @@

 		}
 
 		if = {
-			limit = { 
+			limit = {
 				exists = ig:ig_landowners
-				ig:ig_landowners = { is_powerful = yes } 
-			}
-			multiply = 1.5
-		}	
-		
+				ig:ig_landowners ?= { is_powerful = yes }
+			}
```

## common/ai_strategies/02_diplomatic_strategies.txt
```diff
--- 1.7.6/common/ai_strategies/02_diplomatic_strategies.txt

+++ 1.10.6/common/ai_strategies/02_diplomatic_strategies.txt

@@ -1,97 +1,98 @@

-﻿ai_strategy_maintain_power_balance = {
+﻿# Generic
+ai_strategy_maintain_power_balance = {
 	icon = "gfx/interface/icons/ai_strategy_icons/maintain_power_balance.dds"
-	
+
 	type = diplomatic
-	
+
 	will_form_power_bloc = {
 		global_country_ranking = 1
 	}
-	
+
 	undesirable_infamy_level = {
 		value = 25
-		
-		if = {
-			limit = { 
+
+		if = {
+			limit = {
 				has_technology_researched = pan-nationalism
 			}
 			multiply = 1.5
 		}
 		else_if = {
-			limit = { 
+			limit = {
 				has_technology_researched = nationalism
 			}
 			multiply = 1.25
-		}		
-	}
-	
+		}
+	}
+
 	unacceptable_infamy_level = {
 		value = 50
-		
-		if = {
-			limit = { 
+
+		if = {
+			limit = {
 				has_technology_researched = pan-nationalism
 			}
 			multiply = 1.5
 		}
 		else_if = {
-			limit = { 
+			limit = {
 				has_technology_researched = nationalism
 			}
 			multiply = 1.25
-		}		
-	}
-	
+		}
+	}
+
 	ideological_opinion_effect_mult = {
 		value = 1.5
 	}
-	
+
 	wargoal_maneuvers_fraction = {
 		value = -0.1
-	}	
-	
+	}
+
 	diplomatic_play_neutrality = {
 		value = 0
 	}
-	
+
 	diplomatic_play_boldness = {
 		value = -25
 	}
-	
+
 	recklessness = {
 		value = -0.25
 	}
-	
+
 	aggression = {
-		value = 0.25	
-
-		if = {
-			limit = { 
+		value = 0.25
+
+		if = {
+			limit = {
 				NOT = { is_country_type = unrecognized }
-				scope:target_country = { is_country_type = unrecognized } 
+				scope:target_country = { is_country_type = unrecognized }
 				has_technology_researched = colonization
 				institution_investment_level = {
 					institution = institution_colonial_affairs
 					value >= 1
-				}					
+				}
 			}
 			add = 0.25
-			
+
 			if = {
 				limit = {
 					power_bloc ?= { has_principle = principle:principle_colonial_offices_3 }
 				}
 				add = 0.5
 			}
-			
+
 			if = {
 				limit = { has_technology_researched = civilizing_mission }
 				add = 0.5
-				
+
 				if = {
 					limit = { has_strategic_adjacency = scope:target_country }
 					add = 0.5
 				}
-			}			
+			}
 		}
 
 		# Less aggressive against countries we're just antagonistic against, rather than belligerent/domineering
@@ -100,44 +101,31 @@

 				has_attitude = {
 					who = scope:target_country
 					attitude = antagonistic
-				}					
+				}
 			}
 			multiply = 0.1
 		}
 
 		# More aggressive against ideological enemies, a bit less aggressive against ideological allies
-		if = {
-			limit = {
-				"ai_ideological_opinion(scope:target_country)" < 0
-			}
-			
-			multiply = {
-				value = "ai_ideological_opinion(scope:target_country)"
-				multiply = -0.2
-				add = 1
-				max = 4.0
-			}				
-		}	
-		else = {
-			multiply = {
-				value = "ai_ideological_opinion(scope:target_country)"
-				multiply = -0.05
-				add = 1
-				min = 0.5
-			}			
-		}		
-	}
-	 
+		multiply = {
+			value = "ai_ideological_opinion(scope:target_country)"
+			multiply = -0.1
+			add = 1
+			max = 2.0
+			min = 0.5
+		}
+	}
+
 	building_group_weights = {
 		bg_technology = 1.25
 	}
-	
+
 	secret_goal_weights = {
 		protect = 1.5
 		dominate = 1.5
 		reconcile = 1.5
 	}
-	
+
 	wargoal_weights = {
 		regime_change = 3.0
 		humiliation = 2.0
@@ -149,17 +137,25 @@

 	possible = {
 		is_subject = no
 	}
-	
+
 	weight = {
 		value = 10
```

## common/ai_strategies/02_subject_diplomatic_strategies.txt
```diff
--- 1.7.6/common/ai_strategies/02_subject_diplomatic_strategies.txt

+++ 1.10.6/common/ai_strategies/02_subject_diplomatic_strategies.txt

@@ -1,16 +1,16 @@

 ﻿ai_strategy_subject_break_free = {
 	icon = "gfx/interface/icons/ai_strategy_icons/subject_break_free.dds"
-	
+
 	type = diplomatic
-	
+
 	undesirable_infamy_level = {
 		value = 25
 	}
-	
+
 	unacceptable_infamy_level = {
 		value = 50
 	}
-	
+
 	obligation_value = {
 		# Rebellious AI wants to use obligations to break free
 		if = {
@@ -23,109 +23,108 @@

 			add = 20
 		}
 	}
-	
+
 	diplomatic_play_boldness = {
 		value = 50
 	}
-	
+
 	recklessness = {
 		value = 0.5
 	}
-	
+
 	aggression = {
 		value = 0.5 # Should focus mainly on overlord
-	
-		if = {
-			limit = { 
+
+		if = {
+			limit = {
 				is_subject_of = scope:target_country
 			}
 			add = 10
 		}
 	}
-	 
+
 	building_group_weights = {
 		bg_munition_plants = 1.5
 		bg_arms_industries = 1.5
-		bg_artillery_foundaries = 1.5
+		bg_artillery_foundries = 1.5
 		bg_military_shipyards = 1.5
 	}
-	
+
 	wargoal_weights = {
 		independence = 2.0
 		increase_autonomy = 0.5
 	}
-	
+
 	secret_goal_scores = {
 		antagonize = {
-			if = {
-				limit = {
-					is_subject_of = scope:target_country
-				}
-				add = 10000
+			trigger = {
+				is_subject_of = scope:target_country
+			}
+			score = {
+				value = 10000
 			}
 		}
 		none = {
-			if = {
-				limit = {
-					is_subject_of = scope:target_country
-				}
-				add = -10000
+			trigger = {
+				is_subject_of = scope:target_country
+			}
+			score = {
+				value = -10000
 			}
 		}
 		defy = {
-			if = {
-				limit = {
-					is_subject_of = scope:target_country
-				}
-				add = -10000
-			}
-		}		
+			trigger = {
+				is_subject_of = scope:target_country
+			}
+			score = {
+				value = -10000
+			}
+		}
 		comply = {
-			if = {
-				limit = {
-					is_subject_of = scope:target_country
-				}
-				add = -10000
-			}
-		}		
+			trigger = {
+				is_subject_of = scope:target_country
+			}
+			score = {
+				value = -10000
+			}
+		}
 		befriend = {
-			if = {
-				limit = {
-					scope:target_country = { country_rank >= root.country_rank }
-					can_be_reached_by_target_country = yes				
-				}
-				
+			trigger = {
+				scope:target_country = { country_rank >= root.country_rank }
+				can_be_reached_by_target_country = yes			
+			}
+			score = {
 				if = {
 					limit = {
 						scope:target_country = {
 							has_diplomatic_pact = {
 								who = root.overlord
 								type = rivalry
-							}						
-						}					
+							}
+						}
 					}
 					add = 500
 				}
 				else_if = {
 					limit = {
-						scope:target_country = { country_rank >= root.overlord.country_rank }					
+						scope:target_country = { country_rank >= root.overlord.country_rank }
 					}
 					add = 100
-				}			
-			}		
-		}
-	}
-	
+				}
+			}
+		}
+	}
+
 	possible = {
 		is_subject = yes
 		liberty_desire >= 50
 	}
-			
+
 	weight = {
 		value = liberty_desire
 		subtract = 50
 		multiply = 2
-		
+
 		# AI implications for Power Blocs: 'Break Free' strategy is more likely for Blocs with Exploitation of Members
 		if = {
 			limit = {
@@ -145,7 +144,7 @@

 			}
 			multiply = 1.5
 		}
-		
+
 		# Subjects that would collapse if independent should be more loyal
 		if = {
 			limit = {
@@ -155,31 +154,31 @@

 				}
 			}
 			multiply = 0.1
-		}		
+		}
 
 		# Subjects should not start the game wanting independence unless we specifically script this strategy for them
 		if = {
```

## common/ai_strategies/03_political_strategies.txt
```diff
--- 1.7.6/common/ai_strategies/03_political_strategies.txt

+++ 1.10.6/common/ai_strategies/03_political_strategies.txt

@@ -1,47 +1,44 @@

 ﻿ai_strategy_conservative_agenda = {
 	icon = "gfx/interface/icons/ai_strategy_icons/conservative_agenda.dds"
-	
+
 	type = political
-	
+
 	revolution_aversion = {
 		value = 75
 	}
-	
+
 	min_law_chance_to_pass = {
 		value = 30
 		if = {
-			limit = { ai_has_reasons_to_not_oppose_law = yes }			
+			limit = { ai_has_reasons_to_not_oppose_law = yes }
 			multiply = 0.33
-		}			
-	}
-	
+		}
+	}
+
 	max_progressiveness = {
 		value = 50
 	}
-	
+
 	max_regressiveness = {
 		value = 25
 	}
-	
-	change_law_chance = { 
+
+	change_law_chance = {
 		value = 2.5
-		
+
 		if = {
 			limit = { any_interest_group = { is_insurrectionary = yes } }
 			add = 7.5
 		}
 
 		if = {
-			limit = { 
-				OR = {
-					has_journal_entry = je_government_petition  
-					has_journal_entry = je_law_imposition
-				}
+			limit = {
+				has_enactment_je_or_law_commitment = yes
 			}
 			add = 25
-		}			
-	}		
-	
+		}
+	}
+
 	pro_interest_groups = {
 		ig_rural_folk
 		ig_devout
@@ -49,38 +46,66 @@

 		ig_armed_forces
 		ig_petty_bourgeoisie
 	}
-	
+
+	anti_interest_groups = {
+		ig_trade_unions
+	}
+
+	pro_movements = {
+		movement_royalist_constitutional
+		movement_royalist_absolutist
+		movement_religious_majority
+		movement_cultural_majority
+		movement_german_national
+		movement_italian_national
+		movement_utilitarian
+		movement_corporatist
+		movement_modernizer
+		movement_orleanist
+		movement_bonapartist
+	}
+
+	anti_movements = {
+		movement_socialist
+		movement_labor
+		movement_communist
+		movement_anarchist
+		movement_nihilist
+		movement_feminist
+		movement_radical
+	}
+
 	institution_scores = {
-		institution_colonial_affairs = {	
-			value = 150			
-		}				
-		institution_social_security = {	
-			value = 50			
-		}
-		institution_workplace_safety = {	
-			value = 50			
-		}		
-		institution_schools = {	
-			value = 100			
-		}		
-		institution_police = {	
-			value = 150			
-		}		
-		institution_health_system = {	
-			value = 100		
-		}		
-		institution_home_affairs = {	
-			value = 150		
-		}				
+		institution_colonial_affairs = {
+			value = 150
+		}
+		institution_social_security = {
+			value = 50
+		}
+		institution_workplace_safety = {
+			value = 50
+		}
+		institution_schools = {
+			value = 100
+		}
+		institution_police = {
+			value = 150
+		}
+		institution_health_system = {
+			value = 100
+		}
+		institution_home_affairs = {
+			value = 150
+		}
 	}
 
 	possible = {
 		always = yes
 	}
-	
+
 	weight = {
-		value = 20	
-		
+		value = 20
+
 		if = {
 			limit = {
 				exists = ruler
@@ -91,12 +116,20 @@

 					}
 				}
 			}
-			
-			add = 10
-		}	
-
-		if = {
-			limit = { 
+
+			add = 10
+		}
+
+		if = { # Metternich System
+			limit = {
+				c:AUS ?= this
+				has_journal_entry = je_metternich
+			}
+			add = 20
+		}
+
+		if = {
+			limit = {
 				exists = c:FRA
 				c:FRA = this
 				ruler = {
@@ -105,100 +138,133 @@

 			}
 			add = 10
 		}
-		
-		if = {
-			limit = {
-				has_radical_leftist_government = yes	
+
+		if = {
+			limit = {
+				is_princely_state = yes
+			}
+			add = 10
+		}
```

## common/alert_groups/00_alert_groups.txt
```diff
--- 1.7.6/common/alert_groups/00_alert_groups.txt

+++ 1.10.6/common/alert_groups/00_alert_groups.txt

@@ -1,17 +1,14 @@

 ﻿isolated_states = {}
-inactive_trade_routes = {}
 states_in_turmoil = {}
 high_tensions = {}
 secession_growing = {}
 diplomatic_pact_in_danger = {}
+treaty_article_in_danger = {}
 expiring_obligations = {}
 can_decrease_subject_autonomy = {}
-unproductive_trade_routes = {}
-trade_routes_need_convoys = {}
 market_goods_shortages = {}
 state_goods_shortages = {}
 formation_low_organization = {}
-formation_low_max_organization = {}
 low_market_access_states = {}
 insufficient_tax_capacity_states = {}
 expensive_government_goods = {}
@@ -19,3 +16,5 @@

 low_sol_in_state = {}
 companies_losing_prosperity = {}
 isolated_colony = {}
+blockaded_states = {}
+blockaded_hubs = {}
```

## common/alert_types/00_alert_types.txt
```diff
--- 1.7.6/common/alert_types/00_alert_types.txt

+++ 1.10.6/common/alert_types/00_alert_types.txt

@@ -18,15 +18,15 @@

 # player_interest_group
 # player_invaded_state
 # player_market
-# player_naval_invasion
-# player_involved_market
+# player_invasion
 # player_state
 # player_building
 # player_market_goods
 # player_commander
 # player_military_formation
 # player_subject
-# player_trade_route
+# player_treaty
+# player_article
 
 ### ALERTS
 ### these need icons, if you create a new alert or move an important action here use texture = "gfx/interface/icons/alert_icons/placeholder.dds"
@@ -68,11 +68,24 @@

 		can_establish_company = yes
 	}
 
-	open_panel = companies|potential_companies
+	open_panel = companies|default
 	type = alert
 	color = green
 }
 
+above_company_limit = {
+	script_context = player_country
+	texture = "gfx/interface/icons/alert_icons/can_establish_company.dds"
+
+	valid = {
+		num_companies > max_num_companies
+	}
+
+	open_panel = companies|default
+	type = alert
+	color = red
+}
+
 free_government_reform = {
 	script_context = player_country
 	texture = "gfx/interface/icons/alert_icons/reform_government.dds"
@@ -87,30 +100,43 @@

 }
 
 revolution_alert = {
-	script_context = player_country
+	script_context = player_diplomatic_play
 	texture = "gfx/interface/icons/alert_icons/revolution.dds"
 
 	valid = {
+		is_diplomatic_play_type = dp_revolution
 		OR = {
-			has_revolution = yes
-			is_revolutionary = yes
-		}
-	}
-
-	open_panel = politics|default
+			initiator = {
+				is_local_player = yes
+			}
+			target = {
+				is_local_player = yes
+			}
+		}
+	}
+
+	open_panel = diplomatic_play
 	type = alert
 	color = red
 }
 
 secession_alert = {
-	script_context = player_country
+	script_context = player_diplomatic_play
 	texture = "gfx/interface/icons/alert_icons/secession.dds"
 
 	valid = {
-		has_any_secessionists_broken_out = yes
-	}
-
-	open_panel = politics
+		is_diplomatic_play_type = dp_secession
+		OR = {
+			initiator = {
+				is_local_player = yes
+			}
+			target = {
+				is_local_player = yes
+			}
+		}
+	}
+
+	open_panel = diplomatic_play
 	type = alert
 	color = red
 }
@@ -145,42 +171,114 @@

 	script_context = player_front
 	texture = "gfx/interface/icons/alert_icons/vulnerable_front.dds"
 
-    valid = {
-        is_vulnerable_front = scope:actor
-    }
+	valid = {
+		is_vulnerable_front = scope:actor
+		# Invasion fronts show `invasion` alert instead
+		NOT = {
+			exists = invasion
+		}
+	}
 
 	open_panel = front
 	type = alert
 	color = red
 }
 
+# Additional scopes for player_invasion:
+# 	scope:is_naval_invasion - if it's a naval invasion
+# 	scope:attacker - invading country
+# 	scope:defender - invaded country
+invasion = {
+	script_context = player_invasion
+	texture = "gfx/interface/icons/alert_icons/naval_invasion_alert.dds"
+
+	valid = {
+		scope:is_naval_invasion = no
+		scope:defender = scope:actor
+
+		# Show the alert only if front is vulnerable
+		front = {
+			is_vulnerable_front = scope:actor
+		}
+	}
+
+	open_panel = invasion
+	type = alert
+	color = red
+}
+
 naval_invasion = {
-	script_context = player_naval_invasion
+	script_context = player_invasion
 	texture = "gfx/interface/icons/alert_icons/naval_invasion_alert.dds"
 
-    valid = {
-		is_active = yes
-		naval_invasion_defender ?= scope:actor
-    }
-
-	open_panel = naval_invasion
+	valid = {
+		scope:is_naval_invasion = yes
+		scope:defender = scope:actor
+	}
+
+	open_panel = invasion
+	type = alert
+	color = red
+}
+
+stalled_invasion = {
+	script_context = player_invasion
+	texture = "gfx/interface/icons/alert_icons/naval_invasion_alert.dds"
+
+	valid = {
+		scope:is_naval_invasion = no
+		scope:attacker = scope:actor
+		is_invasion_stalled = yes
+	}
+
+	open_panel = invasion
 	type = alert
 	color = red
 }
 
 stalled_naval_invasion = {
-	script_context = player_naval_invasion
+	script_context = player_invasion
 	texture = "gfx/interface/icons/alert_icons/naval_invasion_alert.dds"
 
-    valid = {
-		is_active = yes
-		is_naval_invasion_stalled_due_to_orders = yes
-		naval_invasion_attacker ?= scope:actor
-    }
-
-	open_panel = naval_invasion
-	type = alert
-	color = red
+	valid = {
+		scope:is_naval_invasion = yes
+		scope:attacker = scope:actor
+		is_invasion_stalled = yes
```

## common/battle_conditions/00_battle_conditions.txt
```diff
--- 1.7.6/common/battle_conditions/00_battle_conditions.txt

+++ 1.10.6/common/battle_conditions/00_battle_conditions.txt

@@ -5,12 +5,12 @@

 		unit_morale_loss_mult = -1
 		battle_combat_width_mult = 10
 	}
-	
+
 	instant_switch = {
-		NOR = { 
+		NOR = {
 			has_battle_condition = battle_condition_panicked_retreat
 			has_battle_condition = battle_condition_controlled_retreat
-		}	
+		}
 		current_manpower > {
 			value = opposite_battle_side.current_manpower
 			multiply = {
@@ -36,7 +36,7 @@

 			}
 		}
 	}
-	
+
 	weight = 1
 }
 
@@ -50,10 +50,10 @@

 		unit_morale_loss_mult = 0.5
 		unit_recovery_rate_add = -0.5
 	}
-	
+
 	instant_switch = {
-		NOR = { 
-			has_battle_condition = battle_condition_controlled_retreat 
+		NOR = {
+			has_battle_condition = battle_condition_controlled_retreat
 			opposite_battle_side = {
 				has_battle_condition = battle_condition_panicked_retreat
 			}
@@ -77,7 +77,7 @@

 			}
 		}
 	}
-	
+
 	weight = 1
 }
 
@@ -89,10 +89,10 @@

 		unit_morale_damage_mult = -0.75
 		unit_recovery_rate_add = 0.25
 	}
-	
+
 	instant_switch = {
 		NOR = {
-			has_battle_condition = battle_condition_panicked_retreat 
+			has_battle_condition = battle_condition_panicked_retreat
 			opposite_battle_side = {
 				OR = {
 					has_battle_condition = battle_condition_panicked_retreat
@@ -100,7 +100,7 @@

 				}
 			}
 		}
-		scope:character ?= { 
+		scope:character ?= {
 			experience_level > 5
 		}
 		current_manpower < {
@@ -108,7 +108,7 @@

 			multiply = 0.2
 		}
 	}
-	
+
 	weight = {
 		add = 1
 		scope:character ?= {
@@ -125,12 +125,12 @@

 		unit_morale_loss_mult = -0.1
 		unit_army_defense_mult = 0.2
 	}
-	
+
 	possible = {
 		scope:is_advancing_side = no
 		exists = scope:character
-		scope:character = { 
-			has_role = general 
+		scope:character = {
+			has_role = general
 		}
 		NOT = { has_battle_condition = battle_condition_aggressive_maneuver }
 	}
@@ -169,12 +169,12 @@

 
 	possible = {
 		exists = scope:character
-		scope:character = { 
-			has_role = general 
+		scope:character = {
+			has_role = general
 		}
 		NOT = { has_battle_condition = battle_condition_blunder }
 	}
-	
+
 	weight = {
 		value = 1
 		multiply = {
@@ -197,17 +197,17 @@

 	possible = {
 		scope:is_advancing_side = yes
 		exists = scope:character
-		scope:character = { 
-			has_role = general 
-		}
-	}
-	
-	weight = {
-		value = 1
-		if = {
-			limit = {
-				scope:character = { 
-					has_trait = plains_commander 
+		scope:character = {
+			has_role = general
+		}
+	}
+
+	weight = {
+		value = 1
+		if = {
+			limit = {
+				scope:character = {
+					has_trait = plains_commander
 				}
 				province = { has_label = label_flat }
 			}
@@ -215,8 +215,8 @@

 		}
 		if = {
 			limit = {
-				scope:character = { 
-					has_trait = forest_commander 
+				scope:character = {
+					has_trait = forest_commander
 				}
 				province = { has_label = label_forested }
 			}
@@ -224,14 +224,14 @@

 		}
 		if = {
 			limit = {
-				scope:character = { 
-					has_trait = mountain_commander 
+				scope:character = {
+					has_trait = mountain_commander
 				}
 				province = { has_label = label_elevated }
 			}
 			add = 1
 		}
-		
+
 		multiply = {
 			value = 1
 			scope:character = {
@@ -264,11 +264,11 @@

 	possible = {
 		scope:is_advancing_side = no
 		exists = scope:character
-		scope:character = { 
-			has_role = general 
-		}
-	}
-	
+		scope:character = {
+			has_role = general
+		}
+	}
+
 	weight = {
 		value = 1
 		if = {
@@ -298,7 +298,7 @@

 			}
 			add = 2
 		}
-		
+
 		multiply = {
 			value = 1
 			scope:character = {
@@ -325,12 +325,12 @@

 	possible = {
 		scope:is_advancing_side = yes
```

## common/buildings/01_industry.txt
```diff
--- 1.7.6/common/buildings/01_industry.txt

+++ 1.10.6/common/buildings/01_industry.txt

@@ -2,12 +2,12 @@

 
 building_food_industry = {
 	building_group = bg_light_industry
-	texture = "gfx/interface/icons/building_icons/food_industry.dds"
-	city_type = city
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/food_industry.dds"
+	city_type = city
+	levels_per_mesh = 50
+
 	ai_nationalization_desire = -0.25 # AI is generally fine with privatizing consumer goods industries
-	
+
 	unlocking_technologies = {
 		manufacturies
 	}
@@ -27,12 +27,12 @@

 
 building_textile_mills = {
 	building_group = bg_light_industry
-	texture = "gfx/interface/icons/building_icons/textile_industry.dds"
-	city_type = city
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/textile_industry.dds"
+	city_type = city
+	levels_per_mesh = 50
+
 	ai_nationalization_desire = -0.25 # AI is generally fine with privatizing consumer goods industries
-	
+
 	unlocking_technologies = {
 		manufacturies
 	}
@@ -42,7 +42,7 @@

 		pmg_luxury_building_textile_mills
 		pmg_automation_building_textile_mills
 	}
-	
+
 	required_construction = construction_cost_high
 	ownership_type = self
 
@@ -51,12 +51,12 @@

 
 building_furniture_manufacturies = {
 	building_group = bg_light_industry
-	texture = "gfx/interface/icons/building_icons/furniture_manufacturies.dds"
-	city_type = city
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/furniture_manufacturies.dds"
+	city_type = city
+	levels_per_mesh = 50
+
 	ai_nationalization_desire = -0.25 # AI is generally fine with privatizing consumer goods industries
-	
+
 	unlocking_technologies = {
 		manufacturies
 	}
@@ -75,10 +75,10 @@

 
 building_glassworks = {
 	building_group = bg_light_industry
-	texture = "gfx/interface/icons/building_icons/glassworks.dds"
-	city_type = city
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/glassworks.dds"
+	city_type = city
+	levels_per_mesh = 50
+
 	unlocking_technologies = {
 		manufacturies
 	}
@@ -88,7 +88,7 @@

 		pmg_luxury_building_glassworks
 		pmg_glassblowing
 	}
-	
+
 	required_construction = construction_cost_high
 	ownership_type = self
 
@@ -97,16 +97,16 @@

 
 building_tooling_workshops = {
 	building_group = bg_light_industry
-	texture = "gfx/interface/icons/building_icons/tooling_workshops.dds"
-	
+	icon = "gfx/interface/icons/building_icons/tooling_workshops.dds"
+
 	ai_nationalization_desire = 0.25 # AI is a bit reluctant to privatize tools due to importance for construction etc
-	
+
 	unlocking_technologies = {
 		manufacturies
 	}
 
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_tooling_workshops
@@ -114,7 +114,7 @@

 	}
 
 	required_construction = construction_cost_high
-	
+
 	ai_value = 2000 # Tools are very important
 	ownership_type = self
 
@@ -123,22 +123,22 @@

 
 building_paper_mills = {
 	building_group = bg_light_industry
-	texture = "gfx/interface/icons/building_icons/paper_mills.dds"
-	
+	icon = "gfx/interface/icons/building_icons/paper_mills.dds"
+
 	ai_nationalization_desire = 0.25 # AI is a bit reluctant to privatize government goods
-	
+
 	unlocking_technologies = {
 		manufacturies
 	}
 
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_paper_mills
 		pmg_automation_building_paper_mills
 	}
-	
+
 	required_construction = construction_cost_high
 	ownership_type = self
 
@@ -147,14 +147,14 @@

 
 building_chemical_plants = {
 	building_group = bg_heavy_industry
-	texture = "gfx/interface/icons/building_icons/chemicals_industry.dds"
-	
+	icon = "gfx/interface/icons/building_icons/chemicals_industry.dds"
+
 	unlocking_technologies = {
 		intensive_agriculture
 	}
-	
-	city_type = city
-	levels_per_mesh = 5
+
+	city_type = city
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_fertilizer_production
@@ -164,10 +164,15 @@

 
 	possible = {
 		owner = {
-			NOT = { has_law = law_type:law_industry_banned }
-		}
-	}
-	
+			NOT = {
+				OR = {
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
+				}
+			}
+		}
+	}
+
 	ownership_type = self
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_heavy_industry.dds"
@@ -175,14 +180,14 @@

 
 building_explosives_factory = {
 	building_group = bg_heavy_industry
-	texture = "gfx/interface/icons/building_icons/explosives_factory.dds"
+	icon = "gfx/interface/icons/building_icons/explosives_factory.dds"
 
 	unlocking_technologies = {
 		intensive_agriculture
 	}
 
 	city_type = city
-	levels_per_mesh = 5
```

## common/buildings/02_agro.txt
```diff
--- 1.7.6/common/buildings/02_agro.txt

+++ 1.10.6/common/buildings/02_agro.txt

@@ -2,11 +2,11 @@

 
 building_rye_farm = {
 	building_group = bg_rye_farms
-	
-	texture = "gfx/interface/icons/building_icons/rye_farm.dds"
+
+	icon = "gfx/interface/icons/building_icons/rye_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -19,7 +19,7 @@

 	}
 
 	required_construction = construction_cost_low
-	
+
 	terrain_manipulator = farmland_rye
 	ownership_type = self
 
@@ -28,11 +28,11 @@

 
 building_wheat_farm = {
 	building_group = bg_wheat_farms
-	
-	texture = "gfx/interface/icons/building_icons/wheat_farm.dds"
+
+	icon = "gfx/interface/icons/building_icons/wheat_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -45,7 +45,7 @@

 	}
 
 	required_construction = construction_cost_low
-	
+
 	terrain_manipulator = farmland_wheat
 	ownership_type = self
 
@@ -54,11 +54,11 @@

 
 building_rice_farm = {
 	building_group = bg_rice_farms
-	
-	texture = "gfx/interface/icons/building_icons/rice_farm.dds"
+
+	icon = "gfx/interface/icons/building_icons/rice_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -71,7 +71,7 @@

 	}
 
 	required_construction = construction_cost_low
-	
+
 	terrain_manipulator = farmland_rice
 	ownership_type = self
 
@@ -80,16 +80,16 @@

 
 building_maize_farm = {
 	building_group = bg_maize_farms
-	
-	texture = "gfx/interface/icons/building_icons/maize_farm.dds"
+
+	icon = "gfx/interface/icons/building_icons/maize_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
 	}
-	
+
 	production_method_groups = {
 		pmg_base_building_maize_farm
 		pmg_secondary_building_maize_farm
@@ -97,7 +97,7 @@

 	}
 
 	required_construction = construction_cost_low
-	
+
 	terrain_manipulator = farmland_maize
 	ownership_type = self
 
@@ -106,11 +106,11 @@

 
 building_millet_farm = {
 	building_group = bg_millet_farms
-	
-	texture = "gfx/interface/icons/building_icons/millet_farm.dds"
+
+	icon = "gfx/interface/icons/building_icons/millet_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -123,7 +123,7 @@

 	}
 
 	required_construction = construction_cost_low
-	
+
 	terrain_manipulator = farmland_millet
 	ownership_type = self
 
@@ -133,10 +133,10 @@

 building_livestock_ranch = {
 	building_group = bg_livestock_ranches
 
-	texture = "gfx/interface/icons/building_icons/cattle_ranch.dds"
-	
+	icon = "gfx/interface/icons/building_icons/cattle_ranch.dds"
+
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -156,24 +156,3 @@

 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_farming.dds"
 }
-
-building_vineyard_plantation = {
-	building_group = bg_vineyard_plantations
-	texture = "gfx/interface/icons/building_icons/vineyards.dds"
-	required_construction = construction_cost_low
-
-	unlocking_technologies = {
-		enclosure
-	}
-
-	city_type = farm
-	levels_per_mesh = 5
-	
-	production_method_groups = {
-		pmg_base_building_vineyard_plantation
-		pmg_train_automation_building_vineyard_plantation
-	}
-	ownership_type = self
-
-	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_plantations.dds"
-}
```

## common/buildings/03_mines.txt
```diff
--- 1.7.6/common/buildings/03_mines.txt

+++ 1.10.6/common/buildings/03_mines.txt

@@ -1,8 +1,8 @@

 ﻿building_coal_mine = {
 	building_group = bg_coal_mining
-	texture = "gfx/interface/icons/building_icons/coal_mine.dds"
+	icon = "gfx/interface/icons/building_icons/coal_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 	unlocking_technologies = {
@@ -19,15 +19,15 @@

 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_mining.dds"
 }
- 
+
 building_iron_mine = {
 	building_group = bg_iron_mining
-	texture = "gfx/interface/icons/building_icons/iron_mine.dds"
+	icon = "gfx/interface/icons/building_icons/iron_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
-	
+
 	unlocking_technologies = {
 		shaft_mining
 	}
@@ -45,9 +45,9 @@

 
 building_lead_mine = {
 	building_group = bg_lead_mining
-	texture = "gfx/interface/icons/building_icons/lead_mine.dds"
+	icon = "gfx/interface/icons/building_icons/lead_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 	unlocking_technologies = {
@@ -67,9 +67,9 @@

 
 building_sulfur_mine = {
 	building_group = bg_sulfur_mining
-	texture = "gfx/interface/icons/building_icons/sulfur_mine.dds"
+	icon = "gfx/interface/icons/building_icons/sulfur_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 	unlocking_technologies = {
@@ -86,19 +86,19 @@

 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_mining.dds"
  }
- 
+
 building_gold_mine = {
 	building_group = bg_gold_mining
-	texture = "gfx/interface/icons/building_icons/gold_mine.dds"
+	icon = "gfx/interface/icons/building_icons/gold_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
-	
+
 	unlocking_technologies = {
 		prospecting
 	}
-	
+
 	ai_value = 5000 # Gold mines are very nice for minting revenue and guaranteed profits
 	ai_nationalization_desire = 1.0 # AI should be keen on nationalizing these
 
@@ -115,15 +115,15 @@

 
 building_gold_fields = {
 	building_group = bg_gold_fields
-	texture = "gfx/interface/icons/building_icons/gold_fields.dds"
+	icon = "gfx/interface/icons/building_icons/gold_fields.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	buildable = no
 	expandable = no
 	downsizeable = no
-	cannot_switch_owner = yes
+	can_switch_owner = no
 	terrain_manipulator = mining
-	
+
 	unlocking_technologies = {
 		prospecting
 	}
```

## common/buildings/04_plantations.txt
```diff
--- 1.7.6/common/buildings/04_plantations.txt

+++ 1.10.6/common/buildings/04_plantations.txt

@@ -2,16 +2,16 @@

 
 building_coffee_plantation = {
 	building_group = bg_coffee_plantations
-	texture = "gfx/interface/icons/building_icons/coffee_plantation.dds"
-	required_construction = construction_cost_low
-
-	unlocking_technologies = {
-		enclosure
-	}
-
-	city_type = farm
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/coffee_plantation.dds"
+	required_construction = construction_cost_low
+
+	unlocking_technologies = {
+		enclosure
+	}
+
+	city_type = farm
+	levels_per_mesh = 50
+
 	production_method_groups = {
 		pmg_base_building_coffee_plantation
 		pmg_train_automation_building_coffee_plantation
@@ -23,15 +23,15 @@

 
 building_cotton_plantation = {
 	building_group = bg_cotton_plantations
-	texture = "gfx/interface/icons/building_icons/cotton_plantation.dds"
-	required_construction = construction_cost_low
-
-	unlocking_technologies = {
-		enclosure
-	}
-
-	city_type = farm
-	levels_per_mesh = 5
+	icon = "gfx/interface/icons/building_icons/cotton_plantation.dds"
+	required_construction = construction_cost_low
+
+	unlocking_technologies = {
+		enclosure
+	}
+
+	city_type = farm
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_cotton_plantation
@@ -40,20 +40,34 @@

 	ownership_type = self
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_plantations.dds"
+
+	ai_value = {
+		value = 1000
+
+		if = { # British dictates
+			limit = {
+				owner = {
+					has_journal_entry = je_british_dictate_plantations
+					var:dictate_plantation_type ?= 4
+				}
+			}
+			add = 2000
+		}
+	}
 }
 
 building_dye_plantation = {
 	building_group = bg_dye_plantations
-	texture = "gfx/interface/icons/building_icons/dye_plantation.dds"
-	required_construction = construction_cost_low
-
-	unlocking_technologies = {
-		enclosure
-	}
-
-	city_type = farm
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/dye_plantation.dds"
+	required_construction = construction_cost_low
+
+	unlocking_technologies = {
+		enclosure
+	}
+
+	city_type = farm
+	levels_per_mesh = 50
+
 	production_method_groups = {
 		pmg_base_building_dye_plantation
 		pmg_train_automation_building_dye_plantation
@@ -61,48 +75,76 @@

 	ownership_type = self
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_plantations.dds"
+
+	ai_value = {
+		value = 1000
+
+		if = { # British dictates
+			limit = {
+				owner = {
+					has_journal_entry = je_british_dictate_plantations
+					var:dictate_plantation_type ?= 3
+				}
+			}
+			add = 2000
+		}
+	}
 }
 
 building_opium_plantation = {
 	building_group = bg_opium_plantations
-	texture = "gfx/interface/icons/building_icons/opium_plantation.dds"
-	required_construction = construction_cost_low
-
-	unlocking_technologies = {
-		enclosure
-	}
-
-	city_type = farm
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/opium_plantation.dds"
+	required_construction = construction_cost_low
+
+	unlocking_technologies = {
+		enclosure
+	}
+
+	city_type = farm
+	levels_per_mesh = 50
+
 	production_method_groups = {
 		pmg_base_building_opium_plantation
 		pmg_train_automation_building_opium_plantation
 	}
-	
+
 	can_build_government = {
 		owner = { NOT = { is_banning_goods = g:opium } }
 	}
 	can_build_private = {
 		owner = { NOT = { is_banning_goods = g:opium } }
-	}	
-	ownership_type = self
-
-	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_plantations.dds"
+	}
+	ownership_type = self
+
+	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_plantations.dds"
+
+	ai_value = {
+		value = 1000
+
+		if = { # British dictates
+			limit = {
+				owner = {
+					has_journal_entry = je_british_dictate_plantations
+					var:dictate_plantation_type ?= 1
+				}
+			}
+			add = 2000
+		}
+	}
 }
 
 building_tea_plantation = {
 	building_group = bg_tea_plantations
-	texture = "gfx/interface/icons/building_icons/tea_plantation.dds"
-	required_construction = construction_cost_low
-
-	unlocking_technologies = {
-		enclosure
-	}
-
-	city_type = farm
-	levels_per_mesh = 5
-	
+	icon = "gfx/interface/icons/building_icons/tea_plantation.dds"
+	required_construction = construction_cost_low
+
+	unlocking_technologies = {
+		enclosure
+	}
+
+	city_type = farm
+	levels_per_mesh = 50
+
 	production_method_groups = {
 		pmg_base_building_tea_plantation
```

## common/buildings/05_military.txt
```diff
--- 1.7.6/common/buildings/05_military.txt

+++ 1.10.6/common/buildings/05_military.txt

@@ -3,12 +3,12 @@

 building_barracks = {
 	building_group = bg_army
 	recruits_combat_units = yes
-	texture = "gfx/interface/icons/building_icons/building_barracks.dds"
+	icon = "gfx/interface/icons/building_icons/building_barracks.dds"
 	city_type = city
-	
+
 	has_max_level = yes
-	
-	levels_per_mesh = 25
+
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		standing_army
@@ -28,15 +28,15 @@

 	buildable = no
 	expandable = no
 	downsizeable = no
-	
-	has_max_level = yes	
+
+	has_max_level = yes
 
 	levels_per_mesh = 0
 	residence_points_per_level = 0
 	city_type = none
 
 	recruits_combat_units = yes
-	texture = "gfx/interface/icons/building_icons/building_conscription_center.dds"
+	icon = "gfx/interface/icons/building_icons/building_conscription_center.dds"
 
 	production_method_groups = {
 		pmg_training_conscription
@@ -49,22 +49,22 @@

 	building_group = bg_navy
 	recruits_combat_units = yes
 	city_type = port
-	levels_per_mesh = 25
-	
+	levels_per_mesh = 1
+
 	has_max_level = yes
-	
-	texture = "gfx/interface/icons/building_icons/naval_base.dds"
+
+	icon = "gfx/interface/icons/building_icons/naval_base.dds"
 	naval = yes
 	unlocking_technologies = { admiralty }
-	
+
 	production_method_groups = {
 		pmg_naval_theory
 	}
-	
+
 	required_construction = construction_cost_very_low
-	
+
 	# Can only build naval bases on the coast
-	possible = {
+	potential = {
 		is_coastal = yes
 	}
 
```

## common/buildings/06_urban_center.txt
```diff
--- 1.7.6/common/buildings/06_urban_center.txt

+++ 1.10.6/common/buildings/06_urban_center.txt

@@ -2,28 +2,28 @@

 
 building_urban_center = {
 	building_group = bg_service
-	texture = "gfx/interface/icons/building_icons/urban_center.dds"
+	icon = "gfx/interface/icons/building_icons/urban_center.dds"
 	city_type = city
 	residence_points_per_level = 0
-	
-	unlocking_technologies = { 
+
+	unlocking_technologies = {
 		urbanization
 	}
-	
+
 	production_method_groups = {
 		pmg_amenities
 		pmg_street_lighting
 		pmg_public_transport
 		pmg_urban_clergy
 	}
-	
+
 	buildable = no
 	expandable = no
 	downsizeable = no
-	cannot_switch_owner = yes
-	
+	can_switch_owner = no
+
 	terrain_manipulator = urban_city
-	
+
 	ownership_type = self
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
@@ -33,8 +33,8 @@

 	building_group = bg_arts
 
 	city_type = city
-	
-	levels_per_mesh = 5
+
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		romanticism
@@ -45,39 +45,69 @@

 		pmg_ownership_building_arts_academy
 		pmg_principle_freedom_of_movement_3
 	}
-	
-	texture = "gfx/interface/icons/building_icons/building_arts_academy.dds"
+
+	icon = "gfx/interface/icons/building_icons/building_arts_academy.dds"
 
 	required_construction = construction_cost_medium
-	
+
 	ownership_type = self
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
+	ai_value = {
+		value = 1000
+		if = { # AI Metternich really wants arts academies
+			limit = {
+				owner ?= {
+					c:AUS ?= this
+					has_journal_entry = je_metternich
+				}
+			}
+            add = 500
+		}
+	}
 }
 
 building_power_plant = {
 	building_group = bg_power
-	texture = "gfx/interface/icons/building_icons/power_plant.dds"
-	levels_per_mesh = 5
+	icon = "gfx/interface/icons/building_icons/power_plant.dds"
+	levels_per_mesh = 50
 
 	city_type = city
-	
-	unlocking_technologies = { 
-		electrical_generation 
+
+	unlocking_technologies = {
+		electrical_generation
 	}
 
 	production_method_groups = {
 		pmg_base_building_power_plant
 	}
-	
-	required_construction = construction_cost_very_high
+
+	required_construction = construction_cost_medium
+
+	ai_value = {
+		value = 1000
+
+		# Need 1 level of Power Plants everywhere as its a local good and a prerequisite to enabling electricity PMs to begin with
+		if = {
+			limit = {
+				NOR = {
+					has_building = building_power_plant
+					any_scope_building = {
+						is_building_type = building_power_plant
+						is_under_construction = yes
+					}
+				}
+			}
+			add = 4000
+		}
+	}
 
 	possible = {
 		owner = {
-			NOT = { has_law = law_type:law_industry_banned } 
+			NOT = { has_law_or_variant = law_type:law_industry_banned }
 		}
 	}
-	
+
 	ownership_type = self
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
```

## common/buildings/07_government.txt
```diff
--- 1.7.6/common/buildings/07_government.txt

+++ 1.10.6/common/buildings/07_government.txt

@@ -1,35 +1,9 @@

 ﻿############ GOVERNMENT BUILDINGS
-building_port = {
-	building_group = bg_public_infrastructure
-	city_type = port
-	texture = "gfx/interface/icons/building_icons/building_port.dds"
-
-	has_max_level = yes
-	ignore_stateregion_max_level = yes
-	port = yes
-
-	unlocking_technologies = { navigation }
-
-	production_method_groups = {
-		pmg_base_building_port
-	}
-
-	required_construction = construction_cost_medium
-
-	terrain_manipulator = urban_port
-	
-	possible = {
-		is_coastal = yes
-	}
-
-	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
-}
-
 building_government_administration = {
 	building_group = bg_bureaucracy
 	city_type = city
 
-	levels_per_mesh = 10
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		tech_bureaucracy
@@ -51,9 +25,9 @@

 		pmg_government_administration_religious_administration
 	}
 
-	texture = "gfx/interface/icons/building_icons/building_government_administration.dds"
+	icon = "gfx/interface/icons/building_icons/building_government_administration.dds"
 
-	required_construction = construction_cost_medium
+	required_construction = construction_cost_very_low
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
 }
@@ -64,7 +38,7 @@

 
 	city_type = city
 
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		academia
@@ -76,11 +50,36 @@

 		pmg_principle_freedom_of_movement_3
 	}
 
-	texture = "gfx/interface/icons/building_icons/building_university.dds"
+	icon = "gfx/interface/icons/building_icons/building_university.dds"
 
 	required_construction = construction_cost_medium
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
+
+	ai_value = {
+		value = 1000
+
+		if = { # British dictates
+			limit = {
+				owner = {
+					has_journal_entry = je_british_dictate_universities
+				}
+				OR = {
+					state_region = s:STATE_WEST_BENGAL
+					state_region = s:STATE_BOMBAY
+					state_region = s:STATE_MADRAS
+				}
+				NOR = {
+					has_building = building_university
+					any_scope_building = {
+						is_building_type = building_university
+						level > 3
+					}
+				}
+			}
+			add = 2000
+		}
+	}
 }
 
 building_skyscraper = {
@@ -93,9 +92,6 @@

 
 	enable_air_connection = yes
 
-	override_centerpiece_mesh = yes
-	centerpiece_mesh_weight = 2
-
 	expandable = no
 
 	downsizeable = no
@@ -105,7 +101,7 @@

 		pmg_airship_mooring_post
 	}
 
-	texture = "gfx/interface/icons/building_icons/skyscraper.dds"
+	icon = "gfx/interface/icons/building_icons/skyscraper.dds"
 
 	required_construction = construction_cost_monument
 
@@ -117,9 +113,9 @@

 	}
 	can_build_private = {
 		always = no
-	}	
-	
-	ai_value = 10000
+	}
+
+	ai_value = 50000
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
 }
```

## common/buildings/08_monuments.txt
```diff
--- 1.7.6/common/buildings/08_monuments.txt

+++ 1.10.6/common/buildings/08_monuments.txt

@@ -1,34 +1,34 @@

 ﻿building_eiffel_tower = {
 	building_group = bg_monuments
-	texture = "gfx/interface/icons/building_icons/building_eiffel_tower.dds"
+	icon = "gfx/interface/icons/building_icons/building_eiffel_tower.dds"
 	expandable = no
 	downsizeable = no
 	unique = yes
 	locator = "eiffel_tower_locator"
-	
+
 	entity_not_constructed = { }
 	entity_under_construction = { "building_construction_skyscraper_entity" }
 	entity_constructed = { "wonder_eiffel_tower_01_entity"}
-	
+
 	city_gfx_interactions = {
 		clear_size_area = yes
 		size = 3
 	}
-	
+
 	production_method_groups = {
 		pmg_base_building_eiffel_tower
 	}
 
-	unlocking_technologies = { 
-		steel_frame_buildings 
-	}
-	
-	required_construction = construction_cost_monument
-	
-	possible = {
+	unlocking_technologies = {
+		steel_frame_buildings
+	}
+
+	required_construction = construction_cost_monument
+
+	potential = {
 		state_region = s:STATE_ILE_DE_FRANCE
 	}
-	
+
 	ai_value = 10000
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
@@ -36,30 +36,30 @@

 
 building_angkor_wat = {
 	building_group = bg_monuments
-	texture = "gfx/interface/icons/building_icons/angkor_wat.dds"
+	icon = "gfx/interface/icons/building_icons/angkor_wat.dds"
 	expandable = no
 	buildable = no
 	downsizeable = no
 	unique = yes
 	locator = "angkor_wat_locator"
-	
+
 	entity_not_constructed = { }
 	entity_under_construction = { "building_construction_3x3_entity" }
 	entity_constructed = { "wonder_angkorwat_01_entity"}
-	
+
 	city_gfx_interactions = {
 		clear_size_area = yes
 		size = 5
 	}
-	
+
 	production_method_groups = {
 		pmg_base_building_angkor_wat
 	}
-	
-	possible = {
+
+	potential = {
 		state_region = s:STATE_CAMBODIA
 	}
-	
+
 	required_construction = construction_cost_monument
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
@@ -67,31 +67,31 @@

 
 building_big_ben = {
 	building_group = bg_monuments
-	texture = "gfx/interface/icons/building_icons/big_ben.dds"
+	icon = "gfx/interface/icons/building_icons/big_ben.dds"
 	expandable = no
 	downsizeable = no
 	unique = yes
 	locator = "big_ben_locator"
-	
+
 	entity_not_constructed = { }
 	entity_under_construction = { "building_construction_2x2_entity" }
 	entity_constructed = { "wonder_big_ben_01_entity"}
-	
+
 	city_gfx_interactions = {
 		clear_size_area = yes
 		size = 2
 	}
-	
+
 	production_method_groups = {
 		pmg_base_building_big_ben
 	}
-	
-	required_construction = construction_cost_monument
-	
-	possible = {
+
+	required_construction = construction_cost_monument
+
+	potential = {
 		state_region = s:STATE_HOME_COUNTIES
 	}
-	
+
 	ai_value = 10000
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
@@ -99,30 +99,30 @@

 
 building_forbidden_city = {
 	building_group = bg_monuments
-	texture = "gfx/interface/icons/building_icons/forbidden_city.dds"
+	icon = "gfx/interface/icons/building_icons/forbidden_city.dds"
 	expandable = no
 	buildable = no
 	downsizeable = no
 	unique = yes
 	locator = "forbidden_city_locator"
-	
+
 	entity_not_constructed = { }
 	entity_under_construction = { "building_construction_3x3_entity" }
 	entity_constructed = { "wonder_forbidden_city_01_entity"}
-	
-	city_gfx_interactions = {
-		clear_size_area = yes
-		size = 4
-	}
-	
+
+	city_gfx_interactions = {
+		clear_size_area = yes
+		size = 4
+	}
+
 	production_method_groups = {
 		pmg_base_building_forbidden_city
 	}
-	
-	possible = {
+
+	potential = {
 		state_region = s:STATE_BEIJING
 	}
-	
+
 	required_construction = construction_cost_monument
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
@@ -130,494 +130,494 @@

 
 building_hagia_sophia = {
 	building_group = bg_monuments
-	texture = "gfx/interface/icons/building_icons/hagia_sophia.dds"
+	icon = "gfx/interface/icons/building_icons/hagia_sophia.dds"
 	expandable = no
 	buildable = no
 	downsizeable = no
 	unique = yes
 	locator = "hagia_sophia_locator"
-	
-	entity_not_constructed = { }
-	entity_under_construction = { "building_construction_3x3_entity" }
-	entity_constructed = { "wonder_hagia_sophia_01_entity"}
-	
+
+	entity_not_constructed = { }
+	entity_under_construction = { "building_construction_3x3_entity" }
+	entity_constructed = { "wonder_hagia_sophia_02_entity"}
+
+	city_gfx_interactions = {
+		clear_size_area = yes
+		size = 4
+	}
+
+	production_method_groups = {
+		pmg_base_building_hagia_sophia
+	}
+
```

## common/buildings/09_misc_resource.txt
```diff
--- 1.7.6/common/buildings/09_misc_resource.txt

+++ 1.10.6/common/buildings/09_misc_resource.txt

@@ -1,10 +1,10 @@

 ﻿building_logging_camp = {
 	building_group = bg_logging
-	texture = "gfx/interface/icons/building_icons/logging_camp.dds"
+	icon = "gfx/interface/icons/building_icons/logging_camp.dds"
 	city_type = wood
 	required_construction = construction_cost_low
 	terrain_manipulator = forestry
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_logging_camp
@@ -19,9 +19,9 @@

 
 building_rubber_plantation = {
 	building_group = bg_rubber
-	texture = "gfx/interface/icons/building_icons/rubber_lodge.dds"
+	icon = "gfx/interface/icons/building_icons/rubber_lodge.dds"
 	required_construction = construction_cost_low
-	
+
 	terrain_manipulator = forestry
 
 	unlocking_technologies = {
@@ -29,8 +29,8 @@

 	}
 
 	city_type = wood
-	levels_per_mesh = 5
-	
+	levels_per_mesh = 50
+
 	production_method_groups = {
 		pmg_base_building_rubber_plantation
 		pmg_train_automation_building_rubber_plantation
@@ -42,16 +42,17 @@

 
 building_fishing_wharf = {
 	building_group = bg_fishing
-	texture = "gfx/interface/icons/building_icons/fishing_wharf.dds"
+	icon = "gfx/interface/icons/building_icons/fishing_wharf.dds"
 	city_type = port
+	levels_per_mesh = 1
 	required_construction = construction_cost_low
 
 	production_method_groups = {
 		pmg_base_building_fishing_wharf
 		pmg_refrigeration_building_fishing_wharf
 	}
-	
-	possible = {
+
+	potential = {
 		is_sea_adjacent = yes
 	}
 	ownership_type = self
@@ -61,10 +62,11 @@

 
 building_whaling_station = {
 	building_group = bg_whaling
-	texture = "gfx/interface/icons/building_icons/whaling_station.dds"
+	icon = "gfx/interface/icons/building_icons/whaling_station.dds"
 	city_type = port
+	levels_per_mesh = 1
 	required_construction = construction_cost_low
-	
+
 	unlocking_technologies = {
 		navigation
 	}
@@ -73,8 +75,8 @@

 		pmg_base_building_whaling_station
 		pmg_refrigeration_building_whaling_station
 	}
-	
-	possible = {
+
+	potential = {
 		is_sea_adjacent = yes
 	}
 	ownership_type = self
@@ -85,15 +87,15 @@

 
 building_oil_rig = {
 	building_group = bg_oil_extraction
-	texture = "gfx/interface/icons/building_icons/oil_rig.dds"
+	icon = "gfx/interface/icons/building_icons/oil_rig.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 
 	unlocking_technologies = {
 		pumpjacks
 	}
-	
+
 	production_method_groups = {
 		pmg_base_building_oil_rig
 		pmg_transportation_building_oil_rig
```

## common/buildings/10_canals.txt
```diff
--- 1.7.6/common/buildings/10_canals.txt

+++ 1.10.6/common/buildings/10_canals.txt

@@ -1,12 +1,34 @@

 ﻿building_suez_canal = {
 	building_group = bg_canals
-	texture = "gfx/interface/icons/building_icons/suez_canal.dds"
+	icon = "gfx/interface/icons/building_icons/suez_canal.dds"
 	canal = canal_suez
 	expandable = no
 	downsizeable = no
 	unique = yes
 	required_construction = construction_cost_canal
-	
+
+	ai_value = 50000 # Canals are very important
+
+	unlocking_technologies = {
+		colonization
+	}
+
+	potential = {
+		state_region = s:STATE_SINAI
+	}
+
+	possible = {
+		owner = {
+			OR = {
+				owns_treaty_port_in = STATE_SINAI
+				owns_entire_state_region = STATE_SINAI
+			}
+			custom_tooltip = {
+				text = suez_survey_complete_tooltip
+				has_variable = suez_survey_complete
+			}
+		}
+	}
 
 	entity_not_constructed = { }
 	entity_under_construction = { "canal_suezcanal_under_construction_01_entity" }
@@ -27,13 +49,36 @@

 
 building_panama_canal = {
 	building_group = bg_canals
-	texture = "gfx/interface/icons/building_icons/panama_canal.dds"
+	icon = "gfx/interface/icons/building_icons/panama_canal.dds"
 	canal = canal_panama
 	expandable = no
 	downsizeable = no
 	unique = yes
 	required_construction = construction_cost_canal
-	
+
+	ai_value = 50000 # Canals are very important
+
+	unlocking_technologies = {
+		civilizing_mission
+	}
+
+	potential = {
+		state_region = s:STATE_PANAMA
+	}
+
+	possible = {
+		owner = {
+			OR = {
+				owns_treaty_port_in = STATE_PANAMA
+				owns_entire_state_region = STATE_PANAMA
+			}
+			custom_tooltip = {
+				text = panama_survey_complete_tooltip
+				has_variable = panama_survey_complete
+			}
+		}
+	}
+
 	entity_not_constructed = { }
 	entity_under_construction = { "canal_panamacanal_under_construction_01_entity" }
 	entity_constructed = { "canal_panamacanal_01_entity" }
```

## common/buildings/11_private_infrastructure.txt
```diff
--- 1.7.6/common/buildings/11_private_infrastructure.txt

+++ 1.10.6/common/buildings/11_private_infrastructure.txt

@@ -1,11 +1,38 @@

 ﻿############ PRIVATE INFRASTRUCTURE
 
+building_port = {
+	building_group = bg_private_infrastructure
+	city_type = port
+	levels_per_mesh = 1
+	icon = "gfx/interface/icons/building_icons/building_port.dds"
+
+	port = yes
+
+	unlocking_technologies = { navigation }
+
+	production_method_groups = {
+		pmg_base_building_port
+	}
+
+	required_construction = construction_cost_medium
+
+	terrain_manipulator = urban_port
+
+	potential = {
+		is_coastal = yes
+	}
+
+	ownership_type = self
+
+	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_monuments.dds"
+}
+
 building_railway = {
-	building_group = bg_private_infrastructure	
-	texture = "gfx/interface/icons/building_icons/building_railway.dds"
-	
+	building_group = bg_private_infrastructure
+	icon = "gfx/interface/icons/building_icons/building_railway.dds"
+
 	ai_nationalization_desire = 0.5 # AI is reluctant to privatize railways since they are likely to need subsidies anyway
-	
+
 	unlocking_technologies = {
 		railways
 	}
@@ -16,7 +43,7 @@

 	}
 
 	required_construction = construction_cost_very_high
-	
+
 	ai_value = {
 		value = 2000 # Railways are important
 
@@ -24,9 +51,6 @@

 			limit = {
 				owner = {
 					has_journal_entry = je_trans_siberian_railway
-				}
-				NOT = {
-					has_building = building_railway
 				}
 				OR = {
 					state_region = s:STATE_MOSCOW
@@ -48,8 +72,93 @@

 					state_region = s:STATE_AMUR
 					state_region = s:STATE_OUTER_MANCHURIA
 				}
+				NOR = {
+					has_building = building_railway
+					any_scope_building = {
+						is_building_type = building_railway
+						is_under_construction = yes
+					}
+				}
 			}
 			add = 10000
+		}
+		else_if = { # Shinkansen, my beloved
+			limit = {
+				owner = {
+					has_journal_entry = je_meiji_economy
+				}
+				is_incorporated = yes # Japan proper
+				NOR = {
+					has_building = building_railway
+					any_scope_building = {
+						is_building_type = building_railway
+						is_under_construction = yes
+					}
+				}
+			}
+			add = 10000
+		}
+		else_if = { # Trans-Continental Railways
+			limit = {
+				owner = {
+					has_journal_entry = je_trans_continental_railway
+				}
+				OR = {
+					state_region = s:STATE_NEBRASKA
+					state_region = s:STATE_WYOMING
+					state_region = s:STATE_UTAH
+					state_region = s:STATE_NEVADA
+					state_region = s:STATE_CALIFORNIA
+				}
+				NOR = {
+					has_building = building_railway
+					any_scope_building = {
+						is_building_type = building_railway
+						is_under_construction = yes
+					}
+				}
+			}
+			add = 10000
+		}
+		else_if = { # Canadian Pacific Highway
+			limit = {
+				owner = {
+					has_journal_entry = je_canada_pacific_railway
+				}
+				OR = {
+					state_region = s:STATE_QUEBEC
+					state_region = s:STATE_BRITISH_COLUMBIA
+					state_region = s:STATE_ONTARIO
+					state_region = s:STATE_ALBERTA
+					state_region = s:STATE_SASKATCHEWAN
+					state_region = s:STATE_MANITOBA
+				}
+				NOR = {
+					has_building = building_railway
+					any_scope_building = {
+						is_building_type = building_railway
+						is_under_construction = yes
+					}
+				}
+			}
+			add = 10000
+		}
+		else_if = { # AI Metternich wants railways
+			limit = {
+				owner ?= {
+					c:AUS ?= this
+					has_journal_entry = je_metternich
+				}
+				is_incorporated = yes
+				NOR = {
+					has_building = building_railway
+					any_scope_building = {
+						is_building_type = building_railway
+						is_under_construction = yes
+					}
+				}
+			}
+            add = 10000
 		}
 
 		if = { # Manchurian Railway
@@ -61,8 +170,8 @@

 				}
 				any_scope_building = {
 					is_building_type = building_railway
-					levels_owned_by_country = {  
-						target = c:RUS  
+					levels_owned_by_country = {
+						target = c:RUS
 						value  < 1
 					}
 				}
@@ -70,8 +179,8 @@

 			add = 10000
 		}
 	}
-	
-	should_auto_expand = { 
+
+	should_auto_expand = {
 		occupancy >= 0.8
 		OR = {
 			cash_reserves_ratio > 0.5
@@ -79,11 +188,13 @@

 		}
 		OR = {
 			state = {
-				sg:transportation = { 
-					state_goods_pricier > 0.5 
-				}
-			}
-			state.market_access < 1
+				sg:transportation = {
+					state_goods_pricier > 0.5
+				}
+			}
+			state = {
+				infrastructure_delta <= -20
+			}
 		}
 		NOT = { is_under_construction = yes }
 
@@ -96,22 +207,28 @@

```

## common/buildings/12_subsistence.txt
```diff
--- 1.7.6/common/buildings/12_subsistence.txt

+++ 1.10.6/common/buildings/12_subsistence.txt

@@ -2,37 +2,39 @@

 
 building_subsistence_farms = {
 	building_group = bg_subsistence_agriculture
-	texture = "gfx/interface/icons/building_icons/building_subsistence_farm.dds"
+	icon = "gfx/interface/icons/building_icons/building_subsistence_farm_grain.dds"
 
 	production_method_groups = {
 		pmg_base_building_subsistence_farms
 		pmg_home_workshops_building_subsistence_farms
 		pmg_serfdom_building_subsistence_farms
 	}
-	
+
 	buildable = no
 	expandable = no
 	downsizeable = no
 	min_raise_to_hire = 0.30
 	slaves_role = peasants
 	ownership_type = self
+	can_switch_owner = no
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_farming.dds"
 }
 
 building_subsistence_orchards = {
 	building_group = bg_subsistence_agriculture
-	texture = "gfx/interface/icons/building_icons/building_subsistence_farm.dds"
+	icon = "gfx/interface/icons/building_icons/building_subsistence_farm_fruit.dds"
 
 	production_method_groups = {
 		pmg_base_building_subsistence_orchards
 		pmg_home_workshops_building_subsistence_orchards
 		pmg_serfdom_building_subsistence_orchards
 	}
-	
+
 	buildable = no
 	expandable = no
 	downsizeable = no
+	can_switch_owner = no
 	min_raise_to_hire = 0.30
 	slaves_role = peasants
 	ownership_type = self
@@ -41,18 +43,19 @@

 }
 
 building_subsistence_pastures = {
-	building_group = bg_subsistence_agriculture
-	texture = "gfx/interface/icons/building_icons/building_subsistence_farm.dds"
+	building_group = bg_subsistence_ranching
+	icon = "gfx/interface/icons/building_icons/building_subsistence_farm_meat.dds"
 
 	production_method_groups = {
 		pmg_base_building_subsistence_pastures
 		pmg_home_workshops_building_subsistence_pastures
 		pmg_serfdom_building_subsistence_pastures
 	}
-	
+
 	buildable = no
 	expandable = no
 	downsizeable = no
+	can_switch_owner = no
 	min_raise_to_hire = 0.30
 	slaves_role = peasants
 	ownership_type = self
@@ -62,17 +65,18 @@

 
 building_subsistence_fishing_villages = {
 	building_group = bg_subsistence_agriculture
-	texture = "gfx/interface/icons/building_icons/building_subsistence_farm.dds"
+	icon = "gfx/interface/icons/building_icons/building_subsistence_farm_fish.dds"
 
 	production_method_groups = {
 		pmg_base_building_subsistence_fishing_villages
 		pmg_home_workshops_building_subsistence_fishing_villages
 		pmg_serfdom_building_subsistence_fishing_villages
 	}
-	
+
 	buildable = no
 	expandable = no
 	downsizeable = no
+	can_switch_owner = no
 	min_raise_to_hire = 0.30
 	slaves_role = peasants
 	ownership_type = self
@@ -82,17 +86,18 @@

 
 building_subsistence_rice_paddies = {
 	building_group = bg_subsistence_agriculture
-	texture = "gfx/interface/icons/building_icons/building_subsistence_farm.dds"
+	icon = "gfx/interface/icons/building_icons/building_subsistence_farm_rice.dds"
 
 	production_method_groups = {
 		pmg_base_building_subsistence_rice_paddies
 		pmg_home_workshops_building_subsistence_rice_paddies
 		pmg_serfdom_building_subsistence_rice_paddies
 	}
-	
+
 	buildable = no
 	expandable = no
 	downsizeable = no
+	can_switch_owner = no
 	min_raise_to_hire = 0.30
 	slaves_role = peasants
 	ownership_type = self
```

## common/buildings/13_construction.txt
```diff
--- 1.7.6/common/buildings/13_construction.txt

+++ 1.10.6/common/buildings/13_construction.txt

@@ -2,12 +2,12 @@

 
 building_construction_sector = {
 	building_group = bg_construction
-	texture = "gfx/interface/icons/building_icons/construction_camp.dds"
+	icon = "gfx/interface/icons/building_icons/construction_camp.dds"
 	city_type = city
-	levels_per_mesh = 5
-	
+	levels_per_mesh = 50
+
 	has_max_level = yes
-	
+
 	required_construction = construction_cost_very_low
 	unlocking_technologies = {
 		urbanization
@@ -15,7 +15,7 @@

 	production_method_groups = {
 		pmg_base_building_construction_sector
 	}
-	
+
 	ai_value = 1000 # Construction sector should generally be preferred over other equal-priority spending items
 
 	background = "gfx/interface/icons/building_icons/backgrounds/building_panel_bg_farming.dds"
```

## common/building_groups/00_building_groups.txt
```diff
--- 1.7.6/common/building_groups/00_building_groups.txt

+++ 1.10.6/common/building_groups/00_building_groups.txt

@@ -13,7 +13,7 @@

 #										If unspecified, will return first non-default land usage type found in parent building group tree.
 # cash_reserves_max = number			Maximum amount of £ (per level) that buildings in this group can store into their cash reserves. If unspecified or set to 0, it will use the value from the parent group. Default 0
 # inheritable_construction =  yes/no	If yes, a construction of this building group will survive a state changing hands or a split state merging
-# stateregion_max_level = yes/no		If yes, any building types in this group with the has_max_level property will consider its level restrictions on state-region rather than state level	
+# stateregion_max_level = yes/no		If yes, any building types in this group with the has_max_level property will consider its level restrictions on state-region rather than state level
 # urbanization = number					The amount of urbanization buildings in this group provides per level
 # should_auto_expand = trigger			Under which condition buildings in this group should auto-expand if auto-expand is toggled on (trigger on more specific group or building type overrides)
 # 										If this trigger has any contents at all, the game will think the building is potentially auto-expandable, so do not write triggers that can never evaluate to true here
@@ -22,22 +22,22 @@

 # proportionality_limit = X				How high is the building's tolerance for pop types being out of proportion? default NDefines::NEconomy::EMPLOYMENT_PROPORTIONALITY_LIMIT)
 # hires_unemployed_only = yes			If yes, buildings in this group may only hire from the unemployment pool. Default no.
 # is_shown_in_outliner = yes			If no, buildingtypes in this group will not show up in the outliner, this is for special stuff like the monuments
+# subsidized = yes						If yes, buildings of this group will by default start the game subsidized (has no effect after campaign start)
 # Manufacturing
 
 bg_manufacturing = {
 	category = urban
 
 	always_possible = yes
-	
+
 	economy_of_scale = yes
-	
-	cash_reserves_max = 25000
-	
-	should_auto_expand = { 
-		default_auto_expand_rule = yes
-	}
-	
-	economy_of_scale_ai_factor = 2.0
+
+	cash_reserves_max = 25000
+
+	should_auto_expand = {
+		default_auto_expand_rule = yes
+	}
+
 	foreign_investment_ai_factor = 0.25
 }
 
@@ -45,535 +45,530 @@

 	parent_group = bg_manufacturing
 
 	lens = light_industry
+
+	urbanization = 20
+	economy_of_scale_ai_factor = 3.0
+	infrastructure_usage_per_level = 2
 	
+	construction_efficiency_modifier = yes
+}
+
+bg_heavy_industry = {
+	parent_group = bg_manufacturing
+
+	lens = heavy_industry
+
+	urbanization = 20
+	economy_of_scale_ai_factor = 5.0
+	infrastructure_usage_per_level = 3
+	
+	construction_efficiency_modifier = yes
+}
+
+bg_shipyards = {
+	parent_group = bg_heavy_industry
+
+	urbanization = 20
+	infrastructure_usage_per_level = 1
+}
+
+bg_military_shipyards = {
+	parent_group = bg_heavy_industry
+
 	urbanization = 20
 	infrastructure_usage_per_level = 2
 }
 
-bg_heavy_industry = {
-	parent_group = bg_manufacturing
-
-	lens = heavy_industry
+bg_artillery_foundries = {
+	parent_group = bg_heavy_industry
+
+	urbanization = 20
+	economy_of_scale_ai_factor = 5.0
+	infrastructure_usage_per_level = 2
+}
+
+bg_arms_industries = {
+	parent_group = bg_light_industry
+
+	urbanization = 20
+	economy_of_scale_ai_factor = 5.0
+	infrastructure_usage_per_level = 2
+}
+
+bg_munition_plants = {
+	parent_group = bg_heavy_industry
+
+	urbanization = 20
+	economy_of_scale_ai_factor = 5.0
+	infrastructure_usage_per_level = 3
+}
+
+# Agriculture
+
+bg_agriculture = {
+	category = rural
+
+	land_usage = rural
+
+	lens = agriculture
+
+	economy_of_scale = yes
+
+	can_use_slaves = yes
+
+	urbanization = 5
+	infrastructure_usage_per_level = 1
+
+	should_auto_expand = {
+		default_auto_expand_rule = yes
+	}
+
+	economy_of_scale_ai_factor = 2.0
+	foreign_investment_ai_factor = 0.75
 	
-	urbanization = 20
-	infrastructure_usage_per_level = 3
-}
-
-bg_shipyards = {
-	parent_group = bg_heavy_industry
+	construction_efficiency_modifier = yes
+}
+
+bg_rye_farms = {
+	parent_group = bg_agriculture
+
+	default_building = building_rye_farm
+
+	cash_reserves_max = 25000
+}
+
+bg_wheat_farms = {
+	parent_group = bg_agriculture
+
+	default_building = building_wheat_farm
+
+	cash_reserves_max = 25000
+}
+
+bg_rice_farms = {
+	parent_group = bg_agriculture
+
+	default_building = building_rice_farm
+
+	cash_reserves_max = 25000
+}
+
+bg_maize_farms = {
+	parent_group = bg_agriculture
+
+	default_building = building_maize_farm
+
+	cash_reserves_max = 25000
+}
+
+bg_millet_farms = {
+	parent_group = bg_agriculture
+
+	default_building = building_millet_farm
+
+	cash_reserves_max = 25000
+}
+
+
+bg_subsistence_agriculture = {
+	parent_group = bg_agriculture
+
+	always_possible = yes
+
+	auto_place_buildings = yes
+
+	is_subsistence = yes
+
+	default_building = building_subsistence_farms
+
+	fired_pops_become_radical = no
+
+	hires_unemployed_only = yes
+
+	ignores_productivity_when_hiring = yes
+}
+
```

## common/buy_packages/00_buy_packages.txt
```diff
--- 1.7.6/common/buy_packages/00_buy_packages.txt

+++ 1.10.6/common/buy_packages/00_buy_packages.txt

@@ -1,42 +1,46 @@

 ﻿wealth_1 = {
 	political_strength = 0.03
-	goods = {
+	goods = { # Sum = 151
 		popneed_simple_clothing = 23
 		popneed_basic_food = 90
 		popneed_heating = 15
 		popneed_intoxicants = 23
 	}
 }
+
 wealth_2 = {
 	political_strength = 0.04
-	goods = {
+	goods = { # Sum = 165
 		popneed_simple_clothing = 27
 		popneed_basic_food = 94
 		popneed_heating = 17
 		popneed_intoxicants = 27
 	}
 }
+
 wealth_3 = {
 	political_strength = 0.05
-	goods = {
+	goods = { # Sum = 181
 		popneed_simple_clothing = 33
 		popneed_basic_food = 98
 		popneed_heating = 19
 		popneed_intoxicants = 31
 	}
 }
+
 wealth_4 = {
 	political_strength = 0.1
-	goods = {
+	goods = { # Sum = 200
 		popneed_simple_clothing = 37
 		popneed_basic_food = 105
 		popneed_heating = 21
 		popneed_intoxicants = 37
 	}
 }
+
 wealth_5 = {
 	political_strength = 0.15
-	goods = {
+	goods = { # Sum = 221
 		popneed_simple_clothing = 39
 		popneed_crude_items = 13
 		popneed_basic_food = 106
@@ -44,375 +48,426 @@

 		popneed_intoxicants = 41
 	}
 }
+
 wealth_6 = {
 	political_strength = 0.25
-	goods = {
-		popneed_simple_clothing = 42
+	goods = { # Sum = 241
+		popneed_simple_clothing = 41
 		popneed_crude_items = 19
 		popneed_basic_food = 110
 		popneed_heating = 23
-		popneed_intoxicants = 47
-	}
-}
+		popneed_intoxicants = 41
+		popneed_stimulants = 7
+	}
+}
+
 wealth_7 = {
 	political_strength = 0.35
-	goods = {
-		popneed_simple_clothing = 43
-		popneed_crude_items = 26
-		popneed_basic_food = 118
-		popneed_heating = 26
-		popneed_intoxicants = 52
-	}
-}
+	goods = { # Sum = 265
+		popneed_simple_clothing = 42
+		popneed_crude_items = 27
+		popneed_basic_food = 115
+		popneed_heating = 26
+		popneed_intoxicants = 41
+		popneed_stimulants = 14
+	}
+}
+
 wealth_8 = {
 	political_strength = 0.45
-	goods = {
-		popneed_simple_clothing = 43
-		popneed_crude_items = 39
-		popneed_basic_food = 121
+	goods = { # Sum = 290
+		popneed_simple_clothing = 42
+		popneed_crude_items = 38
+		popneed_basic_food = 119
 		popneed_heating = 27
-		popneed_intoxicants = 60
-	}
-}
+		popneed_intoxicants = 45
+		popneed_stimulants = 19
+	}
+}
+
 wealth_9 = {
 	political_strength = 0.6
-	goods = {
+	goods = { # Sum = 314
 		popneed_simple_clothing = 43
-		popneed_crude_items = 48
-		popneed_basic_food = 132
+		popneed_crude_items = 43
+		popneed_basic_food = 128
 		popneed_heating = 29
-		popneed_intoxicants = 62
-	}
-}
+		popneed_intoxicants = 48
+		popneed_stimulants = 23
+	}
+}
+
 wealth_10 = {
 	political_strength = 0.75
-	goods = {
+	goods = { # Sum = 355
 		popneed_simple_clothing = 41
-		popneed_crude_items = 45
-		popneed_basic_food = 137
+		popneed_crude_items = 41
+		popneed_basic_food = 131
 		popneed_heating = 26
 		popneed_household_items = 7
 		popneed_standard_clothing = 7
-		popneed_services = 24
-		popneed_intoxicants = 65
+		popneed_services = 23
+		popneed_intoxicants = 50
 		popneed_free_movement = 3
-	}
-}
+		popneed_stimulants = 26
+	}
+}
+
 wealth_11 = {
 	political_strength = 0.9
-	goods = {
-		popneed_simple_clothing = 38
-		popneed_crude_items = 41
-		popneed_basic_food = 143
+	goods = { # Sum = 392
+		popneed_simple_clothing = 36
+		popneed_crude_items = 36
+		popneed_basic_food = 138
 		popneed_heating = 26
 		popneed_household_items = 19
 		popneed_standard_clothing = 19
-		popneed_services = 30
-		popneed_intoxicants = 68
+		popneed_services = 28
+		popneed_intoxicants = 52
 		popneed_free_movement = 8
-	}
-}
+		popneed_stimulants = 30
+	}
+}
+
 wealth_12 = {
 	political_strength = 1.4
-	goods = {
-		popneed_simple_clothing = 34
-		popneed_crude_items = 26
-		popneed_basic_food = 154
+	goods = { # Sum = 429
+		popneed_simple_clothing = 30
+		popneed_crude_items = 25
+		popneed_basic_food = 148
 		popneed_heating = 26
 		popneed_household_items = 34
 		popneed_standard_clothing = 30
-		popneed_services = 39
-		popneed_intoxicants = 73
+		popneed_services = 37
+		popneed_intoxicants = 53
 		popneed_free_movement = 13
-	}
-}
```

## common/canals/00_canals.txt
```diff
--- 1.7.6/common/canals/00_canals.txt

+++ 1.10.6/common/canals/00_canals.txt

@@ -1,15 +1,5 @@

 ﻿canal_suez = {
 	texture = "gfx/interface/icons/building_icons/suez_canal.dds"
-
-	possible = {
-		has_technology_researched = colonization
-		owns_treaty_port_in = STATE_SINAI
-		custom_tooltip = {
-			text = suez_survey_complete_tooltip
-			has_variable = suez_survey_complete
-		}
-		
-	}
 
 	state_region = STATE_SINAI
 }
@@ -17,15 +7,5 @@

 canal_panama = {
 	texture = "gfx/interface/icons/building_icons/panama_canal.dds"
 
-	possible = {
-		has_technology_researched = civilizing_mission
-		owns_treaty_port_in = STATE_PANAMA
-
-		custom_tooltip = {
-			text = panama_survey_complete_tooltip
-			has_variable = panama_survey_complete
-		}
-	}
-
 	state_region = STATE_PANAMA
 }
```

## common/character_interactions/00_character_interactions.txt
```diff
--- 1.7.6/common/character_interactions/00_character_interactions.txt

+++ 1.10.6/common/character_interactions/00_character_interactions.txt

@@ -22,13 +22,18 @@

 			has_role = general
 			has_role = admiral
 		}
-		owner = scope:actor
+		owner ?= scope:actor
 	}
 
 	possible = {
 		age >= define:NCharacters|ADULT_AGE
-		is_female = no
-		owner = {
+		OR = {
+			is_female = no
+			owner ?= {
+				has_law_or_variant = law_type:law_womens_suffrage
+			}
+		}
+		owner ?= {
 			ruler_can_have_command = yes
 		}
 		exists = owner.capital.land_hq
@@ -68,7 +73,7 @@

 	potential = {
 		is_ruler = yes
 		has_role = general
-		owner = scope:actor
+		owner ?= scope:actor
 	}
 
 	possible = {
@@ -106,28 +111,58 @@

 	potential = {
 		has_dlc_feature = agitators
 		has_role = agitator
-		owner = scope:actor
+		exists = owner
+		owner ?= scope:actor
 	}
 
 	possible = {
-		interest_group = {
+		interest_group ?= {
 			is_in_government = yes
 		}
 		trigger_if = {
-			limit = { owner = { has_law = law_type:law_state_atheism } }
-			NOT = { culture = { culture_is_discriminated_in = root.owner } }
+			limit = {
+				scope:actor ?= {
+					AND = {
+						has_law_or_variant = law_type:law_multicultural
+						has_law_or_variant = law_type:law_total_separation
+					}
+				}
+			}
+			character_acceptance = { # In light of the Multiculturalism nerf
+				target = scope:actor
+				value >= acceptance_status_3
+			}
+		}
+		trigger_else_if = {
+			limit = { owner ?= { has_law_or_variant = law_type:law_state_atheism } }
+			character_acceptance = {
+				target = scope:actor
+				value >= acceptance_status_4
+			}
 			NOR = {
 				has_ideology = ideology:ideology_theocrat
 				has_ideology = ideology:ideology_integralist
 				has_ideology = ideology:ideology_traditionalist
+				has_ideology = ideology:ideology_traditionalist_minoritarian
 			}
 		}
 		trigger_else = {
-			character_is_discriminated = no
-		}		
+			character_acceptance = {
+				target = scope:actor
+				value >= acceptance_status_4
+			}
+		}
 		OR = {
 			is_female = no
-			scope:actor ?= { has_law = law_type:law_womens_suffrage }
+			scope:actor ?= { has_law_or_variant = law_type:law_womens_suffrage }
+		}
+		custom_tooltip = {
+			text = grant_leadership_must_be_pressured_ig
+			political_movement ?= {
+				any_influenced_interest_group = {
+					this = root.interest_group
+				}
+			}
 		}
 	}
 
@@ -140,7 +175,7 @@

 		}
 	}
 
-	cooldown = { months = normal_modifier_time }
+	cooldown = { days = normal_modifier_time }
 
 	ai_chance = {
 		value = -50
@@ -164,7 +199,7 @@

 		}
 		if = {
 			limit = {
-				interest_group = {
+				interest_group ?= {
 					ig_approval <= 0
 				}
 			}
@@ -188,7 +223,7 @@

 		has_role = agitator
 		NOT = { has_role = general }
 		NOT = { has_role = admiral }
-		owner = scope:actor
+		owner ?= scope:actor
 	}
 
 	possible = {
@@ -201,7 +236,7 @@

 		add_character_role = general
 	}
 
-	cooldown = { months = normal_modifier_time }
+	cooldown = { days = normal_modifier_time }
 
 	ai_chance = {
 		value = 0
@@ -210,34 +245,34 @@

 				has_commander_traits = yes
 			}
 			add = 50
-		}	
+		}
 		if = {
 			limit = {
 				is_interest_group_type = ig_armed_forces
 			}
 			add = 25
-		}	
+		}
 		if = {
 			limit = {
 				NOT = {
-					owner = {	
+					owner ?= {
 						any_scope_general = {
-							exists = yes
-						}
-					}
-				}	
-			}
-			add = 25
-		}
-		if = {
-			limit = {
-				owner = {
+							exists = this
+						}
+					}
+				}
+			}
+			add = 25
+		}
+		if = {
+			limit = {
+				owner ?= {
 					any_scope_war = {
 						any_scope_front = {
 							is_vulnerable_front = root
 						}
 					}
-				}	
+				}
 			}
 			add = 100
 		}
@@ -249,15 +284,15 @@

 	clicksound = "event:/SFX/UI/Military/command_grant"
 
 	potential = {
-		owner = scope:actor
+		owner ?= scope:actor
 		OR = {
 			is_ruler = yes
 			is_heir = yes
 		}
 		scope:actor ?= {
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			religion = {
-				has_discrimination_trait = christian
+				has_discrimination_trait = heritage_christian
```

## common/character_interactions/00_french_interactions.txt
```diff
--- 1.7.6/common/character_interactions/00_french_interactions.txt

+++ 1.10.6/common/character_interactions/00_french_interactions.txt

@@ -1,8 +1,8 @@

 ﻿sway_to_bonapartism = {
 	icon = "gfx/interface/icons/ideology_icons/ideology_leader/ideology_leader_bonapartist.dds"
 	potential = {
-		owner = scope:actor
-		owner = {
+		owner ?= scope:actor
+		owner ?= {
 			has_journal_entry = je_divided_monarchists
 			has_variable = supporting_bonapartist_var
 		}
@@ -14,7 +14,7 @@

 	possible = {
 		custom_tooltip = {
 			text = sway_to_bonapartism_correct_ig_in_government_tt
-			interest_group = {
+			interest_group ?= {
 				is_in_government = yes
 				OR = {
 					is_interest_group_type = ig_rural_folk
@@ -29,7 +29,7 @@

 			NOR = {
 				has_ideology = ideology:ideology_orleanist
 				has_ideology = ideology:ideology_legitimist
-				has_ideology = ideology:ideology_atheist
+				has_ideology = ideology:ideology_nihilist
 				has_ideology = ideology:ideology_republican_leader
 				has_ideology = ideology:ideology_radical
 				has_ideology = ideology:ideology_social_democrat
@@ -44,7 +44,7 @@

 
 	effect = {
 		set_ideology = ideology:ideology_bonapartist
-		owner = {
+		owner ?= {
 			add_modifier = { # country_opposition_ig_approval_add
 				name = swayed_to_french_monarchist
 				months = 60
@@ -63,20 +63,20 @@

 sway_to_legitimism = {
 	icon = "gfx/interface/icons/ideology_icons/ideology_leader/ideology_leader_legitimist.dds"
 	potential = {
-		owner = scope:actor
-		owner = {
+		owner ?= scope:actor
+		owner ?= {
 			has_journal_entry = je_divided_monarchists
 		}
 		is_ruler = no
 		is_heir = no
 		NOT = { has_ideology = ideology:ideology_legitimist }
-		owner = { has_variable = supporting_legitimist_var }
+		owner ?= { has_variable = supporting_legitimist_var }
 	}
 
 	possible = {
 		custom_tooltip = {
 			text = sway_to_legitimism_correct_ig_in_government_tt
-			interest_group = {
+			interest_group ?= {
 				is_in_government = yes
 				OR = {
 					is_interest_group_type = ig_devout
@@ -91,7 +91,7 @@

 			NOR = {
 				has_ideology = ideology:ideology_orleanist
 				has_ideology = ideology:ideology_bonapartist
-				has_ideology = ideology:ideology_atheist
+				has_ideology = ideology:ideology_nihilist
 				has_ideology = ideology:ideology_republican_leader
 				has_ideology = ideology:ideology_radical
 				has_ideology = ideology:ideology_social_democrat
@@ -107,7 +107,7 @@

 
 	effect = {
 		set_ideology = ideology:ideology_legitimist
-		owner = {
+		owner ?= {
 			add_modifier = { # country_opposition_ig_approval_add
 				name = swayed_to_french_monarchist
 				months = 60
@@ -126,20 +126,20 @@

 sway_to_orleanism = {
 	icon = "gfx/interface/icons/ideology_icons/ideology_leader/ideology_leader_orleanist.dds"
 	potential = {
-		owner = scope:actor
-		owner = {
+		owner ?= scope:actor
+		owner ?= {
 			has_journal_entry = je_divided_monarchists
 		}
 		is_ruler = no
 		is_heir = no
 		NOT = { has_ideology = ideology:ideology_orleanist }
-		owner = { has_variable = supporting_orleanist_var }
+		owner ?= { has_variable = supporting_orleanist_var }
 	}
 
 	possible = {
 		custom_tooltip = {
 			text = sway_to_orleanism_correct_ig_in_government_tt
-			interest_group = {
+			interest_group ?= {
 				is_in_government = yes
 				OR = {
 					is_interest_group_type = ig_industrialists
@@ -154,7 +154,7 @@

 			NOR = {
 				has_ideology = ideology:ideology_legitimist
 				has_ideology = ideology:ideology_bonapartist
-				has_ideology = ideology:ideology_atheist
+				has_ideology = ideology:ideology_nihilist
 				has_ideology = ideology:ideology_republican_leader
 				has_ideology = ideology:ideology_radical
 				has_ideology = ideology:ideology_social_democrat
@@ -170,7 +170,7 @@

 
 	effect = {
 		set_ideology = ideology:ideology_orleanist
-		owner = {
+		owner ?= {
 			add_modifier = { # country_opposition_ig_approval_add
 				name = swayed_to_french_monarchist
 				months = 60
```

## common/character_interactions/01_additional_interactions.txt
```diff
--- 1.7.6/common/character_interactions/01_additional_interactions.txt

+++ 1.10.6/common/character_interactions/01_additional_interactions.txt

@@ -26,101 +26,222 @@

 			has_role = politician
 			has_role = agitator
 		}
+		is_immortal = no
 	}
 
 	show_requirements = yes
 
 	possible = {
-		owner = {
-			has_law = law_type:law_secret_police
-		}
-		interest_group = {
+		owner ?= {
+			has_law_or_variant = law_type:law_secret_police
+		}
+		interest_group ?= {
 			is_marginal = no
 		}
 	}
 
 	effect = {
-		this.interest_group = {
+		this.interest_group ?= {
 			save_scope_as = relevant_ig
 		}
 		this = {
 			save_scope_as = assassinated_scope
 		}
-		random_list = {
-			25 = {
-				kill_character = yes
-			}
-			50 = {
-				owner = {
-					post_notification = arranged_accident_failed
-				}
-				custom_tooltip = assassination_attempt_failed_tt
-			}
-			25 = {
-				custom_tooltip = assassination_attempt_failed_loud_tt
-				owner = {
-					add_radicals = {
-						value = very_large_radicals
-						interest_group = scope:relevant_ig
-					}
-				}
-				if = {
-					limit = {
-						character_supports_political_movement = yes
-					}
-					this.political_movement = {
-						add_modifier = {
-							name = modifier_government_accident_attempt
-							months = long_modifier_time
-						}
-					}
-				}
-				else_if = {
-					limit = {
-						has_role = politician
-						THIS.interest_group = {
-							interest_group_supports_political_movement = yes
-						}
-					}
-					owner = {
-						random_political_movement = {
-							limit = {
-								any_supporting_interest_group = {
-									this = scope:relevant_ig
+		if = {
+			limit = {
+				exists = owner.institution:institution_home_affairs
+			}
+			random_list = {
+				40 = {
+					modifier = {
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 2
+							}
+							add = 25
+						}
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 3
+							}
+							add = 25
+						}
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 4
+							}
+							add = 25
+						}
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 5
+							}
+							add = 25
+						}
+					}
+					hidden_effect = {
+						if = {
+							limit = {
+								has_dlc_feature = ip3_content
+								scope:assassinated_scope ?= {
+									has_template = aus_klemens_von_metternich
+									is_immortal = yes
 								}
 							}
+							set_character_immortal = no
+						}
+					}
+					kill_character = yes
+				}
+				40 = {
+					owner ?= {
+						post_notification = arranged_accident_failed
+					}
+					custom_tooltip = assassination_attempt_failed_tt
+				}
+				20 = {
+					modifier = {
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 2
+							}
+							subtract = 5
+						}
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 3
+							}
+							subtract = 5
+						}
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 4
+							}
+							subtract = 5
+						}
+						if = {
+							limit = {
+								owner.institution:institution_home_affairs.investment >= 5
+							}
+							subtract = 5
+						}
+					}
+					custom_tooltip = assassination_attempt_failed_loud_tt
+					owner ?= {
+						add_radicals = {
+							value = very_large_radicals
+							interest_group = scope:relevant_ig
+						}
+					}
+					if = {
+						limit = {
+							character_supports_political_movement = yes
+						}
+						this.political_movement = {
 							add_modifier = {
 								name = modifier_government_accident_attempt
-								months = long_modifier_time
-							}
-						}
-					}
-				}
-				owner = {
-					post_notification = arranged_accident_failed_incrimination
-				}
-			}
-		}
-	}
-
-	cooldown = { months = normal_modifier_time }
+								days = long_modifier_time
+							}
+						}
+					}
+					else_if = {
+						limit = {
+							has_role = politician
+							THIS.interest_group ?= {
+								interest_group_supports_political_movement = yes
+							}
+						}
+						owner ?= {
+							random_political_movement = {
+								limit = {
+									any_influenced_interest_group = {
+										this = scope:relevant_ig
+									}
+								}
+								add_modifier = {
+									name = modifier_government_accident_attempt
+									days = long_modifier_time
```

## common/character_templates/country_afg.txt
```diff
--- 1.7.6/common/character_templates/country_afg.txt

+++ 1.10.6/common/character_templates/country_afg.txt

@@ -21,6 +21,7 @@

 	first_name = "Nasr_Allah"
 	last_name = "Manghud"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	age = 28
 	dna = dna_nasrullah_khan
```

## common/character_templates/country_arg.txt
```diff
--- 1.7.6/common/character_templates/country_arg.txt

+++ 1.10.6/common/character_templates/country_arg.txt

@@ -5,6 +5,7 @@

 	first_name = "Juan_Manuel"
 	last_name = "de_Rosas"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	is_general = yes
 	birth_date = 1793.3.30
@@ -25,6 +26,7 @@

 	first_name = Justo_JosE_
 	last_name = de_Urquiza
 	historical = yes
+	culture = primary_culture
 	birth_date = 1801.10.18
 	ig_leader = yes
 	interest_group = ig_rural_folk
@@ -62,6 +64,7 @@

 	first_name = Juan_Jose
 	last_name = Echague
 	historical = yes
+	culture = primary_culture
 	birth_date = 1797.5.16
 	ig_leader = yes
 	interest_group = ig_landowners
@@ -79,6 +82,7 @@

 	first_name = Alejandro
 	last_name = Heredia
 	historical = yes
+	culture = primary_culture
 	birth_date = 1788.11.4 # Only his birth year is actually known; the birth date is here is an arbitrary choice.
 	ig_leader = yes
 	is_general = yes # El Protector del Norte
@@ -97,6 +101,7 @@

 	first_name = Manuel
 	last_name = Maza
 	historical = yes
+	culture = primary_culture
 	age = 57 # Born in 1779, exact birthdate unknown
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
@@ -153,11 +158,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1839.1.1
         latest_usage_date = 1875.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_juan_del_campillo = { #Juan del Campillo
@@ -170,7 +175,7 @@

 	religion = rel:catholic
 	interest_group = ig_petty_bourgeoisie
 	ideology = ideology_traditionalist
-	birth_date = 1848.7.7
+	birth_date = 1812.7.7
 	traits = {
 		basic_diplomat
 		pious
@@ -186,11 +191,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1866.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_pedro_ferre = { #Pedro Juan Ferré
@@ -218,11 +223,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1839.1.1
         latest_usage_date = 1867.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_mariano_jose_de_escalada = { #Mariano José de Escalada, opponent of Rosas
@@ -250,11 +255,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1870.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_leon_frederico_aneiros = { #Leon Federico Aneiros
@@ -282,11 +287,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1869.1.1
         latest_usage_date = 1894.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_uladislao_castellano = { #Uladislao Castellano
@@ -314,11 +319,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1873.1.1
         latest_usage_date = 1900.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_mariano_espinosa = { #Mariano Antonio Espinosa
@@ -346,11 +351,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1895.1.1
         latest_usage_date = 1920.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_pedro_zenteno = { #Pedro Alejandrino Zenteno
@@ -378,11 +383,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1841.1.1
         latest_usage_date = 1853.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_santiago_luis_copello = { #Santiago Luis Copello
@@ -410,11 +415,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1920.1.1
         latest_usage_date = 1936.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_manuel_leiva = { #Manuel Leiva
@@ -443,11 +448,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1870.1.1
         chance = 75
-    }   
+    }
 }
 
 ARG_juan_maria_gutierrez = { #Juan María Gutiérrez
@@ -476,11 +481,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1852.1.1
         latest_usage_date = 1872.1.1
         chance = 75
```

## common/character_templates/country_ast.txt
```diff
--- 1.7.6/common/character_templates/country_ast.txt

+++ 1.10.6/common/character_templates/country_ast.txt

@@ -7,6 +7,7 @@

 	first_name = "John"
 	last_name = "Hindmarsh"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	ig_leader = yes
 	birth_date = 1785.5.22
@@ -16,7 +17,7 @@

 		persistent
 		experienced_naval_commander
 	}
-}	
+}
 
 AST_robert_gouger = {
 	# Robert Gouger
@@ -34,10 +35,10 @@

 	}
 }
 
-AST_george_strickland_kensington = {
-	# George Strickland Kensington
+AST_george_strickland_kingston = {
+	# George Strickland Kingston
 	first_name = George
-	last_name = Kensington
+	last_name = Kingston
 	historical = yes
 	ig_leader = yes
 	culture = cu:irish # Irish
@@ -278,8 +279,8 @@

 	interest_group = ig_armed_forces
 	ideology = ideology_royalist
 	traits = {
-		charismatic 
-		basic_offensive_planner 
+		charismatic
+		basic_offensive_planner
 	}
 	on_created = {
 		set_variable = is_married
@@ -297,9 +298,9 @@

 	interest_group = ig_landowners
 	ideology = ideology_royalist
 	traits = {
-		ambitious 
-		cruel 
-		bigoted 
+		ambitious
+		cruel
+		bigoted
 	}
 	on_created = {
 		set_variable = is_married
@@ -398,3 +399,32 @@

 		set_variable = is_married
 	}
 }
+
+### Executives
+
+AST_william_sandford = { # William Sandford, William Sandford and Co.
+    first_name = William
+    last_name = Sandford
+	historical = yes
+	culture = cu:british # English
+	birth_date = 1841.9.26
+    dna = dna_william_sandford
+	interest_group = ig_industrialists
+	ideology = ideology_moderate
+	traits = {
+		ambitious
+		persistent
+		basic_entrepreneur
+	}
+	executive_usage = {
+        country_trigger = {
+			has_dlc_feature = mp1_content
+        }
+        company_trigger = {
+			is_company_type = company_type:company_william_sandford
+        }
+        earliest_usage_date = 1886.1.1
+        latest_usage_date = 1932.5.29
+        chance = 100
+    }
+}
```

## common/character_templates/country_bol.txt
```diff
--- 1.7.6/common/character_templates/country_bol.txt

+++ 1.10.6/common/character_templates/country_bol.txt

@@ -5,6 +5,7 @@

 	first_name = "Andres"
 	last_name = "de_Santa_Cruz"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	birth_date = 1792.11.30
 	dna = dna_andres_de_santa_cruz
@@ -23,6 +24,7 @@

 	first_name = Mariano_Enrique
 	last_name = Calvo
 	historical = yes
+	culture = primary_culture
 	birth_date = 1782.7.18
 	ig_leader = yes
 	interest_group = ig_landowners
@@ -40,6 +42,7 @@

 	first_name = Casimiro
 	last_name = OlaN_eta
 	historical = yes
+	culture = primary_culture
 	birth_date = 1795.3.3
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
@@ -56,6 +59,7 @@

 	first_name = Jose_Miguel
 	last_name = de_Velasco
 	historical = yes
+	culture = primary_culture
 	birth_date = 1795.9.29
 	is_general = yes
 	ig_leader = yes
@@ -86,7 +90,7 @@

         experienced_political_operator
         meticulous
         reserved
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
 			OR = {
@@ -103,12 +107,12 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_armed_forces    
-        }   
+            is_interest_group_type = ig_armed_forces
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1870.1.1
         chance = 50
-    }   
+    }
 }
 
 BOL_jose_maria_linares = { #José María Rufino de Linares Lizarazu
@@ -147,11 +151,11 @@

 				is_interest_group_type = ig_intelligentsia
 				is_interest_group_type = ig_petty_bourgeoisie
 			}
-        }   
+        }
         earliest_usage_date = 1848.1.1
         latest_usage_date = 1862.1.1
         chance = 75
-    }   
+    }
 }
 
 BOL_casimiro_corral = { #Casimiro Corral
@@ -168,7 +172,7 @@

     traits = {
         basic_political_operator
         charismatic
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
 			OR = {
@@ -185,12 +189,12 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_petty_bourgeoisie    
-        }   
+            is_interest_group_type = ig_petty_bourgeoisie
+        }
         earliest_usage_date = 1860.1.1
         latest_usage_date = 1880.1.1
         chance = 50
-    }   
+    }
 }
 
 BOL_tomas_frias = { #Tomás Frías Ametller
@@ -207,7 +211,7 @@

     traits = {
         experienced_political_operator
         meticulous
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
 			OR = {
@@ -224,12 +228,12 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_landowners    
-        }   
+            is_interest_group_type = ig_landowners
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1884.1.1
         chance = 50
-    }   
+    }
 }
 
 BOL_aniceto_arce = { #Aniceto Arce
@@ -247,7 +251,7 @@

         innovative
         master_bureaucrat
 		direct
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
 			OR = {
@@ -264,12 +268,12 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_industrialists    
-        }   
+            is_interest_group_type = ig_industrialists
+        }
         earliest_usage_date = 1865.1.1
         latest_usage_date = 1900.1.1
         chance = 50
-    }   
+    }
 }
 
 BOL_ismael_montes = { #Ismael Montes Gamboa
@@ -286,7 +290,7 @@

     traits = {
         brave
         wounded
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
 			OR = {
@@ -303,12 +307,12 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_intelligentsia    
-        }   
+            is_interest_group_type = ig_intelligentsia
+        }
         earliest_usage_date = 1900.1.1
         latest_usage_date = 1933.1.1
         chance = 50
-    }   
+    }
 }
 
 BOL_severo_fernandez_alonso = { #Severo Fernández Alonso Caballero
@@ -340,10 +344,10 @@

 		}
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_industrialists    
-        }   
+            is_interest_group_type = ig_industrialists
+        }
 		earliest_usage_date = 1885.1.1
-		latest_usage_date = 1910.1.1	
+		latest_usage_date = 1910.1.1
 		chance = 50
 	}
 	trait_generation = { }
@@ -378,10 +382,10 @@

 		}
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_industrialists    
-        }   
+            is_interest_group_type = ig_industrialists
+        }
 		earliest_usage_date = 1905.1.1
-		latest_usage_date = 1936.1.1	
+		latest_usage_date = 1936.1.1
 		chance = 100
 	}
```

## common/character_templates/country_brz.txt
```diff
--- 1.7.6/common/character_templates/country_brz.txt

+++ 1.10.6/common/character_templates/country_brz.txt

@@ -1,10 +1,18 @@

 ﻿### Brazil character template file ###
+
+# Brazil - BRZ
+# Piratini - PNI
+# Grao-Para - PRA
+# Catherinese Republic - CTR
+
+# Brazil
 
 BRZ_emperor_pedro_02 = {
 	# Pedro II
 	first_name = "Pedro"
 	last_name = "de_Braganca"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	birth_date = 1825.12.2
 	dna = dna_emperor_pedro_02
@@ -26,7 +34,7 @@

 	last_name = de_Braganca
 	historical = yes
 	culture = cu:brazilian
-	religion = catholic
+	religion = rel:catholic
 	interest_group = ig_intelligentsia
 	female = yes
 	birth_date = 1846.7.29
@@ -49,6 +57,7 @@

 	first_name = Diogo_AntO_nio
 	last_name = FeijO_
 	historical = yes
+	culture = primary_culture
 	birth_date = 1784.8.17
 	dna = dna_diogo_antonio_feijo
 	ig_leader = yes
@@ -65,6 +74,7 @@

 	first_name = Bernardo
 	last_name = Pereira_de_Vasconcelos
 	historical = yes
+	culture = primary_culture
 	birth_date = 1795.8.27
 	dna = dna_bernardo_pereira_de_vasconcelos
 	ig_leader = yes
@@ -81,6 +91,7 @@

 	first_name = Martim_Francisco
 	last_name = Ribeiro_de_Andrada
 	historical = yes
+	culture = primary_culture
 	birth_date = 1775.4.19
 	dna = dna_martim_francisco_ribiero_de_andrada
 	ig_leader = yes
@@ -98,6 +109,7 @@

 	first_name = JanuA_rio
 	last_name = da_Cunha_Barbosa
 	historical = yes
+	culture = primary_culture
 	birth_date = 1775.4.19
 	dna = dna_januario_da_cunha_barbosa
 	ig_leader = yes
@@ -115,6 +127,7 @@

 	first_name = Nicolau
 	last_name = Pereira_de_Campos_Vergueiro
 	historical = yes
+	culture = primary_culture
 	birth_date = 1784.8.17
 	dna = dna_nicolau_pereira_de_campos_verguerio
 	ig_leader = yes
@@ -131,6 +144,7 @@

 	first_name = Aureliano
 	last_name = de_Sousa_e_Oliveira_Coutinho
 	historical = yes
+	culture = primary_culture
 	birth_date = 1800.7.21
 	dna = dna_aureliano_coutinho
 	ig_leader = yes
@@ -148,6 +162,7 @@

 	first_name = JoA_o_Paulo
 	last_name = dos_Santos_Barretto
 	historical = yes
+	culture = primary_culture
 	birth_date = 1788.4.28
 	dna = dna_joao_paulo_dos_santos_barretto
 	ig_leader = yes
@@ -164,6 +179,7 @@

 	first_name = Getulio
 	last_name = Vargas
 	historical = yes
+	culture = primary_culture
 	birth_date = 1882.4.19
 	dna = dna_vargas
 	ig_leader = yes
@@ -184,7 +200,7 @@

 	culture = cu:brazilian
 	female = no
 	ig_leader = yes
-	religion = atheist
+	religion = rel:atheist
 	interest_group = ig_armed_forces
 	ideology = ideology_positivist
 	birth_date = 1836.10.18
@@ -201,11 +217,11 @@

         interest_group_trigger = {
             is_marginal = no
 			is_interest_group_type = ig_armed_forces
-        }   
+        }
         earliest_usage_date = 1875.1.1
         latest_usage_date = 1890.1.1
         chance = 50
-    }   
+    }
 }
 
 BRZ_ruy_barbosa = { #Ruy Barbosa de Oliveira
@@ -215,7 +231,7 @@

 	culture = cu:brazilian
 	female = no
 	ig_leader = yes
-	religion = catholic
+	religion = rel:catholic
 	interest_group = ig_intelligentsia
 	ideology = ideology_abolitionist
 	birth_date = 1849.11.5
@@ -233,11 +249,11 @@

         interest_group_trigger = {
             is_marginal = no
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1881.1.1
         latest_usage_date = 1923.1.1
         chance = 50
-    }   
+    }
 }
 
 BRZ_prudente_de_morais = { #Prudente José de Morais Barros
@@ -247,7 +263,7 @@

 	culture = cu:brazilian
 	female = no
 	ig_leader = yes
-	religion = catholic
+	religion = rel:catholic
 	interest_group = ig_landowners
 	ideology = ideology_moderate
 	birth_date = 1841.10.4
@@ -264,11 +280,11 @@

         interest_group_trigger = {
             is_marginal = no
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1873.1.1
         latest_usage_date = 1900.1.1
         chance = 50
-    }   
+    }
 }
 
 BRZ_quintino_bocaiuva = { #Quintino Antônio Ferreira de Sousa Bocaiuva
@@ -278,7 +294,7 @@

 	culture = cu:brazilian
 	female = no
 	ig_leader = yes
-	religion = catholic
+	religion = rel:catholic
 	interest_group = ig_petty_bourgeoisie
 	ideology = ideology_republican_leader
 	birth_date = 1836.12.4
@@ -294,11 +310,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1860.1.1
         latest_usage_date = 1912.1.1
         chance = 50
-    }   
+    }
 }
 
 BRZ_campos_sales = { #Manoel Ferraz de Campos Salles
@@ -308,7 +324,7 @@

 	culture = cu:brazilian
 	female = no
 	ig_leader = yes
-	religion = catholic
+	religion = rel:catholic
 	interest_group = ig_landowners
 	ideology = ideology_market_liberal
 	birth_date = 1836.12.4
@@ -322,27 +338,27 @@

             this = c:BRZ
 			has_dlc_feature = rp1_content
 			NOR = {
-				has_law = law_type:law_monarchy
```

## common/character_templates/country_chc.txt
```diff
--- 1.7.6/common/character_templates/country_chc.txt

+++ 1.10.6/common/character_templates/country_chc.txt

@@ -7,6 +7,7 @@

 	first_name = "Ismail"
 	last_name = "Berzeg"
 	historical = yes
+	culture = primary_culture
 	birth_date = 1763.12.4
 	ruler = yes
 	hq = region_caucasus
@@ -26,6 +27,7 @@

 	first_name = "Hawduqo"
 	last_name = "Mansur"
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1775.3.4 # complete guess
 	ig_leader = yes # Both general and IG leader
@@ -67,6 +69,7 @@

 	first_name = "Shamil"
 	last_name = "Murid" # No family name, murid is a type of sufi diciple that Shamil was.
 	historical = yes
+	culture = primary_culture
 	birth_date = 1797.6.26
 	ruler = yes
 	hq = region_caucasus
@@ -86,6 +89,7 @@

 	first_name = "Hadji"
 	last_name = "Murad"
 	historical = yes
+	culture = primary_culture
 	is_general = yes
 	birth_date = 1818.2.1
 	traits = {
```

## common/character_templates/country_chl.txt
```diff
--- 1.7.6/common/character_templates/country_chl.txt

+++ 1.10.6/common/character_templates/country_chl.txt

@@ -5,6 +5,7 @@

 	first_name = "Jose_Joaquin"
 	last_name = "Prieto"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	birth_date = 1786.8.20
 	dna = dna_president_joaquin_prieto
@@ -22,6 +23,7 @@

 	first_name = "Manuel"
 	last_name = "Bulnes"
 	historical = yes
+	culture = primary_culture
 	female = no
 	commander_rank = default
 	interest_group = ig_armed_forces
@@ -41,6 +43,7 @@

 	first_name = Diego
 	last_name = Portales
 	historical = yes
+	culture = primary_culture
 	birth_date = 1793.7.5
 	ig_leader = yes
 	interest_group = ig_industrialists
@@ -58,6 +61,7 @@

 	first_name = Joaquin
 	last_name = Tocornal
 	historical = yes
+	culture = primary_culture
 	age = 48 # Born in 1788, actual birth date unknown
 	ig_leader = yes
 	interest_group = ig_landowners
@@ -75,6 +79,7 @@

 	first_name = Manuel
 	last_name = Rengifo
 	historical = yes
+	culture = primary_culture
 	birth_date = 1793.12.31
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
@@ -92,6 +97,7 @@

 	first_name = Francisco
 	last_name = VicuN_a
 	historical = yes
+	culture = primary_culture
 	age = 61 # exact birth date unknown
 	ig_leader = yes
 	interest_group = ig_intelligentsia
@@ -109,6 +115,7 @@

 	first_name = Manuel
 	last_name = VicuN_a_y_LarraI_n
 	historical = yes
+	culture = primary_culture
 	birth_date = 1778.4.20
 	ig_leader = yes
 	interest_group = ig_devout
@@ -161,11 +168,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1880.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -207,11 +214,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1847.1.1
         latest_usage_date = 1878.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -252,11 +259,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1878.1.1
         latest_usage_date = 1895.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -298,11 +305,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1910.1.1
         latest_usage_date = 1932.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -320,7 +327,7 @@

 	traits = {
 		reckless
 		ambitious
-	}	
+	}
     interest_group_leader_usage = {
         country_trigger = {
 			OR = {
@@ -343,11 +350,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1900.1.1
         latest_usage_date = 1925.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -388,11 +395,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1865.1.1
         latest_usage_date = 1900.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -433,11 +440,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_armed_forces
-        }   
+        }
         earliest_usage_date = 1918.1.1
         latest_usage_date = 1936.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -478,11 +485,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1870.1.1
         latest_usage_date = 1910.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -523,11 +530,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1860.1.1
         latest_usage_date = 1880.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -568,11 +575,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1930.1.1
```

## common/character_templates/country_clm.txt
```diff
--- 1.7.6/common/character_templates/country_clm.txt

+++ 1.10.6/common/character_templates/country_clm.txt

@@ -4,11 +4,12 @@

 	first_name = "Francisco"
 	last_name = "de_Paula_Santander"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	ig_leader = yes
 	birth_date = 1792.4.2
 	dna = dna_francisco_de_paula_santander
-	interest_group = ig_petty_bourgeoisie
+	interest_group = ig_armed_forces
 	ideology = ideology_protectionist
 	traits = {
 		persistent
@@ -23,10 +24,11 @@

 	first_name = "JosE_"
 	last_name = "Marquez"
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	birth_date = 1793.9.9
 	interest_group = ig_petty_bourgeoisie
-	ideology = ideology_radical
+	ideology = ideology_protectionist
 	traits = {
 		direct
 		demagogue # el Cicerón de la Gran Colombia
@@ -40,7 +42,8 @@

 	first_name = "Pedro"
 	last_name = "Herran"
 	historical = yes
-	ig_leader = yes
+	culture = primary_culture
+	is_general = yes
 	birth_date = 1800.10.19
 	interest_group = ig_armed_forces
 	ideology = ideology_republican_leader
@@ -52,32 +55,16 @@

 	trait_generation = { }
 }
 
-CLM_Mariano_Ospina = {
-	# Mariano Ospina Rodríguez
-	first_name = "Mariano"
-	last_name = "Ospina"
-	historical = yes
-	ig_leader = yes
-	birth_date = 1805.10.18
-	interest_group = ig_landowners
-	ideology = ideology_moderate
-	traits = {
-		literary
-		pious
-		ambitious
-	}
-	trait_generation = { }
-}
-
 CLM_Tomas_de_Mosquera = {
 	# Tomás Cipriano Ignacio María de Mosquera-Figueroa y Arboleda-Salazar, El Gran General
-	first_name = "Tomas"
+	first_name = "TomA_s_Cipriano"
 	last_name = "de_Mosquera"
 	historical = yes
+	culture = primary_culture
 	is_general = yes
 	ig_leader = yes
 	birth_date = 1798.9.26
-	interest_group = ig_intelligentsia
+	interest_group = ig_landowners
 	ideology = ideology_republican_leader
 	traits = {
 		innovative # Ordered the first national census /and/ implemented the metric system in Colombia
@@ -87,6 +74,42 @@

 	trait_generation = { }
 }
 
+CLM_Manuel_Jose_de_Mosquera = {
+	# Manuel José de Mosquera, metropolitan archbishop of Bogotá
+	first_name = "Manuel_JosE_"
+	last_name = "de_Mosquera"
+	historical = yes
+	culture = primary_culture
+	ig_leader = yes
+	birth_date = 1800.4.11
+	interest_group = ig_devout
+	ideology = ideology_moderate
+	traits = {
+		pious
+		literary
+		basic_political_operator
+	}
+	trait_generation = { }
+}
+
+
+CLM_Vicente_Azuero = {
+	# Candidate for the doctrinaire progressives in the election of 1837
+	first_name = "Vicente"
+	last_name = "Azuero"
+	historical = yes
+	culture = primary_culture
+	ig_leader = yes
+	birth_date = 1787.4.21
+	interest_group = ig_intelligentsia
+	ideology = ideology_radical
+	traits = {
+		literary
+		basic_political_operator
+	}
+	trait_generation = { }
+}
+
 # Generated IG Leaders
 
 CLM_santiago_perez_manosalva = { # Santiago Pérez Manosalva
@@ -120,7 +143,7 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1863.1.1
         latest_usage_date = 1895.1.1
         chance = 50
@@ -159,11 +182,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1843.1.1
         latest_usage_date = 1875.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -175,7 +198,7 @@

 	ig_leader = yes
 	culture = primary_culture
 	religion = rel:catholic
-	interest_group = ig_landowners
+	interest_group = ig_petty_bourgeoisie
 	ideology = ideology_protectionist
 	birth_date = 1805.10.18
 	traits = {
@@ -198,11 +221,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1870.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -237,11 +260,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1885.1.1
         latest_usage_date = 1905.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -276,11 +299,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1875.1.1
         latest_usage_date = 1895.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -315,11 +338,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1845.1.1
         latest_usage_date = 1875.1.1
```

## common/character_templates/country_ecu.txt
```diff
--- 1.7.6/common/character_templates/country_ecu.txt

+++ 1.10.6/common/character_templates/country_ecu.txt

@@ -5,6 +5,7 @@

 	first_name = "Vicente"
 	last_name = "Rocafuerte"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	ig_leader = yes
 	age = 53
@@ -25,6 +26,7 @@

 	first_name = Juan_Jose
 	last_name = Flores
 	historical = yes
+	culture = primary_culture
 	birth_date = 1800.7.19
 	ig_leader = yes
 	is_general = yes
@@ -43,6 +45,7 @@

 	first_name = Pedro
 	last_name = Moncayo
 	historical = yes
+	culture = primary_culture
 	birth_date = 1804.6.29
 	ig_leader = yes
 	interest_group = ig_intelligentsia
@@ -93,11 +96,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1880.1.1
         latest_usage_date = 1915.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -136,11 +139,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1860.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -180,11 +183,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1838.1.1
         latest_usage_date = 1860.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -224,11 +227,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1880.1.1
         latest_usage_date = 1910.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -268,11 +271,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1875.1.1
         latest_usage_date = 1900.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -312,11 +315,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1845.1.1
         latest_usage_date = 1870.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -356,11 +359,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1900.1.1
         latest_usage_date = 1920.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -400,11 +403,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1855
         latest_usage_date = 1875
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -444,11 +447,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1880.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -489,11 +492,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1925.1.1
         latest_usage_date = 1936.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -533,11 +536,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1890.1.1
         latest_usage_date = 1910.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -844,7 +847,7 @@

 	last_name = Daquilema
 	historical = yes
 	female = no
-	is_agitator = yes 
+	is_agitator = yes
 	culture = cu:quechua
 	religion = rel:catholic
 	interest_group = ig_rural_folk
@@ -875,9 +878,9 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_rural_folk
-        }   
+        }
         earliest_usage_date = 1870.1.1
         latest_usage_date = 1885.1.1
         chance = 50
-    }   
-}
```

## common/character_templates/country_fra.txt
```diff
--- 1.7.6/common/character_templates/country_fra.txt

+++ 1.10.6/common/character_templates/country_fra.txt

@@ -6,6 +6,7 @@

 	first_name = Louis-Philippe
 	last_name = d_Orleans
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	birth_date = 1773.10.6
 	dna = dna_king_louis_philippe_01
@@ -32,6 +33,7 @@

 	first_name = "Ferdinand_Philippe"
 	last_name = d_Orleans
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1810.9.3
 	interest_group = ig_armed_forces
@@ -53,6 +55,7 @@

 	first_name = "Victor"
 	last_name = "de_Broglie"
 	historical = yes
+	culture = primary_culture
 	dna = dna_victor_de_broglie
 	birth_date = 1785.11.28
 	ig_leader = yes
@@ -68,6 +71,7 @@

 	first_name = "Adolphe"
 	last_name = "Thiers"
 	historical = yes
+	culture = primary_culture
 	birth_date = 1797.4.15
 	dna = dna_adolphe_thiers
 	ig_leader = yes
@@ -83,6 +87,7 @@

 	first_name = "Jacques"
 	last_name = "Laffitte"
 	historical = yes
+	culture = primary_culture
 	birth_date = 1767.10.24
 	ig_leader = yes
 	dna = dna_jacques_laffitte
@@ -98,6 +103,7 @@

 	first_name = "Jean-Francois"
 	last_name = "Mocquard"
 	historical = yes
+	culture = primary_culture
 	birth_date = 1791.11.11
 	ig_leader = yes
 	dna = dna_jean_francois_mocquard
@@ -113,6 +119,7 @@

 	first_name = "Fran_Cois-Ren_E"
 	last_name = "de_Chateaubriand"
 	historical = yes
+	culture = primary_culture
 	birth_date = 1768.9.4
 	dna = dna_francois_rene_de_chateaubriand
 	ig_leader = yes
@@ -129,6 +136,7 @@

 	first_name = "Jean-de-Dieu"
 	last_name = "Soult"
 	historical = yes
+	culture = primary_culture
 	dna = dna_jean_de_dieu_soult
 	birth_date = 1769.3.29
 	ig_leader = yes
@@ -145,6 +153,7 @@

 	first_name = "Mathieu"
 	last_name = "de_la_Dr_Ome"
 	historical = yes
+	culture = primary_culture
 	dna = dna_mathieu_de_la_drome
 	birth_date = 1808.6.4
 	ig_leader = yes
@@ -160,12 +169,14 @@

 	first_name = "Charles"
 	last_name = "Fourier"
 	historical = yes
+	culture = primary_culture
 	dna = dna_charles_fourier
 	birth_date = 1772.4.7
 	ig_leader = yes
 	interest_group = ig_trade_unions
-	ideology = ideology_radical
-	traits = {
+	ideology = ideology_utopian
+	traits = {
+		literary
 		basic_political_operator
 		bigoted
 	}
@@ -179,6 +190,7 @@

 	first_name = Thomas
 	last_name = Bugeaud
 	historical = yes
+	culture = primary_culture
 	dna = dna_thomas_robert_bugeaud
 	birth_date = 1784.10.15
 	interest_group = ig_rural_folk
@@ -195,6 +207,7 @@

 	first_name = Bertrand
 	last_name = Clauzel
 	historical = yes
+	culture = primary_culture
 	dna = dna_bertrand_clauzel
 	birth_date = 1772.12.12
 	interest_group = ig_armed_forces
@@ -210,7 +223,8 @@

 	first_name = Guy-Victor
 	last_name = Duperre
 	historical = yes
-	dna = dna_guy_victor_duperre 
+	culture = primary_culture
+	dna = dna_guy_victor_duperre
 	birth_date = 1775.2.20
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -225,6 +239,7 @@

 	first_name = Charles
 	last_name = Baudin
 	historical = yes
+	culture = primary_culture
 	dna = dna_charles_baudin
 	birth_date = 1784.7.21
 	interest_group = ig_armed_forces
@@ -241,7 +256,8 @@

 	first_name = Honore_Charles
 	last_name = Reille
 	historical = yes
-	dna = dna_honore_charles_reille 
+	culture = primary_culture
+	dna = dna_honore_charles_reille
 	birth_date = 1775.9.1
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -256,6 +272,7 @@

 	first_name = Guillaume
 	last_name = Dode_de_la_Brunerie
 	historical = yes
+	culture = primary_culture
 	birth_date = 1775.4.30
 	interest_group = ig_armed_forces
 	ideology = ideology_reformer
@@ -287,7 +304,7 @@

 	on_created = {
 		set_variable = {
 			name = orleanist_leader
-		}				
+		}
 	}
 }
 
@@ -308,7 +325,7 @@

 	on_created = {
 		set_variable = {
 			name = orleanist_leader
-		}				
+		}
 	}
 }
 
@@ -327,7 +344,7 @@

 	on_created = {
 		set_variable = {
 			name = orleanist_leader
-		}				
+		}
 	}
 }
 
@@ -348,7 +365,7 @@

 	on_created = {
 		set_variable = {
 			name = orleanist_leader
-		}				
+		}
 	}
 }
 
@@ -372,7 +389,7 @@

 	on_created = {
 		set_variable = {
 			name = legitimist_leader
-		}				
+		}
 	}
 }
 
@@ -394,7 +411,7 @@

 	on_created = {
 		set_variable = {
 			name = legitimist_leader
-		}				
+		}
 	}
 }
 
@@ -416,7 +433,7 @@

 	on_created = {
 		set_variable = {
```

## common/character_templates/country_gbr.txt
```diff
--- 1.7.6/common/character_templates/country_gbr.txt

+++ 1.10.6/common/character_templates/country_gbr.txt

@@ -19,8 +19,8 @@

     on_created = {
         set_variable = {
             name = is_billy
-        }   
-        set_variable = is_married       
+        }
+        set_variable = is_married
     }
 }
 gbr_queen_victoria_template = {
@@ -41,7 +41,42 @@

     on_created = {
         set_variable = {
             name = is_victoria
-        }               
+        }
+    }
+}
+gbr_albert_edward_template = {
+    # Edward VII
+    first_name = Edward
+    last_name = of_Saxe-Coburg-Gotha
+    historical = yes
+    female = no
+    noble = yes
+    birth_date = 1841.11.09
+    dna = dna_edward_vii
+    culture = cu:british
+    interest_group = ig_industrialists
+    ideology = ideology_moderate
+    traits = {
+        erudite
+        charismatic
+        inexperienced
+    }
+}
+gbr_george_v_template = {
+    # George V
+    first_name = George
+    last_name = of_Saxe-Coburg-Gotha
+    historical = yes
+    female = no
+    noble = yes
+    birth_date = 1865.06.03
+    dna = dna_george_v
+    culture = cu:british
+    interest_group = ig_industrialists
+    ideology = ideology_moderate
+    traits = {
+        meticulous
+        inexperienced
     }
 }
 
@@ -53,6 +88,7 @@

     first_name = William
     last_name = Lamb
     historical = yes
+    culture = primary_culture
     birth_date = 1779.3.15
     ig_leader = yes
     interest_group = ig_intelligentsia
@@ -69,7 +105,7 @@

     culture = cu:british
     female = no
     ig_leader = yes
-    religion = protestant
+    religion = rel:protestant
     ideology = ideology_market_liberal
     interest_group = ig_industrialists
     birth_date = 1788.2.5
@@ -84,6 +120,7 @@

     first_name = William
     last_name = Howley
     historical = yes
+    culture = primary_culture
     birth_date = 1766.2.12
     ig_leader = yes
     interest_group = ig_devout
@@ -97,10 +134,12 @@

     first_name = Robert
     last_name = Owen
     historical = yes
+    culture = primary_culture
+    religion = rel:atheist
     birth_date = 1771.5.14
     ig_leader = yes
     interest_group = ig_trade_unions
-    ideology = ideology_moderate
+    ideology = ideology_utopian
     traits = {
         cautious
         honorable
@@ -112,6 +151,7 @@

     first_name = Rowland
     last_name = Hill
     historical = yes
+    culture = primary_culture
     birth_date = 1772.8.11
     ig_leader = yes
     interest_group = ig_armed_forces
@@ -126,6 +166,7 @@

     first_name = Thomas
     last_name = Barnes
     historical = yes
+    culture = primary_culture
     birth_date = 1785.9.11
     ig_leader = yes
     interest_group = ig_petty_bourgeoisie
@@ -141,10 +182,11 @@

     first_name = Edward
     last_name = Smith-Stanley
     historical = yes
+    culture = primary_culture
     birth_date = 1799.1.1
     ig_leader = yes
     interest_group = ig_landowners
-    ideology = ideology_traditionalist
+    ideology = ideology_liberal_leader
     traits = {
         imperious
         arrogant
@@ -156,6 +198,7 @@

     first_name = Charles
     last_name = Gordon_Lennox
     historical = yes
+    culture = primary_culture
     birth_date = 1781.8.3
     ig_leader = yes
     interest_group = ig_rural_folk
@@ -195,11 +238,11 @@

                 has_variable = chose_conservatism
                 has_variable = chose_ethno_nationalism
             }
-        }   
+        }
         earliest_usage_date = 1836.1.1
-        latest_usage_date = 1852.1.1    
+        latest_usage_date = 1852.1.1
         chance = 10
-    } 
+    }
 }
 
 gbr_wellington_character_template = {
@@ -208,7 +251,7 @@

     historical = yes
     culture = cu:british
     female = no
-    religion = protestant
+    religion = rel:protestant
     ideology = ideology_jingoist_leader
     dna = dna_lord_wellington
     interest_group = ig_armed_forces
@@ -218,7 +261,7 @@

         celebrity_commander
         expert_defensive_strategist
         brave
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
             exists = c:GBR
@@ -226,10 +269,7 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            OR = {
-                is_interest_group_type = ig_industrialists
-                is_interest_group_type = ig_landowners
-            }
+            is_interest_group_type = ig_armed_forces
             NOR = {
                 has_variable = communist_ig_var
                 has_variable = chose_vanguardism
@@ -237,11 +277,11 @@

                 has_variable = chose_conservatism
                 has_variable = chose_ethno_nationalism
             }
-        }   
+        }
         earliest_usage_date = 1836.1.1
-        latest_usage_date = 1852.1.1    
+        latest_usage_date = 1852.1.1
         chance = 75
-    }   
+    }
 }
 
 gbr_disraeli_character_template = { # Disraeli, Jingoist, Landowners
@@ -251,16 +291,16 @@

     culture = cu:british
     female = no
     dna = dna_benjamin_disraeli
-    religion = protestant
+    religion = rel:protestant
     ideology = ideology_jingoist_leader
```

## common/character_templates/country_kor.txt
```diff
--- 1.7.6/common/character_templates/country_kor.txt

+++ 1.10.6/common/character_templates/country_kor.txt

@@ -5,6 +5,7 @@

 	first_name = "Hwan"
 	last_name = "Yi"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	birth_date = 1827.9.8
 	dna = dna_king_heonjong
@@ -21,6 +22,7 @@

 	first_name = "Byeon"
 	last_name = "Yi"
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1831.7.25
 	interest_group = ig_landowners
@@ -35,6 +37,7 @@

 	first_name = Myongbok
 	last_name = Yi
 	historical = yes
+	culture = primary_culture
 	birth_date = 1852.9.8
 	heir = yes
 	interest_group = ig_industrialists
@@ -52,6 +55,7 @@

 	first_name = Sang-hwang
 	last_name = Yi
 	historical = yes
+	culture = primary_culture
 	birth_date = 1763.6.1 # Only birth year known
 	ig_leader = yes
 	interest_group = ig_landowners
@@ -67,6 +71,7 @@

 	first_name = Jeong-hui
 	last_name = Gim
 	historical = yes
+	culture = primary_culture
 	birth_date = 1786.6.3
 	ig_leader = yes
 	interest_group = ig_intelligentsia
@@ -83,6 +88,7 @@

 	first_name = In-young
 	last_name = Jo
 	historical = yes
+	culture = primary_culture
 	birth_date = 1782.5.23 # Only birth year known
 	ig_leader = yes
 	interest_group = ig_armed_forces
@@ -98,6 +104,7 @@

 	first_name = Sang-ok
 	last_name = Im
 	historical = yes
+	culture = primary_culture
 	birth_date = 1779.12.12 # Only birth year known
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
@@ -115,6 +122,7 @@

 	first_name = Ok
 	last_name = Namgung
 	historical = yes
+	culture = primary_culture
 	birth_date = 1803.7.8 # Only birth year known
 	interest_group = ig_landowners
 	ideology = ideology_royalist
@@ -126,6 +134,7 @@

 	first_name = Ja-young
 	last_name = Min
 	historical = yes
+	culture = primary_culture
 	birth_date = 1851.11.17
 	female = yes
 	dna = dna_myeongseong
```

## common/character_templates/country_kra.txt
```diff
--- 1.7.6/common/character_templates/country_kra.txt

+++ 1.10.6/common/character_templates/country_kra.txt

@@ -5,6 +5,7 @@

 	first_name = "Kasper"
 	last_name = "Wieloglowski"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	ig_leader = yes
 	birth_date = 1780.1.4
@@ -20,10 +21,11 @@

 ### Interest Group Leaders ###
 
 KRA_Jozef_Haller = {
-	# Józef Haller, President of the Sentate of Krakow 
+	# Józef Haller, President of the Sentate of Krakow
 	first_name = "Jozef_2"
 	last_name = "Haller"
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	birth_date = 1783.4.6 # Only year known
 	interest_group = ig_petty_bourgeoisie
@@ -56,6 +58,7 @@

 	first_name = "Hilary_Walenty"
 	last_name = "Meciszewski"
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	birth_date = 1802.2.7
 	interest_group = ig_intelligentsia
```

## common/character_templates/country_per.txt
```diff
--- 1.7.6/common/character_templates/country_per.txt

+++ 1.10.6/common/character_templates/country_per.txt

@@ -6,6 +6,7 @@

     first_name = "Mohammad_Shah"
     last_name = "Qajar"
     historical = yes
+    culture = primary_culture
     ruler = yes
     birth_date = 1808.1.5
     dna = dna_king_mohammad_shah_qajar
@@ -20,6 +21,7 @@

     first_name = "Nasir_al-Din"
     last_name = "Qajar"
     historical = yes
+    culture = primary_culture
     heir = yes
     birth_date = 1831.7.16
 	dna = dna_naser_qajar
@@ -55,9 +57,9 @@

 		}
 		role = general
 		earliest_usage_date = 1915.1.1 # colonel
-		latest_usage_date = 1936.1.1	
+		latest_usage_date = 1936.1.1
 		chance = 25
-	} 
+	}
     interest_group_leader_usage = {
         country_trigger = {
             exists = c:PER
@@ -66,11 +68,11 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_armed_forces
-        }   
+        }
         earliest_usage_date = 1919.1.1 # Minister of War
         latest_usage_date = 1936.1.1
         chance = 75
-    }  
+    }
 }
 
 # Mirza Kuchik Khan
@@ -100,7 +102,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_rural_folk
-        }   
+        }
         earliest_usage_date = 1909.1.1
         latest_usage_date = 1936.1.1
         chance = 75
@@ -116,8 +118,8 @@

             OR = {
                 is_interest_group_type = ig_rural_folk
                 is_interest_group_type = ig_armed_forces
-            } 
-        }   
+            }
+        }
         earliest_usage_date = 1909.1.1
         latest_usage_date = 1936.1.1
         chance = 50
@@ -154,8 +156,8 @@

                 is_interest_group_type = ig_petty_bourgeoisie
                 is_interest_group_type = ig_intelligentsia
                 is_interest_group_type = ig_rural_folk
-            } 
-        }   
+            }
+        }
         earliest_usage_date = 1905.1.1
         latest_usage_date = 1936.1.1
         chance = 50
```

## common/character_templates/country_peu.txt
```diff
--- 1.7.6/common/character_templates/country_peu.txt

+++ 1.10.6/common/character_templates/country_peu.txt

@@ -5,6 +5,7 @@

 	first_name = "Luis_2_Jose"
 	last_name = "de_Orbegoso"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	age = 41
 	dna = dna_luis_jose_de_orbegoso
@@ -23,6 +24,7 @@

 	first_name = "Nicolas_2"
 	last_name = "de_Pierola_y_Flores"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	age = 48
 	interest_group = ig_intelligentsia
@@ -62,6 +64,7 @@

 	first_name = Felipe
 	last_name = Salaverry
 	historical = yes
+	culture = primary_culture
 	birth_date = 1806.5.3
 	ig_leader = yes
 	interest_group = ig_armed_forces
@@ -79,8 +82,9 @@

 	first_name = Agustin
 	last_name = Gamarra
 	historical = yes
+	culture = primary_culture
 	birth_date = 1785.8.27
-	ig_leader = yes
+	is_agitator = yes
 	interest_group = ig_landowners
 	ideology = ideology_authoritarian
 	traits = {
@@ -94,7 +98,7 @@

 #	# Vigil, liberal priest, deputy of the republic of Brazil, and generally a political sort of guy. Also royalist sometimes too? Strange fellow.
 #	first_name = Francisco
 #	last_name = de_Paula_GonzA_lez_Vigil
-#	historical = yes
+#	historical = yes	culture = primary_culture
 #	birth_date = 1792.9.13
 #	ig_leader = yes
 #	interest_group = ig_intelligentsia
@@ -112,6 +116,7 @@

 	first_name = JosE_
 	last_name = de_Goyeneche
 	historical = yes
+	culture = primary_culture
 	age = 1784.1.19
 	ig_leader = yes
 	interest_group = ig_devout
@@ -148,6 +153,7 @@

 	first_name = Manuel
 	last_name = Salazar_y_BaquI_jano
 	historical = yes
+	culture = primary_culture
 	birth_date = 1777.12.24
 	interest_group = ig_intelligentsia
 	traits = {
@@ -188,11 +194,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1842.1.1
         latest_usage_date = 1865.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -225,11 +231,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1855.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -262,11 +268,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1847.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -299,11 +305,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1865.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -336,11 +342,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1870.1.1
         latest_usage_date = 1890.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -374,11 +380,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1844.1.1
         latest_usage_date = 1858.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -409,16 +415,16 @@

 			}
 			has_dlc_feature = rp1_content
 			NOT = {
-				has_law = law_type:law_closed_borders
+				has_law_or_variant = law_type:law_closed_borders
 			}
 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1855.1.1
         latest_usage_date = 1880.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -450,11 +456,11 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1852.1.1
         latest_usage_date = 1868.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -487,16 +493,16 @@

 		}
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1875.1.1
         latest_usage_date = 1900.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
 PEU_julio_cesar_arana_del_aguila = { # Julio César Arana del Águila
-	first_name = Julio_Cesar
+	first_name = Julio_CE_sar
 	last_name = Arana_del_Aguila
 	historical = yes
 	female = no
```

## common/character_templates/country_pra.txt
```diff
--- 1.7.6/common/character_templates/country_pra.txt

+++ 1.10.6/common/character_templates/country_pra.txt

@@ -20,8 +20,8 @@

 			this = c:PRA
 		}
 		role = general
-		earliest_usage_date = 1836.1.1 
-		latest_usage_date = 1850.1.1	
+		earliest_usage_date = 1836.1.1
+		latest_usage_date = 1850.1.1
 		chance = 75
 	}
 }
```

## common/character_templates/country_prg.txt
```diff
--- 1.7.6/common/character_templates/country_prg.txt

+++ 1.10.6/common/character_templates/country_prg.txt

@@ -56,8 +56,8 @@

 	interest_group = ig_intelligentsia
 	ideology = ideology_despotic_utopian
 	traits = {
-		ambitious
-		cruel # More ruthless, but not far off cruel in how he ruled.
+		cautious
+		ruthless
 		erudite
 	}
 	on_created = {
@@ -141,7 +141,7 @@

 	trait_generation = { }
 }
 
-# Mariano Roque Alonso Romero, commander of fortifications 
+# Mariano Roque Alonso Romero, commander of fortifications
 PRG_mariano_roque_alonso = {
 	first_name = "Mariano_Roque"
 	last_name = "Alonso"
@@ -211,11 +211,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1868.1.1
         latest_usage_date = 1880.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -249,11 +249,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1905.1.1
         latest_usage_date = 1920.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -287,11 +287,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1910.1.1
         latest_usage_date = 1925.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -325,17 +325,17 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1865.1.1
         latest_usage_date = 1880.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
 PRG_pedro_taboada_zarza = { # Pedro Antonio Taboada Zarza
 	first_name = Pedro_Antonio
-	last_name = Zarza 
+	last_name = Zarza
 	historical = yes
 	female = no
 	ig_leader = yes
@@ -363,11 +363,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1885.1.1
         latest_usage_date = 1900.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -381,7 +381,7 @@

 	religion = rel:catholic
 	interest_group = ig_intelligentsia
 	ideology = ideology_reformer
-	birth_date = 1862.1.1 
+	birth_date = 1862.1.1
 	traits = {
 		erudite
 		basic_diplomat
@@ -401,11 +401,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1890.1.1
         latest_usage_date = 1920.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -417,7 +417,7 @@

 	ig_leader = yes
 	culture = primary_culture
 	religion = rel:catholic
-	interest_group = ig_trade_unions 
+	interest_group = ig_trade_unions
 	ideology = ideology_social_democrat
 	birth_date = 1885.7.30
 	traits = {
@@ -439,11 +439,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_trade_unions
-        }   
+        }
         earliest_usage_date = 1906.1.1
         latest_usage_date = 1936.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -476,11 +476,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1930.1.1
         latest_usage_date = 1936.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -512,19 +512,19 @@

 			}
 			has_dlc_feature = rp1_content
 			NOR = {
-				has_law = law_type:law_closed_borders
-				has_law = law_type:law_national_supremacy
-				has_law = law_type:law_ethnostate
-				has_law = law_type:law_state_religion
+				has_law_or_variant = law_type:law_closed_borders
+				has_law_or_variant = law_type:law_national_supremacy
+				has_law_or_variant = law_type:law_ethnostate
+				has_law_or_variant = law_type:law_state_religion
 			}
         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1910.1.1
         latest_usage_date = 1930.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -558,11 +558,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1895.1.1
         latest_usage_date = 1930.1.1
         chance = 50
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -796,7 +796,7 @@

```

## common/character_templates/country_rus.txt
```diff
--- 1.7.6/common/character_templates/country_rus.txt

+++ 1.10.6/common/character_templates/country_rus.txt

@@ -6,13 +6,14 @@

 	first_name = Nikolai
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	interest_group = ig_landowners
 	ideology = ideology_traditionalist
 	ruler = yes
 	birth_date = 1796.7.6
 	dna = dna_tsar_nicolas_01
 	traits = {
-		arrogant 
+		arrogant
 		pious
 		imposing
 	}
@@ -28,17 +29,18 @@

 	first_name = Aleksandr
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1818.4.29
 	dna = dna_tsar_alexander_02
 	interest_group = ig_landowners
 	ideology = ideology_market_liberal
 	traits = {
-		meticulous 
+		meticulous
 		romantic
 	}
 	trait_generation = {
-		
+
 	}
 }
 
@@ -46,17 +48,18 @@

 	first_name = Nikolai
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1843.9.8
 	dna = dna_tsarevich_nicholas
 	interest_group = ig_intelligentsia
 	ideology = ideology_reformer
 	traits = {
-		erudite 
+		erudite
 		romantic
 	}
 	trait_generation = {
-		
+
 	}
 }
 
@@ -64,6 +67,7 @@

 	first_name = Aleksandr
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1845.3.10
 	dna = dna_tsar_alexander_03
@@ -75,7 +79,7 @@

 		bigoted
 	}
 	trait_generation = {
-		
+
 	}
 }
 
@@ -83,17 +87,18 @@

 	first_name = Nikolai
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1868.5.18
 	dna = dna_tsar_nicolas_02
 	interest_group = ig_landowners
 	ideology = ideology_authoritarian
 	traits = {
-		imperious 
+		imperious
 		pious
 	}
 	trait_generation = {
-		
+
 	}
 }
 
@@ -101,17 +106,18 @@

 	first_name = Georgy
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1871.5.9
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
 	traits = {
-		erudite 
-		basic_naval_commander 
+		erudite
+		basic_naval_commander
 		sickly
 	}
 	trait_generation = {
-		
+
 	}
 }
 
@@ -119,16 +125,17 @@

 	first_name = Mikhail
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1878.5.9
 	interest_group = ig_landowners
 	ideology = ideology_moderate
 	traits = {
-		basic_artillery_commander 
-		tactful 
+		basic_artillery_commander
+		tactful
 	}
 	trait_generation = {
-		
+
 	}
 }
 
@@ -136,21 +143,22 @@

 	first_name = Alexei
 	last_name = Romanov
 	historical = yes
+	culture = primary_culture
 	heir = yes
 	birth_date = 1904.8.12
 	interest_group = ig_landowners
 	ideology = ideology_jingoist_leader
 	traits = {
-		sickly 
+		sickly
 		romantic
 		arrogant
 	}
 	trait_generation = {
-		
-	}
-}
-
-### IG Leaders 
+
+	}
+}
+
+### IG Leaders
 
 # Starting IG Leaders
 
@@ -159,6 +167,7 @@

 	first_name = Aleksandr
 	last_name = von_Benckendorff
 	historical = yes
+	culture = primary_culture
 	birth_date = 1781.7.4
 	ig_leader = yes
 	interest_group = ig_armed_forces
@@ -173,6 +182,7 @@

 	first_name = Mikhail
 	last_name = Speransky
 	historical = yes
+	culture = primary_culture
 	birth_date = 1772.1.12
 	ig_leader = yes
 	interest_group = ig_intelligentsia
@@ -188,6 +198,7 @@

 	first_name = Sergei
 	last_name = Uvarov
 	historical = yes
+	culture = primary_culture
 	birth_date = 1786.9.5
 	ig_leader = yes
 	interest_group = ig_landowners
@@ -202,6 +213,7 @@

 	first_name = Filaret
 	last_name = Drozdov
 	historical = yes
+	culture = primary_culture
 	birth_date = 1783.1.6 # Gregorian calendar. Philaret was born on December 26, 1782 in the /Julian/ Calendar. Please don't write complaints about how his birthday should be in December. Please.
```

## common/character_templates/country_tur.txt
```diff
--- 1.7.6/common/character_templates/country_tur.txt

+++ 1.10.6/common/character_templates/country_tur.txt

@@ -1,108 +1,413 @@

 ﻿### Turkey/Ottoman Empire character template file ###
 
-# Ottoman Empire - TUR
 # Turkey & the Ottoman Empire - TUR
+
+tur_mahmut_osmanoglu_template = {
+	# Mahmud II of the Ottoman Empire
+	first_name = Mahmut
+	last_name = Osmanoglu
+	historical = yes
+	culture = primary_culture
+	ruler = yes
+	birth_date = 1785.7.20
+	dna = dna_mahmud_02
+	interest_group = ig_intelligentsia
+	ideology = ideology_moderate
+	traits = {
+		ambitious
+		tuberculosis
+	}
+}
+
+tur_abdulmecid_osmanoglu_template = {
+	first_name = Abdulmecid
+	last_name = Osmanoglu
+	historical = yes
+	culture = primary_culture
+	heir = yes
+	noble = yes
+	birth_date = 1823.4.25
+	interest_group = ig_intelligentsia
+	ideology = ideology_modernizer_leader
+	traits = {
+		trait_child
+		aesthete
+	}
+}
+
+TUR_mehmet_emin_rauf_pasha = {
+	# Mehmed Emin Rauf Pasha, Grand Vizier of the Ottoman Empire 1833-1839, 1842-1846, and in 1852
+	first_name = "Mehmet_Emin_Rauf"
+	last_name = "Pasha"
+	historical = yes
+	culture = primary_culture
+	dna = dna_mehmed_emin_rauf_pasha
+	age = 56 # not sure of his actual birth date, born in 1780
+	ig_leader = yes
+	interest_group = ig_landowners
+	ideology = ideology_moderate
+	traits = {
+		cautious
+		basic_entrepreneur
+	}
+}
+
+TUR_mustafa_reshid_pasha = {
+	# Mustafa Reshid Pasha, architect of the Tanzimat Reforms
+	first_name = "Mustafa_Reshid"
+	last_name = "Pasha"
+	historical = yes
+	culture = primary_culture
+	dna = dna_mustafa_reshid_pasha
+	birth_date = 1800.3.13
+	ig_leader = yes
+	interest_group = ig_intelligentsia
+	ideology = ideology_modernizer_leader
+	traits = {
+		experienced_political_operator
+		experienced_diplomat
+		persistent
+	}
+}
+
+TUR_mustafa_bushatli = {
+	# Mustafa Pasha Bushatli, last hereditary governor of northern Albania
+	first_name = "Mustafa"
+	last_name = "Bushatli"
+	historical = yes
+	age = 39 # not sure of his actual birth date, born in 1797
+	ig_leader = yes
+	culture = cu:albanian
+	interest_group = ig_rural_folk
+	ideology = ideology_traditionalist
+	traits = {
+		imperious
+	}
+}
+
+TUR_koca_huesrev_pasha = {
+	# Koca Husrev Mehmed Pasha
+	first_name = "Koca_Huesrev"
+	last_name = "Pasha"
+	historical = yes
+	culture = primary_culture
+	dna = dna_koca_husrev_mehmed_pasha
+	age = 67 # not sure of his actual birth date, born in 1756 or thereabouts
+	ig_leader = yes
+	interest_group = ig_armed_forces
+	ideology = ideology_reformer
+	traits = {
+	}
+}
+
+TUR_mustafa_asim_mekkizade = {
+	# Mekkizade Mustafa Asim Efendi, Sheikh-ul-Islam of the Ottoman Empire from 1818-1819, 1823-1825, 1833-1846
+	first_name = "Mustafa_Asim"
+	last_name = "Mekkizade"
+	historical = yes
+	culture = primary_culture
+	age = 74
+	ig_leader = yes
+	interest_group = ig_devout
+	ideology = ideology_traditionalist
+	traits = {
+		tactful
+	}
+}
+
+TUR_resid_mehmed_pasha = {
+	is_general = yes
+	first_name = Resid_Mehmed
+	last_name = "Pasha"
+	historical = yes
+	culture = primary_culture
+	dna = dna_reshid_mehmed_pasha
+	age = 56
+	hq = region_balkans
+	commander_rank = commander_rank_3
+	traits = {
+		mountain_commander
+		cruel
+	}
+}
+
+TUR_abdulkerim_nadir_pasha = {
+	is_general = yes
+	first_name = abdulkerim_nadir
+	last_name = "Pasha"
+	historical = yes
+	culture = primary_culture
+	age = 29
+	dna = dna_abdulkerim_nadir_pasha
+	hq = region_anatolia
+	commander_rank = commander_rank_3
+	traits = {
+		cruel
+		basic_offensive_planner
+	}
+}
+
+
+TUR_yaver_pasha = {
+	is_admiral = yes
+	first_name = "Yaver"
+	last_name = "Pasha"
+	historical = yes
+	culture = primary_culture
+	dna = dna_yaver_pasha
+	hq = region_anatolia
+	commander_rank = commander_rank_3
+	age = 42
+	traits = {
+		basic_diplomat
+		basic_naval_commander
+	}
+}
+
+# Generated Rulers
+
+tur_abdulaziz_osmanoglu_template = {
+	first_name = Abdulaziz
+	last_name = Osmanoglu
+	historical = yes
+	culture = cu:turkish
+	heir = yes
+	female = no
+	dna = dna_sultan_abdulaziz
+	ideology = ideology_traditionalist
+	interest_group = ig_landowners
+	birth_date = 1842.2.8
+	traits = {
+		imposing
+		pious
+	}
+	on_created = {
+		set_variable = is_abdulaziz_osmanoglu
+	}
+}
+
+tur_murad_v_osmanoglu_template = {
+	first_name = Murad
+	last_name = Osmanoglu
+	historical = yes
+	culture = cu:turkish
+	heir = yes
+	female = no
+	birth_date = 1840.9.21
```

## common/character_templates/country_uru.txt
```diff
--- 1.7.6/common/character_templates/country_uru.txt

+++ 1.10.6/common/character_templates/country_uru.txt

@@ -5,6 +5,7 @@

 	first_name = "Manuel"
 	last_name = "Oribe"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	ig_leader = yes
 	age = 44
@@ -24,6 +25,7 @@

 	first_name = Fructuoso
 	last_name = Rivera
 	historical = yes
+	culture = primary_culture
 	birth_date = 1789.10.27
 	ig_leader = yes
 	is_general = yes
@@ -42,6 +44,7 @@

 	first_name = Juan_Antonio
 	last_name = Lavalleja
 	historical = yes
+	culture = primary_culture
 	birth_date = 1784.6.24
 	ig_leader = yes
 	is_general = yes
@@ -60,6 +63,7 @@

 	first_name = Joaquin
 	last_name = Suarez
 	historical = yes
+	culture = primary_culture
 	birth_date = 1781.8.18
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
@@ -75,7 +79,7 @@

 #	# Carlos Anaya
 #	first_name = Carlos
 #	last_name = Anaya
-#	historical = yes
+#	historical = yes	culture = primary_culture
 #	birth_date = 1777.11.4
 #	ig_leader = yes
 #	interest_group = ig_landowners
@@ -94,6 +98,7 @@

 	first_name = Ignacio
 	last_name = Oribe
 	historical = yes
+	culture = primary_culture
 	birth_date = 1795.7.30
 	interest_group = ig_landowners
 	traits = {
@@ -134,11 +139,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1843.1.1
         latest_usage_date = 1880.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -172,11 +177,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1845.1.1
         latest_usage_date = 1855.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -210,11 +215,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1847.1.1
         latest_usage_date = 1868.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -248,11 +253,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1875.1.1
         latest_usage_date = 1885.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -286,11 +291,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_armed_forces
-        }   
+        }
         earliest_usage_date = 1872.1.1
         latest_usage_date = 1882.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -324,11 +329,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1876.1.1
         latest_usage_date = 1891.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -363,11 +368,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1888.1.1
         latest_usage_date = 1900.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -402,11 +407,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1890.1.1
         latest_usage_date = 1920.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -441,11 +446,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1920.1.1
         latest_usage_date = 1936.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -479,11 +484,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_trade_unions
-        }   
+        }
         earliest_usage_date = 1910.1.1
         latest_usage_date = 1936.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -496,7 +501,7 @@

 	culture = primary_culture
 	religion = rel:catholic
 	interest_group = ig_petty_bourgeoisie
-	ideology = ideology_republican
+	ideology = ideology_republican_leader
 	birth_date = 1879.9.21
 	traits = {
 		direct
```

## common/character_templates/country_usa.txt
```diff
--- 1.7.6/common/character_templates/country_usa.txt

+++ 1.10.6/common/character_templates/country_usa.txt

@@ -2,13 +2,188 @@

 # USA - United States of America
 
 # United States - USA
+
+# Starting characters
+
+USA_john_calhoun = {
+	first_name = John
+	last_name = Calhoun
+	historical = yes
+	culture = cu:dixie
+	birth_date = 1782.3.18
+	dna = dna_calhoun
+	ig_leader = yes
+	interest_group = ig_landowners
+	ideology = ideology_slaver
+	traits = {
+		bigoted
+		experienced_political_operator
+	}
+}
+
+USA_henry_clay = {
+	first_name = Henry
+	last_name = Clay
+	historical = yes
+	culture = cu:dixie
+	birth_date = 1777.4.12
+	dna = dna_clay
+	ig_leader = yes
+	interest_group = ig_intelligentsia
+	ideology = ideology_pacifist
+	traits = {
+		meticulous
+		experienced_political_operator
+	}
+}
+
+USA_daniel_webster = {
+	first_name = Daniel
+	last_name = Webster
+	historical = yes
+	culture = cu:yankee
+	birth_date = 1782.1.18
+	dna = dna_webster
+	ig_leader = yes
+	interest_group = ig_petty_bourgeoisie
+	ideology = ideology_republican_leader
+	traits = {
+		arrogant
+		inspirational_orator
+		experienced_political_operator
+	}
+}
+
+USA_charles_finney = {
+	first_name = Charles
+	last_name = Finney
+	historical = yes
+	culture = cu:yankee
+	birth_date = 1792.8.29
+	dna = dna_finney
+	ig_leader = yes
+	interest_group = ig_devout
+	ideology = ideology_abolitionist
+	traits = {
+		pious
+		cautious
+		basic_political_operator
+	}
+}
+
+USA_robert_rantoul = {
+	first_name = Robert
+	last_name = Rantoul
+	historical = yes
+	culture = cu:yankee
+	birth_date = 1805.8.13
+	dna = dna_rantoul
+	ig_leader = yes
+	interest_group = ig_trade_unions
+	ideology = ideology_moderate
+	traits = {
+		meticulous
+		basic_political_operator
+		erudite
+	}
+}
+
+USA_winfield_scott = {
+	first_name = Winfield
+	last_name = Scott
+	historical = yes
+	culture = cu:dixie
+	birth_date = 1786.6.13
+	dna = dna_winfield_scott
+	is_general = yes
+	ig_leader = yes
+	interest_group = ig_armed_forces
+	ideology = ideology_jingoist_leader
+	hq = region_new_england
+	traits = {
+		traditionalist_commander
+		basic_diplomat
+		cautious
+	}
+}
+
+USA_cornelius_vanderbilt = {
+	first_name = Cornelius
+	last_name = Vanderbilt
+	historical = yes
+	culture = cu:yankee
+	birth_date = 1794.5.27
+	dna = dna_vanderbilt
+	ig_leader = yes
+	interest_group = ig_industrialists
+	ideology = ideology_moderate
+	traits = {
+		basic_political_operator
+		expensive_tastes
+		meticulous
+	}
+}
+
+USA_zachary_taylor = {
+	is_general = yes
+	first_name = Zachary
+	last_name = Taylor
+	historical = yes
+	culture = cu:dixie
+	birth_date = 1784.11.24
+	dna = dna_zachary_taylor
+	interest_group = ig_landowners
+	ideology = ideology_moderate
+	hq = region_the_midwest
+	traits = {
+		experienced_offensive_planner
+		direct
+		innovative
+	}
+}
+
+USA_isaac_hull = { # Sea
+	is_admiral = yes
+	first_name = Isaac
+	last_name = Hull
+	historical = yes
+	culture = cu:yankee
+	birth_date = 1773.3.9
+	dna = dna_isaac_hull
+	interest_group = ig_industrialists
+	ideology = ideology_moderate
+	hq = region_new_england
+	traits = {
+		expert_naval_commander
+		dockyard_master
+		arrogant
+	}
+}
+
+USA_elie_augustus_frederick_lavallette = { # USA, Admiral
+	is_admiral = yes
+	first_name = Elie_Augustus_Frederick
+	last_name = Lavallette
+	historical = yes
+	culture = cu:dixie
+	interest_group = ig_landowners
+	ideology = ideology_moderate
+	birth_date = 1776.2.9
+	dna = dna_elie_af_lavallette
+	hq = region_dixie
+	traits = {
+		brave
+		basic_naval_commander
+	}
+}
+
 usa_lincoln_character_template = {
     first_name = Abraham
     last_name = Lincoln
     historical = yes
     culture = cu:yankee
     female = no
-    religion = protestant
+    religion = rel:protestant
     ideology = ideology_abolitionist
     interest_group = ig_petty_bourgeoisie
     birth_date = 1809.2.12
@@ -17,7 +192,7 @@

         experienced_political_operator
         inspirational_orator
         tactful
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
```

## common/character_templates/country_vnz.txt
```diff
--- 1.7.6/common/character_templates/country_vnz.txt

+++ 1.10.6/common/character_templates/country_vnz.txt

@@ -5,6 +5,7 @@

 	first_name = "Jose_Maria"
 	last_name = "Vargas"
 	historical = yes
+	culture = primary_culture
 	ruler = yes
 	birth_date = 1786.3.10
 	dna = dna_president_jose_maria_vargas
@@ -23,6 +24,7 @@

 	first_name = "JosE_"
 	last_name = "PA_ez"
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	is_general = yes
 	birth_date = 1790.6.13
@@ -41,6 +43,7 @@

 	first_name = Tomas
 	last_name = Lander
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	birth_date = 1787.12.29
 	interest_group = ig_landowners
@@ -75,6 +78,7 @@

 	first_name = "JosE_"
 	last_name = "Monagas"
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	#is_general = yes # He was a general, but Venezuela has too many generals
 	birth_date = 1784.10.28
@@ -88,6 +92,7 @@

 	first_name = "Santiago"
 	last_name = "Marino_2"
 	historical = yes
+	culture = primary_culture
 	ig_leader = yes
 	is_general = yes #
 	birth_date = 1786.3.10
@@ -106,6 +111,7 @@

 	first_name = Tomas
 	last_name = de_Heres
 	historical = yes
+	culture = primary_culture
 	birth_date = 1795.9.18
 	is_general = yes
 	interest_group = ig_armed_forces # practically born into the army
@@ -151,11 +157,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1865.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -190,11 +196,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1840.1.1
         latest_usage_date = 1870.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -228,11 +234,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1850.1.1
         latest_usage_date = 1866.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -267,11 +273,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1885.1.1
         latest_usage_date = 1905.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -307,16 +313,16 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_industrialists
-        }   
+        }
         earliest_usage_date = 1870.1.1
         latest_usage_date = 1910.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
 VNZ_jose_gil_fortoul = { # José Gil Fortoul
-	first_name = Jose_Gil 
+	first_name = Jose_Gil
 	last_name = Fortoul
 	historical = yes
 	female = no
@@ -346,11 +352,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
-        }   
+        }
         earliest_usage_date = 1900.1.1
         latest_usage_date = 1935.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -386,11 +392,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_landowners
-        }   
+        }
         earliest_usage_date = 1903.1.1
         latest_usage_date = 1935.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -402,7 +408,7 @@

 	ig_leader = yes
 	culture = primary_culture
 	religion = rel:catholic
-	interest_group = ig_devout 
+	interest_group = ig_devout
 	ideology = ideology_moderate
 	birth_date = 1814.10.10 # Guesswork
 	traits = {
@@ -425,11 +431,11 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_devout
-        }   
+        }
         earliest_usage_date = 1853.1.1
         latest_usage_date = 1882.1.1
         chance = 75
-    }   
+    }
 	trait_generation = { }
 }
 
@@ -464,15 +470,15 @@

         }
         interest_group_trigger = {
 			is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
         earliest_usage_date = 1895.1.1
         latest_usage_date = 1920.1.1
         chance = 75
-    }   
-	trait_generation = { }
-}
-
-VNZ_leopoldo_baptista = { # Leopoldo Baptista 
+    }
+	trait_generation = { }
+}
+
+VNZ_leopoldo_baptista = { # Leopoldo Baptista
 	first_name = Leopoldo
 	last_name = Baptista
 	historical = yes
@@ -480,7 +486,7 @@

```

## common/character_templates/default_template.txt
```diff
--- 1.7.6/common/character_templates/default_template.txt

+++ 1.10.6/common/character_templates/default_template.txt

@@ -5,13 +5,13 @@

 	first_name = culture 		# Picks a random first and last name from the culture, combines those together to make one name
 	last_name = culture
 	historical = no
-	culture = primary_culture
+	culture = ig_before_primary_culture # Picks a random culture from the list of cultures defined in the Interest Group of the character. If no such list exist, pick a primary culture
 	female = no
 	dna = random 				# Generate random dna from a random ethnicity in the culture
 	age = default 				# A random age base on AGE_GENERATION_STARTVAL + ( random_int % ( AGE_GENERATION_DICE_ROLL_MAGNITUDE + 1 ) )
 	interest_group = random 	# Select a random interest group based on clout
 	commander_rank = default	# commander rank if this character would be a military commander
-	trait_generation = { 		# this effect will run as soon as the character is created (should only be used for traits)	
+	trait_generation = { 		# this effect will run as soon as the character is created (should only be used for traits)
 		if = {
 			limit = {
 				trait_value > 0
@@ -27,7 +27,7 @@

 			limit = {
 				age < define:NCharacters|ADULT_AGE
 			}
-			add_trait = trait_child						
+			add_trait = trait_child
 		}
 		if = {
 			limit = {
@@ -36,27 +36,27 @@

 			}
 			add_random_trait = personality
 			if = {
-				limit = { 
+				limit = {
 					OR = {
 						NOT = { has_variable = has_historical_traits }
 						trait_value <= 3
 					}
 				}
-				add_random_trait = skill			
+				add_random_trait = skill
 			}
-		}	
+		}
 
 		if = {
 			limit = {
 				age >= 45
 				trait_value < 8
-			}		
+			}
 			random_list = {
 				33 = {}
 				33 = { add_experience = 1 }
-				33 = { 
+				33 = {
 					add_experience = 2
-					add_random_trait = skill 
+					add_random_trait = skill
 				}
 			}
 		}
@@ -68,7 +68,24 @@

 			random_list = {
 				95 = {}
 				5 = { add_random_trait = condition }
-			}						
+			}
+		}
+	}
+
+	on_created = {
+		if = {
+			limit = {
+				exists = owner
+				culture = {
+					is_primary_culture_of = ROOT.owner
+				}
+				NOT = {
+					religion = {
+						ROOT.owner.religion = this
+					}
+				}
+			}
+			change_character_religion = ROOT.owner.religion
 		}
 	}
 }
```

## common/character_templates/dreyfus_template.txt
```diff
--- 1.7.6/common/character_templates/dreyfus_template.txt

+++ 1.10.6/common/character_templates/dreyfus_template.txt

@@ -3,7 +3,7 @@

 	last_name = Dreyfus
 	historical = yes
 	culture = cu:ashkenazi
-	religion = jewish
+	religion = rel:jewish
 	female = no
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -22,7 +22,7 @@

 	last_name = Esterhazy
 	historical = yes
 	culture = cu:french
-	religion = catholic
+	religion = rel:catholic
 	female = no
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -41,7 +41,7 @@

 	last_name = Zola
 	historical = yes
 	culture = cu:french
-	religion = catholic
+	religion = rel:catholic
 	female = no
 	ig_leader = yes
 	interest_group = ig_intelligentsia
```

## common/character_templates/garibaldi_template.txt
```diff
--- 1.7.6/common/character_templates/garibaldi_template.txt

+++ 1.10.6/common/character_templates/garibaldi_template.txt

@@ -3,9 +3,9 @@

 	last_name = Garibaldi
 	historical = yes
 	culture = cu:north_italian
-	religion = catholic # He hated the pope, but still identified as a Christian
+	religion = rel:catholic # He hated the pope, but still identified as a Christian
 	interest_group = ig_trade_unions
-	is_agitator = yes 
+	is_agitator = yes
 	female = no
 	birth_date = 1807.7.4
 	dna = dna_giuseppe_garibaldi
```

## common/character_templates/historical_agitators.txt
```diff
--- 1.7.6/common/character_templates/historical_agitators.txt

+++ 1.10.6/common/character_templates/historical_agitators.txt

@@ -28,8 +28,8 @@

             OR = {
                 is_interest_group_type = ig_intelligentsia
                 is_interest_group_type = ig_trade_unions
-            } 
-        }   
+            }
+        }
 		earliest_usage_date = 1840.6.30 # first publication of "What is to be Done?""
 		latest_usage_date = 1865.1.19
 		chance = 50
@@ -65,8 +65,8 @@

             OR = {
                 is_interest_group_type = ig_intelligentsia
                 is_interest_group_type = ig_trade_unions
-            } 
-        }   
+            }
+        }
 		earliest_usage_date = 1872.9.15 # Malatesta met Bakunin at the Saint-Inier Congress
 		latest_usage_date = 1900.1.1
 		chance = 50
@@ -87,7 +87,7 @@

 	traits = {
 		bigoted
 		ambitious
-		direct
+		experienced_entrepreneur
 	}
 	agitator_usage = {
 		country_trigger = {
@@ -101,11 +101,22 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_industrialists
-        }   
+        }
 		earliest_usage_date = 1908.8.12 # first production Model T
 		latest_usage_date = 1935.12.31
 		chance = 50
 	}
+    executive_usage = {
+        country_trigger = {
+            has_dlc_feature = mp1_content
+        }
+        company_trigger = {
+            is_company_type = company_type:company_ford_motor
+        }
+        earliest_usage_date = 1908.8.12 # first production Model T
+		latest_usage_date = 1935.12.31
+        chance = 100
+    }
 }
 
 agitator_louise_michel = {
@@ -134,8 +145,8 @@

             OR = {
                 is_interest_group_type = ig_intelligentsia
                 is_interest_group_type = ig_trade_unions
-            } 
-        }   
+            }
+        }
 		earliest_usage_date = 1869.1.1
 		latest_usage_date = 1890.1.1
 		chance = 50
@@ -168,8 +179,8 @@

             OR = {
                 is_interest_group_type = ig_trade_unions
                 is_interest_group_type = ig_rural_folk
-            } 
-        }   
+            }
+        }
 		earliest_usage_date = 1909.1.1
 		latest_usage_date = 1935.12.31
 		chance = 50
@@ -195,6 +206,9 @@

 	agitator_usage = {
 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
+			NOT = {
+				has_variable = ernst_rohm_spawn
+			}
 			OR = {
 				c:BAV ?= this
 				c:SGF ?= this
@@ -207,11 +221,16 @@

             OR = {
                 is_interest_group_type = ig_armed_forces
                 is_interest_group_type = ig_petty_bourgeoisie
-            } 
-        }   
+            }
+        }
 		earliest_usage_date = 1917.1.1
 		latest_usage_date = 1935.12.31
 		chance = 25
+	}
+	on_created = {
+		owner = {
+			set_variable = ernst_rohm_spawn
+		}
 	}
 }
 
@@ -234,7 +253,7 @@

 	agitator_usage = {
 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
-			NOT = { has_law = law_type:law_slavery_banned }
+			NOT = { has_law_or_variant = law_type:law_slavery_banned }
 			OR = {
 				c:USA ?= this
 				c:CSA ?= this
@@ -244,7 +263,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_intelligentsia
-        }   
+        }
 		earliest_usage_date = 1840.1.1
 		latest_usage_date = 1877.1.1
 		chance = 50
@@ -275,7 +294,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_armed_forces
-        }   
+        }
 		earliest_usage_date = 1876.3.9 # End of the Egyptian-Ethiopian War
 		latest_usage_date = 1901.5.1
 		chance = 50
@@ -306,7 +325,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_trade_unions
-        }   
+        }
 		earliest_usage_date = 1893.6.20 # foundation of the American Railway Union
 		latest_usage_date = 1921.12.25
 		chance = 50
@@ -327,6 +346,7 @@

 		demagogue
 		charismatic
 		honorable
+		basic_offensive_planner
 	}
 	agitator_usage = {
 		country_trigger = {
@@ -336,7 +356,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_landowners
-        }   
+        }
 		earliest_usage_date = 1868.1.27
 		latest_usage_date = 1877.9.24
 		chance = 50
@@ -366,7 +386,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_landowners
-        }   
+        }
 		earliest_usage_date = 1868.8.2
 		latest_usage_date = 1885.8.28
 		chance = 50
@@ -397,7 +417,7 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_armed_forces
-        }   
+        }
 		earliest_usage_date = 1906.1.1
 		latest_usage_date = 1922.8.4
 		chance = 25
@@ -435,6 +455,9 @@

 	agitator_usage = {
 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
+			NOT = {
+				has_variable = alfred_hugenberg_spawn
+			}
 			OR = {
 				c:HAN ?= this
 				c:NGF ?= this
@@ -444,10 +467,15 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_petty_bourgeoisie
-        }   
+        }
 		earliest_usage_date = 1916.1.1
 		latest_usage_date = 1936.1.1
 		chance = 25
+	}
+	on_created = {
```

## common/character_templates/historical_commanders_africa.txt
```diff
--- 1.7.6/common/character_templates/historical_commanders_africa.txt

+++ 1.10.6/common/character_templates/historical_commanders_africa.txt

@@ -4,7 +4,7 @@

 	historical = yes
 	culture = cu:berber
 	female = yes
-	religion = sunni
+	religion = rel:sunni
 	commander_rank = default
 	interest_group = ig_devout
 	ideology = ideology_theocrat
@@ -75,7 +75,7 @@

 	historical = yes
 	culture = cu:berber
 	female = no
-	religion = sunni
+	religion = rel:sunni
 	commander_rank = default
 	interest_group = ig_landowners
 	ideology = ideology_traditionalist
@@ -89,7 +89,7 @@

 		country_trigger = {
 			NOT = {
 				exists = c:AIT
-			}	
+			}
 			OR = {
 				AND = {
 					exists = c:ALD
@@ -133,7 +133,7 @@

 		}
 		role = general
 		earliest_usage_date = 1836.1.1
-		latest_usage_date = 1854.1.1	
+		latest_usage_date = 1854.1.1
 		chance = 75
 	}
 }
```

## common/character_templates/historical_commanders_americas.txt
```diff
--- 1.7.6/common/character_templates/historical_commanders_americas.txt

+++ 1.10.6/common/character_templates/historical_commanders_americas.txt

@@ -6,7 +6,7 @@

 	historical = yes
 	culture = cu:brazilian
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_royalist
@@ -24,7 +24,7 @@

 		}
 		role = admiral
 		earliest_usage_date = 1836.1.1
-		latest_usage_date = 1870.1.1	
+		latest_usage_date = 1870.1.1
 		chance = 75
 	}
 }
@@ -35,7 +35,7 @@

 	historical = yes
 	culture = cu:brazilian
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_royalist
@@ -53,7 +53,7 @@

 		}
 		role = admiral
 		earliest_usage_date = 1847.1.1
-		latest_usage_date = 1870.1.1	
+		latest_usage_date = 1870.1.1
 		chance = 75
 	}
 }
@@ -64,7 +64,7 @@

 	historical = yes
 	culture = cu:brazilian
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_landowners
 	ideology = ideology_royalist
@@ -81,7 +81,7 @@

 		}
 		role = general
 		earliest_usage_date = 1836.1.1
-		latest_usage_date = 1870.1.1	
+		latest_usage_date = 1870.1.1
 		chance = 75
 	}
 }
@@ -92,7 +92,7 @@

 	historical = yes
 	culture = cu:south_andean
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_petty_bourgeoisie
 	ideology = ideology_reformer
@@ -109,8 +109,8 @@

 			this = c:CHL
 		}
 		role = admiral
-		earliest_usage_date = 1872.1.1 
-		latest_usage_date = 1890.1.1	
+		earliest_usage_date = 1872.1.1
+		latest_usage_date = 1890.1.1
 		chance = 75
 	}
 }
@@ -121,7 +121,7 @@

 	historical = yes
 	culture = cu:mexican
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_reformer
@@ -139,7 +139,7 @@

 		}
 		role = general
 		earliest_usage_date = 1860.1.1
-		latest_usage_date = 1890.1.1	
+		latest_usage_date = 1890.1.1
 		chance = 75
 	}
 }
@@ -149,7 +149,7 @@

 	historical = yes
 	culture = cu:mexican
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_petty_bourgeoisie
 	ideology = ideology_radical
@@ -167,7 +167,7 @@

 		}
 		role = general
 		earliest_usage_date = 1856.1.1
-		latest_usage_date = 1880.1.1	
+		latest_usage_date = 1880.1.1
 		chance = 75
 	}
 }
@@ -178,7 +178,7 @@

 	historical = yes
 	culture = cu:platinean
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -194,8 +194,8 @@

 			this = c:PRG
 		}
 		role = general
-		earliest_usage_date = 1855.1.1 
-		latest_usage_date = 1880.1.1	
+		earliest_usage_date = 1855.1.1
+		latest_usage_date = 1880.1.1
 		chance = 75
 	}
 }
@@ -206,7 +206,7 @@

 	historical = yes
 	culture = cu:platinean
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -222,8 +222,8 @@

 			this = c:PRG
 		}
 		role = general
-		earliest_usage_date = 1858.1.1 
-		latest_usage_date = 1880.1.1	
+		earliest_usage_date = 1858.1.1
+		latest_usage_date = 1880.1.1
 		chance = 75
 	}
 }
@@ -234,7 +234,7 @@

 	historical = yes
 	culture = cu:platinean
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -250,8 +250,8 @@

 			this = c:PRG
 		}
 		role = general
-		earliest_usage_date = 1863.1.1 
-		latest_usage_date = 1890.1.1	
+		earliest_usage_date = 1863.1.1
+		latest_usage_date = 1890.1.1
 		chance = 75
 	}
 }
@@ -262,7 +262,7 @@

 	historical = yes
 	culture = cu:platinean
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
 	ideology = ideology_moderate
@@ -278,8 +278,8 @@

 			this = c:PRG
 		}
 		role = general
-		earliest_usage_date = 1860.1.1 
-		latest_usage_date = 1880.1.1	
+		earliest_usage_date = 1860.1.1
+		latest_usage_date = 1880.1.1
 		chance = 75
 	}
 }
@@ -290,7 +290,7 @@

 	historical = yes
 	culture = cu:platinean
 	female = no
-	religion = catholic
+	religion = rel:catholic
 	commander_rank = default
 	interest_group = ig_armed_forces
```

## common/character_templates/historical_commanders_asia.txt
```diff
--- 1.7.6/common/character_templates/historical_commanders_asia.txt

+++ 1.10.6/common/character_templates/historical_commanders_asia.txt

@@ -5,7 +5,7 @@

 	historical = yes
 	culture = cu:pashtun
 	female = no
-	religion = sunni
+	religion = rel:sunni
 	commander_rank = default
 	interest_group = ig_landowners
 	birth_date = 1800.1.1 # Uncertain birth date
@@ -18,145 +18,11 @@

 		}
 		role = general
 		earliest_usage_date = 1836.1.1
-		latest_usage_date = 1865.1.1	
+		latest_usage_date = 1865.1.1
 		chance = 75
 	}
 }
-# China - CHI
-chi_admiral_ding_ruchang = {
-	first_name = Ruchang
-	last_name = Ding
-	historical = yes
-	culture = cu:han
-	female = no
-	ideology = ideology_moderate
-	commander_rank = default
-	interest_group = ig_armed_forces
-	birth_date = 1836.11.18
-	traits = {
-		basic_naval_commander
-		dockyard_master
-		direct
-	}
-	commander_usage = {
-		country_trigger = {
-			exists = c:CHI
-			this = c:CHI
-		}
-		role = admiral
-		earliest_usage_date = 1875.2.5
-		latest_usage_date = 1905.1.1	
-		chance = 50
-	}
-}
-chi_admiral_sa_chenbing = {
-	first_name = Chenbing
-	last_name = Sa
-	historical = yes
-	culture = cu:han
-	female = no
-	ideology = ideology_moderate
-	commander_rank = default
-	interest_group = ig_armed_forces
-	birth_date = 1859.4.30
-	traits = {
-		basic_naval_commander
-		innovative
-		cautious
-	}
-	commander_usage = {
-		country_trigger = {
-			exists = c:CHI
-			this = c:CHI
-		}
-		role = admiral
-		earliest_usage_date = 1892.2.5
-		latest_usage_date = 1920.1.1	
-		chance = 50
-	}
-}
-chi_general_yuan_shikai = {
-	first_name = Shikai
-	last_name = Yuan
-	historical = yes
-	culture = cu:han
-	female = no
-	ideology = ideology_reformer
-	commander_rank = default
-	interest_group = ig_armed_forces
-	birth_date = 1859.9.16
-	traits = {
-		ambitious
-		persistent
-		# army reformer, but insignificant field commander 
-	}
-	commander_usage = {
-		country_trigger = {
-			exists = c:CHI
-			this = c:CHI
-		}
-		role = general
-		earliest_usage_date = 1885.1.1
-		latest_usage_date = 1920.1.1	
-		chance = 50
-	}
-}
-chi_general_zeng_guofan = {
-	first_name = Guofan
-	last_name = Zeng
-	historical = yes
-	culture = cu:han
-	female = no
-	ideology = ideology_traditionalist
-	commander_rank = default
-	interest_group = ig_armed_forces
-	birth_date = 1811.11.26
-	traits = {
-		plains_commander
-		pious
-		pillager
-	}
-	commander_usage = {
-		country_trigger = {
-			exists = c:CHI
-			this = c:CHI
-		}
-		role = general
-		earliest_usage_date = 1851.1.1
-		latest_usage_date = 1870.1.1	
-		chance = 50
-	}
-}
-chi_general_sengge_rinchen = {
-	first_name = Sengge_Rinchen
-	last_name = Borjigin
-	historical = yes
-	culture = cu:mongol
-	female = no
-	ideology = ideology_royalist
-	commander_rank = default
-	interest_group = ig_landowners
-	birth_date = 1811.2.26
-	traits = {
-		stalwart_defender
-		experienced_artillery_commander
-		meticulous
-	}
-	commander_usage = {
-		country_trigger = {
-			exists = c:CHI
-			this = c:CHI
-			c:CHI = { 
-				has_law = law_type:law_monarchy 
-				owns_entire_state_region = STATE_HINGGAN
-			}
-		}
-		role = general
-		earliest_usage_date = 1850.1.1
-		latest_usage_date = 1873.1.1	
-		chance = 50
-	}
-}
+
 # Japan - JAP
 jap_admiral_togo = {
 	first_name = Heihachiro
@@ -180,33 +46,7 @@

 		}
 		role = admiral
 		earliest_usage_date = 1883.2.5
-		latest_usage_date = 1913.1.1	
-		chance = 50
-	}
-}
-jap_general_saigo = {
-	first_name = Takamori
-	last_name = Saigo
-	historical = yes
-	culture = cu:japanese
-	female = no
-	ideology = ideology_jingoist_leader
-	commander_rank = default
-	interest_group = ig_landowners
-	birth_date = 1828.1.23
-	traits = {
-		basic_offensive_planner
-		romantic
-		brave
-	}
-	commander_usage = {
-		country_trigger = {
-			exists = c:JAP
-			this = c:JAP
-		}
-		role = general
-		earliest_usage_date = 1860.1.1
-		latest_usage_date = 1880.1.1	
+		latest_usage_date = 1913.1.1
 		chance = 50
 	}
 }
@@ -232,7 +72,7 @@

 		}
 		role = general
 		earliest_usage_date = 1889.1.1
-		latest_usage_date = 1906.1.1	
+		latest_usage_date = 1906.1.1
```

## common/character_templates/historical_commanders_europe.txt
```diff
--- 1.7.6/common/character_templates/historical_commanders_europe.txt

+++ 1.10.6/common/character_templates/historical_commanders_europe.txt

@@ -1,256 +1,5 @@

-﻿# Austria - AUS
-aus_admiral_tegetthoff = {
-	first_name = Wilhelm
-	last_name = von_Tegetthoff
-	historical = yes
-	culture = cu:south_german
-	female = no
-	ideology = ideology_reformer
-	commander_rank = default
-	interest_group = ig_armed_forces
-	birth_date = 1827.12.23
-	traits = {
-		expert_naval_commander
-		direct
-		innovative
-	}
-	commander_usage = {
-		country_trigger = {
-			OR = {
-				AND = { 
-					exists = c:AUS 
-					this = c:AUS
-				}
-				AND = { 
-					NOT = { exists = c:AUS } 
-					exists = c:GER 
-					this = c:GER
-					c:GER = { owns_entire_state_region = STATE_AUSTRIA } 
-				}
-			}
-		}
-		role = admiral
-		earliest_usage_date = 1854.1.1
-		latest_usage_date = 1880.1.1	
-		chance = 50
-	}
-}
-aus_admiral_archduke_friedrich = {
-	first_name = Archduke_Friedrich
-	last_name = von_Habsburg_Lothringen
-	historical = yes
-	culture = cu:south_german
-	female = no
-	ideology = ideology_reformer
-	commander_rank = default
-	dna = dna_archduke_friedrich
-	interest_group = ig_armed_forces
-	birth_date = 1821.5.14
-	traits = {
-		basic_naval_commander
-		brave
-		meticulous
-	}
-	commander_usage = {
-		country_trigger = {
-			OR = {
-				AND = { 
-					exists = c:AUS 
-					this = c:AUS
-					c:AUS = { has_law = law_type:law_monarchy }
-				}
-				AND = { 
-					NOT = { exists = c:AUS } 
-					exists = c:GER 
-					this = c:GER
-					c:GER = { 
-						owns_entire_state_region = STATE_AUSTRIA 
-						has_law = law_type:law_monarchy 
-					}
-				}
-			}
-		}
-		role = admiral
-		earliest_usage_date = 1840.1.1
-		latest_usage_date = 1870.1.1	
-		chance = 50
-	}
-}
-aus_general_von_windisch_gratz = {
-	first_name = Alfred
-	last_name = von_Windisch_Gratz
-	historical = yes
-	culture = cu:south_german
-	female = no
-	ideology = ideology_traditionalist
-	commander_rank = default
-	interest_group = ig_landowners
-	birth_date = 1787.5.11
-	traits = {
-		cautious
-	}
-	commander_usage = {
-		country_trigger = {
-			OR = {
-				AND = { 
-					exists = c:AUS 
-					this = c:AUS
-				}
-				AND = { 
-					NOT = { exists = c:AUS } 
-					exists = c:GER 
-					this = c:GER
-					c:GER = { owns_entire_state_region = STATE_AUSTRIA } 
-				}
-			}
-		}
-		role = general
-		earliest_usage_date = 1836.1.1
-		latest_usage_date = 1850.1.1	
-		chance = 50
-	}
-}
-aus_general_von_hotzendorf = {
-	first_name = Franz_Conrad
-	last_name = von_Hotzendorf
-	historical = yes
-	culture = cu:south_german
-	female = no
-	ideology = ideology_traditionalist
-	commander_rank = default
-	interest_group = ig_landowners
-	birth_date = 1852.11.11
-	traits = {
-		basic_offensive_planner
-		arrogant
-		reckless
-	}
-	commander_usage = {
-		country_trigger = {
-			OR = {
-				AND = { 
-					exists = c:AUS 
-					this = c:AUS
-				}
-				AND = { 
-					NOT = { exists = c:AUS } 
-					exists = c:GER 
-					this = c:GER
-					c:GER = { owns_entire_state_region = STATE_AUSTRIA } 
-				}
-			}
-		}
-		role = general
-		earliest_usage_date = 1876.1.1
-		latest_usage_date = 1925.1.1
-		chance = 50
-	}
-}
-aus_general_boroevic = {
-	first_name = Svetozar
-	last_name = BoroeviC
-	historical = yes
-	culture = cu:south_german
-	female = no
-	ideology = ideology_royalist
-	commander_rank = default
-	dna = dna_svetozar_boroevic
-	interest_group = ig_armed_forces
-	birth_date = 1856.12.13
-	traits = {
-		expert_defensive_strategist
-		experienced_offensive_planner
-		popular_commander
-	}
-	commander_usage = {
-		country_trigger = {
-			OR = {
-				AND = { 
-					exists = c:AUS 
-					this = c:AUS
-					c:AUS = { owns_entire_state_region = STATE_CROATIA } 
-				}
-				AND = { 
-					exists = c:CRO 
-					this = c:CRO
-					c:CRO = { owns_entire_state_region = STATE_CROATIA } 
-				}
-				AND = { 
-					NOT = { exists = c:AUS } 
-					exists = c:GER 
-					this = c:GER
-					c:GER = { owns_entire_state_region = STATE_CROATIA } 
-				}
-			}
-		}
-		role = general
-		earliest_usage_date = 1896.1.1
-		latest_usage_date = 1927.1.1	
-		chance = 50
-	}
-}
-aus_general_von_benedek = {
-	first_name = Ludwig
-	last_name = von_Benedek
-	historical = yes
-	culture = cu:south_german
-	female = no
```

## common/character_templates/historical_leaders_africa.txt
```diff
--- 1.7.6/common/character_templates/historical_leaders_africa.txt

+++ 1.10.6/common/character_templates/historical_leaders_africa.txt

@@ -1,43 +1,4 @@

-﻿# Egypt - EGY
-egy_muhammad_ali_template = {
-    # Muhammad Ali
-    first_name = "Muhammad_Ali"
-    last_name = "al-_Alawi"
-    historical = yes
-    ruler = yes
-    culture = cu:albanian
-    birth_date = 1769.3.4
-    dna = dna_muhammad_ali
-    interest_group = ig_armed_forces
-    ideology = ideology_jingoist_leader
-    traits = {
-        ambitious
-        persistent
-        innovative
-    }
-}
-egy_ibrahim_alawi_template = {
-    # Ibrahim Pasha of Egypt
-    first_name = Ibrahim
-    last_name = "al-_Alawi"
-    historical = yes
-    heir = yes
-    dna = dna_ibrahim_pasha
-    culture = cu:albanian
-    is_general = yes
-    age = 47
-    interest_group = ig_armed_forces
-    ideology = ideology_jingoist_leader
-    hq = region_nile_basin
-    commander_rank = commander_rank_3
-    traits = {
-        persistent
-        experienced_offensive_planner
-        pillager
-    }
-}
-
-# Transvaal - TRN
+﻿# Transvaal - TRN
 TRN_paul_kruger_template = { # Paul Kruger
     first_name = Paul
     last_name = Kruger
@@ -45,13 +6,13 @@

     culture = cu:boer
     female = no
     dna = dna_paul_kruger
-    religion = protestant
+    religion = rel:protestant
     ideology = ideology_traditionalist
     interest_group = ig_rural_folk
     birth_date = 1825.10.10
     traits = {
         pious
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
             exists = c:TRN
@@ -74,7 +35,7 @@

         earliest_usage_date = 1852.1.1
         latest_usage_date = 1899.1.1
         chance = 50
-    }   
+    }
 }
 
 # Zulu
@@ -82,6 +43,7 @@

     first_name = "Dingane"
     last_name = "Zulu"
     historical = yes
+    culture = primary_culture
     ruler = yes
     age = 41
     dna = dna_dingane
@@ -96,6 +58,7 @@

     first_name = "Cetshwayo"
     last_name = "Zulu"
     historical = yes
+    culture = primary_culture
     ruler = yes
     birth_date = 1826.4.27 # don't know his actual birthdate
     interest_group = ig_armed_forces
```

## common/character_templates/historical_leaders_americas.txt
```diff
--- 1.7.6/common/character_templates/historical_leaders_americas.txt

+++ 1.10.6/common/character_templates/historical_leaders_americas.txt

@@ -4,6 +4,7 @@

     first_name = "Pedro"
     last_name = "de_Braganca"
     historical = yes
+    culture = primary_culture
     ruler = yes
     birth_date = 1825.12.2
     dna = dna_emperor_pedro_02
@@ -21,7 +22,7 @@

     historical = yes
     culture = cu:zapotec
     female = no
-    religion = catholic
+    religion = rel:catholic
     ideology = ideology_market_liberal
     interest_group = ig_intelligentsia
     birth_date = 1806.3.21
@@ -30,7 +31,7 @@

         experienced_political_operator
         direct
         persistent
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
             exists = c:MEX
@@ -42,7 +43,7 @@

                 is_interest_group_type = ig_petty_bourgeoisie
                 is_interest_group_type = ig_intelligentsia
                 is_interest_group_type = ig_rural_folk
-            } 
+            }
             NOR = {
 				has_variable = communist_ig_var
 				has_variable = chose_vanguardism
@@ -50,25 +51,9 @@

 				has_variable = chose_conservatism
 				has_variable = chose_ethno_nationalism
 			}
-        }   
+        }
         earliest_usage_date = 1836.1.1
         latest_usage_date = 1872.1.1
         chance = 75
-    }   
-}
-mex_miguel_barragan_template = {
-    # Miguel Barragan, notionally president of Mexico
-    first_name = Miguel
-    last_name = Barragan
-    historical = yes
-    ruler = yes
-    #ig_leader = yes
-    interest_group = ig_armed_forces
-    ideology = ideology_moderate
-    birth_date = 1789.3.8
-    dna = dna_miguel_barragan
-    traits = {
-        reserved # Santa Anna's puppet
-        wounded # Probably contracted typhus, just needed something to make him less healthy here. Resigned February 27th, 1836, died March 1st, 1836
     }
 }
```

## common/character_templates/historical_leaders_europe.txt
```diff
--- 1.7.6/common/character_templates/historical_leaders_europe.txt

+++ 1.10.6/common/character_templates/historical_leaders_europe.txt

@@ -1,80 +1,11 @@

-﻿# Austria - AUS
-aus_ferdinand_I_habsburg_template = {
-    # Ferdinand I of Austria
-    first_name = Ferdinand
-    last_name = von_Habsburg
-    historical = yes
-    ruler = yes
-    birth_date = 1793.4.19
-    dna = dna_emperor_ferdinand_01
-    interest_group = ig_landowners
-    ideology = ideology_moderate
-    traits = {
-        arrogant
-        psychological_affliction
-        sickly
-    }
-    on_created = {
-        set_variable = is_married
-    }
-}
-aus_franz_josef_I_habsburg_template = {
-    first_name = Franz_Josef
-    last_name = von_Habsburg
-    historical = yes
-    heir = yes
-    noble = yes
-    birth_date = 1830.8.18
-    interest_group = ig_landowners
-    ideology = ideology_moderate
-    traits = {
-        trait_child
-    }
-}
-
-# Belgium - BEL
-bel_leopold_saxe_coburg_gotha_template = {
-    # Leopold I
-    first_name = "Leopold"
-    last_name = "of_Saxe-Coburg-Gotha"
-    historical = yes
-    culture = cu:south_german
-    religion = rel:protestant
-    ruler = yes
-    birth_date = 1790.12.16
-    dna = dna_king_leopold_01
-    interest_group = ig_intelligentsia
-    ideology = ideology_moderate
-    traits = {
-        tactful
-    }
-    on_created = {
-        set_variable = is_married
-    }
-}
-bel_leopold_II_saxe_coburg_gotha_template = {
-    # Leopold II
-    first_name = "Leopold"
-    last_name = "of_Saxe-Coburg-Gotha"
-    historical = yes
-    heir = yes
-   dna = dna_leopold_ii
-    birth_date = 1835.4.9
-    interest_group = ig_petty_bourgeoisie
-    ideology = ideology_royalist
-    traits = {
-        trait_child
-    }
-}
-
-# France - FRA
+﻿# France - FRA
 fra_clemenceau_character_template = {
     first_name = Georges
     last_name = Clemenceau
     historical = yes
     culture = cu:french
     female = no
-    religion = catholic
+    religion = rel:catholic
     ideology = ideology_radical
     interest_group = ig_intelligentsia
     dna = dna_georges_clemenceau
@@ -83,7 +14,7 @@

         experienced_political_operator
         persistent
         direct
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
             has_dlc_feature = voice_of_the_people_preorder
@@ -92,7 +23,7 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_intelligentsia    
+            is_interest_group_type = ig_intelligentsia
             NOR = {
 				has_variable = communist_ig_var
 				has_variable = chose_vanguardism
@@ -100,11 +31,11 @@

 				has_variable = chose_conservatism
 				has_variable = chose_ethno_nationalism
 			}
-        }   
+        }
         earliest_usage_date = 1871.1.1
         latest_usage_date = 1929.1.1
         chance = 50
-    }   
+    }
 }
 
 # Frankfurt - FRM
@@ -114,7 +45,7 @@

     historical = yes
     culture = cu:north_german
     female = no
-    religion = protestant
+    religion = rel:protestant
     ideology = ideology_reformer
     interest_group = ig_intelligentsia
     birth_date = 1786.2.24
@@ -123,7 +54,7 @@

         basic_political_operator
         erudite
         literary
-    }   
+    }
     interest_group_leader_usage = {
         country_trigger = {
             OR = {
@@ -137,19 +68,19 @@

         }
         interest_group_trigger = {
             is_marginal = no
-            is_interest_group_type = ig_intelligentsia    
+            is_interest_group_type = ig_intelligentsia
             NOR = {
 				has_variable = communist_ig_var
 				has_variable = chose_vanguardism
 				has_variable = chose_fascism
 				has_variable = chose_conservatism
 				has_variable = chose_ethno_nationalism
-			}   
-        }   
+			}
+        }
         earliest_usage_date = 1836.1.1
         latest_usage_date = 1850.1.1
         chance = 20
-    }   
+    }
 }
 
 # Norway
@@ -160,7 +91,7 @@

     culture = cu:norwegian
     birth_date = 1817.10.14
     ig_leader = yes
-    dna = dna_marcus_thrane 
+    dna = dna_marcus_thrane
     interest_group = ig_trade_unions
     ideology = ideology_radical
     traits = {
@@ -176,68 +107,19 @@

         interest_group_trigger = {
             is_marginal = no
             is_interest_group_type = ig_trade_unions
-        }   
+        }
         earliest_usage_date = 1848.1.1
-        latest_usage_date = 1890.1.1    
+        latest_usage_date = 1890.1.1
         chance = 50
-    } 
-}
-
-# Prussia - PRU
-pru_bismarck_character_template = {
-    first_name = Otto
-    last_name = von_Bismarck
-    historical = yes
-    culture = cu:north_german
-    female = no
-    religion = protestant
-    ideology = ideology_royalist
-    interest_group = ig_landowners
-    birth_date = 1815.4.1
-    traits = {
-        experienced_political_operator
-        masterful_diplomat
-        direct
-    }   
-    interest_group_leader_usage = {
-        country_trigger = {
-            OR = {
```

## common/character_templates/wilde_template.txt
```diff
--- 1.7.6/common/character_templates/wilde_template.txt

+++ 1.10.6/common/character_templates/wilde_template.txt

@@ -7,7 +7,7 @@

 	dna = dna_oscar_wilde
 	interest_group = ig_intelligentsia
 	birth_date = 1854.10.16
-	religion = catholic
+	religion = rel:catholic
 	traits = {
 		romantic
 	}
```

## common/character_traits/condition_traits.txt
```diff
--- 1.7.6/common/character_traits/condition_traits.txt

+++ 1.10.6/common/character_traits/condition_traits.txt

@@ -195,10 +195,51 @@

 
 	weight = {
 		value = age
+		subtract = 40
+		divide = 10
+		floor = 0.1 #chances reduced since we added tuberculosis
+
+		if = {
+			limit = {
+				has_trait = sickly
+			}
+			multiply = 2
+		}
+	}
+
+	replace = {
+	}
+}
+
+tuberculosis = {
+	type = condition
+	texture = "gfx/interface/icons/character_trait_icons/tuberculosis.dds"
+
+	character_modifier = {
+		character_health_add = -0.6
+	}
+
+	command_modifier = {
+	}
+
+	country_modifier = {
+	}
+
+	agitator_modifier = {
+	}
+
+	interest_group_modifier = {
+	}
+
+	possible = {
+	}
+
+	weight = {
+		value = age
 		subtract = 20
-		divide = 10
+		divide = 8
 		floor = 0.2
-		
+
 		if = {
 			limit = {
 				has_trait = sickly
@@ -231,6 +272,10 @@

 	}
 
 	interest_group_modifier = {
+	}
+
+	executive_modifier = {
+		building_cash_reserves_mult = -0.1
 	}
 
 	possible = {
@@ -550,6 +595,10 @@

 	interest_group_modifier = {
 	}
 
+	executive_modifier = {
+		building_cash_reserves_mult = -0.1
+	}
+
 	possible = {
 	}
 
@@ -560,6 +609,7 @@

 				OR = {
 					is_ruler = yes
 					is_heir = yes
+					has_role = executive
 				}
 			}
 			multiply = 2
```

## common/character_traits/personality_traits.txt
```diff
--- 1.7.6/common/character_traits/personality_traits.txt

+++ 1.10.6/common/character_traits/personality_traits.txt

@@ -45,8 +45,6 @@

 	}
 
 	agitator_modifier = {
-		interest_group_pol_str_mult = -0.025
-		interest_group_pop_attraction_mult = 0.05
 	}
 
 	interest_group_modifier = {
@@ -130,7 +128,10 @@

 	}
 
 	agitator_modifier = {
-		interest_group_pol_str_mult = -0.01
+	}
+
+	executive_modifier = {
+		building_working_conditions_mult = -0.1
 	}
 
 	interest_group_modifier = {
@@ -170,8 +171,6 @@

 	}
 
 	agitator_modifier = {
-		interest_group_pop_attraction_mult = -0.05
-		interest_group_pol_str_mult = 0.025
 	}
 
 	interest_group_modifier = {
@@ -210,17 +209,18 @@

 
 	command_modifier = {
 		unit_offense_mult = 0.05
-		character_morale_cap_add = -0.05
-	}
-
-	country_modifier = {
-		state_radicals_from_discrimination_mult = 0.25
+		unit_morale_loss_mult = 0.05
+	}
+
+	country_modifier = {
+		state_radicalism_increases_violent_hostility_mult = 0.10
+		state_radicalism_increases_cultural_erasure_mult = 0.10
+		state_radicalism_increases_open_prejudice_mult = 0.10
 		country_influence_add = -100
 		country_authority_add = 100
 	}
 
 	agitator_modifier = {
-		interest_group_pop_attraction_mult = -0.025
 	}
 
 	interest_group_modifier = {
@@ -268,7 +268,6 @@

 	}
 
 	agitator_modifier = {
-		interest_group_in_opposition_approval_add = -1
 	}
 
 	interest_group_modifier = {
@@ -312,11 +311,10 @@

 
 	country_modifier = {
 		country_improve_relations_speed_mult = 0.2
-		political_movement_radicalism_mult = -0.2
-	}
-
-	agitator_modifier = {
-		interest_group_pop_attraction_mult = 0.01
+	}
+
+	agitator_modifier = {
+		political_movement_radicalism_add = -0.1
 	}
 
 	interest_group_modifier = {
@@ -355,16 +353,382 @@

 	country_modifier = {
 		country_prestige_from_army_power_projection_mult = 0.1
 		country_prestige_from_navy_power_projection_mult = 0.1
-		political_movement_radicalism_mult = 0.1
 		state_decree_cost_mult = -0.25
 	}
 
 	agitator_modifier = {
+		political_movement_radicalism_add = 0.1
+	}
+
+	interest_group_modifier = {
+		interest_group_pol_str_mult = 0.1
+	}
+
+	executive_modifier = {
+		building_throughput_add = 0.05
+	}
+
+	possible = {
+		NOT = { age < define:NCharacters|ADULT_AGE }
+	}
+
+	weight = {
+		value = 1
+		if = {
+			limit = {
+				has_role = agitator
+			}
+			multiply = 2
+		}
+		if = {
+			limit = {
+				has_role = executive
+			}
+			multiply = 1.5
+		}
+	}
+
+	replace = {
+		trait_child
+	}
+
+	value = 3
+}
+
+imperious = {
+	type = personality
+	texture = "gfx/interface/icons/character_trait_icons/imperious.dds"
+
+	character_modifier = {
+		character_popularity_add = -35
+	}
+
+	command_modifier = {
+		unit_morale_loss_mult = -0.15
+		unit_morale_recovery_mult = -0.15
+		character_battle_condition_aggressive_maneuver_mult = 1
+	}
+
+	country_modifier = {
+		state_decree_cost_mult = -0.2
+		state_loyalists_from_political_movements_mult = 0.1
+		state_radicals_from_political_movements_mult = -0.2
+	}
+
+	agitator_modifier = {
+	}
+
+	interest_group_modifier = {
+		interest_group_pop_attraction_mult = 0.25
+	}
+
+	possible = {
+		NOT = { has_trait = reserved }
+		NOT = { has_trait = charismatic }
+		NOT = { age < define:NCharacters|ADULT_AGE }
+		NOT = { has_role = agitator }
+	}
+
+	weight = 1
+
+	replace = {
+		trait_child
+	}
+
+	value = 3
+}
+
+wrathful = {
+	type = personality
+	texture = "gfx/interface/icons/character_trait_icons/wrathful.dds"
+
+	character_modifier = {
+		character_health_add = -0.05
+	}
+
+	command_modifier = {
+		unit_morale_loss_mult = 0.05
+		unit_morale_damage_mult = 0.1
+	}
+
+	country_modifier = {
+		country_authority_add = 100
+	}
+
+	agitator_modifier = {
+		political_movement_radicalism_add = 0.2
+	}
+
+	interest_group_modifier = {
+		interest_group_in_opposition_approval_add = -2
+	}
+
+	possible = {
+		NOT = { has_trait = tactful }
+		NOT = { age < define:NCharacters|ADULT_AGE }
+	}
```

## common/character_traits/skill_traits.txt
```diff
--- 1.7.6/common/character_traits/skill_traits.txt

+++ 1.10.6/common/character_traits/skill_traits.txt

@@ -184,10 +184,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
-							target = unit_type:combat_unit_type_cannon_artillery  
-							value >= 0.20  
-						}  
+						formation_army_unit_type_fraction = {
+							target = unit_type:combat_unit_type_cannon_artillery
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -201,10 +201,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
-							target = unit_type:combat_unit_type_mobile_artillery  
-							value >= 0.20  
-						}  
+						formation_army_unit_type_fraction = {
+							target = unit_type:combat_unit_type_mobile_artillery
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -218,10 +218,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
-							target = unit_type:combat_unit_type_shrapnel_artillery  
-							value >= 0.20  
-						}  
+						formation_army_unit_type_fraction = {
+							target = unit_type:combat_unit_type_shrapnel_artillery
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -235,10 +235,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
+						formation_army_unit_type_fraction = {
 							target = unit_type:combat_unit_type_siege_artillery
-							value >= 0.20  
-						}  
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -252,10 +252,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
+						formation_army_unit_type_fraction = {
 							target = unit_type:combat_unit_type_heavy_tank
-							value >= 0.20  
-						}  
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -264,6 +264,7 @@

  	}
 
  	replace = {
+		inexperienced
  	}
 
  	value = 1
@@ -297,10 +298,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
-							target = unit_type:combat_unit_type_mobile_artillery  
-							value >= 0.20  
-						}  
+						formation_army_unit_type_fraction = {
+							target = unit_type:combat_unit_type_mobile_artillery
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -314,10 +315,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
-							target = unit_type:combat_unit_type_shrapnel_artillery  
-							value >= 0.20  
-						}  
+						formation_army_unit_type_fraction = {
+							target = unit_type:combat_unit_type_shrapnel_artillery
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -331,10 +332,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
+						formation_army_unit_type_fraction = {
 							target = unit_type:combat_unit_type_siege_artillery
-							value >= 0.20  
-						}  
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -348,10 +349,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
+						formation_army_unit_type_fraction = {
 							target = unit_type:combat_unit_type_heavy_tank
-							value >= 0.20  
-						}  
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -394,10 +395,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
-							target = unit_type:combat_unit_type_shrapnel_artillery  
-							value >= 0.20  
-						}  
+						formation_army_unit_type_fraction = {
+							target = unit_type:combat_unit_type_shrapnel_artillery
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -411,10 +412,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
+						formation_army_unit_type_fraction = {
 							target = unit_type:combat_unit_type_siege_artillery
-							value >= 0.20  
-						}  
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -428,10 +429,10 @@

 						any_scope_general = {
 							this = root
 						}
-						formation_army_unit_type_fraction = {  
+						formation_army_unit_type_fraction = {
 							target = unit_type:combat_unit_type_heavy_tank
-							value >= 0.20  
-						}  
+							value >= 0.20
+						}
 					}
 				}
 			}
@@ -469,7 +470,7 @@

 	weight = 10
 
 	replace = {
-		
+
 	}
 
 	value = 1
@@ -590,6 +591,7 @@

 	weight = 20
 
 	replace = {
+		inexperienced
 	}
 
```

## common/coat_of_arms/coat_of_arms/01_subs.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/01_subs.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/01_subs.txt

@@ -8,7 +8,7 @@

 	color1 = "red"
 	color2 = "yellow"
 	color3 = "blue"
-	
+
 	colored_emblem = {
 		texture = "ce_leopard_passant_guardant.dds"
 		color1 = color2
@@ -28,7 +28,7 @@

 	color1 = "yellow"
 	color2 = "red"
 	color3 = "blue"
-	
+
 	colored_emblem = {
 		texture = "ce_lion_rampant.dds"
 		color1 = "red"
@@ -49,7 +49,7 @@

 	color1 = "blue"
 	color2 = "yellow"
 	color3 = "yellow"
-	
+
 	colored_emblem = {
 		texture = "ce_harp.dds"
 		color1 = color2
@@ -63,7 +63,7 @@

 	color1 = "blue"
 	color2 = "yellow"
 	color3 = "yellow"
-	
+
 	colored_emblem = {
 		texture = "ce_fleur_quebec.dds"
 		color1 = color2
@@ -80,7 +80,7 @@

 	color1 = "blue"
 	color2 = "white"
 	color3 = "red"
-	
+
 	colored_emblem = {
 		texture = "ce_saltire.dds"
 		color1 = color2
@@ -100,12 +100,12 @@

 	color2 = "blue"
 	color3 = "white"
 	color4 = "red"
-	
+
 	colored_emblem = {
 		texture = "ce_saltire.dds"
 		color1 = color3
 		color2 = color3
-	}	
+	}
 	colored_emblem = {
 		texture = "ce_saltire_fimbriated.dds"
 		color1 = color3
@@ -123,7 +123,7 @@

 	pattern = "pattern_solid.tga"
 	color1 = "blue"
 	color2 = "white"
-	
+
 	colored_emblem = {
 		texture = "ce_saltire.dds"
 		color1 = color2
@@ -188,17 +188,17 @@

 	color1 = "blue"
 	color2 = "white"
 	color3 = "red"
-	
+
 	colored_emblem = {
 		texture = "ce_stars_circle_13.dds"
 		color1 = color2
 		color2 = color2
-		instance = { scale = { 1.5 1.0 }  }		
-	}	
+		instance = { scale = { 1.5 1.0 }  }
+	}
 }
 
 sub_CSA_canton_saltire = {
-	# Saltire with titled stars. Too use with ratio close to 1:1 
+	# Saltire with titled stars. Too use with ratio close to 1:1
 
 	pattern = "pattern_solid.tga"
 	color1 = "red"
@@ -214,8 +214,8 @@

 		texture = "ce_star_saltire_13.dds"
 		color1 = color2
 		color2 = color2
-		instance = { scale = { 1.5 1.0 } position = { 0.5 0.5 } }		
-	}		
+		instance = { scale = { 1.5 1.0 } position = { 0.5 0.5 } }
+	}
 }
 
 sub_UNT_canton_white = {
@@ -239,11 +239,11 @@

 		texture = "ce_star_08.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		instance = { scale = { @third @third } position = { @[1/5] @[1/6] } } # top left
-		instance = { scale = { @third @third } position = { @[1/5] @[1-(1/6)] } } 
-		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1-(1/6)] } } 
-		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1/6] } } 
+		instance = { scale = { @third @third } position = { @[1/5] @[1-(1/6)] } }
+		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1-(1/6)] } }
+		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1/6] } }
 	}
 }
 
@@ -268,11 +268,11 @@

 		texture = "ce_star_08.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		instance = { scale = { @third @third } position = { @[1/5] @[1/6] } } # top left
-		instance = { scale = { @third @third } position = { @[1/5] @[1-(1/6)] } } 
-		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1-(1/6)] } } 
-		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1/6] } } 
+		instance = { scale = { @third @third } position = { @[1/5] @[1-(1/6)] } }
+		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1-(1/6)] } }
+		instance = { scale = { @third @third } position = { @[1-(1/5)] @[1/6] } }
 	}
 }
 
@@ -280,14 +280,14 @@

 	pattern = "pattern_solid.tga"
 	color1 = "blue"
 	color2 = "white"
-	
+
 	@usa_star_scale_24 = 0.2
 
 	colored_emblem = {
 		texture = "ce_star_05.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		# 24 stars
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 1 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 2 ] @[ 1 / 5 * 1 ] } }
@@ -295,21 +295,21 @@

 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 4 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 5 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 6 ] @[ 1 / 5 * 1 ] } }
-		
+
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 1 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 3 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 4 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 5 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 6 ] @[ 1 / 5 * 2 ] } }
-		
+
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 1 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 2 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 3 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 4 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 5 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 6 ] @[ 1 / 5 * 3 ] } }
-		
+
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 1 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 2 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_24 @usa_star_scale_24 } position = { @[ 1 / 7 * 3 ] @[ 1 / 5 * 4 ] } }
@@ -323,13 +323,13 @@

 	pattern = "pattern_solid.tga"
 	color1 = "red"
 	color2 = "white"
-	
+
 	colored_emblem = {
 		texture = "ce_saltire.dds"
 		color1 = color2
 		color2 = color3
 	}
-} 
+}
 
 sub_SWE_union_mark = {
 	# herring salad
@@ -338,27 +338,27 @@

 	color2 = "blue"
 	color3 = "yellow"
 	color4 = "white"
-	
+
```

## common/coat_of_arms/coat_of_arms/01_subs_usa.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/01_subs_usa.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/01_subs_usa.txt

@@ -17,14 +17,14 @@

 	pattern = "pattern_solid.tga"
 	color1 = "blue"
 	color2 = "white"
-	
+
 	@usa_star_scale_25 = 0.2
 
 	colored_emblem = {
 		texture = "ce_star_05.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		# 25 stars
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 1 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 2 ] @[ 1 / 5 * 1 ] } }
@@ -32,28 +32,28 @@

 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 4 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 5 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 6 ] @[ 1 / 5 * 1 ] } }
-		
+
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 1 + 1 / 7 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 2 + 1 / 7 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 3 + 1 / 7 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 4 + 1 / 7 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 7 * 5 + 1 / 7 / 2 ] @[ 1 / 5 * 2 ] } }
-		
+
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 3 ] } }
-		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 3 ] } }		
-		
+		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 3 ] } }
+
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 4 ] } }
-		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 4 ] } }		
+		instance = { scale = { @usa_star_scale_25 @usa_star_scale_25 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 4 ] } }
 	}
 }
 
@@ -61,14 +61,14 @@

 	pattern = "pattern_solid.tga"
 	color1 = "blue"
 	color2 = "white"
-	
+
 	@usa_star_scale_26 = 0.2
 
 	colored_emblem = {
 		texture = "ce_star_05.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		# 26 stars
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 1 ] } }
@@ -76,29 +76,29 @@

 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 1 ] } }
-		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 1 ] } }		
-		
+		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 1 ] } }
+
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 1 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 2 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 3 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 4 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 5 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
-		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 6 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }		
-		
+		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 6 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
+
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 1 + 1 / 8 / 2  ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 2 + 1 / 8 / 2  ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 3 + 1 / 8 / 2  ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 4 + 1 / 8 / 2  ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 5 + 1 / 8 / 2  ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 6 + 1 / 8 / 2  ] @[ 1 / 5 * 3 ] } }
-		
+
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 4 ] } }
-		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 4 ] } }		
+		instance = { scale = { @usa_star_scale_26 @usa_star_scale_26 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 4 ] } }
 	}
 }
 
@@ -106,14 +106,14 @@

 	pattern = "pattern_solid.tga"
 	color1 = "blue"
 	color2 = "white"
-	
+
 	@usa_star_scale_27 = 0.2
 
 	colored_emblem = {
 		texture = "ce_star_05.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		# 27 stars
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 1 ] } }
@@ -121,30 +121,30 @@

 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 1 ] } }
-		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 1 ] } }		
-		
+		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 1 ] } }
+
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 1 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 2 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 3 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 4 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 5 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
-		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 6 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }		
-		
+		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 6 + 1 / 8 / 2 ] @[ 1 / 5 * 2 ] } }
+
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 3 ] } }
-		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 3 ] } }	
-		
+		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 3 ] } }
+
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 4 ] } }
 		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 4 ] } }
-		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 4 ] } }		
+		instance = { scale = { @usa_star_scale_27 @usa_star_scale_27 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 4 ] } }
 	}
 }
 
@@ -152,14 +152,14 @@

 	pattern = "pattern_solid.tga"
 	color1 = "blue"
 	color2 = "white"
-	
+
 	@usa_star_scale_28 = 0.2
 
 	colored_emblem = {
 		texture = "ce_star_05.dds"
 		color1 = color2
 		color2 = color2
-		
+
 		# 28 stars
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 1 ] } }
@@ -167,31 +167,31 @@

 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 1 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 1 ] } }
-		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 1 ] } }		
-		
+		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 1 ] } }
+
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 5 ] @[ 1 / 5 * 2 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 6 ] @[ 1 / 5 * 2 ] } }
-		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 2 ] } }	
-		
+		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 7 ] @[ 1 / 5 * 2 ] } }
+
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 1 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 2 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 3 ] @[ 1 / 5 * 3 ] } }
 		instance = { scale = { @usa_star_scale_28 @usa_star_scale_28 } position = { @[ 1 / 8 * 4 ] @[ 1 / 5 * 3 ] } }
```

## common/coat_of_arms/coat_of_arms/02_countries.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/02_countries.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/02_countries.txt

@@ -10,7 +10,7 @@

 @canton_scale_sweden_y = @[ ( 204 / 512 ) + 0.001 ]
 
 @uru_canton_height = 0.556
-@NZL_coa_offset = @[3/16] 
+@NZL_coa_offset = @[3/16]
 @sm_fra = 0.16
 
 #ABO = { # Aboriginals
@@ -32,7 +32,7 @@

 
 ABS = { # Absaroke Crow
 	# Combination of traditionnal Crow designs
-	
+
 	pattern = "pattern_solid.tga"
 	color1 = "blue_light"
 	color2 = "yellow"
@@ -40,91 +40,91 @@

 	textured_emblem = {
 		texture = "te_crow_star.dds"
 		instance = { scale = { 0.70 0.70 } position = { 0.5 0.5 } }
-	}	
-	colored_emblem = {		
-		texture = "ce_solid.dds"
-		color1 = "red"
-		color2 = "red"
-        instance = { position = { 0.5 0.9 } scale = { 1.0 0.12 } }		
-        instance = { position = { 0.5 0.1 } scale = { 1.0 0.12 } }			
-	}	
-	colored_emblem = {		
-		texture = "ce_solid.dds"
-		color1 = "yellow"
-		color2 = "yellow"
-        instance = { position = { 0.5 0.9 } scale = { 1.0 0.1 } }		
-        instance = { position = { 0.5 0.1 } scale = { 1.0 0.1 } }			
-	}	
-	colored_emblem = {		
-		texture = "ce_solid.dds"
-		color1 = "white"
-		color2 = "white"
-        instance = { position = { 0.9 0.9 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.7 0.9 } scale = { 0.02 0.02 } }			
-        instance = { position = { 0.5 0.9 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.3 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.1 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.9 0.1 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.7 0.1 } scale = { 0.02 0.02 } }			
-        instance = { position = { 0.5 0.1 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.3 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.1 0.1 } scale = { 0.02 0.02 } }			
-	}	
-	colored_emblem = {		
-		texture = "ce_solid.dds"
-		color1 = "red"
-		color2 = "red"
-        instance = { position = { 0.92 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.88 0.9 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.72 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.68 0.9 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.52 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.48 0.9 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.32 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.28 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.12 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.08 0.9 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.92 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.88 0.1 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.72 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.68 0.1 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.52 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.48 0.1 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.32 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.28 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.12 0.1 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.08 0.1 } scale = { 0.02 0.02 } }		
-	}	
-	colored_emblem = {		
+	}
+	colored_emblem = {
+		texture = "ce_solid.dds"
+		color1 = "red"
+		color2 = "red"
+        instance = { position = { 0.5 0.9 } scale = { 1.0 0.12 } }
+        instance = { position = { 0.5 0.1 } scale = { 1.0 0.12 } }
+	}
+	colored_emblem = {
+		texture = "ce_solid.dds"
+		color1 = "yellow"
+		color2 = "yellow"
+        instance = { position = { 0.5 0.9 } scale = { 1.0 0.1 } }
+        instance = { position = { 0.5 0.1 } scale = { 1.0 0.1 } }
+	}
+	colored_emblem = {
+		texture = "ce_solid.dds"
+		color1 = "white"
+		color2 = "white"
+        instance = { position = { 0.9 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.7 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.5 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.3 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.1 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.9 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.7 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.5 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.3 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.1 0.1 } scale = { 0.02 0.02 } }
+	}
+	colored_emblem = {
+		texture = "ce_solid.dds"
+		color1 = "red"
+		color2 = "red"
+        instance = { position = { 0.92 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.88 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.72 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.68 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.52 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.48 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.32 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.28 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.12 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.08 0.9 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.92 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.88 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.72 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.68 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.52 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.48 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.32 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.28 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.12 0.1 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.08 0.1 } scale = { 0.02 0.02 } }
+	}
+	colored_emblem = {
 		texture = "ce_solid.dds"
 		color1 = "blue"
 		color2 = "blue"
-        instance = { position = { 0.9 0.88 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.9 0.92 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.7 0.88 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.7 0.92 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.5 0.88 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.5 0.92 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.3 0.88 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.3 0.92 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.1 0.88 } scale = { 0.02 0.02 } }	
+        instance = { position = { 0.9 0.88 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.9 0.92 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.7 0.88 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.7 0.92 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.5 0.88 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.5 0.92 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.3 0.88 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.3 0.92 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.1 0.88 } scale = { 0.02 0.02 } }
         instance = { position = { 0.1 0.92 } scale = { 0.02 0.02 } }
-        instance = { position = { 0.9 0.08 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.9 0.12 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.7 0.08 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.7 0.12 } scale = { 0.02 0.02 } }		
-        instance = { position = { 0.5 0.08 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.5 0.12 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.3 0.08 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.3 0.12 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.1 0.08 } scale = { 0.02 0.02 } }	
-        instance = { position = { 0.1 0.12 } scale = { 0.02 0.02 } }		
-	}		
+        instance = { position = { 0.9 0.08 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.9 0.12 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.7 0.08 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.7 0.12 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.5 0.08 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.5 0.12 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.3 0.08 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.3 0.12 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.1 0.08 } scale = { 0.02 0.02 } }
+        instance = { position = { 0.1 0.12 } scale = { 0.02 0.02 } }
+	}
 }
 
 ABU = { # Abu Dhabi
 	# Peace treaty flag (replaced the traditionnal plain red flag)
-	
+
 	pattern = "pattern_solid.tga"
 	color1 = "red"
 
@@ -132,10 +132,10 @@

 		texture = "ce_solid.dds" # Regular Border
 		color1 = "white"
 		color2 = "white"
-		instance = { scale = { 1.0 0.1 } position = { 0.5 0.05 } }	
-		instance = { scale = { 1.0 0.1 } position = { 0.5 0.95 } }		
-		instance = { scale = { 0.066 1.0 } position = { 0.033 0.5 } }	
-		instance = { scale = { 0.066 1.0 } position = { 0.967 0.5 } }			
+		instance = { scale = { 1.0 0.1 } position = { 0.5 0.05 } }
+		instance = { scale = { 1.0 0.1 } position = { 0.5 0.95 } }
+		instance = { scale = { 0.066 1.0 } position = { 0.033 0.5 } }
```

## common/coat_of_arms/coat_of_arms/02_countries_2.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/02_countries_2.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/02_countries_2.txt

@@ -273,58 +273,58 @@

     color1 = "white"
     colored_emblem = {
         texture = "ce_tricolor_horizontal.dds"
-        color1 = "blue"
+        color1 = "azure"
         color2 = "red"
     }
 }
 
 COL = {
-	
-	pattern = "pattern_solid.tga"
-	color1 = "blue"	
+
+	pattern = "pattern_solid.tga"
+	color1 = "blue"
     sub = {
-        parent = "sub_GBR_uk" 
-        instance = { scale = { 0.5 0.5 } } 
-    }	
+        parent = "sub_GBR_uk"
+        instance = { scale = { 0.5 0.5 } }
+    }
 	colored_emblem = {
 		texture = "ce_frame_circle.dds"
 		color1 = "white"
 		color2 = "white"
-		instance = { scale = { 0.5 0.5 } position = { 0.75 0.5 } }			
-	}		
+		instance = { scale = { 0.5 0.5 } position = { 0.75 0.5 } }
+	}
 	colored_emblem = {
 		texture = "ce_crown_st_edward.dds"
 		color1 = "yellow"
 		color2 = "red"
 		color3 = "white"
 		instance = { scale = { 0.36 0.36 } position = { 0.75 0.61 } }
-	}	
+	}
 	colored_emblem = {
 		texture = "ce_lion_statant_guardant.dds"
 		color1 = "yellow"
 		color2 = "red"
 		color3 = "white"
 		instance = { scale = { 0.3 0.3 } position = { 0.75 0.43 } }
-	}	
+	}
 	colored_emblem = {
 		texture = "ce_crown_st_edward.dds"
 		color1 = "yellow"
 		color2 = "red"
 		color3 = "white"
 		instance = { scale = { 0.1 0.1 } position = { 0.72 0.325 } rotation = 7.5 }
-	}	
+	}
 	colored_emblem = {
 		texture = "ce_letter_b.dds"
 		color1 = "black"
 		color2 = "black"
-		instance = { scale = { 0.225 0.225 } position = { 0.635 0.5 } }			
-	}	
+		instance = { scale = { 0.225 0.225 } position = { 0.635 0.5 } }
+	}
 	colored_emblem = {
 		texture = "ce_letter_c.dds"
 		color1 = "black"
 		color2 = "black"
-		instance = { scale = { 0.225 0.225 } position = { 0.865 0.5 } }			
-	}	
+		instance = { scale = { 0.225 0.225 } position = { 0.865 0.5 } }
+	}
 }
 
 YUZ = {
@@ -334,7 +334,7 @@

 		texture = "ce_tao_people.dds"
 		color1 = "black"
 		color2 = "red"
-		instance = { scale = { 0.8 0.8 } position = { 0.5 0.5 } }			
+		instance = { scale = { 0.8 0.8 } position = { 0.5 0.5 } }
 	}
 }
 
@@ -351,13 +351,13 @@

 	colored_emblem = {
 		texture = "ce_shield_hesse.dds"
 		color1 = "black"
-		instance = { scale = { 0.9 0.9 } position = { 0.5 0.5 } }	
+		instance = { scale = { 0.9 0.9 } position = { 0.5 0.5 } }
 	}
 
 	colored_emblem = {
 		texture = "ce_kanaka.dds"
 		color1 = "white"
-		instance = { scale = { 0.5 0.5 } position = { 0.5 0.5 } }	
+		instance = { scale = { 0.5 0.5 } position = { 0.5 0.5 } }
 	}
 }
 
@@ -370,26 +370,26 @@

 		texture = "ce_waves.dds"
 		color1 = "blue"
 		color2 = "light_blue"
-		instance = { scale = { 1 1 } position = { 0.5 0.5 } }	
+		instance = { scale = { 1 1 } position = { 0.5 0.5 } }
 	}
 
 	colored_emblem = {
 		texture = "ce_frame_circle.dds"
 		color1 = "yellow"
-		instance = { scale = { 0.8 0.8 } position = { 0.5 0.5 } }	
+		instance = { scale = { 0.8 0.8 } position = { 0.5 0.5 } }
 	}
 
 	colored_emblem = {
 		texture = "ce_hammer_ddr.dds"
 		color1 = "red"
-		instance = { scale = { 0.65 0.65 } position = { 0.5 0.5 } rotation = 25 }	
+		instance = { scale = { 0.65 0.65 } position = { 0.5 0.5 } rotation = 25 }
 	}
 
 	colored_emblem = {
 		texture = "ce_outrigger_hook.dds"
 		color1 = "red"
 		color2 = "red"
-		instance = { scale = { 0.65 0.65 } position = { 0.5 0.5 } rotation = -25 }	
+		instance = { scale = { 0.65 0.65 } position = { 0.5 0.5 } rotation = -25 }
 	}
 }
 
@@ -473,7 +473,7 @@

 		color1 = "black"
 		instance = { scale = { 0.4 0.4 } position = { 0.5 0.5 } }
 	}
-	
+
 }
 
 HRE_fascist = {
@@ -487,19 +487,19 @@

 		color1 = color2
 		color2 = color3
 	}
-	
+
 	colored_emblem = {
 		texture = "ce_circle.dds"
 		color1 = "white"
-		instance = { scale = { 0.85 0.85 } position = { 0.5 0.5 } }				
-	}	
+		instance = { scale = { 0.85 0.85 } position = { 0.5 0.5 } }
+	}
 
 	colored_emblem = {
 		texture = "ce_eagle_crown.dds"
 		color1 = "black"
 		color2 = "yellow"
-		instance = { scale = { 0.5 0.5 } position = { 0.5 0.5 } }				
-	}	
+		instance = { scale = { 0.5 0.5 } position = { 0.5 0.5 } }
+	}
 }
 
 HRE_communist = {
@@ -511,7 +511,7 @@

 		color1 = "white"
 		color2 = "white"
 		color3 = "white"
-		instance = { scale = { 0.78 0.78 } position = { 0.5 0.5 } }				
+		instance = { scale = { 0.78 0.78 } position = { 0.5 0.5 } }
 	}
 
 	colored_emblem = {
@@ -519,7 +519,7 @@

 		color1 = "blue"
 		color2 = "yellow"
 		color3 = "red"
-		instance = { scale = { 0.75 0.70 } position = { 0.5 0.54 } rotation = 180 }				
+		instance = { scale = { 0.75 0.70 } position = { 0.5 0.54 } rotation = 180 }
 	}
 
 	colored_emblem = {
@@ -527,13 +527,13 @@

 		color1 = "yellow"
 		color2 = "red"
 		color3 = "red"
-		instance = { scale = { 0.75 0.75 } position = { 0.5 0.5 } }				
-	}
-	
+		instance = { scale = { 0.75 0.75 } position = { 0.5 0.5 } }
+	}
+
 	colored_emblem = {
 		texture = "ce_hammer_and_sickle.dds"
 		color1 = "yellow"
-		instance = { scale = { 0.30 0.30 } position = { 0.5 0.45 } }				
+		instance = { scale = { 0.30 0.30 } position = { 0.5 0.45 } }
```

## common/coat_of_arms/coat_of_arms/02_countries_usa.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/02_countries_usa.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/02_countries_usa.txt

@@ -1,998 +1,998 @@

 @usa_canton_width = 0.5
 @usa_canton_height = @[ 1 / 13 * 7 ]
 
-USA_25 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_25" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-USA_26 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_26" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_27 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_27" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_28 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_28" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_29 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_29" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_30 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_30" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_31 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_31" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_32 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_32" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_33 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_33" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_34 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_34" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_35 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_35" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_36 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_36" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_37 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_37" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_38 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_38" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
-USA_39 = { 
-	pattern = "pattern_solid.tga" 
-	color1 = "white" 
-
-	sub = { 
-		parent = "sub_USA_stripes" 
-	} 
-	sub = { 
-		parent = "sub_USA_canton_39" 
-		instance = { scale = { @usa_canton_width @usa_canton_height } } 
-	} 
-}
-
```

## common/coat_of_arms/coat_of_arms/02_overlord_border.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/02_overlord_border.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/02_overlord_border.txt

@@ -1,8 +1,8 @@

 default_border_canton = {
-	colored_emblem = {
-		texture = "ce_border_overlord.dds"
-		color1 = "yellow_light"
-		color2 = "yellow_dark"
-		color3 = "highlight"
-	}
+#	colored_emblem = {
+#		texture = "ce_border_overlord.dds"
+#		color1 = "yellow_light"
+#		color2 = "yellow_dark"
+#		color3 = "highlight"
+#	}
 }
```

## common/coat_of_arms/coat_of_arms/03_random.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/03_random.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/03_random.txt

@@ -75,21 +75,21 @@

 		color3 = list "normal_colors"
 		color4 = list "metal_colors"
 		color5 = list "normal_colors"
-	
+
 		colored_emblem = {
 			texture = list "circle_frames"
 			color1 = color2
 			color2 = color3
 			color3 = color4
-			instance = { scale = { 0.8 0.8 } } 
-		}
-	
+			instance = { scale = { 0.8 0.8 } }
+		}
+
 		colored_emblem = {
 			texture = list "charge"
 			color1 = color3
 			color2 = color5
 			color3 = color5
-			instance = { scale = { 0.7 0.7 } } 
+			instance = { scale = { 0.7 0.7 } }
 		}
 	}
 	template_charge_in_circle_metal = {
@@ -99,21 +99,21 @@

 		color3 = list "metal_colors"
 		color4 = list "normal_colors"
 		color5 = list "metal_colors"
-	
+
 		colored_emblem = {
 			texture = list "circle_frames"
 			color1 = color2
 			color2 = color3
 			color3 = color4
-			instance = { scale = { 0.8 0.8 } } 
-		}
-	
+			instance = { scale = { 0.8 0.8 } }
+		}
+
 		colored_emblem = {
 			texture = list "charge"
 			color1 = color3
 			color2 = color5
 			color3 = color5
-			instance = { scale = { 0.7 0.7 } } 
+			instance = { scale = { 0.7 0.7 } }
 		}
 	}
 
@@ -124,21 +124,21 @@

 		color3 = list "normal_colors"
 		color4 = list "metal_colors"
 		color5 = list "normal_colors"
-	
+
 		colored_emblem = {
 			texture = list "circle_outline_frames"
 			color1 = color2
 			color2 = color3
 			color3 = color4
-			instance = { scale = { 0.8 0.8 } } 
-		}
-	
+			instance = { scale = { 0.8 0.8 } }
+		}
+
 		colored_emblem = {
 			texture = list "charge"
 			color1 = color4
 			color2 = color2
 			color3 = color2
-			instance = { scale = { 0.65 0.65 } } 
+			instance = { scale = { 0.65 0.65 } }
 		}
 	}
 	template_charge_in_ring_metal = {
@@ -148,30 +148,30 @@

 		color3 = list "metal_colors"
 		color4 = list "normal_colors"
 		color5 = list "metal_colors"
-	
+
 		colored_emblem = {
 			texture = list "circle_outline_frames"
 			color1 = color2
 			color2 = color3
 			color3 = color4
-			instance = { scale = { 0.8 0.8 } } 
-		}
-	
+			instance = { scale = { 0.8 0.8 } }
+		}
+
 		colored_emblem = {
 			texture = list "charge"
 			color1 = color4
 			color2 = color2
 			color3 = color2
-			instance = { scale = { 0.65 0.65 } } 
-		}
-	}
-	
+			instance = { scale = { 0.65 0.65 } }
+		}
+	}
+
 	template_tricolor = {
 		pattern = "pattern_solid.tga"
 		color1 = list "normal_colors"
 		color2 = list "metal_colors"
 		color3 = list "normal_colors"
-	
+
 		colored_emblem = {
 			texture = list "tricolors"
 			color1 = color2
@@ -179,7 +179,7 @@

 			color2 = color3
 		}
 	}
-	
+
 	template_tricolor_vertical_charge = {
 		pattern = "pattern_solid.tga"
 		color1 = list "normal_colors"
@@ -187,14 +187,14 @@

 		color3 = list "normal_colors"
 		color4 = list "normal_colors"
 		color5 = list "metal_colors"
-	
+
 		colored_emblem = {
 			texture = "ce_tricolor_vertical.dds"
 			color1 = color2
 			color2 = color3
 			color3 = color3
 		}
-	
+
 		colored_emblem = {
 			texture = list "charge"
 			color1 = color4
@@ -211,7 +211,7 @@

 		color3 = list "normal_colors"
 		color4 = list "normal_colors"
 		color5 = list "metal_colors"
-	
+
 		colored_emblem = {
 			texture = "ce_tricolor_horizontal.dds"
 			color1 = color2
@@ -227,14 +227,14 @@

 		color3 = list "normal_colors"
 		color4 = list "normal_colors"
 		color5 = list "metal_colors"
-	
+
 		colored_emblem = {
 			texture = "ce_tricolor_horizontal.dds"
 			color1 = color2
 			color2 = color3
 			color3 = color3
 		}
-	
+
 		colored_emblem = {
 			texture = list "charge"
 			color1 = color4
@@ -243,21 +243,21 @@

 			instance = { scale = { @third @third } }
 		}
 	}
-	
+
 	template_bicolor = {
-		
-		
-		pattern = "pattern_solid.tga"
-		color1 = list "normal_colors"
-		color2 = list "metal_colors"
-	
+
+
+		pattern = "pattern_solid.tga"
+		color1 = list "normal_colors"
+		color2 = list "metal_colors"
+
 		colored_emblem = {
 			texture = list "bicolors"
 			color1 = color2
 			color2 = color2
 		}
 	}
```

## common/coat_of_arms/coat_of_arms/03_random_communist.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/03_random_communist.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/03_random_communist.txt

@@ -7,22 +7,22 @@

 
 	template_communist_1 = {
 		# Red flag with one charge. Large & centered (Vietnam)
-		
-		pattern = "pattern_solid.tga"
-		color1 = "red"
-		color2 = "red"
-		colored_emblem = {
-			texture = list "communist_charges"
-			color1 = "yellow"
-			color2 = "red"
-			color3 = list "normal_colors"
-			instance = { scale = { 0.9 0.9 } }			
-		}
-	}
-	
+
+		pattern = "pattern_solid.tga"
+		color1 = "red"
+		color2 = "red"
+		colored_emblem = {
+			texture = list "communist_charges"
+			color1 = "yellow"
+			color2 = "red"
+			color3 = list "normal_colors"
+			instance = { scale = { 0.9 0.9 } }
+		}
+	}
+
 	template_communist_2 = {
 		# Red flag with one charge. Centered & random border
-		
+
 		pattern = list "pattern_borders_communist"
 		color1 = "red"
 		color2 = list "metal_colors"
@@ -35,50 +35,50 @@

 			instance = { scale = { 0.65 0.65 } }
 		}
 	}
-	
+
 	template_communist_3 = {
 		# Red flag with one charge : small & in canton
-		
-		pattern = "pattern_solid.tga"
-		color1 = "red"
-		color2 = "red"
-		colored_emblem = {
-			texture = list "communist_charges"
-			color1 = "yellow"
-			color2 = "red"
-			color3 = list "normal_colors"
-			instance = { position = { 0.20 0.30 } scale = { 0.4 0.4 } } 
-		}
-	}
-	
+
+		pattern = "pattern_solid.tga"
+		color1 = "red"
+		color2 = "red"
+		colored_emblem = {
+			texture = list "communist_charges"
+			color1 = "yellow"
+			color2 = "red"
+			color3 = list "normal_colors"
+			instance = { position = { 0.20 0.30 } scale = { 0.4 0.4 } }
+		}
+	}
+
 	template_communist_bicolor_1 = {
 		# Bicolor with one charge, large and centered
 		# hist ex Angola, South Vietnam
-		
-		pattern = "pattern_solid.tga"
-		color1 = "red"
-		color2 = "red"
-		
+
+		pattern = "pattern_solid.tga"
+		color1 = "red"
+		color2 = "red"
+
 		colored_emblem = {
 			texture = list "communist_bicolors"
 			color1 = list "com_normal_colors"
 			color2 = list "normal_colors"
 			color3 = list "normal_colors"
 		}
-		
+
 		colored_emblem = {
 			texture = list "communist_charges"
 			color1 = "yellow"
 			color3 = "blue"
 			color2 = "red"
 			color3 = list "normal_colors"
-			instance = { position = { 0.5 0.5 } scale = { 0.75 0.75 } } 			
-		}
-	}
-	
+			instance = { position = { 0.5 0.5 } scale = { 0.75 0.75 } }
+		}
+	}
+
 	template_communist_bicolor_2 = {
 		# Bicolor with one charge, in canton
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = "red"
 		color2 = "red"
@@ -93,10 +93,10 @@

 			color1 = "yellow"
 			color2 = "red"
 			color3 = list "normal_colors"
-			instance = { position = { 0.20 0.30 } scale = { 0.4 0.4 } } 
-		}
-	}
-	
+			instance = { position = { 0.20 0.30 } scale = { 0.4 0.4 } }
+		}
+	}
+
 	template_communist_russia = {
 		pattern = "pattern_solid.tga"
 		color1 = "red"
@@ -115,10 +115,10 @@

 			instance = { scale = { 0.145 0.145 } position = { 0.222 0.125 }  }
 		}
 	}
-	
+
 	template_communist_4 = {
 		# Stripe at bottom with charge in canton
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = "red"
 		color2 = "red"
@@ -134,13 +134,13 @@

 			color1 = "yellow"
 			color2 = "red"
 			color3 = list "normal_colors"
-			instance = { position = { @[1/4] @[1/4]} scale = { @[1/2] @[1/2] } } 
-		}
-	}
-	
+			instance = { position = { @[1/4] @[1/4]} scale = { @[1/2] @[1/2] } }
+		}
+	}
+
 	template_communist_5 = {
-		# Fimbriated stripe, centered with charge in canton	
-		
+		# Fimbriated stripe, centered with charge in canton
+
 		pattern = "pattern_solid.tga"
 		color1 = "red"
 		color2 = "red"
@@ -166,10 +166,10 @@

 			instance = { position = { 0.25 0.1875 } scale = { 0.325 0.325 } }
 		}
 	}
-	
+
 	template_communist_6 = {
 		# Bottom stripes & charge in canton
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = "red"
 		color2 = "red"
@@ -192,16 +192,16 @@

 			color1 = "yellow"
 			color2 = "red"
 			color3 = list "normal_colors"
-			instance = { position = { @[1/5] @[1/4]} scale = { @[1/2] @[1/2] } } 
-		}
-	}
-	
-	### 
-	
+			instance = { position = { @[1/5] @[1/4]} scale = { @[1/2] @[1/2] } }
+		}
+	}
+
+	###
+
 	template_communist_centered_stripe = {
 		# Centered stripes (single, double, fimbriated etc) with charge in canton
 		# Hist ex : Uzbekistan, Turkmenistan, Armenia, Moldovia, Kirghizstan SSRs
-	
+
 		pattern = "pattern_solid.tga"
 		color1 = "red"
 		color2 = "red"
```

## common/coat_of_arms/coat_of_arms/03_random_fascist.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/03_random_fascist.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/03_random_fascist.txt

@@ -6,28 +6,28 @@

 
 	template_fascist_white_roundel = {
 		# White Roundel with charge, all centered
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = list "fascist_normal_bg_colors"
 		color2 = list "metal_colors"
 		color3 = list "fascist_normal_charge_colors"
 		color4 = list "metal_colors"
 		color5 = list "normal_colors"
-		
+
 		colored_emblem = {
 			texture = list "fascist_random_stripe"
 			color1 = "white"
 			color2 = "white"
 			instance = { scale = { 1.0 0.25 } position = { 0.5 0.5 } }
 		}
-	
+
 		colored_emblem = {
 			texture = "ce_frame_circle.dds"
 			color1 = "white"
 			color2 = "white"
 			instance = { scale = { 0.75 0.75 } position = { 0.5 0.5 } }
 		}
-	
+
 		colored_emblem = {
 			texture = list "fascist_charges"
 			color1 = color3
@@ -35,32 +35,32 @@

 			color3 = color4
 			instance = { scale = { 0.75 0.75 } position = { 0.5 0.5 } }
 		}
-	}	
-	
+	}
+
 	template_fascist_white_roundel_02 = {
 		# Variant with offset (and random vertical stripe)
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = list "fascist_normal_bg_colors"
 		color2 = list "metal_colors"
 		color3 = list "fascist_normal_charge_colors"
 		color4 = list "metal_colors"
 		color5 = list "normal_colors"
-		
+
 		colored_emblem = {
 			texture = list "fascist_random_stripe"
 			color1 = "white"
 			color2 = "white"
 			instance = { scale = { 0.2 1.0 } position = { 0.4 0.5 } }
 		}
-	
+
 		colored_emblem = {
 			texture = "ce_frame_circle.dds"
 			color1 = "white"
 			color2 = "white"
 			instance = { scale = { 0.70 0.70 } position = { 0.4 0.5 } }
 		}
-	
+
 		colored_emblem = {
 			texture = list "fascist_charges"
 			color1 = color3
@@ -68,26 +68,26 @@

 			color3 = color4
 			instance = { scale = { 0.70 0.70 } position = { 0.4 0.5 } }
 		}
-	}	
-	
+	}
+
 	template_fascist_cross_roundel = {
 		# Variant with cross
-		
-		pattern = "pattern_solid.tga"
-		color1 = list "normal_colors"
-		color2 = list "fascist_metal_colors"
-		color3 = list "fascist_normal_charge_colors"
-		color4 = list "metal_colors"
-		color5 = list "normal_colors"
-		
+
+		pattern = "pattern_solid.tga"
+		color1 = list "normal_colors"
+		color2 = list "fascist_metal_colors"
+		color3 = list "fascist_normal_charge_colors"
+		color4 = list "metal_colors"
+		color5 = list "normal_colors"
+
 		colored_emblem = {
 			texture = "ce_solid.dds"
 			color1 = color2
 			color2 = color2
 			instance = { scale = { 0.12 1.0 } position = { 0.35 0.5 } }
-			instance = { scale = { 1.0 0.18 } position = { 0.5 0.5 } }			
-		}
-	
+			instance = { scale = { 1.0 0.18 } position = { 0.5 0.5 } }
+		}
+
 		colored_emblem = {
 			texture = "ce_frame_circle.dds"
 			color1 = color2
@@ -101,37 +101,37 @@

 			color3 = color4
 			instance = { scale = { 0.55 0.55 } position = { 0.35 0.5 } }
 		}
-	}	
+	}
 
 	template_fascist_cross_roundel_outline = {
 		# Cross (randomly voided/striped) and roundel frame outlined
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = list "normal_colors"
 		color2 = list "fascist_metal_colors"
 		color3 = list "fascist_normal_charge_colors"
 		color4 = list "fascist_metal_colors"
 		color5 = list "normal_colors"
-		
+
 		colored_emblem = {
 			texture = "ce_solid.dds"
 			color1 = color2
 			color2 = color2
 			instance = { scale = { 0.12 1.0 } position = { 0.35 0.5 } }
-			instance = { scale = { 1.0 0.18 } position = { 0.5 0.5 } }			
+			instance = { scale = { 1.0 0.18 } position = { 0.5 0.5 } }
 		}
 		colored_emblem = {
 			texture = list "fascist_random_stripe"
 			color1 = color1
 			color2 = color1
 			instance = { scale = { 0.06 1.0 } position = { 0.35 0.5 } }
-			instance = { scale = { 0.01 1.0 } position = { 0.305 0.5 } }			
-			instance = { scale = { 0.01 1.0 } position = { 0.395 0.5 } }		
+			instance = { scale = { 0.01 1.0 } position = { 0.305 0.5 } }
+			instance = { scale = { 0.01 1.0 } position = { 0.395 0.5 } }
 			instance = { scale = { 1.0 0.09 } position = { 0.5 0.5 } }
-			instance = { scale = { 1.0 0.015 } position = { 0.5 0.435 } }			
-			instance = { scale = { 1.0 0.015 } position = { 0.5 0.565 } }				
-		}	
-	
+			instance = { scale = { 1.0 0.015 } position = { 0.5 0.435 } }
+			instance = { scale = { 1.0 0.015 } position = { 0.5 0.565 } }
+		}
+
 		colored_emblem = {
 			texture = "ce_frame_circle.dds"
 			color1 = color2
@@ -143,7 +143,7 @@

 			color1 = color1
 			color2 = color1
 			instance = { scale = { 0.5 0.5 } position = { 0.35 0.5 } }
-		}		
+		}
 		colored_emblem = {
 			texture = list "fascist_charges"
 			color1 = color4
@@ -151,18 +151,18 @@

 			color3 = color5
 			instance = { scale = { 0.55 0.55 } position = { 0.35 0.5 } }
 		}
-	}	
-	
+	}
+
 	template_fascist_outline = {
 		# Circle outline
-		
+
 		pattern = "pattern_solid.tga"
 		color1 = list "normal_colors"
 		color2 = list "fascist_metal_colors"
 		color3 = list "normal_colors"
 		color4 = list "metal_colors"
 		color5 = list "normal_colors"
-	
+
 		colored_emblem = {
 			texture = "ce_frame_circle.dds"
 			color1 = color2
@@ -174,8 +174,8 @@

 			color1 = color1
 			color2 = color1
 			instance = { scale = { 0.70 0.70 } position = { 0.5 0.5 } }
-		}		
-	
```

## common/coat_of_arms/coat_of_arms/03_random_revolutions.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/03_random_revolutions.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/03_random_revolutions.txt

@@ -8,9 +8,9 @@

 			color1 = color2
 			color2 = color2
 			color3 = list "normal_colors"
-		}	
+		}
 	}
-	
+
 	template_revolution_2 = {
 		pattern = "pattern_solid.tga"
 		color1 = "red"
@@ -20,7 +20,7 @@

 			color1 = color2
 			color2 = color2
 			color3 = list "normal_colors"
-		}	
+		}
 	}
 
     template_revolution_3 = {
@@ -32,7 +32,7 @@

 			color1 = color2
 			color2 = color2
 			color3 = list "normal_colors"
-		}	
+		}
 	}
 
     template_revolution_armed_forces = {
@@ -44,6 +44,6 @@

 			color1 = color2
 			color2 = color2
 			color3 = list "normal_colors"
-		}	
+		}
 	}
 }
```

## common/coat_of_arms/coat_of_arms/04_colonial_flags.txt
```diff
--- 1.7.6/common/coat_of_arms/coat_of_arms/04_colonial_flags.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/04_colonial_flags.txt

@@ -7,7 +7,7 @@

 		texture = "ce_circle.dds"
 		color1 = "white"
 		color2 = "white"
-		instance = { scale = { 0.75 0.75 } position = { 0.75 0.5 } }		
+		instance = { scale = { 0.75 0.75 } position = { 0.75 0.5 } }
 	}
 
 	colored_emblem = {
@@ -41,14 +41,14 @@

 		texture = "ce_shield_heater_border.dds"
 		color1 = "blue"
 		color2 = "white"
-		instance = { scale = { 0.75 0.75 } position = { 0.75 0.5 } }		
+		instance = { scale = { 0.75 0.75 } position = { 0.75 0.5 } }
 	}
 
 	colored_emblem = {
 		texture = "ce_sun.dds"
 		color1 = "pearl"
 		color2 = "pearl"
-		instance = { scale = { 0.16 0.16 } position = { 0.75 0.35 } }		
+		instance = { scale = { 0.16 0.16 } position = { 0.75 0.35 } }
 	}
 
 	colored_emblem = {
@@ -56,7 +56,7 @@

 		color1 = "pearl"
 		color2 = "pearl"
 		color3 = "pearl"
-		instance = { scale = { 0.35 0.35 } position = { 0.75 0.5 } }				
+		instance = { scale = { 0.35 0.35 } position = { 0.75 0.5 } }
 	}
 }
 
@@ -80,7 +80,7 @@

 	colored_emblem = {
 		texture = "ce_circle.dds"
 		color1 = "red"
-		instance = { scale = { 0.75 0.75 } position = { 0.75 0.5 } }		
+		instance = { scale = { 0.75 0.75 } position = { 0.75 0.5 } }
 	}
 
 	colored_emblem = {
@@ -88,7 +88,7 @@

 		color1 = "green"
 		color2 = "green"
 		color3 = "green"
-		instance = { scale = { 0.55 0.55 } position = { 0.75 0.5 } }				
+		instance = { scale = { 0.55 0.55 } position = { 0.75 0.5 } }
 	}
 }
 
@@ -96,12 +96,12 @@

 	pattern = "pattern_solid.tga"
 	color1 = "yellow"
 	color2 = "yellow"
-	
+
 	colored_emblem = {
 		texture = "ce_kanaga.dds"
 		color1 = "black"
 		color2 = "black"
 		color3 = "black"
-		instance = { scale = { 0.55 0.55 } position = { 0.75 0.5 } }				
+		instance = { scale = { 0.55 0.55 } position = { 0.75 0.5 } }
 	}
 }
```

## common/coat_of_arms/options/atlases.txt
```diff
--- 1.7.6/common/coat_of_arms/options/atlases.txt

+++ 1.10.6/common/coat_of_arms/options/atlases.txt

@@ -5,7 +5,7 @@

 
 atlas = {
 	tile_size = { 192 128 }
-	nr_of_tiles = 400	# For entity/mesh usage
+	nr_of_tiles = 500	# For entity/mesh usage
 }
 
 atlas = {
```

## common/coat_of_arms/template_lists/coa_templates.txt
```diff
--- 1.7.6/common/coat_of_arms/template_lists/coa_templates.txt

+++ 1.10.6/common/coat_of_arms/template_lists/coa_templates.txt

@@ -4,30 +4,30 @@

 		25 = template_charge_metal
 		20 = template_charge_offset
 		10 = template_charge_offset_metal
-		
+
 		25 = template_charge_in_circle
-		25 = template_charge_in_circle_metal		
+		25 = template_charge_in_circle_metal
 		25 = template_charge_in_ring
 		25 = template_charge_in_ring_metal
-		
+
 		50 = template_tricolor
 		20 = template_tricolor_vertical_charge
 		20 = template_tricolor_horizontal_charge
-		
+
 		40 = template_bicolor
-		
+
 		50 = template_ordinary
 		25 = template_ordinary_metal
-		
+
 		# stripes and pales
 		100 = template_stripes
-		10 = template_stripes_rotated		
-				
+		10 = template_stripes_rotated
+
 		10 = template_per_saltire
 		10 = template_per_saltire_metal
 		10 = template_saltire
 		5 = template_saltire_metal
-		
+
 		10 = template_chile
 		10 = template_texas
 		10 = template_uruguay
@@ -36,12 +36,12 @@

 		10 = template_dominican
 		10 = template_spain
 		10 = template_canada
-		
+
 		10 = template_canton_ordinary
 		5 = template_canton_ordinary_metal
 		10 = template_canton_charge
 		5 = template_canton_charge_metal
-		
+
 		2 = template_quarter
 		2 = template_quarter_metal
 		2 = template_quarter_counterchanged
@@ -50,11 +50,11 @@

 		1 = template_quarter_counterchanged_charges_metal
 		2 = template_quarter_counterchanged_canton_charge
 		1 = template_quarter_counterchanged_canton_charge_metal
-		
+
 		1 = template_semy
 		1 = template_semy_metal
 		# extremely rare
-		
+
 		# borders (toned down for christian nations)
 		5 = template_border_charge
 		5 = template_border_charge_metal
@@ -62,22 +62,22 @@

 		5 = template_border_charge_offset_metal
 		5 = template_border_of_three_charge_offset
 		5 = template_border_of_three_charge_offset_metal
-		
+
 		special_selection = {
 			trigger = {
 				exists = scope:target
 				scope:target ?= {
 					coa_def_cross_trigger = no
 				}
-			}				
+			}
 			20 = template_border_charge
 			20 = template_border_charge_metal
 			20 = template_border_charge_offset
 			20 = template_border_charge_offset_metal
 			20 = template_border_of_three_charge_offset
 			20 = template_border_of_three_charge_offset_metal
-		}			
-				
+		}
+
 		special_selection = {
 			trigger = {
 				exists = scope:target
@@ -88,20 +88,20 @@

 						# for now just those two, but more designs/nations groups should be included
 					}
 				}
-			}					
+			}
 			50 = template_plain_flag
-			50 = template_plain_flag_metal			
-		}		
-		
+			50 = template_plain_flag_metal
+		}
+
 		special_selection = {
 			trigger = {
 				exists = scope:target
 				scope:target ?= {
 					 coa_def_african_trigger = yes
 				}
-			}					
-			25 = template_tricolor_fimbriated	
-		}	
+			}
+			25 = template_tricolor_fimbriated
+		}
 
 		special_selection = {
 			trigger = {
@@ -109,105 +109,105 @@

 				scope:target ?= {
 					 coa_def_west_african_trigger = yes
 				}
-			}					
-			300 = template_african_border_of_3	
-			300 = template_african_border_of_3_inverted	
-		}	
+			}
+			300 = template_african_border_of_3
+			300 = template_african_border_of_3_inverted
+		}
 
 		special_selection = {
 			trigger = {
 				exists = scope:target
 				scope:target ?= {
 					any_primary_culture = {
-						has_discrimination_trait = christian
-					}
-				}
-			}					
+						has_discrimination_trait = heritage_christian
+					}
+				}
+			}
 			10 = template_cross_charge_in_canton
 			10 = template_cross_charge_in_canton_metal
 			10 = template_cross_charges_in_quadrants
-			10 = template_cross_charges_in_quadrants_metal				
-		}	
-		
+			10 = template_cross_charges_in_quadrants_metal
+		}
+
 		# European States
-		
+
 		special_selection = {
 			trigger = {
 				exists = scope:target
 				scope:target ?= {
 					any_primary_culture = {
-						has_discrimination_trait = european_heritage
+						has_discrimination_trait_group = heritage_group_european
 					}
 					religion = {
-						has_discrimination_trait = christian
-					}
-				}
-			}					
+						has_discrimination_trait = heritage_christian
+					}
+				}
+			}
 			100 = template_centered_coa
-			200 = template_bicolor 
-			200 = template_tricolor	
+			200 = template_bicolor
+			200 = template_tricolor
 			100 = template_cross
 			100 = template_cross_metal
-			
+
 			special_selection = {
 				trigger = {
 					exists = scope:target
-					scope:target = {					
+					scope:target = {
 						coa_def_monarchy_flag_trigger = yes
 					}
-				}	
+				}
 				1000 = template_centered_coa
```

## common/coat_of_arms/template_lists/colored_emblem_lists.txt
```diff
--- 1.7.6/common/coat_of_arms/template_lists/colored_emblem_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/colored_emblem_lists.txt

@@ -3,9 +3,9 @@

 	charge = {
 		5 = "ce_circle.dds"
 		5 = "ce_star_05_circle.dds"
-		5 = "ce_star_05_ring.dds"		
+		5 = "ce_star_05_ring.dds"
 		10 = "ce_star_05.dds"
-		5 = "ce_star_05_hollow.dds"	
+		5 = "ce_star_05_hollow.dds"
 		1 = 	"ce_star_04.dds"
 		5 = 	"ce_star_06.dds"
 		5 = 	"ce_star_07.dds"
@@ -15,50 +15,50 @@

 		1 = 	"ce_star_11.dds"
 		1 = 	"ce_star_12.dds"
 		1 = 	"ce_star_13.dds"
-		1 = 	"ce_star_14.dds"	
-		
+		1 = 	"ce_star_14.dds"
+
 		# Christians only
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_cross_trigger = yes
 			}
 			10 = "ce_cross_switzerland.dds"
-		}	
-		
+		}
+
 		# Christian theocracies
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_cross_trigger = yes
 				coa_def_theocracy_flag_trigger = yes
-			}			
+			}
 			25 = "ce_christogram_01.dds"
 			25 = "ce_christogram_02.dds"
 			25 = "ce_christogram_03.dds"
 			25 = "ce_keys_st_peter.dds"
 			25 = "ce_keys_st_peter_knot.dds"
-			25 = "ce_keys_st_peter_crozier.dds"		
-			25 = "ce_sacred_heart.dds"				
-		}			
+			25 = "ce_keys_st_peter_crozier.dds"
+			25 = "ce_sacred_heart.dds"
+		}
 
 		# Native americans specific
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_native_american_trigger = yes
 			}
 			20 = "ce_sun_xia.dds"
 			# 10 = "ce_inuksuk.dds"
-			# 10 = "ce_infinity.dds"	
-			20 = "ce_horse_tribal.dds"		
-			20 = "ce_thunderbird.dds"	
+			# 10 = "ce_infinity.dds"
+			20 = "ce_horse_tribal.dds"
+			20 = "ce_thunderbird.dds"
 			10 = "ce_star_gunelve.dds"
 			10 = "ce_star_07.dds"
 			20 = "ce_buffalo.dds"
 			20 = "ce_buffalo_02.dds"
 			20 = "ce_morning_star.dds"
-			
+
 			# Bow and quiver
 			# Bow and Tomahawk
-			# ceremonial pipe			
+			# ceremonial pipe
 			# feather (both pal and fess, in varying numbers)
 			# Turtle (+spiral variant), bear
 			# thunderbird variants
@@ -67,39 +67,39 @@

 		}
 
 		special_selection = {
-			trigger = { 
+			trigger = {
 				country_definition_has_culture = cu:patagonian
 			}
 			90 = "ce_star_gunelve.dds"
-		}		
-		special_selection = {
-			trigger = { 
+		}
+		special_selection = {
+			trigger = {
 				country_definition_has_culture = cu:cherokee
 			}
 			40 = "ce_star_07.dds"
-		}		
-		special_selection = {
-			trigger = { 
+		}
+		special_selection = {
+			trigger = {
 				country_definition_has_culture = cu:siouan
 			}
 			30 = "ce_buffalo.dds"
 			30 = "ce_buffalo_02.dds"
-			30 = "ce_horse_tribal.dds"	
-			30 = "ce_thunderbird.dds"				
-		}	
-		special_selection = {
-			trigger = { 
+			30 = "ce_horse_tribal.dds"
+			30 = "ce_thunderbird.dds"
+		}
+		special_selection = {
+			trigger = {
 				country_definition_has_culture = cu:navajo
 			}
 			30 = "ce_sun_xia.dds"
-		}		
-		
-		special_selection = {
-			trigger = { 
+		}
+
+		special_selection = {
+			trigger = {
 				coa_def_crescent_trigger = yes
 			}
 			20 = "ce_circle.dds"
-			
+
 			# Crescents
 			25 = "ce_crescent.dds"
 			25 = "ce_crescent_large.dds"
@@ -111,30 +111,30 @@

 			25 = "ce_crescent_star_05.dds"
 			25 = "ce_crescent_star_08.dds"
 			25 = "ce_crescent_star_05_pale.dds"
-			25 = "ce_crescent_voided.dds"	
+			25 = "ce_crescent_voided.dds"
 			25 = "ce_crossed_scimitars.dds"
 			25 = "ce_addorsed_scimitars.dds"
 			50 = "ce_takbir.dds"
 			20 = "ce_hand.dds"
-			
-			# maybe slightly different hand of fatima style			
-			# crescent btw crossed scimitars	
-			# bow and arrow			
-			# India : 4 & 5 bezants india, crescent acc. star				
-		}	
-		special_selection = {
-			trigger = { 
+
+			# maybe slightly different hand of fatima style
+			# crescent btw crossed scimitars
+			# bow and arrow
+			# India : 4 & 5 bezants india, crescent acc. star
+		}
+		special_selection = {
+			trigger = {
 				country_definition_has_culture = cu:turkish
 			}
 			25 = "ce_crescent_two.dds"
 			25 = "ce_crescent_three.dds"
-		}	
-		
+		}
+
 		# Asian generic used by all faiths
 		special_selection = {
-			trigger = { 
+			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 			}
 			10 = "ce_sun.dds"
@@ -147,19 +147,19 @@

 			10 = "ce_sun_face_gwalior.dds"
 			10 = "ce_umbrella_champasak.dds"
 			10 = "ce_falcon.dds"
-			
+
 			# Sun w/ face 12p variant
-		}	
-		special_selection = {
-			trigger = { 
+		}
+		special_selection = {
+			trigger = {
 				OR = {
 					country_definition_has_culture = cu:malay
 					country_definition_has_culture = cu:hakka
 				}
 			}
```

## common/coat_of_arms/template_lists/color_lists.txt
```diff
--- 1.7.6/common/coat_of_arms/template_lists/color_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/color_lists.txt

@@ -7,19 +7,19 @@

 		1 = "blue_light"
 		1 = "orange"
 		1 = "purple"
-		
+
 		# pan-african colours
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_african_trigger = yes
 			}
 			500 = "black"
 			500 = "green"
 		}
-		
+
 		# maori colours
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_oceanic_trigger = yes
 			}
 			5000 = "black"
@@ -30,18 +30,18 @@

 	metal_colors = {
 		5 = "white"
 		1 = "yellow"
-		
-		
+
+
 		## pan-african colours
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_african_trigger = yes
 			}
 			15 = "yellow"
 		}
 
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_native_american_trigger = yes
 			}
 			0 = "beige"
@@ -54,7 +54,7 @@

 				exists = scope:target
 				scope:target ?= {
 					OR = {
-						ig:ig_trade_unions = {
+						ig:ig_trade_unions ?= {
 							is_in_government = yes
 						}
 						any_interest_group = {
@@ -73,10 +73,10 @@

 				exists = scope:target
 				scope:target ?= {
 					OR = {
-						ig:ig_armed_forces = {
+						ig:ig_armed_forces ?= {
 							is_in_government = yes
 						}
-						ig:ig_landowners = {
+						ig:ig_landowners ?= {
 							is_in_government = yes
 						}
 						any_interest_group = {
@@ -114,51 +114,51 @@

 		10 = "yellow"
 		20 = "green"
 		20 = "blue_light"
-		
+
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_oceanic_trigger = yes
 			}
 			50 = "black_light"
-		}	
+		}
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_african_trigger = yes
 			}
 			50 = "green"
 			10 = "yellow"
-		}	
+		}
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_native_american_trigger = yes
 			}
 			50 = "beige"
-		}	
+		}
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_crescent_trigger = yes
 			}
 			50 = "green"
 			50 = "white"
 			25 = "black_light"
-		}			
-	}	
+		}
+	}
 	fascist_normal_bg_colors = {
 	# Normal bg colours for fascist flags
-		100 = "red"	
+		100 = "red"
 		50 = "blue"
 		25 = "green"
 		25 = "blue_light"
 		5 = "orange"
 		5 = "brown_light"
-	}	
+	}
 	fascist_normal_charge_colors = {
 	# Fascist charge, black is the most common pick
-		250 = "black"	
-		50 = "red"	
+		250 = "black"
+		50 = "red"
 		50 = "blue"
 		25 = "green"
-	}	
+	}
 	fascist_metal_colors = {
 	# Allows some diversity by picking gold sometimes
 		90 = "white"
```

## common/coat_of_arms/template_lists/pattern_lists.txt
```diff
--- 1.7.6/common/coat_of_arms/template_lists/pattern_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/pattern_lists.txt

@@ -4,92 +4,92 @@

 		10 = "pattern_border_of_4.dds"
 		10 = "pattern_border_of_2_double.dds"
 		10 = "pattern_border_double.dds"
-	}	
+	}
 	pattern_borders_of_3 = {
 		10 = "pattern_border_of_3.dds"
 		10 = "pattern_border_of_3_double.dds"
 		special_selection = {
-			trigger = { 
+			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
-				}			
-				coa_def_crescent_trigger = yes	
+					has_discrimination_trait_group = heritage_group_south_asian
+				}
+				coa_def_crescent_trigger = yes
 			}
-			20 = "pattern_border_of_3_decorated.dds"		
+			20 = "pattern_border_of_3_decorated.dds"
 			# asian sultanates decorated borders, possibly make variants (incl one with semy decorated field)
-		}	
+		}
 		special_selection = {
-			trigger = { 		
-				coa_def_west_african_trigger = yes	
+			trigger = {
+				coa_def_west_african_trigger = yes
 			}
-			1000 = "pattern_border_west_africa_01.dds"				
-			1000 = "pattern_border_west_africa_02.dds"	
-			1000 = "pattern_border_west_africa_03.dds"				
-			1000 = "pattern_border_west_africa_04.dds"	
-			1000 = "pattern_border_west_africa_05.dds"				
-			1000 = "pattern_border_west_africa_06.dds"	
-			1000 = "pattern_border_west_africa_07.dds"				
-			1000 = "pattern_border_west_africa_08.dds"				
-		}		
-	}	
+			1000 = "pattern_border_west_africa_01.dds"
+			1000 = "pattern_border_west_africa_02.dds"
+			1000 = "pattern_border_west_africa_03.dds"
+			1000 = "pattern_border_west_africa_04.dds"
+			1000 = "pattern_border_west_africa_05.dds"
+			1000 = "pattern_border_west_africa_06.dds"
+			1000 = "pattern_border_west_africa_07.dds"
+			1000 = "pattern_border_west_africa_08.dds"
+		}
+	}
 	pattern_borders_random = {
 		# blank occurs half the time
 		50 = "pattern_solid.tga"
-		
+
 		# regular borders
 		10 = "pattern_border_of_2.dds"
 		10 = "pattern_border_of_3.dds"
 		10 = "pattern_border_of_4.dds"
-		
+
 		# others
 		10 = "pattern_border_of_2_double.dds"
 		10 = "pattern_border_of_3_double.dds"
 		10 = "pattern_border_double.dds"
 		5 = "pattern_border_of_2_vertical.dds"
-	
+
 		special_selection = {
-			trigger = { 
-				coa_def_crescent_trigger = yes	
+			trigger = {
+				coa_def_crescent_trigger = yes
 			}
 			30 = "pattern_solid.tga"
 			10 = "pattern_border_two_stripes.dds"
 			10 = "pattern_two_stripes_fimbriated.dds"
-			10 = "pattern_border_outlined_thin.dds"				
-		}		
+			10 = "pattern_border_outlined_thin.dds"
+		}
 		special_selection = {
-			trigger = { 
+			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
-				}			
-				coa_def_crescent_trigger = yes	
+					has_discrimination_trait_group = heritage_group_south_asian
+				}
+				coa_def_crescent_trigger = yes
 			}
-			20 = "pattern_border_of_3_decorated.dds"		
-		}	
+			20 = "pattern_border_of_3_decorated.dds"
+		}
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_native_american_trigger = yes
 			}
 			20 = "pattern_border_of_2_vertical.dds"
 			# more native american borders (vertical offset, triangle patterns)
-		}		
-	}	
+		}
+	}
 	pattern_anarchy = {
 		10 = "pattern_per_bend_senester.dds"
-		10 = "pattern_per_bend.dds"	
-		2 = "pattern_vertical_split_01.tga"	
-		2 = "pattern_horizontal_split_01.tga"	
-		2 = "pattern_checkers_01.tga"	
-	}	
+		10 = "pattern_per_bend.dds"
+		2 = "pattern_vertical_split_01.tga"
+		2 = "pattern_horizontal_split_01.tga"
+		2 = "pattern_checkers_01.tga"
+	}
 	pattern_borders_communist = {
 		# random plain or border
 		10 = "pattern_solid.tga"
-		
+
 		10 = "pattern_border_of_2.dds"
 		10 = "pattern_border_of_4.dds"
-		5 = "pattern_border_of_2_vertical.dds"				
-	}	
+		5 = "pattern_border_of_2_vertical.dds"
+	}
 	pattern_borders_fascist = {
 		10 = "pattern_border_of_2.dds"
 		10 = "pattern_border_of_4.dds"
-	}	
+	}
 }
```

## common/coat_of_arms/template_lists/textured_emblem_lists.txt
```diff
--- 1.7.6/common/coat_of_arms/template_lists/textured_emblem_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/textured_emblem_lists.txt

@@ -3,62 +3,62 @@

 		# TEST CONCEPT : template with geometrical flags & coa in center or canton, very limited scopes (since CoA must be relevant to the state)
 		# This would only work using a CoA with a defined enough border (black or not, like coa_portugal in bold gold)
 		# Fall backs with weighting that would include crowns and laurels for monarchy, keys of st peter for theocracies etc
-		
+
 		# Strategic regions in scope ? Capitals for smaller states ?
-		
+
 		# Generic fall back entries
-		
+
 		# 10 blank
 		1 = "te_crown.dds"
 		# 1 variants
 		# 1 crown + laurels
 
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_monarchy_flag_trigger = yes
 			}
 			100 = "te_crown.dds"
-		}	
+		}
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_theocracy_flag_trigger = yes
 			}
 			100 = "te_keys_st_peter.dds"
-		}			
+		}
 		# Prussia (Brandenburg)
 		# Would actually need a trigger to check that the state in question is not just a conquered state but the capital
 		special_selection = {
 				trigger = {
 					exists = scope:target
-					scope:target ?= {					
+					scope:target ?= {
 						owns_entire_state_region = STATE_BRANDENBURG
 				}
-			}	
+			}
 			1000 = "te_eagle_prussia_monogram_crown.dds"
-		}	
+		}
 		# Spain (Toledo)
 		special_selection = {
 				trigger = {
 					exists = scope:target
-					scope:target ?= {					
+					scope:target ?= {
 						owns_entire_state_region = STATE_TOLEDO
 				}
-			}	
+			}
 			1000 = "te_coa_spain.dds"
-		}			
+		}
 		# PORTUGAL (Estremadura)
 		special_selection = {
 				trigger = {
 					exists = scope:target
-					scope:target ?= {					
+					scope:target ?= {
 						owns_entire_state_region = STATE_ESTREMADURA
 				}
-			}	
-			100 = "te_coa_portugal.dds"			
+			}
+			100 = "te_coa_portugal.dds"
 		}
-		
+
 		special_selection = {
-			trigger = { 
+			trigger = {
 				coa_def_buddhist_trigger = yes
 			}
 			25 = "te_peacock.dds"
@@ -67,7 +67,7 @@

 			# dharma chakra with ribbon
 			# elephant decorated
 			# golden fishes
-			
+
 			# add : elephant and peacock can be used for all of SE asia regardless of faith
 			# possibly make this a separate asian template for specific patterns (per bend, stripes)
 		}
```

## common/cohesion_levels/00_cohesion_levels.txt
```diff
--- 1.7.6/common/cohesion_levels/00_cohesion_levels.txt

+++ 1.10.6/common/cohesion_levels/00_cohesion_levels.txt

@@ -1,27 +1,27 @@

 ﻿cohesion_level_very_low = {
 	threshold = 0
-	
+
 	modifier = {
 		power_bloc_leverage_generation_mult = -0.5
 		power_bloc_mandate_progress_mult = -0.6
 	}
-	
+
 	background_texture = "gfx/interface/icons/diplomatic_action_icons/diplomatic_action_backgrounds/subject_liberty_low.dds"
-	
+
 	# AI implications for Power Blocs: very low unification support for countries in a power bloc with very low cohesion
 	ai_unification_support_score = -20
 }
 
 cohesion_level_low = {
 	threshold = 20
-	
+
 	modifier = {
 		power_bloc_leverage_generation_mult = -0.2
 		power_bloc_mandate_progress_mult = -0.3
 	}
-	
+
 	background_texture = "gfx/interface/icons/diplomatic_action_icons/diplomatic_action_backgrounds/subject_liberty_low.dds"
-	
+
 	# AI implications for Power Blocs: low unification support for countries in a power bloc with low cohesion
 	ai_unification_support_score = -10
 }
@@ -32,7 +32,7 @@

 	modifier = {
 		power_bloc_mandate_progress_mult = -0.1
 	}
-	
+
 	background_texture = "gfx/interface/icons/diplomatic_action_icons/diplomatic_action_backgrounds/subject_liberty_moderate.dds"
 }
 
@@ -43,23 +43,23 @@

 		power_bloc_leverage_generation_mult = 0.1
 		power_bloc_mandate_progress_mult = 0.10
 	}
-	
+
 	background_texture = "gfx/interface/icons/diplomatic_action_icons/diplomatic_action_backgrounds/subject_liberty_moderate.dds"
-	
+
 	# AI implications for Power Blocs: high unification support for countries in a power bloc with high cohesion
 	ai_unification_support_score = 10
 }
 
 cohesion_level_very_high = {
 	threshold = 80
-	
+
 	modifier = {
 		power_bloc_leverage_generation_mult = 0.20
 		power_bloc_mandate_progress_mult = 0.25
 	}
-	
+
     background_texture = "gfx/interface/icons/diplomatic_action_icons/diplomatic_action_backgrounds/subject_liberty_high.dds"
-	
+
 	# AI implications for Power Blocs: very high unification support for countries in a power bloc with very high cohesion
 	ai_unification_support_score = 20
 }
```

## common/combat_unit_experience_levels/00_combat_unit_experience_levels.txt
```diff
--- 1.7.6/common/combat_unit_experience_levels/00_combat_unit_experience_levels.txt

+++ 1.10.6/common/combat_unit_experience_levels/00_combat_unit_experience_levels.txt

@@ -10,6 +10,9 @@

 	unit_modifier = {
         unit_offense_mult = 0.05
         unit_defense_mult = 0.05
+		unit_convoy_defense_mult = 0.05
+		unit_convoy_raiding_mult = 0.05
+		unit_blockade_mult = 0.05
 	}
 }
 
@@ -20,6 +23,9 @@

 	unit_modifier = {
         unit_offense_mult = 0.1
         unit_defense_mult = 0.1
+		unit_convoy_defense_mult = 0.1
+		unit_convoy_raiding_mult = 0.1
+		unit_blockade_mult = 0.1
 	}
 }
 
@@ -30,6 +36,10 @@

 	unit_modifier = {
         unit_offense_mult = 0.15
         unit_defense_mult = 0.15
+		unit_convoy_defense_mult = 0.15
+		unit_convoy_raiding_mult = 0.15
+		unit_blockade_mult = 0.15
+		unit_morale_damage_mult = 0.25
 	}
 }
 
@@ -40,6 +50,9 @@

 	unit_modifier = {
         unit_offense_mult = 0.25
         unit_defense_mult = 0.25
+		unit_convoy_defense_mult = 0.25
+		unit_convoy_raiding_mult = 0.25
+		unit_blockade_mult = 0.25
 		unit_morale_damage_mult = 0.5
 	}
 }
```

## common/combat_unit_groups/00_combat_unit_groups.txt
```diff
--- 1.7.6/common/combat_unit_groups/00_combat_unit_groups.txt

+++ 1.10.6/common/combat_unit_groups/00_combat_unit_groups.txt

@@ -4,7 +4,6 @@

 
 combat_unit_group_infantry = {
     type = army
-    manpower_max = 1000
     default_group = yes
     color = { 230  69  80 }
     icon = "gfx/interface/icons/generic_icons/battalions.dds"
@@ -12,21 +11,18 @@

 
 combat_unit_group_artillery = {
     type = army
-    manpower_max = 1000
     color = { 230  182  69 }
     icon = "gfx/interface/icons/generic_icons/battalions.dds"
 }
 
 combat_unit_group_cavalry = {
     type = army
-    manpower_max = 1000
     color = { 172 235 121 }
     icon = "gfx/interface/icons/generic_icons/battalions.dds"
 }
 
 combat_unit_group_light_ship = {
     type = navy
-    manpower_max = 1000
     default_group = yes
     color = { 121  175  235 }
     icon = "gfx/interface/icons/generic_icons/flotillas.dds"
@@ -34,14 +30,12 @@

 
 combat_unit_group_capital_ship = {
     type = navy
-    manpower_max = 1000
     color = { 143 63 205 }
     icon = "gfx/interface/icons/generic_icons/flotillas.dds"
 }
 
 combat_unit_group_support_ship = {
     type = navy
-    manpower_max = 1000
     color = { 20 210 180 }
     icon = "gfx/interface/icons/generic_icons/flotillas.dds"
 }
```

## common/commander_orders/00_advance.txt
```diff
--- 1.7.6/common/commander_orders/00_advance.txt

+++ 1.10.6/common/commander_orders/00_advance.txt

@@ -1,8 +1,8 @@

 ﻿advance = {
     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
-	
+
 	military_type = army
-	ai_usage = advance
+	behavior = advance
     is_basic_order_type = yes
 
 	visible = {
@@ -21,7 +21,7 @@

 	entity_animation = "advance"
 	clicksound = "event:/SFX/UI/Military/order_general_front_advance"
 	experience = 0.1 # This much extra experience per week while executing Order
-	
+
 	ai_weight = {
 		value = 1
 	}
@@ -29,9 +29,9 @@

 
 advance_reckless = {
     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
-    
-    military_type = army
-	ai_usage = advance
+
+    military_type = army
+	behavior = advance
 
 	visible = {
 		has_role = general
@@ -54,7 +54,7 @@

 	entity_animation = "advance"
     clicksound = "event:/SFX/UI/Military/order_general_front_advance"
     experience = 0.1 # This much extra experience per week while executing Order
-	
+
     ai_weight = {
 		value = 2
 	}
@@ -62,9 +62,9 @@

 
 advance_pillager = {
     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
-    
-    military_type = army
-	ai_usage = advance
+
+    military_type = army
+	behavior = advance
 
 	visible = {
 		has_role = general
@@ -91,7 +91,7 @@

 	entity_animation = "advance"
     clicksound = "event:/SFX/UI/Military/order_general_front_advance"
     experience = 0.1 # This much extra experience per week while executing Order
-	
+
     ai_weight = {
 		value = 2
 	}
@@ -100,9 +100,9 @@

 
 advance_cautious = {
     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
-    
-    military_type = army
-	ai_usage = advance
+
+    military_type = army
+	behavior = advance
 
 	visible = {
 		has_role = general
@@ -131,9 +131,9 @@

 
 advance_heavy_barrage = {
     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
-    
-    military_type = army
-    ai_usage = advance
+
+    military_type = army
+    behavior = advance
 
 	visible = {
 		has_role = general
@@ -146,6 +146,43 @@

            has_trait = experienced_artillery_commander
            has_trait = expert_artillery_commander
         }
+        trigger_if = {
+            limit = {
+                has_role = general
+            }
+            OR = {
+                commander_military_formation ?= {
+                    formation_army_unit_type_fraction = {
+                        target = unit_type:combat_unit_type_cannon_artillery
+                        value >= 0.2
+                    }
+                }
+                commander_military_formation ?= {
+                    formation_army_unit_type_fraction = {
+                        target = unit_type:combat_unit_type_mobile_artillery
+                        value >= 0.2
+                    }
+                }
+                commander_military_formation ?= {
+                    formation_army_unit_type_fraction = {
+                        target = unit_type:combat_unit_type_shrapnel_artillery
+                        value >= 0.2
+                    }
+                }
+                commander_military_formation ?= {
+                    formation_army_unit_type_fraction = {
+                        target = unit_type:combat_unit_type_siege_artillery
+                        value >= 0.2
+                    }
+                }
+                commander_military_formation ?= {
+                   formation_army_unit_type_fraction = {
+                      target = unit_type:combat_unit_type_heavy_tank
+                      value >= 0.2
+                   }
+                }
+            }
+        }
     }
 
     modifier = {
@@ -169,7 +206,7 @@

     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
 
     military_type = army
-    ai_usage = advance
+    behavior = advance
 
 	visible = {
 		has_role = general
@@ -227,7 +264,7 @@

     entity_animation = "advance"
     clicksound = "event:/SFX/UI/Military/order_general_front_advance"
     experience = 0.1 # This much extra experience per week while executing Order
-	
+
     ai_weight = {
 		value = 2
 	}
@@ -237,7 +274,7 @@

     texture = "gfx/interface/icons/commander_order_icons/advance.dds"
 
     military_type = army
-    ai_usage = advance
+    behavior = advance
 
 	visible = {
 		has_role = general
@@ -269,7 +306,7 @@

     entity_animation = "advance"
     clicksound = "event:/SFX/UI/Military/order_general_front_advance"
     experience = 0.1 # This much extra experience per week while executing Order
-	
+
 	ai_weight = {
 		value = 2
 	}
```

## common/commander_orders/00_defend.txt
```diff
--- 1.7.6/common/commander_orders/00_defend.txt

+++ 1.10.6/common/commander_orders/00_defend.txt

@@ -1,8 +1,8 @@

 ﻿defend = {
     texture = "gfx/interface/icons/commander_order_icons/defend.dds"
-	
+
 	military_type = army
-	ai_usage = defend
+	behavior = defend
     is_basic_order_type = yes
 
 	visible = {
@@ -20,7 +20,7 @@

 	entity_animation = "defend"
 	clicksound = "event:/SFX/UI/Military/order_general_front_defend"
 	experience = 0.1 # This much extra experience per week while executing Order
-	
+
 	ai_weight = {
 		value = 1
 	}
@@ -29,9 +29,9 @@

 
 defend_dig_in = {
     texture = "gfx/interface/icons/commander_order_icons/defend.dds"
-    
-    military_type = army
-    ai_usage = defend
+
+    military_type = army
+    behavior = defend
 
 	visible = {
 		has_role = general
@@ -64,9 +64,9 @@

 
 defend_desperate_charge = {
     texture = "gfx/interface/icons/commander_order_icons/defend.dds"
-    
-    military_type = army
-    ai_usage = defend
+
+    military_type = army
+    behavior = defend
 
 	visible = {
 		has_role = general
@@ -127,9 +127,9 @@

 
 defend_last_stand = {
     texture = "gfx/interface/icons/commander_order_icons/defend.dds"
-    
-    military_type = army
-    ai_usage = defend
+
+    military_type = army
+    behavior = defend
 
 	visible = {
 		has_role = general
@@ -160,9 +160,9 @@

 
 defend_guerilla_warfare = {
     texture = "gfx/interface/icons/commander_order_icons/defend.dds"
-    
-    military_type = army
-    ai_usage = defend
+
+    military_type = army
+    behavior = defend
 
 	visible = {
 		has_role = general
@@ -175,6 +175,7 @@

             has_trait = cruel
             has_trait = wrathful
             has_trait = bandit
+            has_trait = social_bandit
         }
         trigger_if = {
             limit = {
@@ -216,7 +217,7 @@

     entity_animation = "defend"
     clicksound = "event:/SFX/UI/Military/order_general_front_defend"
     experience = 0.1 # This much extra experience per week while executing Order
-	
+
 	ai_weight = {
 		value = 2
 	}
```

## common/commander_orders/00_interception.txt
```diff
--- 1.7.6/common/commander_orders/00_interception.txt

+++ 1.10.6/common/commander_orders/00_interception.txt

@@ -2,7 +2,7 @@

     texture = "gfx/interface/icons/commander_order_icons/patrol_coast.dds"
 
 	military_type = navy
-	ai_usage = intercept
+	behavior = intercept
 	is_basic_order_type = yes
 
 	visible = {
@@ -17,12 +17,12 @@

 		character_interception_add = 2
 	}
 
-	clicksound = "event:/SFX/UI/Military/order_admiral_patrol"
+	clicksound = "event:/SFX/UI/Military/order_admiral_intercept"
 	experience = 0 											# Default experience gain with this Order
 	naval_entity = "naval_order_interception_entity"		# Node indicator entity
 	indicator_position_angle = 150							# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 30					# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 1
 	}
@@ -30,9 +30,9 @@

 
 interception_coast_agressive = {
     texture = "gfx/interface/icons/commander_order_icons/patrol_coast.dds"
-	
+
 	military_type = navy
-	ai_usage = intercept
+	behavior = intercept
 
 	visible = {
 		has_role = admiral
@@ -51,12 +51,12 @@

 		unit_navy_offense_mult = -0.1
 	}
 
-	clicksound = "event:/SFX/UI/Military/order_admiral_patrol"
+	clicksound = "event:/SFX/UI/Military/order_admiral_intercept"
 	experience = 0 # Default experience gain with this Order
 	naval_entity = "naval_order_interception_entity"
 	indicator_position_angle = 150							# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 30					# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 2
 	}
@@ -64,9 +64,9 @@

 
 interception_carrier_assualt = {
 	texture = "gfx/interface/icons/commander_order_icons/patrol_coast.dds"
-	
+
 	military_type = navy
-	ai_usage = intercept
+	behavior = intercept
 
 	visible = {
 		has_role = admiral
@@ -95,7 +95,7 @@

 		unit_navy_offense_mult = 0.15
 	}
 
-	clicksound = "event:/SFX/UI/Military/order_admiral_patrol"
+	clicksound = "event:/SFX/UI/Military/order_admiral_intercept"
 	experience = 0 # Default experience gain with this Order
 	naval_entity = "naval_order_interception_entity"		# Node indicator entity
 	indicator_position_angle = 150							# Order position on indicator in degrees
@@ -107,9 +107,9 @@

 
 interception_coordinated_attack = {
     texture = "gfx/interface/icons/commander_order_icons/patrol_coast.dds"
-	
+
 	military_type = navy
-	ai_usage = intercept
+	behavior = intercept
 
 	visible = {
 		has_role = admiral
@@ -132,12 +132,12 @@

 		unit_navy_offense_mult = 0.2
 	}
 
-	clicksound = "event:/SFX/UI/Military/order_admiral_patrol"
+	clicksound = "event:/SFX/UI/Military/order_admiral_intercept"
 	experience = 0 # Default experience gain with this Order
 	naval_entity = "naval_order_interception_entity"		# Node indicator entity
 	indicator_position_angle = 150							# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 30					# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 2
 	}
```

## common/commander_orders/01_convoy_raiding.txt
```diff
--- 1.7.6/common/commander_orders/01_convoy_raiding.txt

+++ 1.10.6/common/commander_orders/01_convoy_raiding.txt

@@ -2,7 +2,7 @@

     texture = "gfx/interface/icons/commander_order_icons/raid_convoys.dds"
 
 	military_type = navy
-	ai_usage = raid_convoys
+	behavior = raid_convoys
 	is_basic_order_type = yes
 
 	visible = {
@@ -13,16 +13,13 @@

 		has_role = admiral
     }
 
-	modifier = {
-		character_convoy_raiding_mult = 0.3
-	}
-
 	clicksound = "event:/SFX/UI/Military/order_admiral_convoy_raiding"
+	escape_power_ratio = 4.0
 	experience = 0.1								# This much extra experience per week while executing Order
 	naval_entity = "naval_order_raiding_entity"		# Node indicator entity
 	indicator_position_angle = 245					# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 295		# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 1
 	}
@@ -30,9 +27,9 @@

 
 raid_unrestricted_sub = {
     texture = "gfx/interface/icons/commander_order_icons/raid_convoys.dds"
-	
+
 	military_type = navy
-	ai_usage = raid_convoys
+	behavior = raid_convoys
 
 	visible = {
 		has_role = admiral
@@ -55,17 +52,18 @@

     }
 
 	modifier = {
-		character_convoy_raiding_mult = 0.4
+		character_convoy_raiding_mult = 0.1
 		character_battle_condition_death_from_below_mult = 1.5
 		battle_casualties_mult = 0.15
 	}
 
 	clicksound = "event:/SFX/UI/Military/order_admiral_convoy_raiding"
+	escape_power_ratio = 4.0
 	experience = 0.1 # This much extra experience per week while executing Order
 	naval_entity = "naval_order_raiding_entity"		# Node indicator entity
 	indicator_position_angle = 245					# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 295		# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 2
 	}
```

## common/commander_orders/01_escort_convoys.txt
```diff
--- 1.7.6/common/commander_orders/01_escort_convoys.txt

+++ 1.10.6/common/commander_orders/01_escort_convoys.txt

@@ -2,7 +2,7 @@

     texture = "gfx/interface/icons/commander_order_icons/escort_convoys.dds"
 
 	military_type = navy
-	ai_usage = escort_convoys
+	behavior = escort_convoys
 	is_basic_order_type = yes
 
 	visible = {
@@ -14,17 +14,16 @@

     }
 
 	modifier = {
-		character_convoy_protection_mult = 0.2
 		character_interception_add = 0.25
 		unit_offense_mult = -0.1
 	}
 
-	clicksound = "event:/SFX/UI/Military/order_admiral_intercept"
+	clicksound = "event:/SFX/UI/Military/order_admiral_patrol"
 	experience = 0.05 									# This much experience per week while executing Order
 	naval_entity = "naval_order_patrol_entity"			# Node indicator entity
 	indicator_position_angle = 198						# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 342			# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 1
 	}
@@ -33,9 +32,9 @@

 
 escort_convoys_advanced = {
     texture = "gfx/interface/icons/commander_order_icons/escort_convoys.dds"
-	
+
 	military_type = navy
-	ai_usage = escort_convoys
+	behavior = escort_convoys
 
 	visible = {
 		has_role = admiral
@@ -51,18 +50,18 @@

     }
 
 	modifier = {
-		character_convoy_protection_mult = 0.3
+		character_convoy_protection_mult = 0.1
 		character_interception_add = 0.5
 		unit_offense_mult = -0.05
 		battle_casualties_mult = 0.1
 	}
 
-	clicksound = "event:/SFX/UI/Military/order_admiral_intercept"
+	clicksound = "event:/SFX/UI/Military/order_admiral_patrol"
 	experience = 0.05 # This much experience per week while executing Order
 	naval_entity = "naval_order_patrol_entity"			# Node indicator entity
 	indicator_position_angle = 198						# Player's or ally's order position on the indicator in degrees
 	indicator_position_angle_for_enemy = 342			# Enemy order position on indicator in degrees
-	
+
 	ai_weight = {
 		value = 2
 	}
```

## common/commander_ranks/00_commander_ranks.txt
```diff
--- 1.7.6/common/commander_ranks/00_commander_ranks.txt

+++ 1.10.6/common/commander_ranks/00_commander_ranks.txt

@@ -22,7 +22,7 @@

 	interest_group_modifier = {
 		interest_group_pol_str_mult = 0.02
 	}
-	
+
 	title = {
 		first_valid = {
 			triggered_desc = {
@@ -45,7 +45,7 @@

 commander_rank_2 = {
 	rank_value = 2
     texture = "gfx/interface/icons/commander_rank_icons/commander_rank_2.dds"
-	
+
 	character_modifier = {
 	}
 
@@ -64,7 +64,7 @@

 	interest_group_modifier = {
 		interest_group_pol_str_mult = 0.05
 	}
-	
+
 	title = {
 		first_valid = {
 			triggered_desc = {
@@ -87,7 +87,7 @@

 commander_rank_3 = {
 	rank_value = 3
     texture = "gfx/interface/icons/commander_rank_icons/commander_rank_3.dds"
-	
+
 	character_modifier = {
 	}
 
@@ -106,7 +106,7 @@

 	interest_group_modifier = {
 		interest_group_pol_str_mult = 0.1
 	}
-	
+
 	title = {
 		first_valid = {
 			triggered_desc = {
@@ -129,7 +129,7 @@

 commander_rank_4 = {
 	rank_value = 4
     texture = "gfx/interface/icons/commander_rank_icons/commander_rank_4.dds"
-	
+
 	character_modifier = {
 	}
 
@@ -148,7 +148,7 @@

 	interest_group_modifier = {
 		interest_group_pol_str_mult = 0.15
 	}
-	
+
 	title = {
 		first_valid = {
 			triggered_desc = {
@@ -171,7 +171,7 @@

 commander_rank_5 = {
 	rank_value = 5
     texture = "gfx/interface/icons/commander_rank_icons/commander_rank_5.dds"
-	
+
 	character_modifier = {
 	}
 
@@ -190,7 +190,7 @@

 	interest_group_modifier = {
 		interest_group_pol_str_mult = 0.2
 	}
-	
+
 	title = {
 		first_valid = {
 			triggered_desc = {
@@ -213,7 +213,7 @@

 commander_rank_ruler = {
 	rank_value = 6
     texture = "gfx/interface/icons/character_role_icons/ruler.dds"
-	
+
 	character_modifier = {
 	}
 
@@ -232,7 +232,7 @@

 	interest_group_modifier = {
 		interest_group_pol_str_mult = 0.25
 	}
-	
+
 	title = {
 		first_valid = {
 			triggered_desc = {
```

## common/company_types/00_companies_africa.txt
```diff
--- 1.7.6/common/company_types/00_companies_africa.txt

+++ 1.10.6/common/company_types/00_companies_africa.txt

@@ -2,42 +2,72 @@

 company_misr = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/misr.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
-	
+
+	category = bureaucrat_owned
+
 	flavored_company = yes
-	
-	building_types = { 
+
+	preferred_headquarters = { STATE_LOWER_EGYPT }
+
+	building_types = {
 		building_textile_mills
 		building_cotton_plantation
 	}
-	
+
+	extension_building_types = {
+		building_silk_plantation
+	}
+
+	possible_prestige_goods = {
+		prestige_good_mit_afifi
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_nile_basin
-	}	
-	
+	}
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				state_region = s:STATE_LOWER_EGYPT
-			}	
-		}
-	}
-	
-	possible = { 
+			}
+		}
+	}
+
+	possible = {
+		has_technology_researched = corporate_charters
 		any_scope_state = {
 			state_region = s:STATE_LOWER_EGYPT
 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_textile_mills
-				level >= 3
-			}
-		}
-		has_technology_researched = corporate_charters
-	}
-	
+				level >= 5
+			}
+		}
+	}
+
 	prosperity_modifier = {
-		state_loyalists_from_sol_change_mult = 0.1
-	}	
-	
+		state_loyalists_from_political_movements_mult = 0.1
+	}
+
+	ai_will_do = {
+		has_technology_researched = corporate_charters
+		any_scope_state = {
+			state_region = s:STATE_LOWER_EGYPT
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_textile_mills = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_LOWER_EGYPT
+				is_incorporated = yes
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -47,32 +77,59 @@

 company_egyptian_rail = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/egyptian_rail.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
-	
+
+	category = bureaucrat_owned
+
 	flavored_company = yes
-	
-	building_types = { 
+
+	building_types = {
 		building_railway
 	}
-	
+
+	extension_building_types = {
+		building_motor_industry
+	}
+
 	potential = {
 		country_has_primary_culture = cu:misri
-	}		
-
-	possible = { 
+	}
+
+	possible = {
+		has_technology_researched = corporate_charters
 		any_scope_state = {
 			region = sr:region_nile_basin
 			is_incorporated = yes
-			has_building = building_railway
-			count >= 4
-		}
-		has_technology_researched = corporate_charters			
-	}
-	
+			any_scope_building = {
+				is_building_type = building_railway
+				level >= 5
+			}
+			count >= 2
+		}
+	}
+
 	prosperity_modifier = {
 		state_infrastructure_from_population_max_add = 20
-		market_land_trade_capacity_add = 10
-	}	
-	
+		state_trade_capacity_mult = 0.1
+	}
+
+	ai_will_do = {
+		has_technology_researched = corporate_charters
+		any_scope_state = {
+			region = sr:region_nile_basin
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_railway = {
+			level = 5
+			state_trigger = {
+				region = sr:region_nile_basin
+				is_incorporated = yes
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -82,26 +139,44 @@

 company_suez_company = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/suez_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
-	
+
+	category = bureaucrat_owned
+
 	flavored_company = yes
-	
+
+	preferred_headquarters = { STATE_SINAI }
+
 	building_types = {
 		building_trade_center
+		building_port
+	}
+
+	extension_building_types = {
 		building_shipyards
-		building_military_shipyards
-	}
-	
+	}
+
+	possible_prestige_goods = {
+		prestige_good_generic_merchant_marine
+	}
+
```

## common/company_types/00_companies_americas.txt
```diff
--- 1.7.6/common/company_types/00_companies_americas.txt

+++ 1.10.6/common/company_types/00_companies_americas.txt

@@ -2,18 +2,35 @@

 company_fundidora_monterrey = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/fundidora_monterrey.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
-	
-	flavored_company = yes
-	
+
+	flavored_company = yes
+
+	preferred_headquarters = { STATE_RIO_GRANDE }
+
 	building_types = {
 		building_steel_mills
 		building_coal_mine
 	}
-	
+
+	extension_building_types = {
+		building_iron_mine
+	}
+
+	possible_prestige_goods = {
+		prestige_good_generic_steel
+	}
+
+	prestige_goods_trigger = {
+		custom_tooltip = {
+			text = je_prestige_goods_steel_complete_tt
+			has_variable = prestige_good_generic_steel_var
+		}
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_mexico
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
@@ -21,24 +38,40 @@

 			}
 		}
 	}
-	
+
 	possible = {
 		any_scope_state = {
 			state_region = s:STATE_RIO_GRANDE
 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_steel_mills
-				level >= 3
+				level >= 5
 			}
 		}
 		has_technology_researched = bessemer_process
 	}
-	
+
 	prosperity_modifier = {
 		building_railway_throughput_add = 0.05
 		building_iron_mine_throughput_add = 0.1
 	}
-	
+
+	ai_will_do = {
+		any_scope_state = {
+			state_region = s:STATE_RIO_GRANDE
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_steel_mills = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_RIO_GRANDE
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -48,26 +81,31 @@

 company_el_aguila = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/el_aguila.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_oil_drills.dds"
-	
-	flavored_company = yes
-	
+
+	flavored_company = yes
+
 	building_types = {
 		building_oil_rig
 	}
-	
+
+	extension_building_types = {
+		building_power_plant
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_mexico
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				region = sr:region_mexico
 			}
 		}
-	}	
-	
-	possible = {
+	}
+
+	possible = {
+		has_technology_researched = pumpjacks
 		any_scope_state = {
 			region = sr:region_mexico
 			is_incorporated = yes
@@ -77,14 +115,34 @@

 			}
 			is_coastal = yes
 		}
-		has_technology_researched = pumpjacks
-	}
-	
+	}
+
 	prosperity_modifier = {
 		country_convoys_capacity_mult = 0.15
 		interest_group_ig_industrialists_approval_add = 3
 	}
-	
+
+	ai_will_do = {
+		has_technology_researched = pumpjacks
+		any_scope_state = {
+			region = sr:region_mexico
+			is_incorporated = yes
+			is_coastal = yes
+			has_potential_resource = bg_oil_extraction
+		}
+	}
+
+	ai_construction_targets = {
+		building_oil_rig = {
+			level = 5
+			state_trigger = {
+				region = sr:region_mexico
+				is_incorporated = yes
+				is_coastal = yes
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -94,27 +152,34 @@

 company_csfa = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/bolivia_csfa.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
-	
-	flavored_company = yes
-	
+
+	flavored_company = yes
+
+	preferred_headquarters = { STATE_ANTOFAGASTA }
+
 	building_types = {
 		building_sulfur_mine
 		building_railway
 	}
-	
+
+	extension_building_types = {
+		building_iron_mine
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_andes
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				state_region = s:STATE_ANTOFAGASTA
 			}
 		}
```

## common/company_types/00_companies_asia.txt
```diff
--- 1.7.6/common/company_types/00_companies_asia.txt

+++ 1.10.6/common/company_types/00_companies_asia.txt

@@ -2,25 +2,43 @@

 company_east_india_company = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/gb_eic.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
-	
-	flavored_company = yes
-	
-	building_types = {  
+
+	category = aristocrat_owned
+
+	flavored_company = yes
+
+	building_types = {
 		building_tea_plantation
 		building_tobacco_plantation
 		building_opium_plantation
 	}
-	
-	potential = {
-		c:BIC ?= this
-	}
-	
-	possible = {
-		c:BIC ?= this
+
+	extension_building_types = {
+		building_silk_plantation
+		building_sugar_plantation
+	}
+
+	possible_prestige_goods = {
+		prestige_good_bengal_opium
+	}
+
+	potential = {
+		c:GBR ?= this
+	}
+
+	possible = {
+		c:GBR ?= this
+		OR = {
+			has_law_or_variant = law_type:law_mercantilism
+			has_law_or_variant = law_type:law_protectionism
+		}
 		any_scope_state = {
 			OR = {
-				region = sr:region_north_india
-				region = sr:region_south_india
+				region = sr:region_madras
+				region = sr:region_bombay
+				region = sr:region_bengal
+				region = sr:region_central_india
+				region = sr:region_punjab
 			}
 			any_scope_building = {
 				OR = {
@@ -28,20 +46,72 @@

 					is_building_type = building_tobacco_plantation
 					is_building_type = building_opium_plantation
 				}
-				level >= 3
-			}
-			count >= 4
-		}
+				level >= 5
+			}
+			count >= 3
+		}
+	}
+
+	prosperity_modifier = {
+		country_convoys_capacity_mult = 0.2
+	}
+
+	ai_will_do = {
+		c:GBR ?= this
 		OR = {
-			has_law = law_type:law_mercantilism
-			has_law = law_type:law_protectionism
-		}
-	}
-	
-	prosperity_modifier = {
-		country_convoys_capacity_mult = 0.2
-	}	
-	
+			has_law_or_variant = law_type:law_mercantilism
+			has_law_or_variant = law_type:law_protectionism
+		}
+		any_scope_state = {
+			OR = {
+				region = sr:region_madras
+				region = sr:region_bombay
+				region = sr:region_bengal
+				region = sr:region_central_india
+				region = sr:region_punjab
+			}
+		}
+	}
+
+	ai_construction_targets = {
+		building_tea_plantation = {
+			level = 5
+			state_trigger = {
+				OR = {
+					region = sr:region_madras
+					region = sr:region_bombay
+					region = sr:region_bengal
+					region = sr:region_central_india
+					region = sr:region_punjab
+				}
+			}
+		}
+		building_tobacco_plantation = {
+			level = 5
+			state_trigger = {
+				OR = {
+					region = sr:region_madras
+					region = sr:region_bombay
+					region = sr:region_bengal
+					region = sr:region_central_india
+					region = sr:region_punjab
+				}
+			}
+		}
+		building_opium_plantation = {
+			level = 5
+			state_trigger = {
+				OR = {
+					region = sr:region_madras
+					region = sr:region_bombay
+					region = sr:region_bengal
+					region = sr:region_central_india
+					region = sr:region_punjab
+				}
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -51,41 +121,66 @@

 company_imperial_arsenal = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/imperial_arsenal.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
-	
-	flavored_company = yes
-	
-	building_types = {  
+
+	category = bureaucrat_owned
+
+	flavored_company = yes
+
+	preferred_headquarters = { STATE_EASTERN_THRACE }
+
+	building_types = {
 		building_military_shipyards
 	}
-	
+
+	extension_building_types = {
+		building_shipyards
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_anatolia
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				state_region = s:STATE_EASTERN_THRACE
 			}
 		}
-	}			
-	
-	possible = {
+	}
+
+	possible = {
+		has_technology_researched = hydraulic_cranes
 		any_scope_state = {
 			state_region = s:STATE_EASTERN_THRACE
 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_military_shipyards
-				level >= 3
-			}
-		}
+				level >= 5
+			}
+		}
+	}
+
```

## common/company_types/00_companies_austria_hungary.txt
```diff
--- 1.7.6/common/company_types/00_companies_austria_hungary.txt

+++ 1.10.6/common/company_types/00_companies_austria_hungary.txt

@@ -2,28 +2,46 @@

 company_skoda = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/skoda.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
-	
+
 	flavored_company = yes
-	
+
+	preferred_headquarters = { STATE_BOHEMIA }
+
 	building_types = {
 		building_steel_mills
 		building_motor_industry
 		building_artillery_foundries
 	}
-	
+
+	extension_building_types = {
+		building_automotive_industry
+	}
+
+	possible_prestige_goods = {
+		prestige_good_generic_steel
+	}
+
+	prestige_goods_trigger = {
+		custom_tooltip = {
+			text = je_prestige_goods_steel_complete_tt
+			has_variable = prestige_good_generic_steel_var
+		}
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_south_germany
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				state_region = s:STATE_BOHEMIA
 			}
 		}
-	}			
-	
-	possible = { 
+	}
+
+	possible = {
+		has_technology_researched = shell_gun
 		any_scope_state = {
 			state_region = s:STATE_BOHEMIA
 			is_incorporated = yes
@@ -33,17 +51,45 @@

 					is_building_type = building_arms_industry
 					is_building_type = building_artillery_foundries
 				}
-				level >= 3
-			}
-		}
-		has_technology_researched = shell_gun
-	}
-	
+				level >= 5
+			}
+		}
+	}
+
 	prosperity_modifier = {
 		character_advancement_speed_add = 1
 		unit_combat_unit_type_siege_artillery_offense_mult = 0.15
-	}	
-	
+	}
+
+	ai_will_do = {
+		has_technology_researched = shell_gun
+		any_scope_state = {
+			state_region = s:STATE_BOHEMIA
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_steel_mills = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_BOHEMIA
+			}
+		}
+		building_arms_industry = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_BOHEMIA
+			}
+		}
+		building_artillery_foundries = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_BOHEMIA
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -53,42 +99,78 @@

 company_mav = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/mavag.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
-	
+
+	category = bureaucrat_owned
+
 	flavored_company = yes
-	
+
+	preferred_headquarters = { STATE_CENTRAL_HUNGARY }
+
 	building_types = {
 		building_motor_industry
 		building_tooling_workshops
 	}
-	
+
+	extension_building_types = {
+		building_automotive_industry
+	}
+
+	possible_prestige_goods = {
+		prestige_good_generic_tools
+	}
+
+	prestige_goods_trigger = {
+		custom_tooltip = {
+			text = je_prestige_goods_tools_complete_tt
+			has_variable = prestige_good_generic_tools_var
+		}
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_danubia
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				state_region = s:STATE_CENTRAL_HUNGARY
 			}
 		}
-	}			
-	
-	possible = { 
+	}
+
+	possible = {
+		has_technology_researched = railways
 		any_scope_state = {
 			state_region = s:STATE_CENTRAL_HUNGARY
 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_motor_industry
-				level >= 3
-			}
-		}
-		has_technology_researched = railways
-	}
-	
+				level >= 5
+			}
+		}
+	}
+
 	prosperity_modifier = {
 		building_railway_throughput_add = 0.1
-	}	
-	
+	}
+
+	ai_will_do = {
+		has_technology_researched = railways
+		any_scope_state = {
+			state_region = s:STATE_CENTRAL_HUNGARY
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_motor_industry = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_CENTRAL_HUNGARY
+			}
+		}
+	}
```

## common/company_types/00_companies_china.txt
```diff
--- 1.7.6/common/company_types/00_companies_china.txt

+++ 1.10.6/common/company_types/00_companies_china.txt

@@ -2,18 +2,25 @@

 company_kaiping_mining = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/chinese_kaiping_mining_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_mining.dds"
-	
+
 	flavored_company = yes
-	
-	building_types = {  
+
+	preferred_headquarters = { STATE_BEIJING STATE_ZHILI }
+
+	building_types = {
 		building_coal_mine
 		building_railway
 	}
-	
+
+	extension_building_types = {
+		building_iron_mine
+		building_lead_mine
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_north_china
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
@@ -23,9 +30,11 @@

 				}
 			}
 		}
-	}			
-	
-	possible = { 
+	}
+
+	possible = {
+		has_technology_researched = steam_donkey
+		has_technology_researched = railways
 		any_scope_state = {
 			OR = {
 				state_region = s:STATE_BEIJING
@@ -34,17 +43,40 @@

 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_coal_mine
-				level >= 3
-			}
-		}
+				level >= 5
+			}
+		}
+	}
+
+	prosperity_modifier = {
+		country_tech_spread_mult = 0.1
+	}
+
+	ai_will_do = {
 		has_technology_researched = steam_donkey
 		has_technology_researched = railways
-	}
-	
-	prosperity_modifier = {
-		country_tech_spread_mult = 0.1
-	}	
-	
+		any_scope_state = {
+			OR = {
+				state_region = s:STATE_BEIJING
+				state_region = s:STATE_ZHILI
+			}
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_coal_mine = {
+			level = 5
+			state_trigger = {
+				OR = {
+					state_region = s:STATE_BEIJING
+					state_region = s:STATE_ZHILI
+				}
+				is_incorporated = yes
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -54,44 +86,80 @@

 company_hanyang_arsenal = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/chinese_hanyang_arsenal.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
-	
+
+	category = bureaucrat_owned
+
 	flavored_company = yes
-	
-	building_types = { 
+
+	preferred_headquarters = { STATE_EASTERN_HUBEI }
+
+	building_types = {
 		building_arms_industry
 		building_artillery_foundries
 		building_munition_plants
 	}
-	
+
+	extension_building_types = {
+		building_explosives_factory
+	}
+
+	possible_prestige_goods = {
+		prestige_good_generic_small_arms
+	}
+
+	prestige_goods_trigger = {
+		custom_tooltip = {
+			text = je_prestige_goods_small_arms_complete_tt
+			has_variable = prestige_good_generic_small_arms_var
+		}
+	}
+
 	potential = {
 		has_interest_marker_in_region = region_south_china
 	}
-	
+
 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
 				state_region = s:STATE_EASTERN_HUBEI
 			}
 		}
-	}		
-	
+	}
+
 	possible = {
+		has_technology_researched = breech_loading_artillery
 		any_scope_state = {
 			state_region = s:STATE_EASTERN_HUBEI
 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_arms_industry
-				level >= 3
-			}
-		}
-		has_technology_researched = breech_loading_artillery
-	}
-	
+				level >= 5
+			}
+		}
+	}
+
 	prosperity_modifier = {
 		unit_combat_unit_type_shrapnel_artillery_offense_mult = 0.2
 		unit_morale_recovery_mult = 0.15
-	}	
-	
+	}
+
+	ai_will_do = {
+		has_technology_researched = breech_loading_artillery
+		any_scope_state = {
+			state_region = s:STATE_EASTERN_HUBEI
+			is_incorporated = yes
+		}
+	}
+
+	ai_construction_targets = {
+		building_arms_industry = {
+			level = 5
+			state_trigger = {
+				state_region = s:STATE_EASTERN_HUBEI
+			}
+		}
+	}
+
 	ai_weight = {
 		value = 3 # Higher base value for flavored companies
 	}
@@ -101,44 +169,71 @@

 company_foochow_arsenal = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/chinese_foochow_arsenal.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
-	
+
```
