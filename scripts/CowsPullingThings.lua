local AnimalsPullingThings = ...

-- Register hitching post asset
AnimalsPullingThings:registerAssetId("models/Post.fbx/Prefab/Post", "PREFAB_POST")

-- Register hitching post building function
AnimalsPullingThings:registerAsset({
    DataType = "BUILDING_FUNCTION", -- May need to change this to assignable in future if we add horses pulling things?
    Id = "BUILDING_FUNCTION_HITCHING_POST",
    -- BUILDING_FUNCTION base values
    Name = "BUILDING_FUNCTION_HITCHING_POST_NAME",
    Description = "BUILDING_FUNCTION_HITCHING_POST_DESC"
})

-- Register hitching post as an extension
AnimalsPullingThings:registerAsset({
    DataType = "BUILDING_PART",
    -- BUILDING_PART base values
    Id = "BUILDING_PART_HITCHING_POST",
    Name = "HITCHING_POST_NAME",
    Description = "HITCHING_POST_DESC",
    -- Affects the tab the part is under
    Category = BUILDING_PART_TYPE.IMPROVEMENT,
    -- Only allow 1 per granary (for now?)
    HasMaximumInstancePerBuilding = true,
    MaximumInstancePerBuilding = 1,
    -- Constructor
    ConstructorData = {
        DataType = "BUILDING_CONSTRUCTOR_DEFAULT",
        CoreObjectPrefab = "PREFAB_POST"
    },
    -- Assign the building function
    AssetBuildingFunction = "BUILDING_FUNCTION_HITCHING_POST",
    -- Set building zone aka how the building takes up space in the game
    BuildingZone = {
        ZoneEntryList = {
            {
                Polygon = polygon.createRectangle( {2, 14} ),
                Type = {
                    DEFAULT = true,
                    NAVIGABLE = false,
                    GRASS_CLEAR = true
                }
            }
        }
    },
    -- ConstructionVisual (add this if doing construction visuals)
    -- Set building initial and upkeep cost (costs money to buy cows, maybe add wheat as upkeep if possible??)
    Cost = {
        UpkeepCost = {
            Collection = {
                { Resource = "GOLD_COINS", Quantity = 1 },
            }
        },
        ResourceNeededList = {
            Collection = {
                { Resource = "GOLD_COINS", Quantity = 10 },
                { Resource = "WOOD", Quantity = 5 },
            }
        }
    },
    -- Capacity is like the size value in the manor house
    -- Capacity = 10,
    -- Dunno, like 1 undesirable? Compare to dairy farm core in game (should be much less but still noticeable- no one wants to live right next to some cows)
    UndesirabilityValue = 1
})

-- Create the unlock option
AnimalsPullingThings:registerAsset({
    DataType = "UNLOCKABLE_TECHNOLOGY",
    Id = "UNLOCKABLE_COMMON_STORAGE_IMPROVEMENT",
    Name = "COMMON_STORAGE_IMPROVEMENT_NAME",
    Description = "COMMON_STORAGE_IMPROVEMENT_DESC",
    DataCost = {
        ResourceCollection = {
            { Resource = "GOLD_COINS", Quantity = 200 },
        }
    },
    PrerequisiteUnlockableList = {
        "UNLOCKABLE_COMMON_STORAGE"
    },
    ActionList = { -- Unlock and add as extension to both granary and warehouse
        {
            DataType = "GAME_ACTION_UNLOCK_BUILDING_LIST",
            BuildingProgressData = {
                AdditionalBuildingUnlockList = {
                    {
                        OwnerBuilding = "BUILDING_GRANARY",
                        AssetBuildingPartList = {
                            "BUILDING_PART_HITCHING_POST",
                        }
                    },
                    {
                        OwnerBuilding = "BUILDING_WAREHOUSE",
                        AssetBuildingPartList = {
                            "BUILDING_PART_HITCHING_POST",
                        }
                    }
                }
            }
        }
    },
    UnlockableImage = "ICON_UNLOCKABLE_STORAGE"
})

-- Add the unlock option to the common path in tier 2
AnimalsPullingThings:overrideAsset({
    Id = "PROGRESS_TIER_COMMON_T3",
    UnlockableList = {
        Action = "APPEND",
        "UNLOCKABLE_COMMON_STORAGE_IMPROVEMENT"
    }
})