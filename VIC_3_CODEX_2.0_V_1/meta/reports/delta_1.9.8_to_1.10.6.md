# Syntax Delta Report: 1.9.8 → 1.10.6
Generated: 2025-11-07T10:32:44Z

## common/achievement_groups.txt
```diff
--- 1.9.8/common/achievement_groups.txt

+++ 1.10.6/common/achievement_groups.txt

@@ -28,6 +28,9 @@

 		"achievement_prolecorp"
 		"achievement_its_a_blockade"
 		"achievement_systembolaget"
+		"achievement_neo_absolutist"
+		"achievement_im_feeling_hungary"
+		"achievement_biedermeier"
 	}
 }
 
@@ -85,10 +88,14 @@

 		"achievement_the_real_movement"
 		"achievement_venice_vidi_vici"
 		"achievement_yes_we_have_bananas"
+		"achievement_exactly_100"
 		"achievement_wall_of_text"
 		"achievement_franchising"
 		"achievement_champagne_socialist"
 		"achievement_all_quiet_on_the_western_front"
+		"achievement_teamkiller"
+		"achievement_brotherhood_and_unity"
+		"achievement_usga"
 	}
 }
 
@@ -121,6 +128,8 @@

 		"achievement_azadi"
 		"achievement_fordlandia"
 		"achievement_swiss_bank_account"
+		"achievement_sorbia_is_serbia"
+		"achievement_prussia_of_the_balkans"
 	}
 }
 
@@ -134,5 +143,6 @@

 		"achievement_duran_duran"
 		"achievement_honor_and_life"
 		"achievement_the_man_who_would_be_king"
+		"achievement_david_slays_goliath"
 	}
 }
```

## common/achievements/chartersofcommerceachievements.txt
```diff
--- 1.9.8/common/achievements/chartersofcommerceachievements.txt

+++ 1.10.6/common/achievements/chartersofcommerceachievements.txt

@@ -130,7 +130,7 @@

 					}
 				}
 			}
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 	}
 }
```

## common/achievements/cots_achievements.txt
```diff
--- 1.9.8/common/achievements/cots_achievements.txt

+++ 1.10.6/common/achievements/cots_achievements.txt

@@ -11,7 +11,7 @@

 			text = achievement_magnanimous_tt
 			has_variable = brz_enduring_empire
 		}
-		has_law = law_type:law_monarchy
+		has_law_or_variant = law_type:law_monarchy
 	}
 }
 
@@ -182,9 +182,9 @@

 	}
 	happened = {
 		OR = {
-			has_law = law_type:law_parliamentary_republic
-			has_law = law_type:law_presidential_republic
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_parliamentary_republic
+			has_law_or_variant = law_type:law_presidential_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 		custom_tooltip = {
 			text = achievement_spqr_tt
```

## common/achievements/poe_achievements.txt
```diff
--- 1.9.8/common/achievements/poe_achievements.txt

+++ 1.10.6/common/achievements/poe_achievements.txt

@@ -6,8 +6,8 @@

 		always = yes
 	}
 	happened = {
-		has_law = law_type:law_council_republic
-		has_law = law_type:law_command_economy
+		has_law_or_variant = law_type:law_council_republic
+		has_law_or_variant = law_type:law_command_economy
 		custom_tooltip = {
 			text = achievement_prolecorp_tt
 			any_company = {
@@ -144,14 +144,14 @@

 						institution = institution_home_affairs
 						value >= 3
 					}
-					has_law = law_type:law_national_guard
+					has_law_or_variant = law_type:law_national_guard
 				}
 				AND = {
 					institution_investment_level = {
 						institution = institution_health_system
 						value >= 3
 					}
-					has_law = law_type:law_charitable_health_system
+					has_law_or_variant = law_type:law_charitable_health_system
 				}
 				AND = {
 					institution_investment_level = {
@@ -185,13 +185,13 @@

 achievement_caste_away = {
 	possible = {
 		OR = {
-			has_law = law_type:law_hindu_caste_enforced
-			has_law = law_type:law_hindu_caste_codified
-			has_law = law_type:law_hindu_caste_not_enforced
-		}
-	}
-	happened = {
-		has_law = law_type:law_affirmative_action
+			has_law_or_variant = law_type:law_hindu_caste_enforced
+			has_law_or_variant = law_type:law_hindu_caste_codified
+			has_law_or_variant = law_type:law_hindu_caste_not_enforced
+		}
+	}
+	happened = {
+		has_law_or_variant = law_type:law_affirmative_action
 	}
 }
 
@@ -221,7 +221,7 @@

 		}
 	}
 	happened = {
-		has_law = law_type:law_corporate_state
+		has_law_or_variant = law_type:law_corporate_state
         institution_investment_level = {
             institution = institution_social_security
             value = 5
```

## common/achievements/sphereofinfluenceachievements.txt
```diff
--- 1.9.8/common/achievements/sphereofinfluenceachievements.txt

+++ 1.10.6/common/achievements/sphereofinfluenceachievements.txt

@@ -236,7 +236,7 @@

 					count >= 10
 				}
 			}
-			has_law = law_type:law_state_atheism
+			has_law_or_variant = law_type:law_state_atheism
 		}
 	}
 }
```

## common/achievements/standard_achievments.txt
```diff
--- 1.9.8/common/achievements/standard_achievments.txt

+++ 1.10.6/common/achievements/standard_achievments.txt

@@ -50,7 +50,7 @@

 	}
 	happened = {
         c:GBR ?= this
-		has_law = law_type:law_anarchy
+		has_law_or_variant = law_type:law_anarchy
 	}
 }
 
@@ -88,10 +88,10 @@

     happened = {
         c:BRZ ?= this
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
 
@@ -154,8 +154,8 @@

     }
     happened = {
         c:FRA ?= this
-        has_law = law_type:law_command_economy
-        has_law = law_type:law_council_republic
+        has_law_or_variant = law_type:law_command_economy
+        has_law_or_variant = law_type:law_council_republic
     }
 }
 
@@ -194,7 +194,7 @@

                 state_region = s:STATE_WEST_BORNEO
                 is_incorporated = yes
             }
-            has_law = law_type:law_compulsory_primary_school
+            has_law_or_variant = law_type:law_compulsory_primary_school
         }
     }
 }
@@ -220,7 +220,8 @@

     happened = {
         c:AUS ?= this
         hidden_trigger = {
-            owns_entire_state_region = STATE_SILESIA
+            owns_entire_state_region = STATE_LOWER_SILESIA
+            owns_entire_state_region = STATE_UPPER_SILESIA
             or = {
                 NOT = {
                     c:PRU = {
@@ -258,7 +259,7 @@

         hidden_trigger = {
             c:SPA = {
                 root.average_sol >= 20
-                has_law = law_type:law_monarchy
+                has_law_or_variant = law_type:law_monarchy
             }
         }
     }
@@ -372,7 +373,7 @@

     }
     happened = {
         hidden_trigger = {
-            has_law = law_type:law_womens_suffrage
+            has_law_or_variant = law_type:law_womens_suffrage
         }
     }
 }
@@ -425,7 +426,7 @@

     }
     happened = {
         hidden_trigger = {
-            has_law = law_type:law_worker_protections
+            has_law_or_variant = law_type:law_worker_protections
             has_variable = serfs_up_ach_possible
         }
     }
@@ -472,7 +473,7 @@

     }
     happened = {
         hidden_trigger = {
-            has_law = law_type:law_autocracy
+            has_law_or_variant = law_type:law_autocracy
             any_scope_state = {
                 percent = 1
                 is_production_method_active = {
@@ -576,7 +577,6 @@

                 level >= 8
             }
             market = {
-				# TODO PRCAL-38034 - change to look at country aggregated exports
                 mg:opium = {
                     market_goods_exports >= 2500
                 }
@@ -679,8 +679,8 @@

                 is_incorporated = yes
                 count >= 100
             }
-            has_law = law_type:law_presidential_republic
-            NOT = { has_law = law_type:law_autocracy }
-        }
-    }
-}
+            has_law_or_variant = law_type:law_presidential_republic
+            NOT = { has_law_or_variant = law_type:law_autocracy }
+        }
+    }
+}
```

## common/achievements/voiceofthepeopleachievements.txt
```diff
--- 1.9.8/common/achievements/voiceofthepeopleachievements.txt

+++ 1.10.6/common/achievements/voiceofthepeopleachievements.txt

@@ -12,7 +12,7 @@

 			text = achievement_amish_paradise.tt
 			has_variable = achievement_amish_paradise_var
 		}
-		has_law = law_type:law_industry_banned
+		has_law_or_variant = law_type:law_industry_banned
 		country_has_primary_culture = cu:yankee
 		average_sol > 20
 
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
--- 1.9.8/common/ai_strategies/00_default_strategy.txt

+++ 1.10.6/common/ai_strategies/00_default_strategy.txt

@@ -42,6 +42,13 @@

 			limit = {
 				has_journal_entry = je_sick_man_syria
 				game_date < 1845.1.1
+			}
+			add = 100
+		}
+
+		if = {
+			limit = {
+				has_journal_entry = je_the_grand_collapse
 			}
 			add = 100
 		}
@@ -447,6 +454,22 @@

 			}
 		}
 
+		if = { # The Balkan League countries supporting each other against the Ottomans.
+			limit = {
+				has_journal_entry = je_the_balkan_league
+				scope:country = {
+					has_journal_entry = je_the_balkan_league
+				}
+				scope:enemy_country = {
+					c:TUR ?= this
+				}
+			}
+			add = {
+				value = 1000
+				desc = "support_for_balkan_league"
+			}
+		}
+
 		if = { # Subjects of an overlord that has committed to assisting a claimant will be more inclined to help.
 			limit = {
 				overlord ?= {
@@ -554,7 +577,7 @@

 				c:JAP ?= this
 				NOT = {
 					has_law_or_variant = law_type:law_isolationism
-					has_law = law_type:law_closed_borders
+					has_law_or_variant = law_type:law_closed_borders
 				}
 				scope:country = {
 					country_has_primary_culture = cu:korean
@@ -611,7 +634,7 @@

 			limit = {
 				has_journal_entry = je_reunify_china
 				scope:country = {
-						has_journal_entry = je_reunify_china
+					has_journal_entry = je_reunify_china
 				}
 				scope:enemy_country = {
 					has_journal_entry = je_reunify_china
@@ -621,6 +644,60 @@

 			add = {
 				value = 25
 				desc = "alignment_politics"
+			}
+		}
+
+		if = { # Russia shouldn't join secession plays, since then it couldn't add wargoals of its own
+			limit = {
+				exists = scope:is_initiator
+				scope:diplomatic_play_type = play_type:dp_secession
+				root = {
+					c:RUS ?= this
+					has_journal_entry = je_eastern_question_russia
+				}
+				OR = {
+					scope:country = {
+						country_has_primary_culture = cu:bulgarian
+					}
+					scope:enemy_country = {
+						country_has_primary_culture = cu:bulgarian
+					}
+				}
+				OR = {
+					scope:enemy_country = {
+						has_journal_entry = je_great_eastern_crisis
+					}
+					scope:country = {
+						has_journal_entry = je_great_eastern_crisis
+					}
+				}
+			}
+			add = {
+				value = -200
+				desc = "focus_on_bulgaria"
+			}
+		}
+
+		if = { # Austria doesn't want anything except for Bosnia
+			limit = {
+				exists = scope:is_initiator
+				scope:diplomatic_play_type = play_type:dp_secession
+				root = {
+					c:AUS ?= this
+					has_journal_entry = je_eastern_question_austria
+				}
+				OR = {
+					scope:enemy_country = {
+						has_journal_entry = je_great_eastern_crisis
+					}
+					scope:country = {
+						has_journal_entry = je_great_eastern_crisis
+					}
+				}
+			}
+			add = {
+				value = -200
+				desc = "focus_on_bosnia"
 			}
 		}
 
@@ -793,11 +870,77 @@

 				THIS = {
 					has_journal_entry = je_risorgimento
 				}
-				any_country = {
+				any_diplomatically_relevant_country = {
 					is_diplomatic_play_enemy_of = c:RSM
 				}
 			}
 			add = 50
+		}
+
+		# Second Balkan War, pitting the balkan nations against each other
+		if = {
+			limit = {
+				has_journal_entry = je_spoils_of_war
+				any_diplomatically_relevant_country = {
+					sr:region_balkans = {
+						any_scope_state = {
+							is_homeland_of_country_cultures = root
+							has_claim_by = root
+						}
+					}
+				}
+			}
+			 add = 50
+		}
+
+		# Second Balkan War, pitting the balkan nations against each other (Wallachia)
+		if = {
+			limit = {
+				has_journal_entry = je_spoils_of_war
+				country_has_primary_culture = cu:romanian
+				any_diplomatically_relevant_country = {
+					country_rank <= rank_value:minor_power
+					any_scope_state = {
+						is_homeland_of_country_cultures = root
+						has_claim_by = root
+					}
+				}
+			}
+			add = 50
+		}
+
+		# Balkan minors are quite bold during the Eastern Question
+		if = {
+			limit = {
+				has_journal_entry = je_eastern_crisis_tracker
+				any_enemy_in_diplo_play = {
+					has_journal_entry = je_great_eastern_crisis
+				}
+			}
+			add = 10
+		}
+
+		# Ottomans will tend to back down against Austria when they have the Great Eastern Crisis
+		if = {
+			limit = {
+				has_journal_entry = je_great_eastern_crisis
+				owns_entire_state_region = STATE_BOSNIA
+				any_enemy_in_diplo_play = {
+					has_journal_entry = je_eastern_question_austria
+				}
+			}
+			add = -25
+		}
+
+		# Countries with high-fervour primary cultures are bolder by default
+		if = {
+			limit = {
+				country_fervor_primary_culture > 10
+			}
+			add = {
+				value = country_fervor_primary_culture
+				divide = 4
+			}
 		}
 
 		# Good luck Denmark
@@ -1096,6 +1239,17 @@

 		min = 0
 		max = 30
```

## common/ai_strategies/01_admin_strategies.txt
```diff
--- 1.9.8/common/ai_strategies/01_admin_strategies.txt

+++ 1.10.6/common/ai_strategies/01_admin_strategies.txt

@@ -66,6 +66,13 @@

 		}
 
 		if = {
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
@@ -83,7 +90,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_landowners
-				ig:ig_landowners = { is_powerful = yes }
+				ig:ig_landowners ?= { is_powerful = yes }
 			}
 			multiply = 1.5
 		}
@@ -95,7 +102,7 @@

 					OR = {
 						AND = {
 							is_ai = no
-							NOT = { has_law = law_type:law_traditionalism }
+							NOT = { has_law_or_variant = law_type:law_traditionalism }
 						}
 						has_strategy = ai_strategy_resource_expansion
 						has_strategy = ai_strategy_industrial_expansion
@@ -166,9 +173,16 @@

 		if = {
 			limit = {
 				exists = ig:ig_landowners
-				ig:ig_landowners = { is_powerful = yes }
-			}
-			multiply = 1.5
+				ig:ig_landowners ?= { is_powerful = yes }
+			}
+			multiply = 1.5
+		}
+
+		if = {
+			limit = {
+				is_princely_state = yes
+			}
+			add = 20
 		}
 
 		if = {
@@ -272,7 +286,7 @@

 					OR = {
 						AND = {
 							is_ai = no
-							NOT = { has_law = law_type:law_traditionalism }
+							NOT = { has_law_or_variant = law_type:law_traditionalism }
 						}
 						has_strategy = ai_strategy_resource_expansion
 						has_strategy = ai_strategy_industrial_expansion
@@ -331,6 +345,15 @@

 		bg_logging = 1.25
 	}
 
+	economic_vs_government_spending_balance = { # Refer to 00_default_strategy for how this works
+		if = { # Slightly more inclined to spend on economic buildings when not at war
+			limit = {
+				is_at_war = no
+			}
+			add = 0.05
+		}
+	}
+
 	weight = {
 		value = 10
 
@@ -368,6 +391,13 @@

 			add = 20
 		}
 
+		if = { # Grunderzeit
+			limit = {
+				has_journal_entry = je_grunderzeit
+			}
+			add = 100
+		}
+
 		if = {
 			limit = {
 				has_radical_leftist_government = yes
@@ -381,9 +411,18 @@

 			add = 50
 		}
 
-		if = {
-			limit = {
-				has_law = law_type:law_command_economy
+		# Metternich agenda of 1844 - inclined to industrialise
+		if = {
+			limit = {
+				c:AUS ?= this
+				has_journal_entry = je_metternich
+			}
+           add = 10
+		}
+
+		if = {
+			limit = {
+				has_law_or_variant = law_type:law_command_economy
 			}
 			multiply = 2
 		}
@@ -459,7 +498,7 @@

 	}
 
 	possible = {
-		has_law = law_type:law_traditionalism
+		has_law_or_variant = law_type:law_traditionalism
 	}
 
 	weight = {
@@ -495,7 +534,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_rural_folk
-				ig:ig_rural_folk = { is_powerful = yes }
+				ig:ig_rural_folk ?= { is_powerful = yes }
 			}
 			multiply = 1.5
 		}
@@ -507,7 +546,7 @@

 					OR = {
 						AND = {
 							is_ai = no
-							NOT = { has_law = law_type:law_traditionalism }
+							NOT = { has_law_or_variant = law_type:law_traditionalism }
 						}
 						has_strategy = ai_strategy_resource_expansion
 						has_strategy = ai_strategy_industrial_expansion
@@ -569,3 +608,48 @@

         value = 100
     }
 }
+
+ai_strategy_montenegro_admin = {
+    icon = "gfx/interface/icons/ai_strategy_icons/placate_population.dds"
+
+    type = administrative
+    building_group_weights = {
+		bg_private_infrastructure = 2.0
+		bg_agriculture = 2.0
+		bg_ranching = 2.0
+		bg_logging = 1.5
+		bg_manufacturing = 0.5
+    }
+
+    subsidies = {
+        building_trade_center = must_have
+    }
+
+    goods_stances = {
+		grain = { stance = wants_high_supply }
+		meat = { stance = wants_high_supply }
+		fish = { stance = wants_high_supply }
+		fruit = { stance = wants_high_supply }
+		fabric = { stance = wants_high_supply }
+		wood = { stance = wants_high_supply }
+		liquor = { stance = wants_high_supply }
+		small_arms = { stance = wants_high_supply }
+	}
+    possible = {
+    	c:MON ?= this
+		NOR = {
+			any_scope_state = { # Has a port
+				has_building = building_port
+			}
+			ROOT.market_capital = { # Is in another market
+				NOT = {
+					owner = ROOT
+				}
+			}
+		}
+    }
+
+    weight = {
+        value = 100
+    }
+}
```

## common/ai_strategies/02_diplomatic_strategies.txt
```diff
--- 1.9.8/common/ai_strategies/02_diplomatic_strategies.txt

+++ 1.10.6/common/ai_strategies/02_diplomatic_strategies.txt

@@ -1,4 +1,5 @@

-﻿ai_strategy_maintain_power_balance = {
+﻿# Generic
+ai_strategy_maintain_power_balance = {
 	icon = "gfx/interface/icons/ai_strategy_icons/maintain_power_balance.dds"
 
 	type = diplomatic
@@ -145,6 +146,14 @@

 			add = 10
 		}
 
+		if = { # Metternich System
+			limit = {
+				c:AUS ?= this
+				has_journal_entry = je_metternich
+			}
+			add = 50
+		}
+
 		if = {
 			limit = {
 				exists = c:FRA
@@ -263,14 +272,13 @@

 
 	secret_goal_scores = {
 		conquer = {
-			if = {
-				limit = {
-					NOT = { scope:target_country = { is_subject_of = root } }
-					can_reach_target_country = yes
-					has_strategic_adjacency = scope:target_country
-					scope:target_country.country_rank <= root.country_rank
-				}
-
+			trigger = {
+				NOT = { scope:target_country = { is_subject_of = root } }
+				can_reach_target_country = yes
+				has_strategic_adjacency = scope:target_country
+				scope:target_country.country_rank <= root.country_rank
+			}
+			score = {
 				if = {
 					limit = {
 						NOT = { is_country_type = unrecognized }
@@ -316,8 +324,19 @@

 			add = 5
 		}
 
-		if = {
-			limit = { ig:ig_armed_forces = { is_powerful = yes } }
+		# High-fervour AI is inclined to take its homelands
+		if = {
+			limit = {
+				country_fervor_primary_culture > 10
+			}
+			add = {
+				value = country_fervor_primary_culture
+				divide = 2
+			}
+		}
+
+		if = {
+			limit = { ig:ig_armed_forces ?= { is_powerful = yes } }
 			multiply = 1.5
 		}
 
@@ -534,81 +553,85 @@

 
 	secret_goal_scores = {
 		dominate = {
-			if = {
-				limit = {
-					scope:target_country = { NOT = { is_country_type = unrecognized } }
-				}
-				add = -100
-			}
-			if = {
-				limit = {
-					NOT = { scope:target_country = { is_subject_of = root } }
-					has_strategic_adjacency = scope:target_country
-					scope:target_country = { is_country_type = unrecognized }
-				}
-				add = 200
-
+			score = {
 				if = {
 					limit = {
-						has_journal_entry = je_scramble_for_africa
-						scope:target_country = {
-							country_is_in_africa = yes
-						}
-					}
-					add = 600
-				}
-			}
-			if = {
-				limit = {
-					country_has_primary_culture = cu:british
-					has_technology_researched = malaria_prevention
-					any_subject_or_below = {
-						capital.region = sr:region_southern_africa
-					}
-					scope:target_country = {
-						capital.region = sr:region_southern_africa
-					}
-				}
-				add = 400
-			}
-		}
-		conquer = {
-			if = {
-				limit = {
-					scope:target_country = { NOT = { is_country_type = unrecognized } }
-				}
-				add = -100
-			}
-			if = {
-				limit = {
-					NOT = { scope:target_country = { is_subject_of = root } }
-					has_strategic_adjacency = scope:target_country
-					scope:target_country = { is_country_type = unrecognized }
-				}
-				add = 200
-
+						scope:target_country = { NOT = { is_country_type = unrecognized } }
+					}
+					add = -100
+				}
 				if = {
 					limit = {
-						has_journal_entry = je_scramble_for_africa
+						NOT = { scope:target_country = { is_subject_of = root } }
+						has_strategic_adjacency = scope:target_country
+						scope:target_country = { is_country_type = unrecognized }
+					}
+					add = 200
+
+					if = {
+						limit = {
+							has_journal_entry = je_scramble_for_africa
+							scope:target_country = {
+								country_is_in_africa = yes
+							}
+						}
+						add = 600
+					}
+				}
+				if = {
+					limit = {
+						country_has_primary_culture = cu:british
+						has_technology_researched = malaria_prevention
+						any_subject_or_below = {
+							capital.region = sr:region_southern_africa
+						}
 						scope:target_country = {
-							country_is_in_africa = yes
-						}
-					}
-					add = 600
-				}
-			}
-			if = {
-				limit = {
-					country_has_primary_culture = cu:british
-					has_technology_researched = malaria_prevention
-					any_subject_or_below = {
-						capital.region = sr:region_southern_africa
-					}
-					scope:target_country = {
-						capital.region = sr:region_southern_africa
-					}
-				}
-				add = 800
+							capital.region = sr:region_southern_africa
+						}
+					}
+					add = 400
+				}
+			}
+		}
+		conquer = {
+			score = {
+				if = {
+					limit = {
+						scope:target_country = { NOT = { is_country_type = unrecognized } }
+					}
+					add = -100
+				}
+				if = {
+					limit = {
+						NOT = { scope:target_country = { is_subject_of = root } }
+						has_strategic_adjacency = scope:target_country
+						scope:target_country = { is_country_type = unrecognized }
+					}
+					add = 200
+
+					if = {
+						limit = {
```

## common/ai_strategies/02_subject_diplomatic_strategies.txt
```diff
--- 1.9.8/common/ai_strategies/02_subject_diplomatic_strategies.txt

+++ 1.10.6/common/ai_strategies/02_subject_diplomatic_strategies.txt

@@ -46,7 +46,7 @@

 	building_group_weights = {
 		bg_munition_plants = 1.5
 		bg_arms_industries = 1.5
-		bg_artillery_foundaries = 1.5
+		bg_artillery_foundries = 1.5
 		bg_military_shipyards = 1.5
 	}
 
@@ -57,44 +57,43 @@

 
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
+			trigger = {
+				is_subject_of = scope:target_country
+			}
+			score = {
+				value = -10000
 			}
 		}
 		comply = {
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
@@ -225,7 +224,7 @@

 	building_group_weights = {
 		bg_munition_plants = 1.5
 		bg_arms_industries = 1.5
-		bg_artillery_foundaries = 1.5
+		bg_artillery_foundries = 1.5
 		bg_military_shipyards = 1.5
 	}
 
@@ -241,54 +240,52 @@

 
 	secret_goal_scores = {
 		defy = {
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
 		antagonize = {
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
 		comply = {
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
 		befriend = {
-			if = {
-				limit = {
-					scope:target_country = { country_rank >= root.overlord.country_rank }
-					can_be_reached_by_target_country = yes
-				}
-				add = 200
+			trigger = {
+				is_subject_of = scope:target_country
+			}
+			score = {
+				value = -10000
 			}
 		}
 		conquer = {
-			if = {
-				limit = {
-					can_reach_target_country = yes
-					has_strategic_adjacency = scope:target_country
-					scope:target_country.country_rank <= root.country_rank
-				}
-
+			trigger = {
+				can_reach_target_country = yes
+				has_strategic_adjacency = scope:target_country
+				scope:target_country.country_rank <= root.country_rank			
+			}
+			score = {
 				if = {
 					limit = {
 						NOT = { is_country_type = unrecognized }
@@ -366,54 +363,52 @@

 
 	secret_goal_scores = {
 		none = {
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
 		antagonize = {
-			if = {
-				limit = {
-					is_subject_of = scope:target_country
-				}
-				add = -10000
+			trigger = {
+				is_subject_of = scope:target_country
```

