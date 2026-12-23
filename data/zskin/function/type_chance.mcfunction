# Macro: $(type) = entity id of the mob. Per-type chance override (per mille), set with zskin:chance_type.
$execute if data storage zskin:config chances."$(type)" store result score #c zskin.main run data get storage zskin:config chances."$(type)"
