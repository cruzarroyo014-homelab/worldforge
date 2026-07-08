class_name SettlementEvaluator
extends RefCounted

func score_tile(tile: TerrainTile) -> float:

	var score := 0.0

	if tile.terrain == TerrainType.Type.GRASS:
		score += 10

	if tile.has_trees:
		score += 5

	if tile.has_stone:
		score += 8

	if tile.has_iron:
		score += 15

	score += tile.fertility * 20.0

	return score