## common/ai_strategies/03_political_strategies.txt
```diff
--- 1.9.8/common/ai_strategies/03_political_strategies.txt

+++ 1.10.6/common/ai_strategies/03_political_strategies.txt

@@ -56,6 +56,8 @@

 		movement_royalist_absolutist
 		movement_religious_majority
 		movement_cultural_majority
+		movement_german_national
+		movement_italian_national
 		movement_utilitarian
 		movement_corporatist
 		movement_modernizer
@@ -118,6 +120,14 @@

 			add = 10
 		}
 
+		if = { # Metternich System
+			limit = {
+				c:AUS ?= this
+				has_journal_entry = je_metternich
+			}
+			add = 20
+		}
+
 		if = {
 			limit = {
 				exists = c:FRA
@@ -125,6 +135,13 @@

 				ruler = {
 					has_variable = orleanist_leader
 				}
+			}
+			add = 10
+		}
+
+		if = {
+			limit = {
+				is_princely_state = yes
 			}
 			add = 10
 		}
@@ -209,6 +226,8 @@

 		movement_nihilist
 		movement_radical
 		movement_liberal
+		movement_german_national
+		movement_italian_national
 		movement_modernizer
 		movement_feminist
 		movement_positivist
@@ -261,11 +280,11 @@

 		OR = {
 			AND = {
 				exists = ig:ig_landowners
-				ig:ig_landowners = { is_marginal = no }
+				ig:ig_landowners ?= { is_marginal = no }
 			}
 			AND = {
 				exists = ig:ig_devout
-				ig:ig_devout = { is_marginal = no }
+				ig:ig_devout ?= { is_marginal = no }
 			}
 		}
 	}
@@ -276,7 +295,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_landowners
-				ig:ig_landowners = { is_powerful = yes }
+				ig:ig_landowners ?= { is_powerful = yes }
 			}
 
 			add = 10
@@ -285,7 +304,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_devout
-				ig:ig_devout = { is_powerful = yes }
+				ig:ig_devout ?= { is_powerful = yes }
 			}
 
 			add = 10
@@ -424,7 +443,7 @@

 		OR = {
 			AND = {
 				exists = ig:ig_intelligentsia
-				ig:ig_intelligentsia = { is_marginal = no }
+				ig:ig_intelligentsia ?= { is_marginal = no }
 			}
 			AND = {
 				exists = ig:ig_industrialists
@@ -467,7 +486,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_intelligentsia
-				ig:ig_intelligentsia = { is_powerful = yes }
+				ig:ig_intelligentsia ?= { is_powerful = yes }
 			}
 
 			add = 10
@@ -555,6 +574,8 @@

 		movement_nihilist
 		movement_feminist
 		movement_anti_slavery
+		movement_german_national
+		movement_italian_national
 		movement_land_reform
 	}
 
@@ -601,7 +622,7 @@

 	possible = {
 		has_technology_researched = egalitarianism
 		exists = ig:ig_trade_unions
-		ig:ig_trade_unions = { is_marginal = no }
+		ig:ig_trade_unions ?= { is_marginal = no }
 	}
 
 	weight = {
@@ -642,7 +663,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_trade_unions
-				ig:ig_trade_unions = { is_powerful = yes }
+				ig:ig_trade_unions ?= { is_powerful = yes }
 			}
 
 			add = 10
@@ -767,11 +788,11 @@

 		OR = {
 			AND = {
 				exists = ig:ig_armed_forces
-				ig:ig_armed_forces = { is_marginal = no }
+				ig:ig_armed_forces ?= { is_marginal = no }
 			}
 			AND = {
 				exists = ig:ig_petty_bourgeoisie
-				ig:ig_petty_bourgeoisie = { is_marginal = no }
+				ig:ig_petty_bourgeoisie ?= { is_marginal = no }
 			}
 		}
 	}
@@ -809,7 +830,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_armed_forces
-				ig:ig_armed_forces = { is_powerful = yes }
+				ig:ig_armed_forces ?= { is_powerful = yes }
 			}
 
 			add = 10
@@ -818,7 +839,7 @@

 		if = {
 			limit = {
 				exists = ig:ig_petty_bourgeoisie
-				ig:ig_petty_bourgeoisie = { is_powerful = yes }
+				ig:ig_petty_bourgeoisie ?= { is_powerful = yes }
 			}
 
 			add = 10
@@ -834,6 +855,17 @@

 			}
 
 			add = 1000
+		}
+
+		# High-fervour AI is inclined to become nationalistic
+		if = {
+			limit = {
+				country_fervor_primary_culture > 10
+			}
+			add = {
+				value = country_fervor_primary_culture
+				divide = 4
+			}
 		}
 	}
 }
@@ -934,7 +966,7 @@

 		exists = c:CHI
 		this = c:CHI
 		is_country_type = unrecognized
-		has_law = law_type:law_monarchy
+		has_law_or_variant = law_type:law_monarchy
 	}
 
 	weight = {
```

## common/alert_types/00_alert_types.txt
```diff
--- 1.9.8/common/alert_types/00_alert_types.txt

+++ 1.10.6/common/alert_types/00_alert_types.txt

@@ -311,6 +311,9 @@

 
 	valid = {
 		government_legitimacy < 25
+		NOT = {
+			has_journal_entry = je_montenegrin_raiding
+		}
 	}
 
 	open_panel = politics|interest_groups
@@ -439,7 +442,7 @@

     texture = "gfx/interface/icons/diplomatic_action_icons/da_decrease_autonomy.dds"
 
 	valid = {
-        can_own_autonomy_be_decreased = yes
+		can_own_autonomy_be_decreased = yes
 	}
 
 	open_panel = diplomatic_overview
@@ -597,6 +600,9 @@

 	valid = {
 		government_legitimacy < 50
 		government_legitimacy >= 25
+		NOT = {
+			has_journal_entry = je_montenegrin_raiding
+		}
 	}
 
 	open_panel = politics|interest_groups
@@ -709,7 +715,7 @@

 
 	valid = {
 		has_dlc_feature = voice_of_the_people_content
-		has_law = law_type:law_monarchy
+		has_law_or_variant = law_type:law_monarchy
 		exists = heir
 		ruler = {
 			is_immortal = no
@@ -738,8 +744,8 @@

 	valid = {
 		has_dlc_feature = voice_of_the_people_content
 		NOR = {
-			has_law = law_type:law_monarchy
-			has_law = law_type:law_theocracy
+			has_law_or_variant = law_type:law_monarchy
+			has_law_or_variant = law_type:law_theocracy
 		}
 		ruler = {
 			is_immortal = no
@@ -960,3 +966,25 @@

 	type = alert
 	color = red
 }
+
+
+may_be_annexed_by_austria = {
+	script_context = player_country
+    texture = "gfx/interface/icons/war_goals/annex_country.dds"
+
+	valid = {
+		exists = c:AUS
+		is_subject_of = c:AUS
+		is_subject_type = subject_type_crown_land
+		liberty_desire <= 25
+		c:AUS ?= {
+			NOT = {
+				has_variable = crownlands_annexed_var
+			}
+		}
+	}
+
+	open_panel = diplomatic_overview
+	type = alert
+	color = red
+}
```

## common/buildings/01_industry.txt
```diff
--- 1.9.8/common/buildings/01_industry.txt

+++ 1.10.6/common/buildings/01_industry.txt

@@ -4,7 +4,7 @@

 	building_group = bg_light_industry
 	icon = "gfx/interface/icons/building_icons/food_industry.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	ai_nationalization_desire = -0.25 # AI is generally fine with privatizing consumer goods industries
 
@@ -29,7 +29,7 @@

 	building_group = bg_light_industry
 	icon = "gfx/interface/icons/building_icons/textile_industry.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	ai_nationalization_desire = -0.25 # AI is generally fine with privatizing consumer goods industries
 
@@ -53,7 +53,7 @@

 	building_group = bg_light_industry
 	icon = "gfx/interface/icons/building_icons/furniture_manufacturies.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	ai_nationalization_desire = -0.25 # AI is generally fine with privatizing consumer goods industries
 
@@ -77,7 +77,7 @@

 	building_group = bg_light_industry
 	icon = "gfx/interface/icons/building_icons/glassworks.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		manufacturies
@@ -106,7 +106,7 @@

 	}
 
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_tooling_workshops
@@ -132,7 +132,7 @@

 	}
 
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_paper_mills
@@ -154,7 +154,7 @@

 	}
 
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_fertilizer_production
@@ -166,8 +166,8 @@

 		owner = {
 			NOT = {
 				OR = {
-					has_law = law_type:law_industry_banned
-					has_law = law_type:law_extraction_economy
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
 				}
 			}
 		}
@@ -187,7 +187,7 @@

 	}
 
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_explosives_building_chemical_plants
@@ -199,8 +199,8 @@

 		owner = {
 			NOT = {
 				OR = {
-					has_law = law_type:law_industry_banned
-					has_law = law_type:law_extraction_economy
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
 				}
 			}
 		}
@@ -214,7 +214,7 @@

 	building_group = bg_heavy_industry
 	icon = "gfx/interface/icons/building_icons/synthetics_plants.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		aniline
@@ -231,8 +231,8 @@

 		owner = {
 			NOT = {
 				OR = {
-					has_law = law_type:law_industry_banned
-					has_law = law_type:law_extraction_economy
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
 				}
 			}
 		}
@@ -246,7 +246,7 @@

 	building_group = bg_heavy_industry
 	icon = "gfx/interface/icons/building_icons/steel_mills.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	ai_nationalization_desire = 0.25 # AI will generally not privatize steel mills due to importance for construction
 
@@ -265,8 +265,8 @@

 		owner = {
 			NOT = {
 				OR = {
-					has_law = law_type:law_industry_banned
-					has_law = law_type:law_extraction_economy
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
 				}
 			}
 		}
@@ -280,7 +280,7 @@

 	building_group = bg_heavy_industry
 	icon = "gfx/interface/icons/building_icons/motor_industry.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		atmospheric_engine
@@ -297,8 +297,8 @@

 		owner = {
 			NOT = {
 				OR = {
-					has_law = law_type:law_industry_banned
-					has_law = law_type:law_extraction_economy
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
 				}
 			}
 		}
@@ -312,6 +312,7 @@

 	building_group = bg_shipyards
 	icon = "gfx/interface/icons/building_icons/shipyards.dds"
 	city_type = port
+	levels_per_mesh = 1
 
 	ai_nationalization_desire = 0.25 # AI is a bit reluctant to privatize government goods
 
@@ -337,6 +338,7 @@

 	building_group = bg_military_shipyards
 	icon = "gfx/interface/icons/building_icons/military_shipyards.dds"
 	city_type = port
+	levels_per_mesh = 1
 
 	ai_nationalization_desire = 0.5 # AI generally does not want to privatize military goods industries
 
@@ -362,7 +364,7 @@

 	building_group = bg_heavy_industry
 	icon = "gfx/interface/icons/building_icons/vehicles_industry.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		combustion_engine
@@ -381,8 +383,8 @@

 		owner = {
 			NOT = {
 				OR = {
-					has_law = law_type:law_industry_banned
-					has_law = law_type:law_extraction_economy
+					has_law_or_variant = law_type:law_industry_banned
+					has_law_or_variant = law_type:law_extraction_economy
 				}
 			}
 		}
@@ -396,7 +398,7 @@

 	building_group = bg_heavy_industry
 	icon = "gfx/interface/icons/building_icons/electrics_industry.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
```

## common/buildings/02_agro.txt
```diff
--- 1.9.8/common/buildings/02_agro.txt

+++ 1.10.6/common/buildings/02_agro.txt

@@ -6,7 +6,7 @@

 	icon = "gfx/interface/icons/building_icons/rye_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -32,7 +32,7 @@

 	icon = "gfx/interface/icons/building_icons/wheat_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -58,7 +58,7 @@

 	icon = "gfx/interface/icons/building_icons/rice_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -84,7 +84,7 @@

 	icon = "gfx/interface/icons/building_icons/maize_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -110,7 +110,7 @@

 	icon = "gfx/interface/icons/building_icons/millet_farm.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
@@ -136,7 +136,7 @@

 	icon = "gfx/interface/icons/building_icons/cattle_ranch.dds"
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		enclosure
```

## common/buildings/03_mines.txt
```diff
--- 1.9.8/common/buildings/03_mines.txt

+++ 1.10.6/common/buildings/03_mines.txt

@@ -2,7 +2,7 @@

 	building_group = bg_coal_mining
 	icon = "gfx/interface/icons/building_icons/coal_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 	unlocking_technologies = {
@@ -24,7 +24,7 @@

 	building_group = bg_iron_mining
 	icon = "gfx/interface/icons/building_icons/iron_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 
@@ -47,7 +47,7 @@

 	building_group = bg_lead_mining
 	icon = "gfx/interface/icons/building_icons/lead_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 	unlocking_technologies = {
@@ -69,7 +69,7 @@

 	building_group = bg_sulfur_mining
 	icon = "gfx/interface/icons/building_icons/sulfur_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 	unlocking_technologies = {
@@ -91,7 +91,7 @@

 	building_group = bg_gold_mining
 	icon = "gfx/interface/icons/building_icons/gold_mine.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 	terrain_manipulator = mining
 
@@ -117,7 +117,7 @@

 	building_group = bg_gold_fields
 	icon = "gfx/interface/icons/building_icons/gold_fields.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	buildable = no
 	expandable = no
 	downsizeable = no
```

## common/buildings/04_plantations.txt
```diff
--- 1.9.8/common/buildings/04_plantations.txt

+++ 1.10.6/common/buildings/04_plantations.txt

@@ -10,7 +10,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_coffee_plantation
@@ -31,7 +31,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_cotton_plantation
@@ -66,7 +66,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_dye_plantation
@@ -101,7 +101,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_opium_plantation
@@ -143,7 +143,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_tea_plantation
@@ -178,7 +178,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_tobacco_plantation
@@ -213,7 +213,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_sugar_plantation
@@ -234,7 +234,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_banana_plantation
@@ -255,7 +255,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_silk_plantation
@@ -276,7 +276,7 @@

 	}
 
 	city_type = farm
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_vineyard_plantation
```

## common/buildings/05_military.txt
```diff
--- 1.9.8/common/buildings/05_military.txt

+++ 1.10.6/common/buildings/05_military.txt

@@ -8,7 +8,7 @@

 
 	has_max_level = yes
 
-	levels_per_mesh = 25
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		standing_army
@@ -49,7 +49,7 @@

 	building_group = bg_navy
 	recruits_combat_units = yes
 	city_type = port
-	levels_per_mesh = 25
+	levels_per_mesh = 1
 
 	has_max_level = yes
 
```

## common/buildings/06_urban_center.txt
```diff
--- 1.9.8/common/buildings/06_urban_center.txt

+++ 1.10.6/common/buildings/06_urban_center.txt

@@ -34,7 +34,7 @@

 
 	city_type = city
 
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		romanticism
@@ -53,12 +53,24 @@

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
 	icon = "gfx/interface/icons/building_icons/power_plant.dds"
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	city_type = city
 
@@ -92,7 +104,7 @@

 
 	possible = {
 		owner = {
-			NOT = { has_law = law_type:law_industry_banned }
+			NOT = { has_law_or_variant = law_type:law_industry_banned }
 		}
 	}
 
```

## common/buildings/07_government.txt
```diff
--- 1.9.8/common/buildings/07_government.txt

+++ 1.10.6/common/buildings/07_government.txt

@@ -3,7 +3,7 @@

 	building_group = bg_bureaucracy
 	city_type = city
 
-	levels_per_mesh = 10
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		tech_bureaucracy
@@ -38,7 +38,7 @@

 
 	city_type = city
 
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	unlocking_technologies = {
 		academia
```

## common/buildings/08_monuments.txt
```diff
--- 1.9.8/common/buildings/08_monuments.txt

+++ 1.10.6/common/buildings/08_monuments.txt

@@ -139,11 +139,11 @@

 
 	entity_not_constructed = { }
 	entity_under_construction = { "building_construction_3x3_entity" }
-	entity_constructed = { "wonder_hagia_sophia_01_entity"}
-
-	city_gfx_interactions = {
-		clear_size_area = yes
-		size = 3
+	entity_constructed = { "wonder_hagia_sophia_02_entity"}
+
+	city_gfx_interactions = {
+		clear_size_area = yes
+		size = 4
 	}
 
 	production_method_groups = {
@@ -735,7 +735,7 @@

 	possible = {
 		owner = {
 			NOT = {
-				has_law = law_type:law_state_atheism
+				has_law_or_variant = law_type:law_state_atheism
 			}
 		}
 	}
```

## common/buildings/09_misc_resource.txt
```diff
--- 1.9.8/common/buildings/09_misc_resource.txt

+++ 1.10.6/common/buildings/09_misc_resource.txt

@@ -4,7 +4,7 @@

 	city_type = wood
 	required_construction = construction_cost_low
 	terrain_manipulator = forestry
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_logging_camp
@@ -29,7 +29,7 @@

 	}
 
 	city_type = wood
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	production_method_groups = {
 		pmg_base_building_rubber_plantation
@@ -44,6 +44,7 @@

 	building_group = bg_fishing
 	icon = "gfx/interface/icons/building_icons/fishing_wharf.dds"
 	city_type = port
+	levels_per_mesh = 1
 	required_construction = construction_cost_low
 
 	production_method_groups = {
@@ -63,6 +64,7 @@

 	building_group = bg_whaling
 	icon = "gfx/interface/icons/building_icons/whaling_station.dds"
 	city_type = port
+	levels_per_mesh = 1
 	required_construction = construction_cost_low
 
 	unlocking_technologies = {
@@ -87,7 +89,7 @@

 	building_group = bg_oil_extraction
 	icon = "gfx/interface/icons/building_icons/oil_rig.dds"
 	city_type = mine
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 	required_construction = construction_cost_medium
 
 	unlocking_technologies = {
```

## common/buildings/11_private_infrastructure.txt
```diff
--- 1.9.8/common/buildings/11_private_infrastructure.txt

+++ 1.10.6/common/buildings/11_private_infrastructure.txt

@@ -3,6 +3,7 @@

 building_port = {
 	building_group = bg_private_infrastructure
 	city_type = port
+	levels_per_mesh = 1
 	icon = "gfx/interface/icons/building_icons/building_port.dds"
 
 	port = yes
@@ -142,6 +143,23 @@

 			}
 			add = 10000
 		}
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
+		}
 
 		if = { # Manchurian Railway
 			limit = {
@@ -189,7 +207,7 @@

 building_trade_center = {
 	building_group = bg_trade
 	city_type = city
-	levels_per_mesh = 10
+	levels_per_mesh = 50
 
 	lens = infrastructure
 
@@ -218,7 +236,7 @@

 building_manor_house = {
 	building_group = bg_manor_houses
 	city_type = farm
-	levels_per_mesh = 10
+	levels_per_mesh = 50
 
 	lens = infrastructure
 
@@ -250,9 +268,9 @@

 				if = {
 					limit = {
 						OR = {
-							has_law = law_type:law_agrarianism
-							has_law = law_type:law_industry_banned
-							has_law = law_type:law_extraction_economy
+							has_law_or_variant = law_type:law_agrarianism
+							has_law_or_variant = law_type:law_industry_banned
+							has_law_or_variant = law_type:law_extraction_economy
 						}
 					}
 					multiply = 2.0
@@ -267,9 +285,9 @@

 				if = {
 					limit = {
 						OR = {
-							has_law = law_type:law_agrarianism
-							has_law = law_type:law_industry_banned
-							has_law = law_type:law_extraction_economy
+							has_law_or_variant = law_type:law_agrarianism
+							has_law_or_variant = law_type:law_industry_banned
+							has_law_or_variant = law_type:law_extraction_economy
 						}
 					}
 					multiply = 2.0
@@ -284,9 +302,9 @@

 				if = {
 					limit = {
 						OR = {
-							has_law = law_type:law_agrarianism
-							has_law = law_type:law_industry_banned
-							has_law = law_type:law_extraction_economy
+							has_law_or_variant = law_type:law_agrarianism
+							has_law_or_variant = law_type:law_industry_banned
+							has_law_or_variant = law_type:law_extraction_economy
 						}
 					}
 					multiply = 2.0
@@ -354,7 +372,7 @@

 building_financial_district = {
 	building_group = bg_financial_districts
 	city_type = city
-	levels_per_mesh = 10
+	levels_per_mesh = 50
 
 	lens = infrastructure
 
@@ -372,22 +390,22 @@

 
 				if = {
 					limit = {
-						has_law = law_type:law_traditionalism
+						has_law_or_variant = law_type:law_traditionalism
 					}
 					multiply = 0.1
 				}
 				else_if = {
 					limit = {
 						OR = {
-							has_law = law_type:law_industry_banned
-							has_law = law_type:law_extraction_economy
+							has_law_or_variant = law_type:law_industry_banned
+							has_law_or_variant = law_type:law_extraction_economy
 						}
 					}
 					multiply = 0.5
 				}
 				else_if = {
 					limit = {
-						has_law = law_type:law_agrarianism
+						has_law_or_variant = law_type:law_agrarianism
 					}
 					multiply = 0.75
 				}
@@ -406,7 +424,7 @@

 
 				if = {
 					limit = {
-						has_law = law_type:law_commercialized_agriculture
+						has_law_or_variant = law_type:law_commercialized_agriculture
 					}
 					add = 0.5
 				}
@@ -419,14 +437,14 @@

 
 				if = {
 					limit = {
-						has_law = law_type:law_traditionalism
-					}
-					multiply = 0.5
-				}
-
-				if = {
-					limit = {
-						has_law = law_type:law_commercialized_agriculture
+						has_law_or_variant = law_type:law_traditionalism
+					}
+					multiply = 0.5
+				}
+
+				if = {
+					limit = {
+						has_law_or_variant = law_type:law_commercialized_agriculture
 					}
 					add = 0.5
 				}
@@ -439,14 +457,14 @@

 
 				if = {
 					limit = {
-						has_law = law_type:law_traditionalism
-					}
-					multiply = 0.5
-				}
-
-				if = {
-					limit = {
-						has_law = law_type:law_commercialized_agriculture
+						has_law_or_variant = law_type:law_traditionalism
+					}
+					multiply = 0.5
+				}
+
+				if = {
+					limit = {
+						has_law_or_variant = law_type:law_commercialized_agriculture
 					}
 					add = 0.25
 				}
@@ -459,7 +477,7 @@

 
 				if = {
 					limit = {
-						has_law = law_type:law_traditionalism
+						has_law_or_variant = law_type:law_traditionalism
 					}
 					multiply = 0.5
 				}
@@ -472,19 +490,19 @@

 
 				if = {
 					limit = {
-						has_law = law_type:law_traditionalism
+						has_law_or_variant = law_type:law_traditionalism
 					}
 					multiply = 0.25
 				}
```

## common/buildings/12_subsistence.txt
```diff
--- 1.9.8/common/buildings/12_subsistence.txt

+++ 1.10.6/common/buildings/12_subsistence.txt

@@ -43,7 +43,7 @@

 }
 
 building_subsistence_pastures = {
-	building_group = bg_subsistence_agriculture
+	building_group = bg_subsistence_ranching
 	icon = "gfx/interface/icons/building_icons/building_subsistence_farm_meat.dds"
 
 	production_method_groups = {
```

## common/buildings/13_construction.txt
```diff
--- 1.9.8/common/buildings/13_construction.txt

+++ 1.10.6/common/buildings/13_construction.txt

@@ -4,7 +4,7 @@

 	building_group = bg_construction
 	icon = "gfx/interface/icons/building_icons/construction_camp.dds"
 	city_type = city
-	levels_per_mesh = 5
+	levels_per_mesh = 50
 
 	has_max_level = yes
 
```

## common/building_groups/00_building_groups.txt
```diff
--- 1.9.8/common/building_groups/00_building_groups.txt

+++ 1.10.6/common/building_groups/00_building_groups.txt

@@ -79,7 +79,7 @@

 	infrastructure_usage_per_level = 2
 }
 
-bg_artillery_foundaries = {
+bg_artillery_foundries = {
 	parent_group = bg_heavy_industry
 
 	urbanization = 20
@@ -239,13 +239,14 @@

 
 	is_subsistence = yes
 
-	default_building = building_subsistence_farms
+	default_building = building_subsistence_pastures
 
 	fired_pops_become_radical = no
 
 	hires_unemployed_only = yes
-}
-
+
+	ignores_productivity_when_hiring = yes
+}
 
 # Plantations
 
```

## common/buy_packages/00_buy_packages.txt
```diff
--- 1.9.8/common/buy_packages/00_buy_packages.txt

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

## common/character_interactions/00_character_interactions.txt
```diff
--- 1.9.8/common/character_interactions/00_character_interactions.txt

+++ 1.10.6/common/character_interactions/00_character_interactions.txt

