extends NavigationRegion3D

# Monta o mapa de navegação (Recast) a partir das colisões do cenário
func _ready() -> void:
	bake_navigation_mesh(false)
