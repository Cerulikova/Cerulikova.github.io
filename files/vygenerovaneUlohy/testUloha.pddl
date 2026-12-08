;TaskGiver: researcher

(define (problem test_problem)
	(:domain hopper_cost_world)
	(:objects
		village - location
		meadow - location
		forest - location
		beach - location
		mountain - location
		shop - building
		mill - building
		adela_house - building
		hopper - hero
		adela - villager
		shopkeeper - villager
		hunter - villager
		mage - villager
		researcher - villager
		dragon - monster
		spider1 - monster
		spider2 - monster
		werewolf - monster
		gold_nugget - item
		gem - item
		coin - item
		sword - weapon
		axe - weapon
		bow - weapon
		knife - weapon
		med1 - medicine
		honey - medicine
		metal - material
		spider_webG0 - material
		spiderG0 - monster
		medicine2G0 - medicine
		spider_webG1 - material
		informationG0 - information
		spider_webG2 - material
		werewolfG0 - monster
		rare_flowerG0 - item
		medicine2G1 - medicine
		travelling_merchantG0 - character
		informationG1 - information
		parchment2G0 - item
		werewolfG1 - monster
	)
	(:init
		(= (total-cost) 0)
		(= (collect-cost) 0)
		(= (buy-cost) 0)
		(= (steal-cost) 0)
		(= (give-cost) 0)
		(= (take-cost) 0)
		(= (attack_character-cost) 0)
		(= (kill-cost) 0)
		(= (talk-cost) 0)
		(= (spy-cost) 0)
		(= (bribe-cost) 0)
		(= (intimidate-cost) 0)
		(= (read-cost) 0)
		(= (scare_of-cost) 0)
		(= (cure-cost) 0)
		(= (attack_building-cost) 0)
		(= (break-cost) 0)
		(= (fix_building-cost) 0)
		(= (fix_item-cost) 0)

		(path village meadow)
		(path meadow village)
		(path meadow forest)
		(path forest meadow)
		(path meadow beach)
		(path beach meadow)
		(path forest mountain)
		(path mountain forest)
		(path mill village)
		(path village mill)
		(path shop village)
		(path village shop)
		(path adela_house village)
		(path village adela_house)
		(at hopper adela_house)
		(at adela adela_house)
		(at shopkeeper shop)
		(at mage mill)
		(at hunter village)
		(at researcher village)
		(at dragon mountain)
		(at spider1 forest)
		(at spider2 forest)
		(at werewolf beach)
		(at gem mountain)
		(at axe forest)
		(at honey meadow)
		(alive hopper)
		(alive adela)
		(alive shopkeeper)
		(alive mage)
		(alive hunter)
		(alive researcher)
		(alive dragon)
		(alive spider1)
		(alive spider2)
		(alive werewolf)
		(has hunter gold_nugget)
		(has hopper coin)
		(has hunter sword)
		(has adela bow)
		(has shopkeeper knife)
		(has shopkeeper med1)
		(has shopkeeper metal)
		(broken sword)
		(blocks shopkeeper knife)
		(blocks shopkeeper med1)
		(blocks shopkeeper metal)
		(blocks dragon gem)
		(price knife coin)
		(price med1 bow)
		(price gold_nugget metal)
		(fixes metal sword)
		(can_fix hunter sword)
		(inhabited village)
		(inhabited shop)
		(inhabited mill)
		(inhabited adela_house)
		(fixes spider_webG0 med1)
		(at spiderG0 shop)
		(alive spiderG0)
		(has spiderG0 spider_webG0)
		(blocks spiderG0 spider_webG0)
		(has researcher medicine2G0)
		(has dragon spider_webG1)
		(blocks dragon spider_webG1)
		(can_fix researcher honey)
		(knows shopkeeper informationG0)
		(secret informationG0)
		(has spider2 spider_webG2)
		(blocks spider2 spider_webG2)
		(fixes spider_webG2 metal)
		(can_fix mage metal)
		(at werewolfG0 village)
		(alive werewolfG0)
		(price honey rare_flowerG0)
		(at travelling_merchantG0 mill)
		(alive travelling_merchantG0)
		(has travelling_merchantG0 medicine2G1)
		(has travelling_merchantG0 rare_flowerG0)
		(blocks travelling_merchantG0 medicine2G1)
		(knows shopkeeper informationG1)
		(contains_inf parchment2G0 informationG1)
		(has adela parchment2G0)
		(blocks adela parchment2G0)
		(at werewolfG1 mill)
		(alive werewolfG1)
	)
	(:goal 
		(and (can_attack hopper))
	)
	(:metric minimize (total-cost))
)