@@ -27,7 +27,12 @@

 
 	possible = {
 		age >= define:NCharacters|ADULT_AGE
-		is_female = no
+		OR = {
+			is_female = no
+			owner ?= {
+				has_law_or_variant = law_type:law_womens_suffrage
+			}
+		}
 		owner ?= {
 			ruler_can_have_command = yes
 		}
@@ -111,11 +116,25 @@

 	}
 
 	possible = {
-		interest_group = {
+		interest_group ?= {
 			is_in_government = yes
 		}
 		trigger_if = {
-			limit = { owner ?= { has_law = law_type:law_state_atheism } }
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
 			character_acceptance = {
 				target = scope:actor
 				value >= acceptance_status_4
@@ -135,7 +154,7 @@

 		}
 		OR = {
 			is_female = no
-			scope:actor ?= { has_law = law_type:law_womens_suffrage }
+			scope:actor ?= { has_law_or_variant = law_type:law_womens_suffrage }
 		}
 		custom_tooltip = {
 			text = grant_leadership_must_be_pressured_ig
@@ -180,7 +199,7 @@

 		}
 		if = {
 			limit = {
-				interest_group = {
+				interest_group ?= {
 					ig_approval <= 0
 				}
 			}
@@ -271,9 +290,9 @@

 			is_heir = yes
 		}
 		scope:actor ?= {
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			religion = {
-				has_discrimination_trait = christian
+				has_discrimination_trait = heritage_christian
 			}
 		}
 		age >= 18
@@ -285,7 +304,7 @@

 		any_country = {
 			NOT = { THIS = scope:actor }
 			NOT = { is_subject_type = subject_type_personal_union }
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			religion = scope:actor.religion
 			ruler = {
 				age > 36
@@ -319,7 +338,7 @@

 		owner ?= scope:actor
 		is_ruler = yes
 		owner ?= {
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 		}
 		exists = owner.heir
 		is_immortal = no
@@ -327,7 +346,7 @@

 
 	possible = {
 		OR = {
-			interest_group = {
+			interest_group ?= {
 				is_marginal = yes
 			}
 			popularity <= -50
@@ -337,12 +356,12 @@

 				trigger_if = {
 					limit = {
 						any_political_movement = {
-							is_insurrectionary = yes
+							is_revolutionary = yes
 							exists = most_desired_law
 						}
 					}
 					any_political_movement = {
-						is_insurrectionary = yes
+						is_revolutionary = yes
 						exists = most_desired_law
 						most_desired_law ?= { save_temporary_scope_as = revolutionary_law }
 						custom_tooltip = {
@@ -367,7 +386,7 @@

 				trigger_else = {
 					AND = {
 						any_political_movement = {
-							is_insurrectionary = yes
+							is_revolutionary = yes
 						}
 						custom_tooltip = {
 							text = ruler_disapproves_of_revolutionary_law_contextless
@@ -382,12 +401,12 @@

 				NOT = {
 					owner ?= {
 						any_interest_group = {
-							is_insurrectionary = yes
-						}
-					}
-				}
-			}
-			owner.heir = {
+							is_revolutionary = yes
+						}
+					}
+				}
+			}
+			owner.heir ?= {
 				age >= 18
 			}
 		}
@@ -400,7 +419,7 @@

 				owner ?= {
 					any_political_movement = {
 						exists = most_desired_law
-						is_insurrectionary = yes
+						is_revolutionary = yes
 					}
 				}
 			}
@@ -422,7 +441,7 @@

 		value = -50
 		if = {
 			limit = {
-				interest_group = {
+				interest_group ?= {
 					ig_approval <= angry
 				}
 			}
@@ -430,7 +449,7 @@

 		}
 		if = {
 			limit = {
-				interest_group = {
+				interest_group ?= {
 					is_marginal = yes
 				}
 			}
@@ -465,6 +484,16 @@

 
 exile_character = {
 	clicksound = "event:/SFX/DLC/1.3_ip1/UI/exile_character"
+
+	should_ai_evaluate = {
+		OR = {
+			has_law_or_variant = law_type:law_autocracy
+			has_law_or_variant = law_type:law_oligarchy
+			has_law_or_variant = law_type:law_single_party_state
+			has_law_or_variant = law_type:law_secret_police
+			has_law_or_variant = law_type:law_outlawed_dissent
+		}
+	}
 
 	potential = {
 		is_in_exile_pool = no
@@ -482,8 +511,9 @@

 
 	possible = {
 		owner ?= {
-			NOT = {
-				has_law = law_type:law_protected_speech
+			NOR = {
+				has_law_or_variant = law_type:law_protected_speech
+				has_law_or_variant = law_type:law_guaranteed_liberties
 			}
 		}
 		is_busy = no
```

## common/character_interactions/00_french_interactions.txt
```diff
--- 1.9.8/common/character_interactions/00_french_interactions.txt

+++ 1.10.6/common/character_interactions/00_french_interactions.txt

@@ -14,7 +14,7 @@

 	possible = {
 		custom_tooltip = {
 			text = sway_to_bonapartism_correct_ig_in_government_tt
-			interest_group = {
+			interest_group ?= {
 				is_in_government = yes
 				OR = {
 					is_interest_group_type = ig_rural_folk
@@ -76,7 +76,7 @@

 	possible = {
 		custom_tooltip = {
 			text = sway_to_legitimism_correct_ig_in_government_tt
-			interest_group = {
+			interest_group ?= {
 				is_in_government = yes
 				OR = {
 					is_interest_group_type = ig_devout
@@ -139,7 +139,7 @@

 	possible = {
 		custom_tooltip = {
 			text = sway_to_orleanism_correct_ig_in_government_tt
-			interest_group = {
+			interest_group ?= {
 				is_in_government = yes
 				OR = {
 					is_interest_group_type = ig_industrialists
```

## common/character_interactions/01_additional_interactions.txt
```diff
--- 1.9.8/common/character_interactions/01_additional_interactions.txt

+++ 1.10.6/common/character_interactions/01_additional_interactions.txt

@@ -33,15 +33,15 @@

 
 	possible = {
 		owner ?= {
-			has_law = law_type:law_secret_police
-		}
-		interest_group = {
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
@@ -77,6 +77,18 @@

 								owner.institution:institution_home_affairs.investment >= 5
 							}
 							add = 25
+						}
+					}
+					hidden_effect = {
+						if = {
+							limit = {
+								has_dlc_feature = ip3_content
+								scope:assassinated_scope ?= {
+									has_template = aus_klemens_von_metternich
+									is_immortal = yes
+								}
+							}
+							set_character_immortal = no
 						}
 					}
 					kill_character = yes
@@ -135,7 +147,7 @@

 					else_if = {
 						limit = {
 							has_role = politician
-							THIS.interest_group = {
+							THIS.interest_group ?= {
 								interest_group_supports_political_movement = yes
 							}
 						}
@@ -189,7 +201,7 @@

 					else_if = {
 						limit = {
 							has_role = politician
-							THIS.interest_group = {
+							THIS.interest_group ?= {
 								interest_group_supports_political_movement = yes
 							}
 						}
@@ -219,7 +231,7 @@

 		value = -50
 		if = {
 			limit = {
-				interest_group = {
+				interest_group ?= {
 					ig_approval <= -5
 				}
 			}
@@ -227,7 +239,7 @@

 		}
 		if = {
 			limit = {
-				interest_group = {
+				interest_group ?= {
 					ig_approval <= -10
 				}
 			}
@@ -237,9 +249,9 @@

 			limit = {
 				scope:actor ?= {
 					NOR = {
-						has_law = law_type:law_autocracy
-						has_law = law_type:law_oligarchy
-						has_law = law_type:law_single_party_state
+						has_law_or_variant = law_type:law_autocracy
+						has_law_or_variant = law_type:law_oligarchy
+						has_law_or_variant = law_type:law_single_party_state
 					}
 				}
 			}
@@ -248,7 +260,7 @@

 		if = {
 			limit = {
 				scope:actor ?= {
-					has_law = law_type:law_outlawed_dissent
+					has_law_or_variant = law_type:law_outlawed_dissent
 				}
 			}
 			add = 30
@@ -256,7 +268,7 @@

 		if = {
 			limit = {
 				scope:actor ?= {
-					has_law = law_type:law_censorship
+					has_law_or_variant = law_type:law_censorship
 				}
 			}
 			add = 10
@@ -264,7 +276,7 @@

 		if = {
 			limit = {
 				scope:actor ?= {
-					has_law = law_type:law_right_of_assembly
+					has_law_or_variant = law_type:law_right_of_assembly
 				}
 			}
 			add = -10
@@ -272,7 +284,7 @@

 		if = {
 			limit = {
 				scope:actor ?= {
-					has_law = law_type:law_protected_speech
+					has_law_or_variant = law_type:law_protected_speech
 				}
 			}
 			add = -20
@@ -281,7 +293,7 @@

 			limit = {
 				scope:actor ?= {
 					any_interest_group = {
-						is_insurrectionary = yes
+						is_revolutionary = yes
 					}
 				}
 			}
@@ -324,18 +336,18 @@

 		is_immortal = no
 		owner ?= {
 			NOR = {
-				has_law = law_type:law_monarchy
-				has_law = law_type:law_theocracy
+				has_law_or_variant = law_type:law_monarchy
+				has_law_or_variant = law_type:law_theocracy
 			}
 		}
 	}
 
 	possible = {
 		OR = {
-			interest_group = {
+			interest_group ?= {
 				ig_approval <= angry
 			}
-			interest_group = {
+			interest_group ?= {
 				is_marginal = yes
 			}
 			popularity <= -50
@@ -349,12 +361,12 @@

 				trigger_if = {
 					limit = {
 						any_political_movement = {
-							is_insurrectionary = yes
+							is_revolutionary = yes
 							exists = most_desired_law
 						}
 					}
 					any_political_movement = {
-						is_insurrectionary = yes
+						is_revolutionary = yes
 						exists = most_desired_law
 						most_desired_law ?= { save_temporary_scope_as = revolutionary_law }
 						custom_tooltip = {
@@ -379,7 +391,7 @@

 				trigger_else = {
 					AND = {
 						any_political_movement = {
-							is_insurrectionary = yes
+							is_revolutionary = yes
 						}
 						custom_tooltip = {
 							text = ruler_disapproves_of_revolutionary_law_contextless
@@ -397,7 +409,7 @@

 				owner ?= {
 					any_political_movement = {
 						exists = most_desired_law
-						is_insurrectionary = yes
+						is_revolutionary = yes
 					}
 				}
 			}
@@ -486,7 +498,7 @@

 	possible = {
 		owner ?= {
 			NOT = {
-				has_law = law_type:law_guaranteed_liberties
+				has_law_or_variant = law_type:law_guaranteed_liberties
 			}
 		}
 	}
```

## common/character_templates/country_arg.txt
```diff
--- 1.9.8/common/character_templates/country_arg.txt

+++ 1.10.6/common/character_templates/country_arg.txt

@@ -911,12 +911,6 @@

 		honorable
 		popular_commander
 	}
-	on_created = {
-		if = {
-			limit = { is_in_exile_pool = no }
-			exile_character = yes # Lived in Uruguay until 1838
-		}
-	}
 	trait_generation = { }
 }
 
```

## common/character_templates/country_ast.txt
```diff
--- 1.9.8/common/character_templates/country_ast.txt

+++ 1.10.6/common/character_templates/country_ast.txt

@@ -35,10 +35,10 @@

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
```

## common/character_templates/country_aus.txt
```diff
--- 1.9.8/common/character_templates/country_aus.txt

+++ 1.10.6/common/character_templates/country_aus.txt

@@ -1,8 +1,247 @@

-﻿### Austria character template file ###
-
-# Austria - AUS
-
-AUS_sigmund_freud = {
+﻿### Austria - AUS character template file ###
+
+# Historical Leaders
+aus_ferdinand_I_habsburg_template = {
+    # Ferdinand I of Austria
+    first_name = Ferdinand
+    last_name = von_Habsburg_Lothringen
+    historical = yes
+    culture = cu:south_german
+    religion = rel:catholic
+    ruler = yes
+    birth_date = 1793.4.19
+    dna = dna_emperor_ferdinand_01
+    interest_group = ig_landowners
+    ideology = ideology_moderate
+    traits = {
+        compliant
+        psychological_affliction
+        sickly
+    }
+    on_created = {
+        set_variable = is_married
+        add_modifier = { name = modifier_ferdinand_the_good }
+    }
+}
+
+aus_franz_josef_I_habsburg_template = {
+    # Franz Joseph I of Austria
+    first_name = Franz_Josef
+    last_name = von_Habsburg_Lothringen
+    dna = dna_franz_joseph_i
+    historical = yes
+    culture = cu:south_german
+    religion = rel:catholic
+    heir = yes
+    noble = yes
+    birth_date = 1830.8.18
+    interest_group = ig_petty_bourgeoisie
+    ideology = ideology_moderate
+    traits = {
+        direct
+    }
+}
+
+aus_maximilian_I_habsburg_template = {
+    # Maximilian I of Mexico
+    first_name = Maximillian
+    last_name = von_Habsburg_Lothringen
+    historical = yes
+    dna = dna_maximilian_i_of_mexico
+    culture = cu:south_german
+    religion = rel:catholic
+    heir = yes
+    noble = yes
+    is_admiral = yes
+    birth_date = 1832.7.6
+    interest_group = ig_landowners
+    ideology = ideology_moderate
+    traits = {
+        ambitious
+        #experienced_naval_commander trait is added in austria_events.31
+    }
+}
+
+aus_rudolf_habsburg = {
+    # Rudolf, Crown Prince of Austria
+    first_name = Rudolf
+    last_name = von_Habsburg_Lothringen
+    historical = yes
+    dna = dna_rudolf_prince_of_austria
+    culture = cu:south_german
+    heir = yes
+    noble = yes
+    birth_date = 1858.8.21
+    interest_group = ig_intelligentsia
+    ideology = ideology_royalist
+    traits = {
+        reckless
+        charismatic
+    }
+}
+
+aus_karl_I_habsburg = {
+    # Charles I of Austria
+    first_name = Karl
+    last_name = von_Habsburg_Lothringen
+    historical = yes
+    dna = dna_emperor_karl_i_of_austria
+    culture = cu:south_german
+    heir = yes
+    noble = yes
+    birth_date = 1887.8.17
+    interest_group = ig_landowners
+    ideology = ideology_moderate
+    traits = {
+        pious
+    }
+}
+
+aus_franz_ferdinand = {
+    # Archduke Franz Ferdinand of Austria
+    first_name = Franz_Ferdinand
+    last_name = von_Osterreich-Este
+    historical = yes
+    culture = cu:south_german
+    heir = yes
+    noble = yes
+    dna = dna_archduke_franz_ferdinand_of_austria
+    birth_date = 1863.12.18
+    interest_group = ig_armed_forces
+    ideology = ideology_moderate
+    traits = {
+        experienced_diplomat
+        experienced_offensive_planner
+    }
+}
+
+aus_ferdinand_karl_joseph_of_austria-este = {
+    # Archduke Ferdinand Karl Joseph of Austria-Este, Governor of Transylvania
+    first_name = Ferdinand_Karl
+    last_name = von_Osterreich-Este
+    historical = yes
+    culture = cu:south_german
+    religion = rel:catholic
+    ruler = yes
+    is_general = yes
+    birth_date = 1781.4.25
+    interest_group = ig_landowners
+    ideology = ideology_royalist
+    traits = {
+        basic_offensive_planner
+        meticulous
+    }
+    on_created = {
+        set_variable = is_married
+    }
+}
+
+# IG Leaders
+aus_klemens_von_metternich = {
+    # Klemens von Metternich, Prince of Metternich-Winneburg zu Beilstein
+    first_name = Klemens
+    last_name = von_Metternich
+    historical = yes
+    culture = cu:south_german
+    dna = dna_kemens_von_metternich
+    birth_date = 1773.5.15
+    religion = rel:catholic
+    ig_leader = yes
+    interest_group = ig_landowners
+    ideology = ideology_authoritarian
+    traits = {
+        meticulous
+        masterful_diplomat
+        experienced_political_operator
+    }
+}
+
+aus_ludwig_von_habsburg = {
+    # Archduke Louis of Austria
+    first_name = Ludwig
+    last_name = von_Habsburg
+    historical = yes
+    culture = cu:south_german
+    birth_date = 1784.12.13
+    religion = rel:catholic
+    ig_leader = yes
+    interest_group = ig_armed_forces
+    ideology = ideology_royalist
+    traits = {
+        arrogant
+        tactful
+        pious
+    }
+}
+
+aus_franz_anton_von_kolowrat_liebsteinsky = {
+    # Count Franz Anton von Kolowrat-Liebsteinsky
+    first_name = Franz_Anton
+    last_name = von_Kolowrat_Liebsteinsky
+    historical = yes
+    culture = primary_culture
+    birth_date = 1778.1.31
+    ig_leader = yes
+    # From Bohemia, but a native German speaker
+    interest_group = ig_intelligentsia
+    ideology = ideology_royalist # Has an unearned reputation for liberalism
+    traits = {
+        imperious
+        persistent
+        experienced_political_operator
+    }
```

## common/character_templates/country_bol.txt
```diff
--- 1.9.8/common/character_templates/country_bol.txt

+++ 1.10.6/common/character_templates/country_bol.txt

@@ -712,7 +712,7 @@

 				}
 			}
 			NOT = {
-				has_law = law_type:law_closed_borders
+				has_law_or_variant = law_type:law_closed_borders
 			}
 		}
 		role = general
```

## common/character_templates/country_brz.txt
```diff
--- 1.9.8/common/character_templates/country_brz.txt

+++ 1.10.6/common/character_templates/country_brz.txt

@@ -338,8 +338,8 @@

             this = c:BRZ
 			has_dlc_feature = rp1_content
 			NOR = {
-				has_law = law_type:law_monarchy
-				has_law = law_type:law_theocracy
+				has_law_or_variant = law_type:law_monarchy
+				has_law_or_variant = law_type:law_theocracy
 			}
         }
         interest_group_trigger = {
@@ -373,8 +373,8 @@

             this = c:BRZ
 			has_dlc_feature = rp1_content
 			NOR = {
-				has_law = law_type:law_monarchy
-				has_law = law_type:law_theocracy
+				has_law_or_variant = law_type:law_monarchy
+				has_law_or_variant = law_type:law_theocracy
 			}
         }
         interest_group_trigger = {
@@ -446,7 +446,7 @@

             exists = c:BRZ
             this = c:BRZ
 			has_dlc_feature = rp1_content
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
         }
         interest_group_trigger = {
 			is_interest_group_type = ig_intelligentsia
@@ -583,9 +583,9 @@

 			limit = {
 				any_country = {
 					country_rank >= rank_value:major_power
-					has_law = law_type:law_council_republic
+					has_law_or_variant = law_type:law_council_republic
 					NOT = {
-						has_law = law_type:law_anarchy
+						has_law_or_variant = law_type:law_anarchy
 					}
 				}
 			}
@@ -749,8 +749,8 @@

 	agitator_usage = {
 		country_trigger = {
 			NOR = {
-				has_law = law_type:law_homesteading
-				has_law = law_type:law_collectivized_agriculture
+				has_law_or_variant = law_type:law_homesteading
+				has_law_or_variant = law_type:law_collectivized_agriculture
 			}
 			OR = {
 				c:BRZ ?= this
@@ -785,8 +785,8 @@

 	agitator_usage = {
 		country_trigger = {
 			NOT = {
-				has_law = law_type:law_anarchy
-				has_law = law_type:law_council_republic
+				has_law_or_variant = law_type:law_anarchy
+				has_law_or_variant = law_type:law_council_republic
 			}
 			c:BRZ ?= this
 			has_dlc_feature = rp1_content
@@ -983,7 +983,7 @@

 		country_trigger = {
 			exists = c:BRZ
 			this = c:BRZ
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			has_dlc_feature = rp1_content
 		}
 		role = admiral
```

## common/character_templates/country_can.txt
```diff
--- 1.9.8/common/character_templates/country_can.txt

+++ 1.10.6/common/character_templates/country_can.txt

@@ -36,7 +36,7 @@

     }
 }
 
-# New Brunswick
+### New Brunswick ###
 
 NBS_archibald_campbell = {
 	# Sir Archibald Campbell, Lt. Gov. of New Brunswick, completely unrelated to Sir John Campbell, Lt. Gov. of Nova Scotia
@@ -55,7 +55,61 @@

 	}
 }
 
-# Nova Scotia
+# Charles Simonds, Speakder of the House in the 11th New Brunswick Legislature
+NBS_charles_simonds = {
+	first_name = "Charles"
+	last_name = "Simonds"
+	historical = yes
+	culture = cu:anglo_canadian
+	religion = rel:protestant
+	birth_date = 1783.8.22 # died 1859.4.12
+	ig_leader = yes
+	interest_group = ig_intelligentsia
+	ideology = ideology_liberal_leader
+	traits = {
+		pious # Low Church
+		arrogant
+	}
+}
+
+# Edward Barron Chandler
+NBS_edward_chandler = {
+	first_name = "Edward"
+	last_name = "Chandler"
+	historical = yes
+	culture = cu:anglo_canadian
+	religion = rel:protestant
+	birth_date = 1800.8.22 # died 1880.2.6
+	ig_leader = yes
+	interest_group = ig_landowners
+	ideology = ideology_reformer
+	traits = {
+		cautious
+		tactful
+		basic_political_operator
+	}
+}
+
+# Thomas Baillie, colonial administrator from the mother country and a real piece of work
+NBS_thomas_baillie = {
+	first_name = "Thomas"
+	last_name = "Baillie"
+	historical = yes
+	culture = cu:british
+	religion = rel:protestant
+	birth_date = 1796.10.4 # died 1863.5.20
+	ig_leader = yes
+	interest_group = ig_petty_bourgeoisie
+	ideology = ideology_protectionist
+	traits = {
+		aesthete
+		arrogant
+		expensive_tastes
+		inept
+	}
+}
+
+### Nova Scotia ###
 
 NVS_colin_campbell = {
 	# Sir Colin Campbell, completely unrelated to Sir Archibald Campbell
@@ -74,7 +128,7 @@

 	}
 }
 
-# Upper Canada
+### Upper Canada/Ontario ###
 
 ONT_francis_bond_head = {
 	first_name = "Francis_Bond"
@@ -83,12 +137,14 @@

 	ruler = yes
 	ig_leader = yes
 	culture = cu:british
-	age = 43
+	birth_date = 1793.12.7
 	dna = dna_francis_bond_head
 	interest_group = ig_landowners
 	ideology = ideology_moderate
 	traits = {
 		arrogant
+		imperious
+		inept
 	}
 }
 
@@ -97,25 +153,66 @@

 	last_name = "Baldwin"
 	historical = yes
 	culture = cu:anglo_canadian
-	age = 32
+	birth_date = 1804.5.12
 	dna = dna_robert_baldwin
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
-	ideology = ideology_moderate
-	traits = {
+	ideology = ideology_reformer
+	traits = {
+		honorable
 		cautious
+		reserved
+		basic_political_operator
+	}
+}
+
+# William Allan, banker from Scotland, friend of the conservative Family Compact. Fingers in every pie.
+ONT_william_allan = {
+	first_name = "William"
+	last_name = "Allan"
+	historical = yes
+	culture = cu:scottish
+	religion = rel:protestant
+	age = 66 # born in 1770, exact birthdate unknown
+	ig_leader = yes
+	interest_group = ig_industrialists
+	ideology = ideology_moderate
+	traits = {
+		cautious
+		grifter
+		ruthless
+		master_bureaucrat
+	}
+}
+
+# The Right Reverend John Strachan, Bishop of Toronto, arch-Tory, prime mover of the Family Compact
+ONT_john_strachan = {
+	first_name = "John"
+	last_name = "Strachan"
+	historical = yes
+	culture = cu:scottish
+	religion = rel:protestant
+	birth_date = 1778.4.12
+	ig_leader = yes
+	interest_group = ig_devout
+	ideology = ideology_moderate
+	traits = {
+		pious
+		arrogant
+		persistent
+		erudite
 	}
 }
 
 ONT_john_colborne = {
-	is_general = yes
 	first_name = "John"
 	last_name = "Colborne"
 	historical = yes
 	culture = cu:british # Englishman
-	age = 58
+	birth_date = 1778.2.16
 	dna = dna_john_colborne
 	ig_leader = yes
+	is_general = yes
 	interest_group = ig_armed_forces
 	ideology = ideology_royalist
 	traits = {
@@ -128,17 +225,58 @@

 	last_name = "Mackenzie"
 	historical = yes
 	culture = cu:anglo_canadian # Born in Scotland
-	age = 41
+	birth_date = 1795.3.12
 	dna = dna_william_lyon_mackenzie
 	ig_leader = yes
 	interest_group = ig_intelligentsia
 	ideology = ideology_radical
 	traits = {
 		charismatic
-	}
-}
-
-# Lower Canada
+		honorable
+		persistent
+		literary
+	}
+}
+
+# James FitzGibbon, member of the Family Compact and militia officer.
+ONT_james_fitzgibbon = {
+	first_name = "James"
+	last_name = "FitzGibbon"
+	historical = yes
+	culture = cu:irish
+	religion = rel:protestant # family was from Limerick, but FitzGibbon's father had converted to Protestantism in the 1780s
```

## common/character_templates/country_chi.txt
```diff
--- 1.9.8/common/character_templates/country_chi.txt

+++ 1.10.6/common/character_templates/country_chi.txt

@@ -18,7 +18,7 @@

         country_trigger = {
             exists = c:CHI
             this = c:CHI
-            c:CHI = { has_law = law_type:law_monarchy }
+            c:CHI = { has_law_or_variant = law_type:law_monarchy }
         }
         interest_group_trigger = {
             is_marginal = no
@@ -84,7 +84,7 @@

         country_trigger = {
             exists = c:CHI
             this = c:CHI
-            c:CHI = { has_law = law_type:law_monarchy }
+            c:CHI = { has_law_or_variant = law_type:law_monarchy }
             has_dlc_feature = ep1_content
         }
         interest_group_trigger = {
@@ -229,7 +229,7 @@

 			exists = c:CHI
 			this = c:CHI
 			c:CHI = {
-				has_law = law_type:law_monarchy
+				has_law_or_variant = law_type:law_monarchy
 				owns_entire_state_region = STATE_HINGGAN
 			}
 		}
```

## common/character_templates/country_chl.txt
```diff
--- 1.9.8/common/character_templates/country_chl.txt

+++ 1.10.6/common/character_templates/country_chl.txt

@@ -1134,7 +1134,7 @@

 				relations:root >= relations_threshold:cordial
 			}
 			NOT = {
-				has_law = law_type:law_closed_borders
+				has_law_or_variant = law_type:law_closed_borders
 			}
 			has_dlc_feature = rp1_content
 		}
```

## common/character_templates/country_dai.txt
```diff
--- 1.9.8/common/character_templates/country_dai.txt

+++ 1.10.6/common/character_templates/country_dai.txt

@@ -6,8 +6,8 @@

 # Dai Nam
 
 DAI_minh_mang_nguyen_phuoc = {
-	# Minh Mang
-	first_name = "Minh_Mang"
+	# Posthumous name Minh Mang
+	first_name = "Phuc_Dam"
 	last_name = "Nguyen_Phuoc"
 	historical = yes
 	culture = primary_culture
@@ -22,8 +22,8 @@

 }
 
 DAI_thieu_tri_nguyen_phuoc = {
-	# Thieu Tri
-	first_name = "Thieu_Tri"
+	# Posthumous name Thieu Tri
+	first_name = "Mien_Tong"
 	last_name = "Nguyen_Phuoc"
 	historical = yes
 	culture = primary_culture
```

## common/character_templates/country_egy.txt
```diff
--- 1.9.8/common/character_templates/country_egy.txt

+++ 1.10.6/common/character_templates/country_egy.txt

@@ -5,42 +5,98 @@

 ### Royals
 
 egy_muhammad_ali_template = {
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
+	# Muhammad Ali
+	first_name = "Muhammad_Ali"
+	last_name = "al-_Alawi"
+	historical = yes
+	ruler = yes
+	culture = cu:albanian
+	birth_date = 1769.3.4
+	dna = dna_muhammad_ali
+	interest_group = ig_armed_forces
+	ideology = ideology_jingoist_leader
+	traits = {
+		ambitious
+		persistent
+		innovative
+	}
 }
 
 egy_ibrahim_alawi_template = {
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
+	# Ibrahim Pasha of Egypt
+	first_name = Ibrahim
+	last_name = "al-_Alawi"
+	historical = yes
+	heir = yes
+	dna = dna_ibrahim_pasha
+	culture = cu:albanian
+	is_general = yes
+	age = 47
+	interest_group = ig_armed_forces
+	ideology = ideology_jingoist_leader
+	hq = region_nile_basin
+	commander_rank = commander_rank_3
+	traits = {
+		persistent
+		experienced_offensive_planner
+		pillager
+	}
+}
+
+### Interest Group leaders
+
+# Rifa'a at-Tahtawi, Egyptian reformer, educator, proponent of modernization, and early figure in the Nahda.
+egy_rifa_a_at-Tahtawi = {
+	first_name = "Rifa_a"
+	last_name = "at-Tahtawi"
+	historical = yes
+	ig_leader = yes
+	culture= cu:misri
+	religion = rel:sunni
+	birth_date = 1801.10.15
+
+	interest_group = ig_intelligentsia
+	ideology = ideology_reformer
+
+	traits = {
+		meticulous
+		pious # Proponent of secularism and a scientific renaissance in Egypt, but he /was/ also an imam and had memorized the whole of the Quran
+		persistent
+		erudite
+	}
+}
+
+### Agitators
+
+# check historical_agitators file for agitator_ahmed_urabi, Urabi Pasha
+
+egy_aisha_taymur = {
+	first_name = "Aisha"
+	last_name = "Taymur"
+	historical = yes
+	female = yes
+	birth_date = 1840.1.6 # Born in 1840, exact date unknown. Died May 2nd, 1902.
+	culture = cu:misri
+	religion = rel:sunni
+	interest_group = ig_intelligentsia
+	ideology = ideology_feminist
+	traits = {
+		persistent
+		tactful
+		aesthete
+		literary
+	}
+	agitator_usage = {
+		country_trigger = {
+			c:EGY ?= this
+		}
+		interest_group_trigger = {
+			is_interest_group_type = ig_intelligentsia
+		}
+		earliest_usage_date = 1885.1.1 # returned to Egypt after the death of her daughter (d. 1873), her father (d. 1885), and her husband (d. 1885), and published her first collection of poetry
+		latest_usage_date = 1895.1.1
+		chance = 50
+	}
 }
 
 ### Generals
```

## common/character_templates/country_eth.txt
```diff
--- 1.9.8/common/character_templates/country_eth.txt

+++ 1.10.6/common/character_templates/country_eth.txt

@@ -9,9 +9,10 @@

 HAR_abu_bakr_ali = {
 	# Abu Bakr II ibn 'Abd al-Munan
 	first_name = "Abu_Bakr"
-	last_name = "Ali"
+	last_name = "Dawud"
 	historical = yes
 	culture = primary_culture
+	religion = rel:sunni
 	ruler = yes
 	dna = dna_abu_bakr_ii
 	# unknown age
@@ -21,12 +22,14 @@

 		ambitious
 	}
 }
+
 HAR_ahmad_ali = {
 	# Ahmad III ibn Abu Bakr
-	first_name = Ahmad
-	last_name = Ali
+	first_name = "Ahmad"
+	last_name = "Dawud"
 	historical = yes
 	culture = primary_culture
+	religion = rel:sunni
 	heir = yes
 	dna = dna_abu_bakr_iii
 	age = 5 # born in 1830 or 1831
@@ -36,12 +39,14 @@

 		trait_child
 	}
 }
+
 HAR_gerad_mohamed = {
 	# Vizier Gerad Mohammed
 	first_name = "Gerad"
 	last_name = Mohammed
 	historical = yes
 	culture = primary_culture
+	religion = rel:sunni
 	# unknown age
 	ig_leader = yes
 	interest_group = ig_landowners
@@ -58,7 +63,8 @@

 	first_name = "Sahle_Selassie"
 	last_name = "Solomon"
 	historical = yes
-	culture = primary_culture
+	culture = cu:amhara
+	religion = rel:oriental_orthodox
 	ruler = yes
 	dna = dna_sahle_selassie
 	age = 41
@@ -74,7 +80,8 @@

 	first_name = "Haile_Melekot"
 	last_name = Solomon
 	historical = yes
-	culture = primary_culture
+	culture = cu:amhara
+	religion = rel:oriental_orthodox
 	heir = yes
 	dna = dna_haile_melekot
 	age = 12
@@ -104,3 +111,324 @@

 		experienced_offensive_planner
 	}
 }
+
+# Sahle Dengel
+eth_sahle_dengel_solomon = {
+	first_name = "Sahle_Dengel"
+	last_name = "Solomon"
+	historical = yes
+	culture = cu:amhara
+	religion = rel:oriental_orthodox
+	ruler = yes
+	age = 58
+	interest_group = ig_landowners
+	ideology = ideology_traditionalist
+	traits = {
+		reserved
+	}
+	on_created = {
+		set_variable = ethiopian_emperor
+	}
+}
+
+# Yohannes III of Ethiopia
+eth_yohannes_iii_solomon = {
+	first_name = Yohannes
+	last_name = Solomon
+	historical = yes
+	culture = cu:amhara
+	religion = rel:oriental_orthodox
+	heir = yes
+	age = 39
+	interest_group = ig_landowners
+	ideology = ideology_traditionalist
+	traits = {
+		reserved
+	}
+}
+
+### post-game-start IG leaders and generals, for either Ethiopia or the lordships they came from if unification has not happened
+
+eth_gjm_tekle_haymanot = {
+	first_name = "Tekle"
+	last_name = "Haymanot_Tesema"
+	historical = yes
+	culture= cu:amhara
+	religion = rel:oriental_orthodox
+	birth_date = 1847.1.10 # born 1847-ish, birthdate unknown
+    commander_rank = default
+	interest_group = ig_landowners
+	ideology = ideology_moderate
+
+	traits = {
+		ambitious
+		imperious
+		reckless
+		traditionalist_commander
+	}
+
+	commander_usage = {
+	    country_trigger = {
+	    	OR = {
+		        c:ETH ?= this
+		        AND = {
+			        c:GJM ?= this
+			        NOT = { exists = c:ETH }
+			    }
+		    }
+	    }
+		role = general
+	    earliest_usage_date = 1872.1.1
+	    latest_usage_date = 1892.1.10 # 45 years old, ish
+	    chance = 50
+	}
+}
+
+eth_shw_welde_giyorgis_aboye = {
+	first_name = "Welde_Giyorgis"
+	last_name = "Aboye"
+	historical = yes
+	culture= cu:amhara
+	religion = rel:oriental_orthodox
+	ig_leader = yes
+	birth_date = 1851.11.4
+	interest_group = ig_armed_forces
+	ideology = ideology_royalist
+
+	traits = {
+		honorable
+		persistent
+		mountain_commander
+	}
+
+    interest_group_leader_usage = {
+        country_trigger = {
+	    	OR = {
+		        c:ETH ?= this
+		        AND = {
+			        c:SHW ?= this
+			        NOT = { exists = c:ETH }
+			    }
+		    }
+        }
+        interest_group_trigger = {
+			is_interest_group_type = ig_armed_forces
+        }
+        earliest_usage_date = 1883.1.1
+        latest_usage_date = 1901.11.4 # 50 years old
+        chance = 75
+    }
+}
+
+eth_shw_bafena = {
+	first_name = "Bafena"
+	last_name = "Wolde_Mikael"
+	historical = yes
+	female = yes
+	culture= cu:amhara
+	religion = rel:oriental_orthodox
+	ig_leader = yes
+	birth_date = 1834.8.7 # born 1834, exact birthdate unknown
+	interest_group = ig_landowners
+	ideology = ideology_moderate
+
+	traits = {
+		ambitious
+		charismatic
+		pious			# there's a theological angle to Bafena's biography that reads like something straight out of a 4th-century Greek schism
+		experienced_diplomat
+	}
+
+    interest_group_leader_usage = {
+        country_trigger = {
```

## common/character_templates/country_gbr.txt
```diff
--- 1.9.8/common/character_templates/country_gbr.txt

+++ 1.10.6/common/character_templates/country_gbr.txt

@@ -186,7 +186,7 @@

     birth_date = 1799.1.1
     ig_leader = yes
     interest_group = ig_landowners
-    ideology = ideology_traditionalist
+    ideology = ideology_liberal_leader
     traits = {
         imperious
         arrogant
@@ -1228,7 +1228,7 @@

         country_trigger = {
             exists = c:GBR
             this = c:GBR
-            c:GBR = { has_law = law_type:law_monarchy }
+            c:GBR = { has_law_or_variant = law_type:law_monarchy }
         }
         role = general
         earliest_usage_date = 1854.1.4
@@ -1549,7 +1549,7 @@

         country_trigger = {
             exists = c:GBR
             this = c:GBR
-            c:GBR = { has_law = law_type:law_monarchy }
+            c:GBR = { has_law_or_variant = law_type:law_monarchy }
         }
         role = admiral
         earliest_usage_date = 1885.2.5
```

## common/character_templates/country_gre.txt
```diff
--- 1.9.8/common/character_templates/country_gre.txt

+++ 1.10.6/common/character_templates/country_gre.txt

@@ -1,63 +1,678 @@

-﻿### Greece character template file ###
-
-# Greece - GRE
-
-GRE_otto_von_wittelsbach = {
-	# Otto of Greece
-	first_name = "Otto"
-	last_name = "von_Wittelsbach"
+﻿### Greece - GRE character template file ###
+
+GRE_otto_von_wittelsbach = { # King Otto of Greece
+    first_name = "Otto"
+    last_name = "von_Wittelsbach"
+    female = no
+    dna = dna_king_otto_of_greece
+    historical = yes
+    birth_date = 1815.6.1
+    culture = cu:south_german
+    religion = rel:catholic
+    ruler = yes
+    interest_group = ig_landowners
+    ideology = ideology_moderate
+    traits = {
+        inexperienced
+        political_appointee
+        imperious
+        romantic
+    }
+} # Otto had no heir in 1836
+
+GRE_josef_ludwig_von_armansperg = { # Josef Ludwig von Armansperg
+    first_name = "Josef_Ludwig"
+    last_name = von_Armansperg
+    female = no
+    historical = yes
+    birth_date = 1787.2.28
+    culture = cu:south_german
+    religion = rel:catholic
+    ig_leader = yes
+    interest_group = ig_landowners
+    ideology = ideology_moderate
+    traits = {
+        reckless
+    }
+}
+
+GRE_george_i_of_greece = { # George I of Greece
+    first_name = George
+    last_name = of_Glucksburg
+    female = no
+    historical = yes
+    dna = dna_george_i_of_greece
+    birth_date = 1845.12.24
+    culture = cu:danish
+    religion = rel:protestant
+    ruler = yes
+    interest_group = ig_armed_forces
+    ideology = ideology_reformer
+    traits = {
+        romantic
+        charismatic
+        basic_diplomat
+    }
+}
+
+GRE_ioannis_kolettis = { # Ioannis Kolettis
+    first_name = Ioannis
+    last_name = Kolettis
+    female = no
+    historical = yes
+    birth_date = 1774.01.01 # unknown, was born 1773 or 1774
+    culture = cu:greek # hellenized Aromanian
+    ig_leader = yes
+    interest_group = ig_armed_forces
+    ideology = ideology_jingoist_leader
+    traits = {
+        basic_diplomat
+        ambitious
+        charismatic
+    }
+}
+
+GRE_georgios_psyllas = { # Georgios Psyllas
+    first_name = Georgios
+    last_name = Psyllas
+    female = no
+    historical = yes
+    birth_date = 1794.01.01 # Only year known
+    culture = cu:greek
+    religion = rel:orthodox
+    ig_leader = yes
+    interest_group = ig_petty_bourgeoisie
+    ideology = ideology_liberal_leader
+    traits = {
+        master_bureaucrat
+        cautious
+        reserved
+    }
+}
+
+GRE_theophilos_kairis = { # Theophilos Kairis
+    first_name = Theophilos
+    last_name = Kairis
+    female = no
+    historical = yes
+    birth_date = 1784.09.19
+    culture = cu:greek
+    religion = rel:orthodox
+    ig_leader = yes
+    interest_group = ig_intelligentsia
+    ideology = ideology_liberal_leader
+    traits = {
+        erudite
+        pious
+    }
+}
+
+GRE_kitsos_tzavelas = { # Kitsos Tzavelas / Kiço Xhavella
+    first_name = Kitsos
+    last_name = Tzavelas
+    is_general = yes
+    female = no
+    historical = yes
+    birth_date = 1800.02.12 # Only year known
+    culture = cu:albanian # Souliot
+    religion = rel:orthodox
+    ig_leader = yes
+    interest_group = ig_rural_folk
+    ideology = ideology_traditionalist
+    traits = {
+        imperious
+        social_bandit
+        mountain_commander
+    }
+}
+
+GRE_neophytos_metaxas = { # Neophytos Metaxas, Metropolitan of Athens
+    first_name = Neophytos
+    last_name = Metaxas
+    female = no
+    historical = yes
+    birth_date = 1762.11.02
+    culture = cu:greek
+    religion = rel:orthodox
+    ig_leader = yes
+    interest_group = ig_devout
+    ideology = ideology_traditionalist
+    traits = {
+        basic_political_operator
+        tactful
+        pious
+    }
+}
+
+GRE_georgios_kountouriotis = { # Georgios Kountouriotis, Hydriote ship-owner
+    first_name = Georgios
+    last_name = Kountouriotis
+    female = no
+    historical = yes
+    birth_date = 1782.01.02 # Only year known
+    culture = cu:albanian
+    religion = rel:orthodox
+    ig_leader = yes
+    interest_group = ig_industrialists
+    ideology = ideology_moderate
+    traits = {
+        basic_entrepreneur
+        cautious
+    }
+}
+
+# Military
+
+GRE_carl_wilhelm_von_heideck = { # Carl Wilhelm von Heideck
+    is_general = yes
+    first_name = Carl_Wilhelm
+    last_name = von_Heideck
+    historical = yes
+    culture = cu:south_german
+    ideology = ideology_authoritarian
+    female = no
+    religion = rel:catholic
+    dna = dna_karl_wilhelm_von_heideck
+    age = 37
+    traits = {
+        romantic
+        literary
+        resupply_commander
+    }
+}
+
+GRE_antonios_kriezis = { # Antonios Kriezis
+    is_admiral = yes
+    first_name = Antonios
+    last_name = Kriezis
+    historical = yes
+    religion = rel:orthodox
```

## common/character_templates/country_hai.txt
```diff
--- 1.9.8/common/character_templates/country_hai.txt

+++ 1.10.6/common/character_templates/country_hai.txt

@@ -2,8 +2,8 @@

 
 # Haiti - HAI
 
+# Jean-Pierre Boyer, President of Haiti
 HAI_jean_pierre_boyer = {
-	# Jean-Pierre Boyer, President of Haiti
 	first_name = Jean-Pierre
 	last_name = Boyer
 	historical = yes
@@ -19,14 +19,17 @@

 		arrogant
 	}
 }
+
+### IG leaders ###
+
+# Charles Rivière-Hérard, General and future president of Haiti
 HAI_charles_riviere_herard = {
-	# Charles Rivière-Hérard, General and future president of Haiti
 	first_name = Charles
 	last_name = Riviere-Herard
 	historical = yes
 	birth_date = 1789.2.16
 	dna = dna_charles_riviere_herard
-	culture = cu:afro_antillean # Black, intended by the Mulatto elite as a docile figurehead
+	culture = cu:afro_antillean
 	interest_group = ig_armed_forces
 	ig_leader = yes
 	is_general = yes
@@ -37,6 +40,90 @@

 		reckless
 	}
 }
+
+# Alexis Beaubrun Ardouin, historian and politician.
+HAI_beaubrun_ardouin = {
+	first_name = Beaubrun
+	last_name = Ardouin
+	historical = yes
+	birth_date = 1796.10.30 # died 1865.8.30
+	culture = cu:afro_antillean
+	interest_group = ig_landowners
+	ig_leader = yes
+	ideology = ideology_moderate
+	traits = {
+		meticulous
+		bigoted # As a historian, he downplayed the racial aspect of the Haitian Revolution, attempting to frame it as a broad nationalist movement. Minimized Louverture's role.
+		erudite
+	}
+}
+
+# Hérard Dumesle, leader of the revolution of 1843 and relative of Charies Rivière-Hérard. Big idealist, immediately resorted to the cannon upon the overthrow of Boyer.
+HAI_herard_dumesle = {
+	first_name = HE_rard
+	last_name = Dumesle
+	historical = yes
+	birth_date = 1784.6.16 # died 1858.6.22
+	culture = cu:afro_antillean
+	interest_group = ig_intelligentsia
+	ig_leader = yes
+	ideology = ideology_moderate
+	traits = {
+		charismatic
+		ambitious
+		imperious
+		inspirational_orator
+	}
+}
+
+# Louis Jean-Jacques Acaau, leader of the Piquets in 1844. Former policeman in a rural district, incredibly incendiary
+HAI_louis_jean-jacques_acaau = {
+	first_name = Louis_Jean-Jacques
+	last_name = Acaau
+	historical = yes
+	age = 39 # Age unknown. Was a major leader in 1844, died in 1846 after attempting a second Piquet rebellion.
+	culture = cu:afro_antillean
+	interest_group = ig_rural_folk
+	ig_leader = yes
+	ideology = ideology_radical
+	traits = {
+		charismatic
+		imposing
+		wrathful
+		firebrand
+	}
+}
+
+# Antoine Bernard Thomas Madiou, historian and politician.
+HAI_thomas_madiou = {
+    first_name = Thomas
+    last_name = Madiou
+    historical = yes
+    culture = cu:afro_antillean
+    female = no
+    religion = rel:catholic
+    ideology = ideology_reformer
+    interest_group = ig_intelligentsia
+    birth_date = 1814.4.30 # died 1884.5.25
+    traits = {
+    	persistent
+    	tactful # given the number of governments he worked through, he had to have /some/ knack for delicacy in political matters
+        literary
+    }
+    interest_group_leader_usage = {
+        country_trigger = {
+            c:HAI ?= this
+		}
+        interest_group_trigger = {
+            is_interest_group_type = ig_intelligentsia
+        }
+        earliest_usage_date = 1836.1.5
+        latest_usage_date = 1859.4.30 # spawn at age 45 at the latest
+        chance = 50
+    }
+}
+
+# Commanders
 HAI_jean_baptiste_riche = {
 	# Jean-Baptiste Riché, General and future president of Haiti
 	first_name = Jean-Baptiste
@@ -44,7 +131,7 @@

 	historical = yes
 	birth_date = 1776.2.15
 	dna = dna_jean_baptiste_riche
-	culture = cu:afro_antillean # Black, intended by the Mulatto elite as a docile figurehead
+	culture = cu:afro_antillean
 	interest_group = ig_armed_forces
 	is_general = yes
 	ideology = ideology_reformer
@@ -61,7 +148,7 @@

 	historical = yes
 	birth_date = 1782.8.15
 	dna = dna_faustin_soulouque
-	culture = cu:afro_antillean # Black, intended by the Mulatto elite as a docile figurehead
+	culture = cu:afro_antillean
 	interest_group = ig_armed_forces
 	is_general = yes
 	ideology = ideology_authoritarian
@@ -71,3 +158,4 @@

 		cruel
 	}
 }
+
```

## common/character_templates/country_haw.txt
```diff
--- 1.9.8/common/character_templates/country_haw.txt

+++ 1.10.6/common/character_templates/country_haw.txt

@@ -39,9 +39,9 @@

 	first_name = "Asa"
 	last_name = "Thurston"
 	historical = yes
-	culture = primary_culture
+	culture = cu:yankee
 	ig_leader = yes
-	age = 39
+	birth_date = 1787.10.12
 	interest_group = ig_devout
 	ideology = ideology_theocrat
 	traits = {
```

## common/character_templates/country_hun.txt
```diff
--- 1.9.8/common/character_templates/country_hun.txt

+++ 1.10.6/common/character_templates/country_hun.txt

@@ -1,4 +1,171 @@

-﻿### Hungary - HUN character template file ###
+﻿### Hungary character template file ###
+
+# Hungary - HUN
+
+HUN_joseph_of_habsburg-lorraine = {
+    # Archduke Joseph of Austria, Palatine of Hungary
+    first_name = Joseph
+    last_name = von_Habsburg_Lothringen
+    historical = yes
+    culture = cu:south_german
+    religion = rel:catholic
+    ruler = yes
+    noble = yes
+    birth_date = 1776.3.9
+    interest_group = ig_landowners
+    ideology = ideology_reformer
+    traits = {
+        experienced_political_operator
+        tactful
+    }
+    on_created = {
+        set_variable = is_married
+    }
+}
+
+HUN_lazar_meszaros = {
+    # Lázár Mészáros, Minister of War during the 1848 Hungarian Revolution
+    first_name = Lazar
+    last_name = Meszaros
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:catholic
+    ig_leader = yes
+    noble = yes
+    birth_date = 1796.2.20
+    interest_group = ig_armed_forces
+    ideology = ideology_jingoist_leader
+    traits = {
+        cautious
+        basic_diplomat
+        traditionalist_commander
+    }
+}
+
+HUN_istvan_szechenyi = {
+    # István Széchenyi, "the Greatest Hungarian"
+    first_name = IstvA_n
+    last_name = SzE_chenyi
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:catholic
+    ig_leader = yes
+    noble = yes
+    birth_date = 1791.9.21
+    interest_group = ig_industrialists
+    ideology = ideology_liberal_leader
+    traits = {
+        experienced_political_operator
+        tactful
+        cautious
+    }
+    on_created = {
+        set_variable = is_married
+    }
+}
+
+HUN_lajos_kossuth = {
+    # Lajos Kossuth, needs no introduction
+    first_name = Lajos
+    last_name = Kossuth
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:protestant
+    ig_leader = yes
+    noble = yes
+    birth_date = 1802.9.19
+    interest_group = ig_petty_bourgeoisie
+    ideology = ideology_radical
+    traits = {
+        experienced_political_operator
+        inspirational_orator
+        direct
+    }
+    on_created = {
+    }
+}
+
+HUN_mihaly_tancsics = {
+    # Mihály Táncsics, writer, politician, and utopian socialist-adjecent character
+    first_name = MihA_ly
+    last_name = TA_ncsics
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:catholic
+    ig_leader = yes
+    birth_date = 1799.4.21
+    interest_group = ig_trade_unions
+    ideology = ideology_radical
+    traits = {
+        literary
+        persistent
+    }
+    on_created = {
+    }
+}
+
+HUN_jozsef_kopacsy = {
+    # József Kopácsy, Archbishop of Esztergom and Primate of Hungary from 1838
+    first_name = JO_zsef
+    last_name = KopA_csy
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:catholic
+    ig_leader = yes
+    birth_date = 1802.9.19
+    interest_group = ig_devout
+    ideology = ideology_traditionalist
+    traits = {
+        pious
+        political_appointee
+    }
+    on_created = {
+    }
+}
+
+HUN_lajos_batthyany = {
+    # Lajos Batthyány, first Hungarian Prime Minister
+    first_name = Lajos
+    last_name = BatthyA_ny
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:catholic
+    ig_leader = yes
+    noble = yes
+    birth_date = 1807.2.10
+    interest_group = ig_landowners
+    ideology = ideology_market_liberal
+    traits = {
+        experienced_diplomat
+        tactful
+        cautious
+    }
+    on_created = {
+        set_variable = is_married
+    }
+}
+
+HUN_ferenc_kolcsey = {
+    # Ferenc Kölcsey, politician and author of the Hungarian national anthem
+    first_name = Ferenc
+    last_name = KO_lcsey
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:protestant
+    ig_leader = yes
+    noble = yes
+    birth_date = 1790.8.8
+    interest_group = ig_intelligentsia
+    ideology = ideology_radical
+    traits = {
+        inspirational_orator
+        literary
+        sickly
+    }
+    on_created = {
+    }
+}
+### Hungary - HUN character template file ###
 
 ### Executives
 
@@ -27,3 +194,570 @@

 		chance = 100
 	}
 }
+
+# Generated IG Leaders
+# ARMED FORCES
+HUN_gyorgy_klapka = { # One of the most important Hungarian generals of the Hungarian War of Independence of 1848–1849, politician, member of the Hungarian Parliament, and deputy War Minister.
+    first_name = Gyorgy
+    last_name = Klapka
+    historical = yes
+    culture = cu:hungarian
+    religion = rel:catholic
+    birth_date = 1820.4.7
+    ig_leader = yes
+    interest_group = ig_armed_forces
+    ideology = ideology_moderate
+    traits = {
+        charismatic
+        tactful
+        popular_commander
+    }
+    interest_group_leader_usage = {
+    	country_trigger = {
+    		has_dlc_feature = ip3_content
```

## common/character_templates/country_ita.txt
```diff
--- 1.9.8/common/character_templates/country_ita.txt

+++ 1.10.6/common/character_templates/country_ita.txt

@@ -11,7 +11,7 @@

 	first_name = "Gregorius"
 	last_name = "Cappellari"
 	historical = yes
-	culture = primary_culture
+	culture = cu:north_italian
 	ruler = yes
 	birth_date = 1765.9.18
 	dna = dna_pope_gregory_16
@@ -36,12 +36,12 @@

 	}
 }
 
-PAL_luigi_lambruschini = {
+PAP_luigi_lambruschini = {
 	# Cardinal Luigi Lambruschini
 	first_name = Luigi
 	last_name = Lambruschini
 	historical = yes
-	culture = primary_culture
+	culture = cu:north_italian
 	birth_date = 1776.3.6
 	ig_leader = yes
 	interest_group = ig_devout
@@ -55,7 +55,7 @@

 	first_name = Giovanni_Maria
 	last_name = Ferretti
 	historical = yes
-	culture = primary_culture
+	culture = cu:north_italian
 	birth_date = 1792.5.13
 	ig_leader = yes
 	interest_group = ig_petty_bourgeoisie
```

## common/character_templates/country_net.txt
```diff
--- 1.9.8/common/character_templates/country_net.txt

+++ 1.10.6/common/character_templates/country_net.txt

@@ -61,3 +61,39 @@

 		 wrathful
 	}
 }
+
+NET_johan_rudolph_thorbecke = {
+    first_name = Johan_Rudolph
+    last_name = Thorbecke
+    historical = yes
+    culture = cu:dutch
+    female = no
+    religion = rel:protestant
+    ideology = ideology_liberal_leader
+    interest_group = ig_petty_bourgeoisie
+    birth_date = 1798.1.14
+    traits = {
+        erudite
+        persistent
+        ambitious
+    }
+    interest_group_leader_usage = {
+        country_trigger = {
+            exists = c:NET
+            this = c:NET
+        }
+        interest_group_trigger = {
+            is_interest_group_type = ig_petty_bourgeoisie
+            NOR = {
+				has_variable = communist_ig_var
+				has_variable = chose_vanguardism
+				has_variable = chose_fascism
+				has_variable = chose_conservatism
+				has_variable = chose_ethno_nationalism
+			}
+        }
+        earliest_usage_date = 1844.1.1
+        latest_usage_date = 1871.1.4 # start of the third Thorbecke cabinet
+        chance = 50
+    }
+}
```

## common/character_templates/country_peu.txt
```diff
--- 1.9.8/common/character_templates/country_peu.txt

+++ 1.10.6/common/character_templates/country_peu.txt

@@ -415,7 +415,7 @@

 			}
 			has_dlc_feature = rp1_content
 			NOT = {
-				has_law = law_type:law_closed_borders
+				has_law_or_variant = law_type:law_closed_borders
 			}
 		}
         interest_group_trigger = {
@@ -502,7 +502,7 @@

 }
 
 PEU_julio_cesar_arana_del_aguila = { # Julio César Arana del Águila
-	first_name = Julio_Cesar
+	first_name = Julio_CE_sar
 	last_name = Arana_del_Aguila
 	historical = yes
 	female = no
```

## common/character_templates/country_prg.txt
```diff
--- 1.9.8/common/character_templates/country_prg.txt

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
@@ -512,10 +512,10 @@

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
@@ -810,7 +810,7 @@

     agitator_usage = {
         country_trigger = {
 			OR = {
-				c:CHL ?= THIS
+				c:PRG ?= THIS
 				AND = {
 					c:PLT ?= THIS
 					any_scope_state = {
@@ -848,7 +848,7 @@

     agitator_usage = {
         country_trigger = {
 			OR = {
-				c:CHL ?= THIS
+				c:PRG ?= THIS
 				AND = {
 					c:PLT ?= THIS
 					any_scope_state = {
```

## common/character_templates/country_pru.txt
```diff
--- 1.9.8/common/character_templates/country_pru.txt

+++ 1.10.6/common/character_templates/country_pru.txt

@@ -13,8 +13,38 @@

 	dna = dna_otto_von_bismarck
 	ideology = ideology_royalist
 	traits = {
-		direct
-		cautious
+		persistent
+		ambitious
+		masterful_diplomat
+		experienced_political_operator
+		demagogue
+	}
+
+    interest_group_leader_usage = {
+    	country_trigger = {
+    		OR = {
+				c:PRU ?= this
+				was_formed_from = PRU
+			}
+			has_law_or_variant = law_type:law_monarchy
+			has_technology_researched = pan-nationalism
+			NOT = {
+				has_global_variable = bismarck_variable
+			}
+    	}
+    	interest_group_trigger = {
+    	    is_interest_group_type = ig_landowners
+    	}
+    	earliest_usage_date = 1846.1.1
+    	latest_usage_date = 1890.3.18
+    	chance = 100
+    }
+
+	on_created = {
+		set_global_variable = bismarck_variable
+		owner = {
+			trigger_event = { id = german_unification.3 }
+		}
 	}
 }
 
```

## common/character_templates/country_rus.txt
```diff
--- 1.9.8/common/character_templates/country_rus.txt

+++ 1.10.6/common/character_templates/country_rus.txt

@@ -303,7 +303,7 @@

     first_name = Elena
     last_name = Romanova
     historical = yes
-    culture = cu:south_german
+    culture = cu:east_german
     female = yes
     dna = dna_elena_romanova
     religion = rel:orthodox
@@ -318,7 +318,7 @@

         country_trigger = {
             exists = c:RUS
             this = c:RUS
-            has_law = law_type:law_monarchy
+            has_law_or_variant = law_type:law_monarchy
 			has_dlc_feature = ep1_content
         }
         interest_group_trigger = {
@@ -351,7 +351,7 @@

         country_trigger = {
             exists = c:RUS
             this = c:RUS
-            has_law = law_type:law_monarchy
+            has_law_or_variant = law_type:law_monarchy
 			has_dlc_feature = ep1_content
         }
         interest_group_trigger = {
@@ -399,7 +399,7 @@

     first_name = Egor
     last_name = Kankrin
     historical = yes
-    culture = cu:south_german
+    culture = cu:east_german
     female = no
     religion = rel:protestant
     ideology = ideology_protectionist
@@ -445,7 +445,7 @@

             this = c:RUS
 			has_dlc_feature = ep1_content
             NOT = {
-                has_law = law_type:law_ethnostate
+                has_law_or_variant = law_type:law_ethnostate
             }
         }
         interest_group_trigger = {
@@ -734,7 +734,7 @@

     first_name = Nikolai
     last_name = Bunge
     historical = yes
-    culture = cu:south_german
+    culture = cu:east_german
     female = no
     religion = rel:protestant
     ideology = ideology_reformer
@@ -935,8 +935,8 @@

             this = c:RUS
 			has_dlc_feature = ep1_content
             NOR = {
-                has_law = law_type:law_state_religion
-                has_law = law_type:law_state_atheism
+                has_law_or_variant = law_type:law_state_religion
+                has_law_or_variant = law_type:law_state_atheism
             }
         }
         interest_group_trigger = {
@@ -1287,7 +1287,7 @@

 	first_name = Franz_Eduard
 	last_name = von_Tottleben
 	historical = yes
-	culture = cu:north_german
+	culture = cu:east_german
 	female = no
 	ideology = ideology_moderate
 	commander_rank = default
@@ -1315,7 +1315,7 @@

 	first_name = Paul
 	last_name = von_Rennenkampf
 	historical = yes
-	culture = cu:north_german
+	culture = cu:east_german
 	female = no
 	ideology = ideology_royalist
 	commander_rank = default
@@ -1359,7 +1359,7 @@

 		country_trigger = {
 			exists = c:RUS
 			this = c:RUS
-			c:RUS = { has_law = law_type:law_monarchy }
+			c:RUS = { has_law_or_variant = law_type:law_monarchy }
 		}
 		role = general
 		earliest_usage_date = 1884.1.1
@@ -1473,7 +1473,7 @@

             exists = c:RUS
             this = c:RUS
 			has_dlc_feature = ep1_content
-            NOT = { has_law = law_type:law_ethnostate }
+            NOT = { has_law_or_variant = law_type:law_ethnostate }
             any_scope_state = {
                 state_region = s:STATE_ARMENIA
             }
@@ -1509,7 +1509,7 @@

             exists = c:RUS
             this = c:RUS
 			has_dlc_feature = ep1_content
-            has_law = law_type:law_monarchy
+            has_law_or_variant = law_type:law_monarchy
             has_technology_researched = pan-nationalism
         }
         interest_group_trigger = {
@@ -1566,7 +1566,7 @@

 	first_name = Fabian_Gottlieb
 	last_name = von_Bellingshausen
 	historical = yes
-	culture = cu:north_german
+	culture = cu:east_german
 	interest_group = ig_landowners
 	ideology = ideology_moderate
 	birth_date = 1778.1.25
```

## common/character_templates/country_tur.txt
```diff
--- 1.9.8/common/character_templates/country_tur.txt

+++ 1.10.6/common/character_templates/country_tur.txt

@@ -3,34 +3,36 @@

 # Turkey & the Ottoman Empire - TUR
 
 tur_mahmut_osmanoglu_template = {
-    # Mahmud II of the Ottoman Empire
-    first_name = Mahmut
-    last_name = Osmanoglu
-    historical = yes
-    culture = primary_culture
-    ruler = yes
-    birth_date = 1785.7.20
-    dna = dna_mahmud_02
-    interest_group = ig_intelligentsia
-    ideology = ideology_moderate
-    traits = {
-        ambitious
-		cancer # tuberculosis
-    }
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
 }
 
 tur_abdulmecid_osmanoglu_template = {
-    first_name = Abdulmecid
-    last_name = Osmanoglu
-    historical = yes
-    culture = primary_culture
-    heir = yes
-    birth_date = 1823.4.25
-    interest_group = ig_intelligentsia
-    ideology = ideology_moderate
-    traits = {
-        trait_child
-    }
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
 }
 
 TUR_mehmet_emin_rauf_pasha = {
@@ -46,6 +48,7 @@

 	ideology = ideology_moderate
 	traits = {
 		cautious
+		basic_entrepreneur
 	}
 }
 
@@ -59,7 +62,7 @@

 	birth_date = 1800.3.13
 	ig_leader = yes
 	interest_group = ig_intelligentsia
-	ideology = ideology_moderate
+	ideology = ideology_modernizer_leader
 	traits = {
 		experienced_political_operator
 		experienced_diplomat
@@ -76,7 +79,7 @@

 	ig_leader = yes
 	culture = cu:albanian
 	interest_group = ig_rural_folk
-	ideology = ideology_moderate
+	ideology = ideology_traditionalist
 	traits = {
 		imperious
 	}
@@ -92,7 +95,7 @@

 	age = 67 # not sure of his actual birth date, born in 1756 or thereabouts
 	ig_leader = yes
 	interest_group = ig_armed_forces
-	ideology = ideology_moderate
+	ideology = ideology_reformer
 	traits = {
 	}
 }
@@ -106,6 +109,7 @@

 	age = 74
 	ig_leader = yes
 	interest_group = ig_devout
+	ideology = ideology_traditionalist
 	traits = {
 		tactful
 	}
@@ -162,74 +166,237 @@

 
 # Generated Rulers
 
-tur_abdulhamid_ii_template = {
-    first_name = Abdul_Hamid
-    last_name = Osmanoglu
-    historical = yes
-    culture = cu:turkish
-    female = no
-    dna = dna_abdul_hamid_ii
-    ideology = ideology_authoritarian
-    interest_group = ig_landowners
-    birth_date = 1842.9.21
-	ruler = yes
-    traits = {
-        pious
-        persistent
-        basic_diplomat
-    }
-    interest_group_leader_usage = {
-        country_trigger = {
-            exists = c:TUR
-            this = c:TUR
-            c:TUR = { has_law = law_type:law_monarchy }
-        }
-        interest_group_trigger = {
-            is_marginal = no
-            is_interest_group_type = ig_landowners
-        }
-        earliest_usage_date = 1870.1.1
-        latest_usage_date = 1900.1.1
-        chance = 50
-    }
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
+	interest_group = ig_intelligentsia
+	ideology = ideology_moderate
+	traits = {
+		psychological_affliction
+		romantic
+	}
+	on_created = {
+		set_variable = is_murad_osmanoglu
+	}
+}
+
+tur_abdulhamid_ii_osmanoglu_template = {
+	first_name = Abdulhamid
+	last_name = Osmanoglu
+	historical = yes
+	culture = cu:turkish
+	female = no
+	dna = dna_abdul_hamid_ii
+	ideology = ideology_authoritarian
+	interest_group = ig_landowners
+	birth_date = 1842.9.21
+	heir = yes
+	traits = {
+		pious
+		persistent
+		basic_diplomat
+	}
+}
+
+tur_reshad_osmanoglu_template = {
+	first_name = Reshad
```

## common/character_templates/country_usa.txt
```diff
--- 1.9.8/common/character_templates/country_usa.txt

+++ 1.10.6/common/character_templates/country_usa.txt

@@ -239,6 +239,128 @@

         }
     }
 }
+
+### Starting IG leaders
+
+usa_john_calhoun_character_template = {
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
+usa_henry_clay_character_template = {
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
+usa_daniel_webster_character_template = {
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
+usa_charles_finney_character_template = {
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
+usa_robert_rantoul_character_template = {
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
+usa_winfield_scott_character_template = {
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
+usa_cornelius_vanderbilt_character_template = {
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
 usa_roosevelt_character_template = {
     first_name = Theodore
     last_name = Roosevelt
@@ -361,7 +483,7 @@

                 owner = {
                     has_technology_researched = feminism
                     NOT = {
-                        has_law = law_type:law_womens_suffrage
+                        has_law_or_variant = law_type:law_womens_suffrage
                     }
                 }
             }
@@ -403,7 +525,7 @@

             limit = {
                 owner = {
                     NOT = {
-                        has_law = law_type:law_slavery_banned
+                        has_law_or_variant = law_type:law_slavery_banned
                     }
                 }
             }
@@ -414,8 +536,8 @@

                 owner = {
                 	has_technology_researched = socialism
                 	OR = {
-	                    has_law = law_type:law_no_workers_rights
-	                    NOT = { has_law = law_type:law_universal_suffrage }
+	                    has_law_or_variant = law_type:law_no_workers_rights
+	                    NOT = { has_law_or_variant = law_type:law_universal_suffrage }
 	                }
                 }
             }
@@ -462,7 +584,7 @@

             limit = {
                 owner = {
                     NOT = {
-                        has_law = law_type:law_slavery_banned
+                        has_law_or_variant = law_type:law_slavery_banned
                     }
                 }
             }
@@ -483,7 +605,7 @@

                 owner = {
                     has_technology_researched = feminism
                     NOT = {
-                        has_law = law_type:law_womens_suffrage
+                        has_law_or_variant = law_type:law_womens_suffrage
                     }
                 }
             }
@@ -492,6 +614,153 @@

         else = {
             set_ideology = ideology:ideology_jingoist_leader
         }
+    }
+}
+
+usa_henry_ford = {
+    first_name = Henry
+    last_name = Ford
+    historical = yes
+    culture = cu:yankee
+    female = no
+    religion = protestant
+    ideology = ideology_ethno_nationalist
+    interest_group = ig_industrialists
+    birth_date = 1863.7.30
+    dna = dna_henry_ford
+    traits = {
+        bigoted
+        ambitious
+        imperious
```

## common/character_templates/default_template.txt
```diff
--- 1.9.8/common/character_templates/default_template.txt

+++ 1.10.6/common/character_templates/default_template.txt

@@ -71,4 +71,21 @@

 			}
 		}
 	}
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
+		}
+	}
 }
```

## common/character_templates/historical_agitators.txt
```diff
--- 1.9.8/common/character_templates/historical_agitators.txt

+++ 1.10.6/common/character_templates/historical_agitators.txt

@@ -253,7 +253,7 @@

 	agitator_usage = {
 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
-			NOT = { has_law = law_type:law_slavery_banned }
+			NOT = { has_law_or_variant = law_type:law_slavery_banned }
 			OR = {
 				c:USA ?= this
 				c:CSA ?= this
@@ -775,7 +775,7 @@

 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
 			c:TUR ?= this
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 		}
         interest_group_trigger = {
             is_marginal = no
@@ -1034,7 +1034,7 @@

 	agitator_usage = {
 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
-			NOT = { has_law = law_type:law_slavery_banned }
+			NOT = { has_law_or_variant = law_type:law_slavery_banned }
 			OR = {
 				c:BRZ ?= this
 				c:AGJ ?= this # Unlikely, but just in case
@@ -1232,47 +1232,6 @@

 	on_created = {
 		owner = {
 			set_variable = antonio_sardinha_spawn
-		}
-	}
-}
-
-agitator_ion_dragoumis = { # Ion Dragoumis
-	first_name = Ion
-	last_name = Dragoumis
-	historical = yes
-	culture = cu:greek
-	religion = rel:orthodox
-	female = no
-	interest_group = ig_landowners
-	ideology = ideology_fascist
-	birth_date = 1878.9.14
-	traits = {
-		experienced_diplomat
-		literary
-		ambitious
-	}
-	agitator_usage = {
-		country_trigger = {
-			has_dlc_feature = voice_of_the_people_content
-			NOT = {
-				has_variable = ion_dragoumis_spawn
-			}
-			c:GRE ?= this
-		}
-        interest_group_trigger = {
-            is_marginal = no
-            OR = {
-			    is_interest_group_type = ig_landowners
-			    is_interest_group_type = ig_petty_bourgeoisie
-			}
-        }
-		earliest_usage_date = 1907.1.1
-		latest_usage_date = 1935.12.31 # Historically, he was shot in 1920
-		chance = 50
-	}
-	on_created = {
-		owner = {
-			set_variable = ion_dragoumis_spawn
 		}
 	}
 }
@@ -1329,7 +1288,7 @@

 	agitator_usage = {
 		country_trigger = {
 			has_dlc_feature = voice_of_the_people_content
-			NOT = { has_law = law_type:law_slavery_banned }
+			NOT = { has_law_or_variant = law_type:law_slavery_banned }
 			OR = {
 				c:USA ?= this
 				c:CSA ?= this
@@ -1465,13 +1424,6 @@

 	traits = {
 		firebrand
 		persistent # the man did NOT STOP
-	}
-	on_created = {
-		if = {
-			limit = { is_in_exile_pool = no }
-			exile_character = yes
-		}
-		set_variable = mazzini_var
 	}
 }
 
@@ -1635,6 +1587,7 @@

 		demagogue
         innovative
         romantic
+        special_character_general_revanche
 	}
 }
 pru_ferdinand_lassalle_character_template = {
@@ -1795,7 +1748,7 @@

 						exists = c:NOR
 					}
 					any_primary_culture = {
-						has_discrimination_trait = scandinavian_culture_group
+						has_discrimination_trait = heritage_nordic
 					}
 					any_scope_state = {
 						OR = {
```

## common/character_templates/historical_commanders_asia.txt
```diff
--- 1.9.8/common/character_templates/historical_commanders_asia.txt

+++ 1.10.6/common/character_templates/historical_commanders_asia.txt

@@ -164,7 +164,7 @@

 						exists = c:JHN
 					}
 					any_primary_culture = {
-						has_discrimination_trait = south_asian_heritage
+						has_discrimination_trait_group = heritage_group_south_asian
 					}
 					OR = {
 						AND = {
```

## common/character_templates/historical_commanders_europe.txt
```diff
--- 1.9.8/common/character_templates/historical_commanders_europe.txt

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

## common/character_templates/historical_leaders_europe.txt
```diff
--- 1.9.8/common/character_templates/historical_leaders_europe.txt

+++ 1.10.6/common/character_templates/historical_leaders_europe.txt

@@ -1,40 +1,4 @@

-﻿# Austria - AUS
-aus_ferdinand_I_habsburg_template = {
-    # Ferdinand I of Austria
-    first_name = Ferdinand
-    last_name = von_Habsburg
-    historical = yes
-    culture = primary_culture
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
-    culture = primary_culture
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
-# France - FRA
+﻿# France - FRA
 fra_clemenceau_character_template = {
     first_name = Georges
     last_name = Clemenceau
@@ -150,56 +114,6 @@

     }
 }
 
-# Prussia - PRU
-pru_bismarck_character_template = {
-    first_name = Otto
-    last_name = von_Bismarck
-    historical = yes
-    culture = cu:north_german
-    female = no
-    religion = rel:protestant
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
-                AND = {
-                    exists = c:PRU
-                    this = c:PRU
-                }
-                AND = {
-                    NOT = { exists = c:PRU }
-                    exists = c:GER
-                    this = c:GER
-                    c:GER = { owns_entire_state_region = STATE_BRANDENBURG }
-                }
-            }
-            NOT = {
-                has_global_variable = bismarck_variable
-            }
-        }
-        interest_group_trigger = {
-            is_marginal = no
-            is_interest_group_type = ig_landowners
-            NOR = {
-				has_variable = communist_ig_var
-				has_variable = chose_vanguardism
-				has_variable = chose_fascism
-				has_variable = chose_conservatism
-				has_variable = chose_ethno_nationalism
-			}
-        }
-        earliest_usage_date = 1847.1.1
-        latest_usage_date = 1884.1.1
-        chance = 50
-    }
-}
 pru_wilhelm_III_hohenzollern_template = {
     # Frederick William III of Prussia
     first_name = "Friedrich_Wilhelm"
```

## common/character_traits/condition_traits.txt
```diff
--- 1.9.8/common/character_traits/condition_traits.txt

+++ 1.10.6/common/character_traits/condition_traits.txt

@@ -195,8 +195,49 @@

 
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
 
 		if = {
```

## common/character_traits/skill_traits.txt
```diff
--- 1.9.8/common/character_traits/skill_traits.txt

+++ 1.10.6/common/character_traits/skill_traits.txt

@@ -1730,7 +1730,7 @@

 		NOT = { age < define:NCharacters|ADULT_AGE }
 		OR = {
 			has_role = agitator
-			this.interest_group = {
+			this.interest_group ?= {
 				OR = {
 					is_interest_group_type = ig_rural_folk
 					is_interest_group_type = ig_trade_unions
@@ -2154,7 +2154,7 @@

 		NOT = { age < define:NCharacters|ADULT_AGE }
 		OR = {
 			has_role = agitator
-			this.interest_group = {
+			this.interest_group ?= {
 				OR = {
 					is_interest_group_type = ig_rural_folk
 					is_interest_group_type = ig_trade_unions
@@ -2185,6 +2185,98 @@

 	}
 
 	value = 2
+}
+
+elder = {
+	type = skill
+	texture = "gfx/interface/icons/character_trait_icons/elder.dds"
+	character_modifier = {
+		character_popularity_add = 25
+	}
+
+	country_modifier = {
+		country_peasants_pol_str_mult = 0.15
+		country_farmers_pol_str_mult = 0.10
+	}
+
+	command_modifier = {
+		unit_supply_consumption_mult = -0.10
+		battle_offense_owned_province_mult = 0.10
+		battle_defense_owned_province_mult = 0.10
+	}
+
+	agitator_modifier = {
+		political_movement_pop_attraction_mult = 0.10
+	}
+
+	interest_group_modifier = {
+		interest_group_in_government_approval_add = 2
+		interest_group_in_opposition_approval_add = -2
+	}
+
+	country_modifier = {
+		country_prestige_mult = -0.05
+		country_infamy_decay_mult = -0.5
+		country_authority_add = 100
+	}
+
+	possible = {
+		NOT = { age < define:NCharacters|ADULT_AGE }
+		is_heir = no
+		is_ruler = no
+		home_country ?= {
+			OR = {
+				is_country_type = unrecognized
+				is_country_type = decentralized
+			}
+		}
+		OR = {
+			has_role = agitator
+			has_role = politician
+			AND = {
+				has_role = general
+				home_country ?= {
+					country_rank <= rank_value:unrecognized_power
+				}
+			}
+		}
+		OR = {
+			this.interest_group ?= { is_interest_group_type = ig_rural_folk }
+			AND = {
+				this.interest_group ?= { is_interest_group_type = ig_landowners }
+				home_country ?= {
+					country_rank <= rank_value:unrecognized_power
+				}
+			}
+			AND = {
+				this.interest_group ?= { is_interest_group_type = ig_devout }
+				culture = {
+					has_discrimination_trait_group = heritage_group_indigenous_american
+				}
+			}
+		}
+	}
+
+	weight = {
+		value = 2
+		if = {
+			limit = {
+				age > 45
+			}
+			multiply = 2
+		}
+		if = {
+			limit = {
+				age < 35
+			}
+			multiply = 0.5
+		}
+	}
+
+	replace = {
+	}
+
+	value = 1
 }
 
 # Executive Skills
```

## common/coat_of_arms/coat_of_arms/02_countries.txt
```diff
--- 1.9.8/common/coat_of_arms/coat_of_arms/02_countries.txt

+++ 1.10.6/common/coat_of_arms/coat_of_arms/02_countries.txt

@@ -2825,18 +2825,6 @@

 	# 1878 flag
 
 	pattern = "pattern_solid.tga"
-	color1 = "blue"
-	color2 = "yellow"
-
-	colored_emblem = {
-		texture = "ce_crescent_star_turkey.dds"
-		color1 = "yellow"
-		color2 = "yellow"
-		instance = { scale = { 0.66 0.66 } position = { 0.4 0.5 } }
-	}
-}
-BOS_subject = {
-	pattern = "pattern_solid.tga"
 	color1 = "green"
 	color2 = "yellow"
 
@@ -2844,7 +2832,28 @@

 		texture = "ce_crescent_star_turkey.dds"
 		color1 = "yellow"
 		color2 = "yellow"
+		instance = { scale = { 0.66 0.66 } position = { 0.4 0.5 } }
+	}
+}
+BOS_subject = {
+	pattern = "pattern_solid.tga"
+	color1 = "green"
+	color2 = "yellow"
+
+	colored_emblem = {
+		texture = "ce_crescent_star_turkey.dds"
+		color1 = "yellow"
+		color2 = "yellow"
 		instance = { scale = { 0.45 0.45 } position = { 0.75 0.5 } }
+	}
+}
+BOS_subject_aus = {
+	pattern = "pattern_solid.tga"
+	color1 = "red"
+
+	colored_emblem = {
+		texture = "ce_bicolor_bottom.dds"
+		color1 = "yellow"
 	}
 }
 
@@ -4047,6 +4056,47 @@

 		color1 = color3
 		color2 = color3
 		instance = { scale = { 1.0 0.25 } position = { 0.5 0.875 } }
+	}
+}
+BUL_absolute_monarchy = {
+	pattern = "pattern_solid.tga"
+	color1 = "white"
+
+	colored_emblem = {
+		texture = "ce_tricolor_horizontal.dds"
+		color1 = "green"
+		color2 = "red"
+	}
+	colored_emblem = {
+		texture = "ce_solid.dds"
+		color1 = "red"
+		color2 = "red"
+		instance = { scale = { 0.35 0.5 } position = { 0.15 0.25 } }
+	}
+	colored_emblem = {
+		texture = "ce_lion_rampant_crowned.dds"
+		color1 = "yellow"
+		color2 = "yellow"
+
+		instance = { scale = { 0.45 0.45 } position = { 0.17 0.25 } }
+	}
+}
+BUL_rome = {
+	pattern = "pattern_solid.tga"
+	color1 = "red_dark"
+	color2 = "yellow"
+
+	colored_emblem = {
+		texture = "ce_border_thin.dds"
+		color1 = color2
+	}
+
+	colored_emblem = {
+		texture = "ce_lion_rampant_crowned.dds"
+		color1 = color2
+		color2 = color2
+
+		instance = { scale = { 0.8 0.8 } position = { 0.5 0.5 } }
 	}
 }
 
@@ -5716,7 +5766,6 @@

 		instance = { scale = { 0.25 0.25 } position = { 0.5 0.5 } }
 	}
 }
-
 CRO = {
 	# default monarchy with crown
 	pattern = "pattern_solid.tga"
@@ -5766,6 +5815,30 @@

 		color2 = "red"
 		instance = { scale = { 1.225	0.8 } position = { 0.5 0.5 } }
 		mask = { 1 }
+	}
+}
+CRO_triple_monarchy = {
+	# default monarchy with crown
+	pattern = "pattern_solid.tga"
+	color1 = "red"
+	color2 = "white"
+	textured_emblem = {
+		texture = "te_crown_cut.dds"
+		instance = { scale = { 0.51 0.51 } position = { 0.5 0.305 } }
+	}
+	textured_emblem = {
+		texture = "te_coa_illyria.dds"
+		instance = { scale = { 0.55 0.55 } position = { 0.5 0.58 } }
+	}
+	colored_emblem = {
+		texture = "ce_tricolor_horizontal.dds"
+		color1 = "white"
+		color2 = "blue"
+	}
+	colored_emblem = {
+		texture = "ce_solid.dds"
+		instance = { scale = { 0.1 0.1 } position = { 0.5 0.38 } }
+		color1 = "blue"
 	}
 }
 CRO_subject = {
@@ -8393,12 +8466,34 @@

 
 GAL = { # Galicia (Halych)
 	pattern = "pattern_solid.tga"
-	color1 = "blue"
+	color1 = "azure"
 
 	colored_emblem = {
 		texture = "ce_bicolor_bottom.dds"
 		color1 = "red"
 		color2 = "red"
+	}
+}
+
+GAL_tricolor = { # Galicia (Halych)	- 1849-1890
+	pattern = "pattern_solid.tga"
+	color1 = "medium_blue"
+
+	colored_emblem = {
+		texture = "ce_tricolor_horizontal.dds"
+		color1 = "red"
+		color2 = "yellow"
+	}
+}
+
+GAL_white_and_red = { # Galicia (Halych) - 1890-1918
+	pattern = "pattern_solid.tga"
+	color1 = "red"
+
+	colored_emblem = {
+		texture = "ce_bicolor_bottom.dds"
+		color1 = "white"
+		color2 = "white"
 	}
 }
 
@@ -9014,7 +9109,7 @@

 	colored_emblem = {
 		texture = "ce_eagle_double_headed.dds"
 		color1 = "black"
-		color2 = "yellow_dark"
+		color2 = color2
 		color3 = "white"
 		instance = { scale = { @[uru_canton_height*0.9] @[uru_canton_height*0.9] } position = { @[third/2] 0.25 } }
 	}
@@ -9479,7 +9574,17 @@

 		color2 = "red"
 	}
 }
-HAI_absolute_monarchy = {
+HAI_empire = {
+	pattern = "pattern_solid.tga"
+	color1 = "black"
+
+	colored_emblem = {
+		texture = "ce_bicolor_right.dds"
+		color1 = "red"
+		color2 = "red"
+	}
+}
+HAI_monarchy = {
 	pattern = "pattern_solid.tga"
 	color1 = "blue"
```

## common/coat_of_arms/options/atlases.txt
```diff
--- 1.9.8/common/coat_of_arms/options/atlases.txt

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
--- 1.9.8/common/coat_of_arms/template_lists/coa_templates.txt

+++ 1.10.6/common/coat_of_arms/template_lists/coa_templates.txt

@@ -119,7 +119,7 @@

 				exists = scope:target
 				scope:target ?= {
 					any_primary_culture = {
-						has_discrimination_trait = christian
+						has_discrimination_trait = heritage_christian
 					}
 				}
 			}
@@ -136,10 +136,10 @@

 				exists = scope:target
 				scope:target ?= {
 					any_primary_culture = {
-						has_discrimination_trait = european_heritage
+						has_discrimination_trait_group = heritage_group_european
 					}
 					religion = {
-						has_discrimination_trait = christian
+						has_discrimination_trait = heritage_christian
 					}
 				}
 			}
@@ -175,7 +175,7 @@

 				exists = scope:target
 				scope:target ?= {
 					religion = {
-						has_discrimination_trait = christian
+						has_discrimination_trait = heritage_christian
 					}
 					OR = {
 					 	coa_def_italian_trigger = yes
@@ -215,7 +215,7 @@

 				scope:target ?= {
 					is_revolutionary = yes
 					OR = {
-						ig:ig_trade_unions = {
+						ig:ig_trade_unions ?= {
 							is_in_government = yes
 						}
 						any_interest_group = {
@@ -258,7 +258,7 @@

 				scope:target ?= {
 					is_revolutionary = yes
 					OR = {
-						ig:ig_trade_unions = {
+						ig:ig_trade_unions ?= {
 							is_in_government = yes
 						}
 						any_interest_group = {
@@ -282,7 +282,7 @@

 				exists = scope:target
 				scope:target ?= {
 					is_revolutionary = yes
-					ig:ig_armed_forces = {
+					ig:ig_armed_forces ?= {
 						is_in_government = yes
 					}
 				}
@@ -351,8 +351,8 @@

 			trigger = {
 				any_primary_culture = {
 					OR = {
-						has_discrimination_trait = european_heritage
-						has_discrimination_trait = central_asian_heritage
+						has_discrimination_trait_group = heritage_group_european
+						has_discrimination_trait_group = heritage_group_central_asian
 					}
 				}
 			}
@@ -367,9 +367,9 @@

 			trigger = {
 				any_primary_culture = {
 					OR = {
-						has_discrimination_trait = south_asian_heritage
-						has_discrimination_trait = southeast_asian_heritage
-						has_discrimination_trait = east_asian_heritage
+						has_discrimination_trait_group = heritage_group_south_asian
+						has_discrimination_trait_group = heritage_group_southeast_asian
+						has_discrimination_trait_group = heritage_group_east_asian
 					}
 				}
 			}
```

## common/coat_of_arms/template_lists/colored_emblem_lists.txt
```diff
--- 1.9.8/common/coat_of_arms/template_lists/colored_emblem_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/colored_emblem_lists.txt

@@ -134,7 +134,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 			}
 			10 = "ce_sun.dds"
@@ -235,7 +235,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 				coa_def_buddhist_trigger = no
 				coa_def_crescent_trigger = no
@@ -331,7 +331,7 @@

 			trigger = {
 				coa_def_monarchy_flag_trigger = yes
 				any_primary_culture = {
-					has_discrimination_trait = european_heritage
+					has_discrimination_trait_group = heritage_group_european
 				}
 			}
 			10 = "ce_crown_simple.dds"
@@ -660,7 +660,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 			}
 			10 = "ce_elephant_asia.dds"
@@ -725,7 +725,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 			}
 			5 = "ce_frame_circle_doted.dds"
@@ -796,7 +796,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 			}
 			100 = "ce_elephant_asia.dds"
@@ -873,7 +873,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 				coa_def_buddhist_trigger = no
 				coa_def_crescent_trigger = no
@@ -982,7 +982,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 				coa_def_crescent_trigger = no
 			}
@@ -1037,9 +1037,9 @@

 			trigger = {
 				any_primary_culture = {
 					OR = {
-						has_discrimination_trait = lusophone
-						has_discrimination_trait = hispanophone
-						has_discrimination_trait = francophone
+						has_discrimination_trait = language_lusophone
+						has_discrimination_trait = language_hispanophone
+						has_discrimination_trait = language_francophone
 					}
 				}
 			}
@@ -1048,7 +1048,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = hispanophone
+					has_discrimination_trait = language_hispanophone
 				}
 			}
 			50 = "ce_falange.dds"
@@ -1080,7 +1080,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = hispanophone
+					has_discrimination_trait = language_hispanophone
 				}
 			}
 			50 = "ce_falange.dds"
@@ -1089,9 +1089,9 @@

 			trigger = {
 				any_primary_culture = {
 					OR = {
-						has_discrimination_trait = lusophone
-						has_discrimination_trait = hispanophone
-						has_discrimination_trait = francophone
+						has_discrimination_trait = language_lusophone
+						has_discrimination_trait = language_hispanophone
+						has_discrimination_trait = language_francophone
 					}
 				}
 			}
```

## common/coat_of_arms/template_lists/color_lists.txt
```diff
--- 1.9.8/common/coat_of_arms/template_lists/color_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/color_lists.txt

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
```

## common/coat_of_arms/template_lists/pattern_lists.txt
```diff
--- 1.9.8/common/coat_of_arms/template_lists/pattern_lists.txt

+++ 1.10.6/common/coat_of_arms/template_lists/pattern_lists.txt

@@ -11,7 +11,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 				coa_def_crescent_trigger = yes
 			}
@@ -59,7 +59,7 @@

 		special_selection = {
 			trigger = {
 				any_primary_culture = {
-					has_discrimination_trait = south_asian_heritage
+					has_discrimination_trait_group = heritage_group_south_asian
 				}
 				coa_def_crescent_trigger = yes
 			}
```

## common/combat_unit_types/00_land_combat_unit_types.txt
```diff
--- 1.9.8/common/combat_unit_types/00_land_combat_unit_types.txt

+++ 1.10.6/common/combat_unit_types/00_land_combat_unit_types.txt

@@ -24,9 +24,16 @@

 
     combat_unit_image = {
         trigger = {
-            has_culture_graphics = decentralised_americas
+			has_culture_graphics = decentralised_americas
         }
         texture = "gfx/unit_illustrations/infantry_decentralised_americas_irregular.dds"
+    }
+
+    combat_unit_image = {
+        trigger = {
+            has_culture_graphics = polynesian
+        }
+        texture = "gfx/unit_illustrations/infantry_decentralised_polynesian_irregular.dds"
     }
 
     combat_unit_image = {
```

## common/company_charter_types/00_company_charter_types.txt
```diff
--- 1.9.8/common/company_charter_types/00_company_charter_types.txt

+++ 1.10.6/common/company_charter_types/00_company_charter_types.txt

@@ -142,6 +142,24 @@

 			is_company_type = company_moscow_irrigation_company
 			is_company_type = company_anglo_persian_oil
 		}
+		scope:target = {
+			NOT = {
+				any_scope_state = {
+					OR = {
+						is_homeland_of_country_cultures = root.owner
+						any_neighbouring_state = {
+							OR = {
+								is_homeland_of_country_cultures = root.owner
+								AND = {
+									owner = root.owner
+									is_incorporated = yes				
+								}
+							}
+						}
+					}
+				}
+			}
+		}		
 	}
 
 	ai_weight = {
```

## common/company_types/00_companies_africa.txt
```diff
--- 1.9.8/common/company_types/00_companies_africa.txt

+++ 1.10.6/common/company_types/00_companies_africa.txt

@@ -3,6 +3,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/misr.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_LOWER_EGYPT }
@@ -76,6 +78,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/egyptian_rail.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	building_types = {
@@ -135,6 +139,8 @@

 company_suez_company = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/suez_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
@@ -194,7 +200,7 @@

 	prosperity_modifier = {
 		state_trade_advantage_mult = 0.25
 		country_tax_income_add = 50000
-		country_max_companies_add = 1
+		country_free_charters_add = 1
 	}
 
 	ai_will_do = {
```

## common/company_types/00_companies_americas.txt
```diff
--- 1.9.8/common/company_types/00_companies_americas.txt

+++ 1.10.6/common/company_types/00_companies_americas.txt

@@ -771,6 +771,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/panama_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_PANAMA }
@@ -853,10 +855,10 @@

 	prosperity_modifier = {
 		state_trade_advantage_mult = 0.25
 		country_tax_income_add = 50000
-		country_max_companies_add = 1
-	}
-
-	ai_weight = {
-		value = 3 # Higher base value for flavored companies
-	}
-}
+		country_free_charters_add = 1
+	}
+
+	ai_weight = {
+		value = 3 # Higher base value for flavored companies
+	}
+}
```

## common/company_types/00_companies_asia.txt
```diff
--- 1.9.8/common/company_types/00_companies_asia.txt

+++ 1.10.6/common/company_types/00_companies_asia.txt

@@ -3,6 +3,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/gb_eic.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = yes
 
 	building_types = {
@@ -27,8 +29,8 @@

 	possible = {
 		c:GBR ?= this
 		OR = {
-			has_law = law_type:law_mercantilism
-			has_law = law_type:law_protectionism
+			has_law_or_variant = law_type:law_mercantilism
+			has_law_or_variant = law_type:law_protectionism
 		}
 		any_scope_state = {
 			OR = {
@@ -57,8 +59,8 @@

 	ai_will_do = {
 		c:GBR ?= this
 		OR = {
-			has_law = law_type:law_mercantilism
-			has_law = law_type:law_protectionism
+			has_law_or_variant = law_type:law_mercantilism
+			has_law_or_variant = law_type:law_protectionism
 		}
 		any_scope_state = {
 			OR = {
@@ -120,6 +122,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/imperial_arsenal.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_EASTERN_THRACE }
@@ -343,6 +347,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/chemins_de_fer_orientaux.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_EASTERN_THRACE }
@@ -416,6 +422,8 @@

 company_great_indian_railway = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/india_great_indian_peninsula_railway.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
```

## common/company_types/00_companies_austria_hungary.txt
```diff
--- 1.9.8/common/company_types/00_companies_austria_hungary.txt

+++ 1.10.6/common/company_types/00_companies_austria_hungary.txt

@@ -100,6 +100,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/mavag.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_CENTRAL_HUNGARY }
```

## common/company_types/00_companies_china.txt
```diff
--- 1.9.8/common/company_types/00_companies_china.txt

+++ 1.10.6/common/company_types/00_companies_china.txt

@@ -87,6 +87,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/chinese_hanyang_arsenal.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_EASTERN_HUBEI }
@@ -168,6 +170,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/chinese_foochow_arsenal.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_FUJIAN }
```

## common/company_types/00_companies_cots.txt
```diff
--- 1.9.8/common/company_types/00_companies_cots.txt

+++ 1.10.6/common/company_types/00_companies_cots.txt

@@ -482,6 +482,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/argentina_centro_vitivinicola_nacional.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_rice.dds"
 
+	category = shopkeeper_owned
+
 	building_types = {
 		building_vineyard_plantation
 	}
```

## common/company_types/00_companies_europe.txt
```diff
--- 1.9.8/common/company_types/00_companies_europe.txt

+++ 1.10.6/common/company_types/00_companies_europe.txt

@@ -2,6 +2,8 @@

 company_ccci = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/ccci.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
+
+	category = aristocrat_owned
 
 	flavored_company = yes
 
@@ -632,6 +634,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/lkab.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_mining.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_NORRLAND }
@@ -978,6 +982,7 @@

 
 	prosperity_modifier = {
 		building_wheat_farm_throughput_add = 0.2
+		building_rye_farm_throughput_add = 0.2
 	}
 
 	ai_will_do = {
@@ -1099,6 +1104,8 @@

 company_mozambique_company = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/mozambique_companhia_de_mocambique.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
@@ -1521,7 +1528,7 @@

 
 	flavored_company = yes
 
-	preferred_headquarters = { STATE_NORTHERN_SERBIA }
+	preferred_headquarters = { STATE_WESTERN_SERBIA }
 
 	building_types = {
 		building_arms_industry
@@ -1550,7 +1557,7 @@

 	attainable = {
 		hidden_trigger = { # Hide attainable if it's always fulfilled by possible
 			any_scope_state = {
-				state_region = s:STATE_NORTHERN_SERBIA
+				state_region = s:STATE_WESTERN_SERBIA
 			}
 		}
 	}
@@ -1558,7 +1565,7 @@

 	possible = {
 		has_technology_researched = gunsmithing
 		any_scope_state = {
-			state_region = s:STATE_NORTHERN_SERBIA
+			state_region = s:STATE_WESTERN_SERBIA
 			is_incorporated = yes
 			any_scope_building = {
 				is_building_type = building_arms_industry
@@ -1575,7 +1582,7 @@

 	ai_will_do = {
 		has_technology_researched = gunsmithing
 		any_scope_state = {
-			state_region = s:STATE_NORTHERN_SERBIA
+			state_region = s:STATE_WESTERN_SERBIA
 			is_incorporated = yes
 		}
 	}
@@ -1584,7 +1591,7 @@

 		building_arms_industry = {
 			level = 5
 			state_trigger = {
-				state_region = s:STATE_NORTHERN_SERBIA
+				state_region = s:STATE_WESTERN_SERBIA
 			}
 		}
 	}
@@ -1764,6 +1771,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/romania_cfr.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	building_types = {
```

## common/company_types/00_companies_france.txt
```diff
--- 1.9.8/common/company_types/00_companies_france.txt

+++ 1.10.6/common/company_types/00_companies_france.txt

@@ -224,6 +224,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/france_cgv.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_rice.dds"
 
+	category = shopkeeper_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_CHAMPAGNE }
```

## common/company_types/00_companies_germany.txt
```diff
--- 1.9.8/common/company_types/00_companies_germany.txt

+++ 1.10.6/common/company_types/00_companies_germany.txt

@@ -355,6 +355,8 @@

 company_prussian_state_railways = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/german_kpev.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
```

## common/company_types/00_companies_ip2.txt
```diff
--- 1.9.8/common/company_types/00_companies_ip2.txt

+++ 1.10.6/common/company_types/00_companies_ip2.txt

@@ -148,6 +148,8 @@

 company_david_sassoon = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/ip2_david_sasson_and_co.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
+
+	category = shopkeeper_owned
 
 	flavored_company = yes
 
```

## common/company_types/00_companies_italy.txt
```diff
--- 1.9.8/common/company_types/00_companies_italy.txt

+++ 1.10.6/common/company_types/00_companies_italy.txt

@@ -178,6 +178,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/ricordi.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_corn.dds"
 
+	category = academic_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_LOMBARDY }
```

## common/company_types/00_companies_japan.txt
```diff
--- 1.9.8/common/company_types/00_companies_japan.txt

+++ 1.10.6/common/company_types/00_companies_japan.txt

@@ -87,6 +87,8 @@

 company_mantetsu = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/japanese_mantetsu.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
```

## common/company_types/00_companies_mp1.txt
```diff
--- 1.9.8/common/company_types/00_companies_mp1.txt

+++ 1.10.6/common/company_types/00_companies_mp1.txt

@@ -150,6 +150,8 @@

 company_konigliche_porzellan_manufaktur_meissen = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/company_konigliche_porzellan_manufaktur_meissen.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
@@ -315,6 +317,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/company_russian_american_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_harbor_shipbuilding.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	building_types = {
@@ -342,7 +346,7 @@

 	potential = {
 		has_interest_marker_in_region = region_pacific_coast
 		any_primary_culture = {
-			has_discrimination_trait = east_slavic
+			has_discrimination_trait = heritage_east_slavic
 		}
 	}
 
@@ -433,6 +437,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/company_maison_worth.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
 
+	category = shopkeeper_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_ILE_DE_FRANCE }
@@ -1412,6 +1418,8 @@

 company_lanfang_kongsi = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/company_lanfang_kongsi.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_mining.dds"
+
+	category = shopkeeper_owned
 
 	flavored_company = yes
 
@@ -1495,6 +1503,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/company_paradox.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
 
+	category = academic_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_SVEALAND }
```

## common/company_types/00_companies_russia.txt
```diff
--- 1.9.8/common/company_types/00_companies_russia.txt

+++ 1.10.6/common/company_types/00_companies_russia.txt

@@ -3,6 +3,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/russian_vodka_monopoly.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_wheat.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_INGRIA STATE_MOSCOW }
@@ -26,7 +28,7 @@

 	}
 
 	possible = {
-		NOT = { has_law = law_type:law_laissez_faire }
+		NOT = { has_law_or_variant = law_type:law_laissez_faire }
 		any_scope_state = {
 			is_incorporated = yes
 			any_scope_building = {
@@ -41,7 +43,7 @@

 	}
 
 	ai_will_do = {
-		NOT = { has_law = law_type:law_laissez_faire }
+		NOT = { has_law_or_variant = law_type:law_laissez_faire }
 		any_scope_state = {
 			OR = {
 				state_region = s:STATE_INGRIA
@@ -239,6 +241,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/russian_izhevsk_arms_plant.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_PERM }
```

## common/company_types/00_companies_soi.txt
```diff
--- 1.9.8/common/company_types/00_companies_soi.txt

+++ 1.10.6/common/company_types/00_companies_soi.txt

@@ -81,6 +81,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/trans_iranian_railway.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	building_types = {
@@ -151,6 +153,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/tashkent_railroad.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_railways.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_FERGANA }
@@ -300,6 +304,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_colonial_plantations_2.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufactering_light.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_BALKH }
@@ -365,6 +371,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_colonial_plantations_1.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_ISFAHAN }
@@ -592,6 +600,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/hanseong_jeongi_hoesa.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_heavy.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_SEOUL }
@@ -731,6 +741,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/historical_persshelk.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	building_types = {
@@ -812,6 +824,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/historical_perskhlopok.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	building_types = {
@@ -892,6 +906,8 @@

 company_moscow_irrigation_company = {
 	icon = "gfx/interface/icons/company_icons/historical_company_icons/historical_moscow_irrigation_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
+
+	category = bureaucrat_owned
 
 	flavored_company = yes
 
@@ -1378,6 +1394,8 @@

 	icon = "gfx/interface/icons/company_icons/historical_company_icons/national_iranian_oil_company.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_oil_drills.dds"
 
+	category = bureaucrat_owned
+
 	flavored_company = yes
 
 	preferred_headquarters = { STATE_KHUZESTAN }
```

## common/company_types/00_companies_usa.txt
```diff
--- 1.9.8/common/company_types/00_companies_usa.txt

+++ 1.10.6/common/company_types/00_companies_usa.txt

@@ -104,7 +104,7 @@

 				level >= 5
 			}
 		}
-		any_scope_state = {
+		any_state = {
 			custom_tooltip = {
 				text = company_united_fruit_possible_tt
 				OR = {
```

## common/company_types/99_basic_companies.txt
```diff
--- 1.9.8/common/company_types/99_basic_companies.txt

+++ 1.10.6/common/company_types/99_basic_companies.txt

@@ -1,6 +1,8 @@

 ﻿company_basic_agriculture_1 = {
 	icon = "gfx/interface/icons/company_icons/company_basic_agriculture_1.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_wheat.dds"
+
+	category = aristocrat_owned
 
 	flavored_company = no
 
@@ -67,6 +69,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_agriculture_2.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_rice.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = no
 
 	uses_dynamic_naming = yes
@@ -115,6 +119,7 @@

 
 	prosperity_modifier = {
 		building_livestock_ranch_throughput_add = 0.1
+		building_food_industry_throughput_add = 0.1
 	}
 
 	ai_will_do = {
@@ -134,6 +139,9 @@

 company_basic_fabrics = {
 	icon = "gfx/interface/icons/company_icons/basic_fabrics.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
+
+
+	category = aristocrat_owned
 
 	flavored_company = no
 
@@ -200,6 +208,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_colonial_plantations_1.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = no
 
 	uses_dynamic_naming = yes
@@ -244,7 +254,7 @@

 	}
 
 	prosperity_modifier = {
-		state_radicals_from_political_movements_mult = -0.05
+		state_radicals_from_political_movements_mult = -0.1
 	}
 
 	ai_will_do = {
@@ -264,6 +274,8 @@

 
 	icon = "gfx/interface/icons/company_icons/basic_colonial_plantations_2.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
+
+	category = aristocrat_owned
 
 	flavored_company = no
 
@@ -332,6 +344,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_silk_and_dye.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = no
 
 	uses_dynamic_naming = yes
@@ -367,6 +381,7 @@

 
 	prosperity_modifier = {
 		country_influence_mult = 0.1
+		building_textile_mills_throughput_add = 0.1
 	}
 
 	ai_will_do = {
@@ -385,6 +400,8 @@

 company_basic_wine_and_fruit = {
 	icon = "gfx/interface/icons/company_icons/basic_wine_and_fruit.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_plantation.dds"
+
+	category = aristocrat_owned
 
 	flavored_company = no
 
@@ -508,6 +525,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_forestry.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_farm_corn.dds"
 
+	category = aristocrat_owned
+
 	flavored_company = no
 
 	uses_dynamic_naming = yes
@@ -544,8 +563,8 @@

 	}
 
 	prosperity_modifier = {
-		state_infrastructure_from_population_add = 1
-		state_infrastructure_from_population_max_add = 20
+		state_infrastructure_from_population_add = 0.7
+		state_infrastructure_from_population_max_add = 15
 	}
 
 	ai_will_do = {
@@ -699,6 +718,7 @@

 
 	prosperity_modifier = {
 		building_steel_mills_throughput_add = 0.1
+		state_pollution_reduction_health_mult = 0.05
 	}
 
 	ai_will_do = {
@@ -773,6 +793,8 @@

 company_basic_food = {
 	icon = "gfx/interface/icons/company_icons/basic_food.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufacturing_light.dds"
+
+	category = aristocrat_owned
 
 	flavored_company = no
 
@@ -945,7 +967,7 @@

 	}
 
 	prosperity_modifier = {
-		state_loyalists_from_political_movements_mult = 0.1
+		state_loyalists_from_political_movements_mult = 0.075
 	}
 
 	ai_will_do = {
@@ -1109,7 +1131,6 @@

 
 	extension_building_types = {
 		building_steel_mills
-		building_iron_mine
 	}
 
 	possible_prestige_goods = {
@@ -1194,7 +1215,7 @@

 	}
 
 	prosperity_modifier = {
-		unit_navy_offense_mult = 0.05
+		unit_navy_offense_mult = 0.1
 	}
 
 	ai_will_do = {
@@ -1263,6 +1284,7 @@

 
 	prosperity_modifier = {
 		unit_supply_consumption_mult = -0.05
+		building_chemical_plants_throughput_add = 0.1
 	}
 
 	ai_will_do = {
@@ -1507,6 +1529,7 @@

 
 	prosperity_modifier = {
 		unit_army_offense_mult = 0.05
+		unit_army_defense_mult = 0.05
 	}
 
 	ai_will_do = {
@@ -1527,6 +1550,8 @@

 	icon = "gfx/interface/icons/company_icons/basic_construction.dds"
 	background = "gfx/interface/icons/company_icons/company_backgrounds/comp_illu_manufactering_light.dds"
 
+	category = bureaucrat_owned
+
 	building_types = {
 		building_steel_mills
 		building_tooling_workshops
```

## common/country_creation/00_releasable_countries.txt
```diff
--- 1.9.8/common/country_creation/00_releasable_countries.txt

+++ 1.10.6/common/country_creation/00_releasable_countries.txt

@@ -319,7 +319,7 @@

 }
 
 POL = {
-	use_culture_states = yes
+	states = { STATE_MAZOVIA STATE_GREATER_POLAND STATE_LESSER_POLAND STATE_WEST_GALICIA STATE_POSEN STATE_WEST_PRUSSIA STATE_UPPER_SILESIA }
 
 	required_num_states = 3
 
@@ -335,7 +335,9 @@

 }
 
 GAL = {
-	states = { STATE_EAST_GALICIA STATE_WEST_GALICIA }
+	states = { STATE_EAST_GALICIA STATE_WEST_GALICIA STATE_BUKOVINA }
+
+	required_num_states = 2
 
 	ai_will_do = { always = no }
 }
@@ -357,7 +359,9 @@

 }
 
 BOH = {
-	states = { STATE_BOHEMIA STATE_MORAVIA }
+	states = { STATE_BOHEMIA STATE_MORAVIA STATE_UPPER_SILESIA }
+
+	required_num_states = 2
 
 	ai_will_do = { always = no }
 }
@@ -448,7 +452,8 @@

 		STATE_POMERANIA
 		STATE_WEST_PRUSSIA
 		STATE_EAST_PRUSSIA
-		STATE_SILESIA
+		STATE_LOWER_SILESIA
+		STATE_UPPER_SILESIA
 		STATE_POSEN
 	}
 
@@ -933,7 +938,11 @@

 }
 
 BUL = {
-	use_culture_states = yes
+	states = {
+		STATE_BULGARIA
+		STATE_NORTHERN_THRACE
+		STATE_DOBRUDJA
+	}
 
 	ai_will_do = { always = no }
 }
@@ -1092,6 +1101,9 @@

 	states = {
 		STATE_NORTH_CAUCASUS
 	}
+	possible = {
+		has_technology_researched = pan-nationalism
+	}
 	ai_will_do = { always = no }
 }
 
@@ -1188,7 +1200,20 @@

 }
 
 YUG = {
-	use_culture_states = yes
+	states = {
+		STATE_WESTERN_SERBIA
+		STATE_EASTERN_SERBIA
+		STATE_KOSOVO
+		STATE_SKOPIA
+		STATE_DELVIDEK
+		STATE_MONTENEGRO
+		STATE_BOSNIA
+		STATE_SLAVONIA
+		STATE_DALMATIA
+		STATE_CROATIA
+		STATE_SLOVENIA
+		STATE_ISTRIA
+	}
 
 	required_num_states = 3
 
@@ -1462,7 +1487,7 @@

 }
 
 LUX = {
-	provinces = { x5180A0 }
+	provinces = { x5180A0 xD001A0}
 	ai_will_do = { always = no }
 }
 
@@ -1580,7 +1605,12 @@

 }
 
 SER = {
-	use_culture_states = yes
+	states = {
+		STATE_WESTERN_SERBIA
+		STATE_EASTERN_SERBIA
+		STATE_KOSOVO
+		STATE_MONTENEGRO
+	}
 	ai_will_do = { always = no }
 }
 
@@ -2288,9 +2318,7 @@

 }
 
 CHC = {
-	states = {
-		STATE_NORTH_CAUCASUS
-	}
+	provinces = { x9A6A44 x5C32EA x676C0E x27E9C3 xDA8EF4 x019041 }
 	ai_will_do = { always = no }
 }
 
@@ -2304,6 +2332,7 @@

 	states = {
 		STATE_MOSUL
 		STATE_DEIR_EZ_ZOR
+		STATE_DIYARBAKIR
 	}
 	possible = {
 		has_technology_researched = nationalism
@@ -2848,6 +2877,50 @@

 	ai_will_do = { always = no }
 }
 
+ZAN = {
+	states = {
+		STATE_ZANZIBAR
+	}
+
+	possible = {
+		hidden_trigger = {
+			NOT = { has_journal_entry = je_splitting_oman }
+		}
+	}
+
+	ai_will_do = { always = no }
+}
+
+QWR = { # Qwara
+	provinces = { xC19466 xA2BCF9 x7E83AE x61A2A3 xEFA8BC }
+	ai_will_do = { always = no }
+}
+
+TGR = { # Tigray
+	provinces = { x793499 x81DDA7 xB1B90E x5B5305 xF090A0 x28FE62 xA3CD68 x962CFC xDF15B2 x68239C x57AA00 x5CAB2B x1539E2 x1A5869 }
+	ai_will_do = { always = no }
+}
+
+WLO = { # Wello
+	provinces = { x4A8BE1 xDF37BE x6BA88A xC040E0 xBB012E xC00F88 x5EF353 xCA393F xAFF2F2 x3E9959 x079D31 x82A9D3 x7A0E0D x5A5824 x61A090 }
+	ai_will_do = { always = no }
+}
+
+BGM = { # Begemder
+	provinces = { xC19466 x0DED25 xDF2090 x536ACF xB87731 x61A2A3 xEFA8BC x7E83AE xA2BCF9  }
+	ai_will_do = { always = no }
+}
+
+GJM = { # Gojjam
+	provinces = { x7152F3 x2F3AE3 x652B36 xB969A7 x6F31A5 x3BE1BE xE06640 x931306 x251691 xDA7922 x489309 xA50EE3 xD7E040 }
+	ai_will_do = { always = no }
+}
+
+MPH = { # Muang Phuan
+	provinces = { x2DE84E x8BFF1F x0B160B x1957E0 xB0B020 }
+	ai_will_do = { always = no }
+}
+
 ALK = {
 	states = {
 		STATE_ALASKA
@@ -2855,3 +2928,31 @@

 
 	ai_will_do = { always = no }
 }
+
+BNT = {
+	states = {
+		STATE_DELVIDEK
+		STATE_BANAT
+	}
+
+	ai_will_do = { always = no }
+}
+
+TRH = { # Turkestan
+	states = {
+		STATE_FERGANA
+		STATE_UZBEKIA
+		STATE_KIRGHIZIA
```

## common/country_definitions/00_countries.txt
```diff
--- 1.9.8/common/country_definitions/00_countries.txt

+++ 1.10.6/common/country_definitions/00_countries.txt

@@ -99,6 +99,10 @@

 
 	cultures = { south_german }
 	capital = STATE_AUSTRIA
+
+	primary_unit_color = { 211 220 240 }
+	secondary_unit_color  = { 94 120 165 }
+	tertiary_unit_color = { 20 20 20 }
 }
 
 USA = {
@@ -215,14 +219,14 @@

 }
 
 KUK = {
-	color = { 124 40 30 }
+	color = { 190 90 95 }
 
 	country_type = recognized
 
 	tier = empire
 
 	capital = STATE_CENTRAL_HUNGARY
-	cultures = { hungarian romanian croat czech slovak slovene }
+	cultures = { south_german hungarian romanian croat czech slovak slovene }
 }
 
 DEN = {
@@ -821,6 +825,10 @@

 
 	cultures = { hungarian }
 	capital = STATE_CENTRAL_HUNGARY
+
+	primary_unit_color = { 170 117 83 }
+	secondary_unit_color  = { 198 196 207 }
+	tertiary_unit_color = { 20 20 20 }
 }
 
 LIT = {
@@ -863,7 +871,7 @@

 
 	tier = principality
 
-	cultures = { ukrainian polish }
+	cultures = { polish ukrainian }
 	capital = STATE_EAST_GALICIA
 }
 
@@ -875,7 +883,7 @@

 	tier = principality
 
 	cultures = { slovak }
-	capital = STATE_WEST_SLOVAKIA
+	capital = STATE_SLOVAKIA
 }
 
 SWI = {
@@ -897,7 +905,7 @@

 
 	tier = principality
 
-	cultures = { szekely romanian }
+	cultures = { szekely hungarian romanian south_german }
 	capital = STATE_SOUTHERN_TRANSYLVANIA
 }
 
@@ -955,7 +963,7 @@

 	tier = kingdom
 
 	cultures = { bulgarian }
-	capital = STATE_NORTHERN_THRACE
+	capital = STATE_BULGARIA
 }
 
 CRE = {
@@ -971,7 +979,7 @@

 }
 
 CRO = {
-	color = { 174  227  95 }
+	color = { 255  126  242 }
 
 	country_type = recognized
 
@@ -1062,7 +1070,7 @@

 	tier = kingdom
 
 	cultures = { serb }
-	capital = STATE_NORTHERN_SERBIA
+	capital = STATE_WESTERN_SERBIA
 }
 
 SLO = {
@@ -1101,14 +1109,14 @@

 }
 
 YUG = {
-	color = { 37 128 174 }
+	color = { 50 60 100 }
 
 	country_type = recognized
 
 	tier = empire
 
-	capital = STATE_NORTHERN_SERBIA
-	cultures = { serb croat slovene bosniak }
+	capital = STATE_WESTERN_SERBIA
+	cultures = { serb croat slovene bosniak bulgarian }
 }
 
 ABU = {
@@ -1282,7 +1290,7 @@

 	tier = principality
 
 	cultures = { bedouin }
-	religion = shiite
+	religion = ibadi
 	capital = STATE_OMAN
 	is_named_from_capital = yes
 }
@@ -1810,7 +1818,7 @@

 	religion = confucian
 
 	cultures = { vietnamese }
-	capital = STATE_TONKIN
+	capital = STATE_ANNAM
 }
 
 JAV = {
@@ -4084,7 +4092,7 @@

 
 	country_type = recognized
 
-	tier = principality
+	tier = grand_principality
 
 	cultures = { tajik }
 	capital = STATE_TAJIKISTAN
@@ -4095,7 +4103,7 @@

 
 	country_type = recognized
 
-	tier = principality
+	tier = grand_principality
 
 	cultures = { uzbek }
 	capital = STATE_FERGANA
@@ -4106,7 +4114,7 @@

 
 	country_type = recognized
 
-	tier = principality
+	tier = grand_principality
 
 	cultures = { kirgiz }
 	capital = STATE_KIRGHIZIA
@@ -5005,3 +5013,66 @@

 	cultures = { panjabi sindi }
 	capital = STATE_PUNJAB
 }
+
+MPH = {
+	color = { 111 3 252 }
+
+	country_type = unrecognized
+
+	tier = principality
+
+	cultures = { lao }
+	capital = STATE_LAOS
+}
+
+KLO = {
+	color = { 3 165 252 }
+
+	country_type = decentralized
+
+	religion = animist
+
+	tier = principality
+
+	cultures = { khmer }
+	capital = STATE_CAMBODIA
+}
+
+DGR = {
+	color = { 235 222 52 }
+
+	country_type = decentralized
+
+	religion = animist
+
+	tier = principality
+
+	cultures = { champa }
+	capital = STATE_ANNAM
+}
+
```

## common/country_definitions/01_africa.txt
```diff
--- 1.9.8/common/country_definitions/01_africa.txt

+++ 1.10.6/common/country_definitions/01_africa.txt

@@ -395,14 +395,14 @@

 	capital = STATE_CONGO_ORIENTALE
 }
 
-NYM = {
+NYM = {	# Unymanwezi. Nyamwezi is the name of the people, the U- prefix turns it into the name of a land
 	color = { 164 125 26 }
 
 	country_type = decentralized
 
 	tier = principality
 
-	cultures = { unyamwezi }
+	cultures = { nyamwezi }
 	capital = STATE_TANGANYIKA
 }
 
@@ -598,7 +598,7 @@

 ACH = {
 	color = { 166 225 217 }
 
-	country_type = unrecognized
+	country_type = decentralized
 
 	tier = principality
 
@@ -844,7 +844,7 @@

 
 	tier = principality
 
-	cultures = { afar tigray }
+	cultures = { afar }
 	capital = STATE_GONDER
 }
 
@@ -866,12 +866,46 @@

 
 	tier = principality
 
-	cultures = { somali amhara }
+	cultures = { amhara }
+	religion = sunni
 	capital = STATE_OROMIA
 }
 
 BRN = {
 	color = { 236 236 104 }
+	country_type = decentralized
+
+	tier = principality
+
+	cultures = { oromo }
+	religion = sunni
+	capital = STATE_AMHARA
+}
+
+KFA = {
+	color = { 150 0 25 }
+	country_type = unrecognized
+
+	tier = principality
+
+	cultures = { sidama oromo }
+	religion = oriental_orthodox
+	capital = STATE_AMHARA
+}
+
+SDM = {
+	color = { 83 65 167 }
+	country_type = unrecognized
+
+	tier = principality
+
+	cultures = { sidama }
+	religion = oriental_orthodox
+	capital = STATE_AMHARA
+}
+
+WLG = {
+	color = { 126 208 222 }
 	country_type = unrecognized
 
 	tier = principality
@@ -880,36 +914,6 @@

 	capital = STATE_AMHARA
 }
 
-KFA = {
-	color = { 150 0 25 }
-	country_type = unrecognized
-
-	tier = principality
-
-	cultures = { sidama oromo }
-	capital = STATE_AMHARA
-}
-
-SDM = {
-	color = { 83 65 167 }
-	country_type = unrecognized
-
-	tier = principality
-
-	cultures = { sidama oromo }
-	capital = STATE_AMHARA
-}
-
-WLG = {
-	color = { 126 208 222 }
-	country_type = unrecognized
-
-	tier = principality
-
-	cultures = { oromo }
-	capital = STATE_AMHARA
-}
-
 TGR = {
 	color = { 167 218 207 }
 	country_type = unrecognized
@@ -926,7 +930,7 @@

 
 	tier = principality
 
-	cultures = { amhara oromo }
+	cultures = { amhara }
 	capital = STATE_AMHARA
 }
 
@@ -1416,7 +1420,7 @@

 	capital = STATE_BLUE_NILE
 }
 
-SKM = { # Sukuma
+SKM = { # Usukuma. Sukuma is the name of the people, the U- prefix turns it into the name of a land
 	color = { 101 122 158 }
 
 	country_type = decentralized
@@ -1617,3 +1621,187 @@

 	cultures = { maghrebi berber bidan }
 	capital = STATE_TUNISIA
 }
+
+WTU = { # Witu/Wituland/Sultanate of Pate in exile
+	color = { 255 164 7 }
+
+	country_type = unrecognized
+
+	tier = principality
+
+	cultures = { swahili }
+	capital = STATE_KENYA
+}
+
+MBS = { # Mombasa
+	color = { 127 177 72 }
+
+	country_type = unrecognized
+
+	tier = principality
+
+	cultures = { swahili }
+	religion = ibadi			# the Mazrui were Ibadis /until/ the Busaidi conquest of Mombasa in 1837
+	capital = STATE_KENYA
+	is_named_from_capital = yes
+}
+
+AJR = { # Ajuran, also spelled Ajuuraan
+	color = { 124 128 93 }
+
+	country_type = decentralized
+
+	tier = principality
+
+	cultures = { somali }
+	religion = sunni
+	capital = STATE_KENYA
+}
+
+AUL = { # Aulihan, also sometimes spelled Awlihan
+	color = { 196 227 240 }
+
+	country_type = decentralized
+
+	tier = principality
+
+	cultures = { somali }
+	religion = sunni
+	capital = STATE_KENYA
+}
+
+MJK = { # Mijikenda
+	color = { 144 33 155 }
+
+	country_type = decentralized
+
+	tier = principality
+
```

## common/country_formation/00_formable_countries.txt
```diff
--- 1.9.8/common/country_formation/00_formable_countries.txt

+++ 1.10.6/common/country_formation/00_formable_countries.txt

@@ -129,7 +129,11 @@

 	ai_will_do = { always = yes }
 
 	possible = {
-		has_law = law_type:law_monarchy
+		has_law_or_variant = law_type:law_monarchy
+		custom_tooltip = {
+			text = byzantium_button_check_tt
+			has_variable = embrace_ambitious_agenda_var # from greece.2.a, associated with je_greek_nationalism
+		}
 		NOT = { has_game_rule = plausible_formable_nations }
 	}
 }
@@ -160,7 +164,8 @@

 		STATE_POMERANIA
 		STATE_WEST_PRUSSIA
 		STATE_EAST_PRUSSIA
-		STATE_SILESIA
+		STATE_LOWER_SILESIA
+		STATE_UPPER_SILESIA
 		STATE_POSEN
 	}
 
@@ -178,9 +183,14 @@

 }
 
 ETH = {
-	use_culture_states = yes
-
-	required_states_fraction = 0.50
+	states = {
+		STATE_AMHARA
+		STATE_GONDER
+		STATE_OROMIA
+		# intentionally omitting STATE_ERITREA
+	}
+
+	required_states_fraction = 0.33 # just unifying Gonder would suffice
 
 	ai_will_do = { always = yes }
 }
@@ -251,13 +261,16 @@

 KUK = {
 	use_culture_states = yes
 
-	required_states_fraction = 0.9
-
-	ai_will_do = { always = yes }
-
-	possible = {
-		has_technology_researched = pan-nationalism
-		has_law = law_type:law_multicultural
+	required_states_fraction = 0.75
+
+	ai_will_do = { always = yes }
+
+	possible = {
+		has_technology_researched = pan-nationalism
+		OR = {
+			has_law_or_variant = law_type:law_multicultural
+			has_law_or_variant = law_type:law_subjecthood
+		}
 	}
 }
 
@@ -277,16 +290,28 @@

 	ai_will_do = { always = yes }
 
 	possible = {
-		has_law = law_type:law_slavery_banned
+		has_law_or_variant = law_type:law_slavery_banned
 	}
 }
 
 CZH = {
-	use_culture_states = yes
-
-	required_states_fraction = 1
-
-	ai_will_do = { always = yes }
+	STATES = {
+		STATE_BOHEMIA
+		STATE_MORAVIA
+		STATE_SLOVAKIA
+		STATE_RUTHENIA
+	}
+
+	required_states_fraction = 0.75
+
+	ai_will_do = { always = yes }
+
+	possible = {
+		NOR = {
+			c:AUS ?= this
+			c:KUK ?= this
+		}
+	}
 }
 
 CAN = {
@@ -314,11 +339,27 @@

 }
 
 POL = {
-	use_culture_states = yes
+	states = {
+		STATE_GREATER_POLAND
+		STATE_MAZOVIA
+		STATE_LESSER_POLAND
+		STATE_WEST_GALICIA
+		STATE_EAST_GALICIA
+		STATE_UPPER_SILESIA
+		STATE_WEST_PRUSSIA
+		STATE_POSEN
+	}
 
 	required_states_fraction = 0.55
 
 	ai_will_do = { always = yes }
+
+	possible = {
+		NOR = {
+			c:AUS ?= this
+			c:KUK ?= this
+		}
+	}
 }
 
 ROM = {
@@ -327,6 +368,13 @@

 	required_states_fraction = 0.375 # Romania has 8 possible homeland states total, 3 are required.
 
 	ai_will_do = { always = yes }
+
+	possible = {
+		NOR = {
+			c:AUS ?= this
+			c:KUK ?= this
+		}
+	}
 }
 
 ARA = {
@@ -397,9 +445,11 @@

 BLH = {
 	states = {
 		STATE_BALUCHISTAN
-	}
-
-	required_states_fraction = 0.75
+		STATE_NORTHERN_BALUCHISTAN
+		STATE_SISTAN
+	}
+
+	required_states_fraction = 0.33
 	ai_will_do = { always = yes }
 
 	possible = {
@@ -447,14 +497,6 @@

 	ai_will_do = { always = yes }
 }
 
-YUG = {
-	use_culture_states = yes
-
-	required_states_fraction = 0.75
-
-	ai_will_do = { always = yes }
-}
-
 SAF = {
 	states = {
 		STATE_NORTHERN_CAPE
@@ -466,9 +508,26 @@

 }
 
 TRH = {
-	use_culture_states = yes
-
-	required_states_fraction = 0.5
+	states = {
+		STATE_FERGANA
+		STATE_UZBEKIA
+		STATE_KIRGHIZIA
+		STATE_KHIVA
+		STATE_MERZ
+		STATE_BALKH
+		STATE_TAJIKISTAN
+		STATE_TURKMENIA
+		STATE_SYRDARYA
+		STATE_JETISY
+		STATE_TIANSHAN
+		STATE_DZUNGARIA
+		STATE_SEMIRECHE
+		STATE_AKMOLINSK
+		STATE_AKTOBE
+		STATE_URALSK
+	}
```

## common/country_formation/00_major_formables.txt
```diff
--- 1.9.8/common/country_formation/00_major_formables.txt

+++ 1.10.6/common/country_formation/00_major_formables.txt

@@ -6,7 +6,7 @@

 	unification_play = dp_unify_germany
 	leadership_play = dp_leadership_germany
 
-	required_states_fraction = 0.75
+	required_states_fraction = 0.73
 
 	ai_will_do = { has_technology_researched = nationalism }
 
@@ -24,11 +24,28 @@

 				exists = c:RHN
 			}
 		}
-	}
-	
+		custom_tooltip = {
+			text = no_dual_or_triple_monarchy_tt
+			NOR = {
+				has_government_type = gov_dual_monarchy
+				has_government_type = gov_triple_monarchy
+			}
+		}
+		NOT = {
+			c:KUK ?= this
+		}
+	}
+
 	max_num_formation_candidates = 3
 	can_be_formation_candidate = {
 		country_rank >= rank_value:major_power
+	}
+
+	can_be_unification_target = {
+		NOR = {
+			has_government_type = gov_dual_monarchy
+			has_government_type = gov_triple_monarchy
+		}
 	}
 }
 
@@ -43,17 +60,37 @@

 	required_states_fraction = 0.7
 
 	ai_will_do = { has_technology_researched = nationalism }
+
+	potential = {
+        NOR = {
+            c:AUS ?= this
+            c:KUK ?= this
+            c:HRE ?= this
+        }
+	}
 
 	possible = {
 		OR = {
 			country_has_primary_culture = cu:north_italian
 			country_has_primary_culture = cu:south_italian
 		}
-	}
-	
+		is_country_type = recognized
+        NOR = {
+            c:AUS ?= this
+            c:KUK ?= this
+            c:HRE ?= this
+        }
+	}
+
 	max_num_formation_candidates = 3
 	can_be_formation_candidate = {
 		country_rank >= rank_value:minor_power
+        NOR = {
+            c:AUS ?= this
+            c:KUK ?= this
+            c:HRE ?= this
+        }
+		is_country_type = recognized
 		any_country = {
 			filter = {
 				OR = {
@@ -65,6 +102,17 @@

 			percent = 1
 		}
 	}
+
+	can_be_unification_target = {
+		NAND = { # United States of Greater Austria
+			country_has_primary_culture = cu:north_italian
+			OR = {
+				has_journal_entry = je_danubian_federation
+				c:KUK ?= this
+          	  	c:HRE ?= this
+			}
+		}
+	}
 }
 
 SCA = {
@@ -87,8 +135,8 @@

 			country_has_primary_culture = cu:icelandic
 		}
 	}
-	
-	max_num_formation_candidates = 3
+
+	max_num_formation_candidates = 1
 	can_be_formation_candidate = {
 		country_rank >= rank_value:minor_power
 		any_country = {
@@ -99,7 +147,7 @@

 					country_has_primary_culture = cu:norwegian
 					country_has_primary_culture = cu:icelandic
 				}
-			}		
+			}
 			has_technology_researched = pan-nationalism
 			percent = 1
 		}
@@ -145,9 +193,115 @@

 			}
 		}
 	}
+
+	max_num_formation_candidates = 3
+	can_be_formation_candidate = {
+		country_rank >= rank_value:major_power
+	}
+}
+
+YUG = {
+	states = {
+		STATE_WESTERN_SERBIA
+		STATE_EASTERN_SERBIA
+		STATE_KOSOVO
+		STATE_SKOPIA
+		STATE_DELVIDEK
+		STATE_MONTENEGRO
+		STATE_BOSNIA
+		STATE_SLAVONIA
+		STATE_DALMATIA
+		STATE_CROATIA
+		STATE_SLOVENIA
+		STATE_ISTRIA
+	}
+
+	is_major_formation = yes
+
+	unification_play = dp_unify_yugoslavia
+	leadership_play = dp_leadership_yugoslavia
+
+	required_states_fraction = 0.75
+
+	ai_will_do = { always = yes }
 	
-	max_num_formation_candidates = 3
+	potential = {
+        NOR = {
+            c:AUS ?= this
+            c:KUK ?= this
+        }
+		trigger_if = {
+			limit = {
+				c:BUL ?= this
+			}
+			has_variable = bul_pursued_greater_yugoslavism
+		}
+		trigger_else = {
+			always = yes
+		}
+	}
+
+	possible = {
+        NOR = { # Not Danubian State or HRE
+            c:AUS ?= this
+            c:KUK ?= this
+            c:HRE ?= this
+        }
+		has_technology_researched = pan-nationalism
+		trigger_if = {
+			limit = {
+				c:BUL ?= this
+			}
+			custom_tooltip = {
+				text = bulgaria_pursued_greater_yugoslavism_tt
+				has_variable = bul_pursued_greater_yugoslavism
+			}
+		}
+	}
+
+	max_num_formation_candidates = 3 # For the odd Croatia, Serbia and Bulgaria FFA
 	can_be_formation_candidate = {
 		country_rank >= rank_value:major_power
-	}
-}
+        NOR = { # Not Danubian State or HRE
+            c:AUS ?= this
+            c:KUK ?= this
+            c:HRE ?= this
```

## common/country_ranks/00_country_ranks.txt
```diff
--- 1.9.8/common/country_ranks/00_country_ranks.txt

+++ 1.10.6/common/country_ranks/00_country_ranks.txt

@@ -40,7 +40,7 @@

 		country_max_declared_interests_add = 6
 		country_loan_interest_rate_mult = -0.5
 		country_agitator_slots_add = 2
-		country_support_independence_weekly_liberty_desire_add = 0.1
+		country_support_independence_weekly_liberty_desire_add = 0.20
 		state_migration_pull_mult = 0.25
 		country_leverage_resistance_add = 1000
 		country_free_charters_add = 1
@@ -74,7 +74,7 @@

 		country_max_declared_interests_add = 3
 		country_loan_interest_rate_mult = -0.25
 		country_agitator_slots_add = 2
-		country_support_independence_weekly_liberty_desire_add = 0.05
+		country_support_independence_weekly_liberty_desire_add = 0.1
 		state_migration_pull_mult = 0.10
 		country_leverage_resistance_add = 750
 	}
@@ -100,7 +100,7 @@

 		country_diplomatic_play_maneuvers_add = 60
 		country_max_declared_interests_add = 1
 		country_agitator_slots_add = 1
-		country_support_independence_weekly_liberty_desire_add = 0.03
+		country_support_independence_weekly_liberty_desire_add = 0.05
 		country_leverage_resistance_add = 500
 	}
 }
@@ -123,7 +123,7 @@

 		country_diplomatic_play_maneuvers_add = 50
 		country_loan_interest_rate_mult = 0.25
 		state_migration_pull_mult = -0.25
-		country_support_independence_weekly_liberty_desire_add = 0.01
+		country_support_independence_weekly_liberty_desire_add = 0.03
 		country_agitator_slots_add = 1
 		country_leverage_resistance_add = 250
 	}
@@ -156,7 +156,7 @@

 		country_tech_spread_mult = -0.15
 		country_loan_interest_rate_mult = 0.5
 		country_agitator_slots_add = 2
-		country_support_independence_weekly_liberty_desire_add = 0.05
+		country_support_independence_weekly_liberty_desire_add = 0.1
 		country_leverage_resistance_add = 750
 	}
 }
```

## common/cultures/00_cultures.txt
```diff
--- 1.9.8/common/cultures/00_cultures.txt

+++ 1.10.6/common/cultures/00_cultures.txt

@@ -1,7 +1,14 @@

 ﻿north_german= {
 	color= rgb{ 62 77 100 }
 	religion = protestant
-	traits = { german_speaking european_heritage }
+	heritage = heritage_germanic
+	language = language_germanophone
+
+	obsessions = {
+		meat
+	}
+
+	traditions = { }
 	male_common_first_names = {
 		Adelbert Adolf Albrecht Alexander Alfred August
 		Bernhard Burkhard Bruno
@@ -100,7 +107,7 @@

 		Joachim
 		Oskar
 		Sigismund
-		Wilhelm Waldermar
+		Wilhelm Waldemar
 	}
 	female_regal_first_names = {
 		Augusta
@@ -121,7 +128,14 @@

 south_german= {
 	color= hsv{ 0.50 0.43 0.45 }
 	religion = catholic
-	traits = { german_speaking european_heritage }
+	heritage = heritage_germanic
+	language = language_germanophone
+
+	obsessions = {
+		meat
+	}
+
+	traditions = { }
 	male_common_first_names = {
 		Adolf Albrecht Alexander Alfons Alois Anton Arthur Albert Arnulf
 		Bernhard Benignus
@@ -247,7 +261,9 @@

 ashkenazi= {
 	color= hsv{ 0.13 0.80 0.99 }
 	religion = jewish
-	traits = { jewish_group european_heritage }
+	heritage = heritage_ashkenazi
+	language = language_yiddish
+	traditions = { tradition_israelite }
 	# could have German-speaking, but would make them not discriminated which would be very ahistorical
 	male_common_first_names = {
 		Abraham
@@ -335,80 +351,35 @@

 dutch= {
 	color= hsv{ 0.07 0.49 0.93 }
 	religion = protestant
-	traits = { beneluxian_culture_group european_heritage }
-	male_common_first_names = {
-		Abraham
-		Adolf
-		Adriaan
-		Alexander
-		Andreas
-		Andries
-		Antonius
-		Antoon
-		Barthout
-		Casimir
-		Christiaan
-		Christoffel
-		Constantijn
-		Cornelis
-		Daniel
-		Daniel_2
-		David
-		Dirk
-		Dominicus
-		Drikus
-		Eduardus
-		Eise
-		Elias
-		Ernst
-		Erwin
-		Frans
-		Frederik
-		Gabriel
-		Gaspar
-		Gerard
-		Gerben
-		Gijsbert
-		Godfried
-		Gustaaf
-		Hans
-		Hendrik
-		Hugo
+	heritage = heritage_netherlandish
+	language = language_dutch
+
+	obsessions = {
+		coffee
+	}
+
+	traditions = { }
+	male_common_first_names = {
+		Abraham Adolf Adriaan Alexander Andreas Andries Antonius Antoon
+		Barthout Balthazar
+		Casimir Christiaan Christoffel Constantijn Cornelis
+		Daniel Daniel_2 David Dirk Dominicus Drikus
+		Eduardus Eise Elias Ernst Erwin
+		Frans Frederik
+		Gabriel Gaspar Gerard Gerben Gijsbert Godfried Gustaaf Gualtherus
+		Hans Hendrik Hugo
 		Isaac
-		Jacob
-		Jan
-		Jeroen
-		Johan
-		Joost
-		Jurgen_2
-		Karel
-		Kasper
-		Laurens
-		Lodewijk
-		Luuk
-		Marius
-		Matthijs
-		Maurits
-		Maximiliaan
-		Merkus
-		Moritz
+		Jacob Jan Jeroen Johan Joost Jurgen_2
+		Karel Kasper
+		Laurens Lodewijk Luuk
+		Marius Matthijs Maurits Maximiliaan Merkus Moritz
 		Nikolaas
-		Paul
-		Pauwel
-		Pieter
+		Paul Pauwel Pieter
 		Quinten
-		Rafael
-		Richardus
-		Roeland
-		Rogier
-		Ruben
-		Rudolf
-		Rutger
-		Simon
-		Stefan
+		Rafael Richardus Roeland Rogier Ruben Rudolf Rutger
+		Simon Stefan Sebald
 		Thomas
-		Victor
-		Vincent
+		Victor Vincent
 		Willem
 		Zacharias
 	}
@@ -420,9 +391,9 @@

 		Emma Eufemia
 		Felicia
 		Goverdine
-		Henrieette
+		Henrieette Hester
 		Ida
-		Juliana Johanna Jacoba
+		Juliana Johanna Jacoba Jannetje
 		Louise Lessina
 		Maria Martha Margaretha
 		Pauline Petronella
@@ -430,133 +401,62 @@

 		Suzanna Sjoukje Sara
 		Wilhelmina
 	}
-	noble_last_names = {
-		van_Boetzelaer
-		van_Coeverden
-		van_Doorn
-		De_Geer
-		Lampsins van_Lynden van_Lyere
-		van_den_Velden de_Vos_van_Steenwijk
-		van_Egmont
-		van_Saksen-Weimar
-		van_Oranje-Nassau
-		Schimmelpenninck_van_der_Oye
-		Melvill_van_Carnbee
-		van_Wassenaer
-	}
-	common_last_names = {
-		Batenburg
-		Bentinck
-		Boetge
-		Boreel
-		Boumeester
-		Brandt
-		Brouwer
-		Buyskes
-		Broekhof
```

## common/culture_graphics/00_culture_graphics.txt
```diff
--- 1.9.8/common/culture_graphics/00_culture_graphics.txt

+++ 1.10.6/common/culture_graphics/00_culture_graphics.txt

@@ -9,3 +9,11 @@

 arabic = {}
 
 decentralised_americas = {}
+
+polynesian = {}
+
+french = {}
+
+brazilian = {}
+
+balkan = {}
```

## common/customizable_localization/00_characters.txt
```diff
--- 1.9.8/common/customizable_localization/00_characters.txt

+++ 1.10.6/common/customizable_localization/00_characters.txt

@@ -347,18 +347,35 @@

 	}
 }
 
+getQueenKing = {
+	type = character
+
+	text = {
+		trigger = {
+			is_female = no
+		}
+		localization_key = RULER_TITLE_KING
+	}
+	text = {
+		trigger = {
+			is_female = yes
+		}
+		localization_key = RULER_TITLE_QUEEN
+	}
+}
+
 getLadyLord = {
 	type = character
 
 	text = {
 		trigger = {
-			is_female = yes
+			is_female = no
 		}
 		localization_key = TITLE_LADY
 	}
 	text = {
 		trigger = {
-			is_female = no
+			is_female = yes
 		}
 		localization_key = TITLE_LORD
 	}
@@ -369,48 +386,14 @@

 
 	text = {
 		trigger = {
-			is_female = yes
+			is_female = no
 		}
 		localization_key = TITLE_LORD
 	}
 	text = {
 		trigger = {
-			is_female = no
+			is_female = yes
 		}
 		localization_key = TITLE_LADY
 	}
 }
-
-getLover = {
-	type = character
-
-	text = {
-		trigger = {
-			is_female = yes
-		}
-		localization_key = MAN_LOVER
-	}
-	text = {
-		trigger = {
-			is_female = no
-		}
-		localization_key = WOMAN_LOVER
-	}
-}
-
-getLovers = {
-	type = character
-
-	text = {
-		trigger = {
-			is_female = yes
-		}
-		localization_key = MAN_LOVERS
-	}
-	text = {
-		trigger = {
-			is_female = no
-		}
-		localization_key = WOMAN_LOVERS
-	}
-}
```

## common/customizable_localization/02_events.txt
```diff
--- 1.9.8/common/customizable_localization/02_events.txt

+++ 1.10.6/common/customizable_localization/02_events.txt

@@ -3,14 +3,14 @@

 
 	text = {
 		trigger = {
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 		localization_key = custom_newspaper_truth
 	}
 
 	text = {
 		trigger = {
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_council_republic
 			cu:russian = {
 				is_primary_culture_of = root
 			}
@@ -305,7 +305,7 @@

 	random_valid = yes
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 		}
 		localization_key = place_event_palace
 	}
@@ -316,7 +316,7 @@

 
 	text = {
 		trigger = {
-			has_law = law_type:law_parliamentary_republic
+			has_law_or_variant = law_type:law_parliamentary_republic
 		}
 		localization_key = place_event_parliament
 	}
@@ -882,6 +882,41 @@

 	}
 }
 
+getLover = {
+	type = character
+	text = {
+		trigger = {
+			is_female = yes
+		}
+		localization_key = custom_suitor
+	}
+
+	text = {
+		trigger = {
+			is_female = no
+		}
+		localization_key = custom_woman
+	}
+}
+
+getLovers = {
+	type = character
+	text = {
+		trigger = {
+			is_female = yes
+		}
+		localization_key = custom_suitors
+	}
+
+	text = {
+		trigger = {
+			is_female = no
+		}
+		localization_key = custom_women
+	}
+}
+
+
 mother_father = {
 	type = country
 	text = {
```

## common/customizable_localization/03_misc.txt
```diff
--- 1.9.8/common/customizable_localization/03_misc.txt

+++ 1.10.6/common/customizable_localization/03_misc.txt

@@ -37,23 +37,23 @@

 	text = {
 		localization_key = enactment_phase_0_tec
 		trigger = {
-			has_law = law_type:law_technocracy
+			has_law_or_variant = law_type:law_technocracy
 		}
 	}
 
 	text = {
 		localization_key = enactment_phase_0_courep
 		trigger = {
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 	}
 
 	text = {
 		localization_key = enactment_phase_0_autocracy
 		trigger = {
-			has_law = law_type:law_autocracy
+			has_law_or_variant = law_type:law_autocracy
 			NOT = {
-				has_law = law_type:law_council_republic
+				has_law_or_variant = law_type:law_council_republic
 			}
 		}
 	}
@@ -62,14 +62,14 @@

 		localization_key = enactment_phase_0_demrep
 		trigger = {
 			OR = {
-				has_law = law_type:law_parliamentary_republic
-				has_law = law_type:law_presidential_republic
-			}
-			OR = {
-				has_law = law_type:law_landed_voting
-				has_law = law_type:law_census_voting
-				has_law = law_type:law_wealth_voting
-				has_law = law_type:law_universal_suffrage
+				has_law_or_variant = law_type:law_parliamentary_republic
+				has_law_or_variant = law_type:law_presidential_republic
+			}
+			OR = {
+				has_law_or_variant = law_type:law_landed_voting
+				has_law_or_variant = law_type:law_census_voting
+				has_law_or_variant = law_type:law_wealth_voting
+				has_law_or_variant = law_type:law_universal_suffrage
 			}
 		}
 	}
@@ -77,11 +77,11 @@

 	text = {
 		localization_key = enactment_phase_0_conmon
 		trigger = {
-			has_law = law_type:law_monarchy
-			OR = {
-				has_law = law_type:law_census_voting
-				has_law = law_type:law_wealth_voting
-				has_law = law_type:law_universal_suffrage
+			has_law_or_variant = law_type:law_monarchy
+			OR = {
+				has_law_or_variant = law_type:law_census_voting
+				has_law_or_variant = law_type:law_wealth_voting
+				has_law_or_variant = law_type:law_universal_suffrage
 			}
 		}
 	}
@@ -89,11 +89,11 @@

 	text = {
 		localization_key = enactment_phase_0_mon
 		trigger = {
-			has_law = law_type:law_monarchy
-			OR = {
-				has_law = law_type:law_landed_voting
-				has_law = law_type:law_oligarchy
-				has_law = law_type:law_single_party_state
+			has_law_or_variant = law_type:law_monarchy
+			OR = {
+				has_law_or_variant = law_type:law_landed_voting
+				has_law_or_variant = law_type:law_oligarchy
+				has_law_or_variant = law_type:law_single_party_state
 			}
 		}
 	}
@@ -112,23 +112,23 @@

 	text = {
 		localization_key = enactment_phase_1_tec
 		trigger = {
-			has_law = law_type:law_technocracy
+			has_law_or_variant = law_type:law_technocracy
 		}
 	}
 
 	text = {
 		localization_key = enactment_phase_1_courep
 		trigger = {
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 	}
 
 	text = {
 		localization_key = enactment_phase_1_autocracy
 		trigger = {
-			has_law = law_type:law_autocracy
+			has_law_or_variant = law_type:law_autocracy
 			NOT = {
-				has_law = law_type:law_council_republic
+				has_law_or_variant = law_type:law_council_republic
 			}
 		}
 	}
@@ -137,14 +137,14 @@

 		localization_key = enactment_phase_1_demrep
 		trigger = {
 			OR = {
-				has_law = law_type:law_parliamentary_republic
-				has_law = law_type:law_presidential_republic
-			}
-			OR = {
-				has_law = law_type:law_landed_voting
-				has_law = law_type:law_census_voting
-				has_law = law_type:law_wealth_voting
-				has_law = law_type:law_universal_suffrage
+				has_law_or_variant = law_type:law_parliamentary_republic
+				has_law_or_variant = law_type:law_presidential_republic
+			}
+			OR = {
+				has_law_or_variant = law_type:law_landed_voting
+				has_law_or_variant = law_type:law_census_voting
+				has_law_or_variant = law_type:law_wealth_voting
+				has_law_or_variant = law_type:law_universal_suffrage
 			}
 		}
 	}
@@ -152,11 +152,11 @@

 	text = {
 		localization_key = enactment_phase_1_conmon
 		trigger = {
-			has_law = law_type:law_monarchy
-			OR = {
-				has_law = law_type:law_census_voting
-				has_law = law_type:law_wealth_voting
-				has_law = law_type:law_universal_suffrage
+			has_law_or_variant = law_type:law_monarchy
+			OR = {
+				has_law_or_variant = law_type:law_census_voting
+				has_law_or_variant = law_type:law_wealth_voting
+				has_law_or_variant = law_type:law_universal_suffrage
 			}
 		}
 	}
@@ -164,11 +164,11 @@

 	text = {
 		localization_key = enactment_phase_1_mon
 		trigger = {
-			has_law = law_type:law_monarchy
-			OR = {
-				has_law = law_type:law_landed_voting
-				has_law = law_type:law_oligarchy
-				has_law = law_type:law_single_party_state
+			has_law_or_variant = law_type:law_monarchy
+			OR = {
+				has_law_or_variant = law_type:law_landed_voting
+				has_law_or_variant = law_type:law_oligarchy
+				has_law_or_variant = law_type:law_single_party_state
 			}
 		}
 	}
@@ -187,23 +187,23 @@

 	text = {
 		localization_key = enactment_phase_2_tec
 		trigger = {
-			has_law = law_type:law_technocracy
+			has_law_or_variant = law_type:law_technocracy
 		}
 	}
 
 	text = {
 		localization_key = enactment_phase_2_courep
 		trigger = {
-			has_law = law_type:law_council_republic
+			has_law_or_variant = law_type:law_council_republic
 		}
 	}
 
 	text = {
 		localization_key = enactment_phase_2_autocracy
 		trigger = {
-			has_law = law_type:law_autocracy
+			has_law_or_variant = law_type:law_autocracy
 			NOT = {
-				has_law = law_type:law_council_republic
+				has_law_or_variant = law_type:law_council_republic
 			}
 		}
 	}
```

## common/customizable_localization/04_units.txt
```diff
--- 1.9.8/common/customizable_localization/04_units.txt

+++ 1.10.6/common/customizable_localization/04_units.txt

@@ -6,12 +6,12 @@

 		trigger = {
 			OR = {
 				AND = {
-					has_law = law_type:law_monarchy # "His/Her Majesty's Ship" only makes sense for monarchies
+					has_law_or_variant = law_type:law_monarchy # "His/Her Majesty's Ship" only makes sense for monarchies
 					exists = c:GBR
 					this = c:GBR
 				}
 				AND = {
-					has_law = law_type:law_monarchy # "Hans/Hennes Majestäts Skepp" only makes sense for monarchies
+					has_law_or_variant = law_type:law_monarchy # "Hans/Hennes Majestäts Skepp" only makes sense for monarchies
 					exists = c:SWE
 					this = c:SWE
 				}
@@ -21,7 +21,7 @@

 	}
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Seiner Majestät Schiff" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Seiner Majestät Schiff" only makes sense for monarchies
 			OR = {
 				AND = {
 					exists = c:AUS
@@ -45,7 +45,7 @@

 	}
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Nava Majestăţii Sale" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Nava Majestăţii Sale" only makes sense for monarchies
 			OR = {
 				AND = {
 					exists = c:ROM
@@ -65,7 +65,7 @@

 	}
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			exists = c:HAW
 			this = c:HAW
 		}
@@ -73,7 +73,7 @@

 	}
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Regia Nave" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Regia Nave" only makes sense for monarchies
 			exists = c:ITA
 			this = c:ITA
 		}
@@ -83,7 +83,7 @@

 	# THE DUTCH
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Zijner Majesteits" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Zijner Majesteits" only makes sense for monarchies
 			ruler = {
 				is_female = no # "Zijner Majesteits" is masculine
 			}
@@ -94,7 +94,7 @@

 	}
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Harer Majesteits" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Harer Majesteits" only makes sense for monarchies
 			ruler = {
 				is_female = yes # "Harer Majesteits" is feminine
 			}
@@ -107,7 +107,7 @@

 
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Kongelige Danske Marine" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Kongelige Danske Marine" only makes sense for monarchies
 			exists = c:DEN
 			this = c:DEN
 		}
@@ -115,7 +115,7 @@

 	}
 	text = {
 		trigger = {
-			has_law = law_type:law_monarchy # "Vassilikón Ploíon" only makes sense for monarchies
+			has_law_or_variant = law_type:law_monarchy # "Vassilikón Ploíon" only makes sense for monarchies
 			exists = c:GRE
 			this = c:GRE
 		}
@@ -123,7 +123,7 @@

 	}
 	text = {
 		trigger = {
-			NOT = { has_law = law_type:law_monarchy } # "Türkiye Cumhuriyeti Gemisi" only applies if TUR is /not/ the Ottoman Empire
+			NOT = { has_law_or_variant = law_type:law_monarchy } # "Türkiye Cumhuriyeti Gemisi" only applies if TUR is /not/ the Ottoman Empire
 			exists = c:TUR
 			this = c:TUR
 		}
@@ -132,9 +132,9 @@

 	text = {
 		trigger = {
 			OR = { # "Armada de la República Mexicana" only makes sense if Mexico is a republic
-				has_law = law_type:law_presidential_republic
-				has_law = law_type:law_parliamentary_republic
-				has_law = law_type:law_council_republic
+				has_law_or_variant = law_type:law_presidential_republic
+				has_law_or_variant = law_type:law_parliamentary_republic
+				has_law_or_variant = law_type:law_council_republic
 			}
 			exists = c:MEX
 			this = c:MEX
@@ -144,9 +144,9 @@

 	text = {
 		trigger = {
 			OR = { # "Armada República de Venezuela" only makes sense if Venezuela is a republic
-				has_law = law_type:law_presidential_republic
-				has_law = law_type:law_parliamentary_republic
-				has_law = law_type:law_council_republic
+				has_law_or_variant = law_type:law_presidential_republic
+				has_law_or_variant = law_type:law_parliamentary_republic
+				has_law_or_variant = law_type:law_council_republic
 			}
 			exists = c:VNZ
 			this = c:VNZ
```

## common/customizable_localization/99_ru_custom_loc.txt
```diff
--- 1.9.8/common/customizable_localization/99_ru_custom_loc.txt

+++ 1.10.6/common/customizable_localization/99_ru_custom_loc.txt

@@ -11,6 +11,18 @@

 
 	text = {  
 		trigger = {
+			this = cu:champa
+		}
+		localization_key = RU_CUL_ADJ_champa
+	}
+	text = {  
+		trigger = {
+			this = cu:east_german
+		}
+		localization_key = RU_CUL_ADJ_east_german
+	}
+	text = {  
+		trigger = {
 			this = cu:chechen
 		}
 		localization_key = RU_CUL_ADJ_chechen
@@ -557,6 +569,12 @@

 	}
 	text = {  
 		trigger = {
+			this = cu:szekely
+		}
+		localization_key = RU_CUL_ADJ_szekely
+	}
+	text = {  
+		trigger = {
 			this = cu:dutch
 		}
 		localization_key = RU_CUL_ADJ_dutch
@@ -1625,9 +1643,9 @@

 	}
 	text = {  
 		trigger = {
-			this = cu:unyamwezi
-		}
-		localization_key = RU_CUL_ADJ_unyamwezi
+			this = cu:nyamwezi
+		}
+		localization_key = RU_CUL_ADJ_nyamwezi
 	}
 	text = {  
 		trigger = {
@@ -1847,6 +1865,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_IE_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_IE_animist
@@ -1952,6 +1976,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_IH_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_IH_animist
@@ -2057,6 +2087,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_MI_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_MI_animist
@@ -2162,6 +2198,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_YU_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_YU_animist
@@ -2267,6 +2309,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_YA_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_YA_animist
@@ -2372,6 +2420,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_OE_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_OE_animist
@@ -2477,6 +2531,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_OI_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_OI_animist
@@ -2582,6 +2642,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_GO_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_ADJ_GO_animist
@@ -2685,6 +2751,12 @@

 	type = religion
 	log_loc_errors = no
 
+	text = {  
+		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_ADJ_IM_ibadi
+	}
 	text = {  
 		trigger = {
 			this = rel:animist
@@ -2793,6 +2865,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_RP_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_RP_animist
@@ -2898,6 +2976,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_DP_ibadi
+	}
+	text = {  
+		trigger = {
 			this = rel:animist
 		}
 		localization_key = RU_RL_DP_animist
@@ -3003,6 +3087,12 @@

 
 	text = {  
 		trigger = {
+			this = rel:ibadi
+		}
+		localization_key = RU_RL_VP_ibadi
+	}
+	text = {  
+		trigger = {
```

## common/customizable_localization/agitators_custom_loc.txt
```diff
--- 1.9.8/common/customizable_localization/agitators_custom_loc.txt

+++ 1.10.6/common/customizable_localization/agitators_custom_loc.txt

@@ -60,7 +60,7 @@

 	text = {
 		trigger = {
 			has_technology_researched = ironclad_tech
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			cu:french = {
 				is_primary_culture_of = root
 			}
@@ -88,7 +88,7 @@

 	text = {
 		trigger = {
 			has_technology_researched = ironclad_tech
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			cu:french = {
 				is_primary_culture_of = root
 			}
@@ -99,7 +99,7 @@

 	text = {
 		trigger = {
 			has_technology_researched = ironclad_tech
-			has_law = law_type:law_monarchy
+			has_law_or_variant = law_type:law_monarchy
 			cu:russian = {
 				is_primary_culture_of = root
 			}
```
