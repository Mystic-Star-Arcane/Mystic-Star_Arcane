import mods.resourcefulbees.ResourcefulBees;

function oreOutput(key as string, fallback as string) as string {
    val entry = oreDict.get(key);
    if (entry.empty) { return fallback; }
    val stack = entry.firstItem;
    return stack.definition.id + ":" + stack.damage;
}

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/copper",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:copper_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_copper>, 6, 5],
                    [<farmers_future_delight:raw_copper>, 3, 25],
                    [<farmers_future_delight:raw_copper>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_copper>, 6, 5],
                    [<farmers_future_delight:raw_copper>, 3, 25],
                    [<farmers_future_delight:raw_copper>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/copper_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:copper_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_copper>, 24, 5],
                    [<farmers_future_delight:raw_copper>, 12, 25],
                    [<farmers_future_delight:raw_copper>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_copper>, 24, 5],
                    [<farmers_future_delight:raw_copper>, 12, 25],
                    [<farmers_future_delight:raw_copper>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/tin",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:tin_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_tin>, 6, 5],
                    [<farmers_future_delight:raw_tin>, 3, 25],
                    [<farmers_future_delight:raw_tin>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_tin>, 6, 5],
                    [<farmers_future_delight:raw_tin>, 3, 25],
                    [<farmers_future_delight:raw_tin>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/tin_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:tin_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_tin>, 24, 5],
                    [<farmers_future_delight:raw_tin>, 12, 25],
                    [<farmers_future_delight:raw_tin>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_tin>, 24, 5],
                    [<farmers_future_delight:raw_tin>, 12, 25],
                    [<farmers_future_delight:raw_tin>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/silver",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:silver_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_silver>, 6, 5],
                    [<farmers_future_delight:raw_silver>, 3, 25],
                    [<farmers_future_delight:raw_silver>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_silver>, 6, 5],
                    [<farmers_future_delight:raw_silver>, 3, 25],
                    [<farmers_future_delight:raw_silver>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/silver_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:silver_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_silver>, 24, 5],
                    [<farmers_future_delight:raw_silver>, 12, 25],
                    [<farmers_future_delight:raw_silver>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_silver>, 24, 5],
                    [<farmers_future_delight:raw_silver>, 12, 25],
                    [<farmers_future_delight:raw_silver>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/lead",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:lead_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_lead>, 6, 5],
                    [<farmers_future_delight:raw_lead>, 3, 25],
                    [<farmers_future_delight:raw_lead>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_lead>, 6, 5],
                    [<farmers_future_delight:raw_lead>, 3, 25],
                    [<farmers_future_delight:raw_lead>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/lead_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:lead_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_lead>, 24, 5],
                    [<farmers_future_delight:raw_lead>, 12, 25],
                    [<farmers_future_delight:raw_lead>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_lead>, 24, 5],
                    [<farmers_future_delight:raw_lead>, 12, 25],
                    [<farmers_future_delight:raw_lead>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/aluminum",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:aluminum_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_aluminium>, 6, 5],
                    [<farmers_future_delight:raw_aluminium>, 3, 25],
                    [<farmers_future_delight:raw_aluminium>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_aluminium>, 6, 5],
                    [<farmers_future_delight:raw_aluminium>, 3, 25],
                    [<farmers_future_delight:raw_aluminium>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/aluminum_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:aluminum_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_aluminium>, 24, 5],
                    [<farmers_future_delight:raw_aluminium>, 12, 25],
                    [<farmers_future_delight:raw_aluminium>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_aluminium>, 24, 5],
                    [<farmers_future_delight:raw_aluminium>, 12, 25],
                    [<farmers_future_delight:raw_aluminium>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/nickel",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:nickel_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_nickel>, 6, 5],
                    [<farmers_future_delight:raw_nickel>, 3, 25],
                    [<farmers_future_delight:raw_nickel>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_nickel>, 6, 5],
                    [<farmers_future_delight:raw_nickel>, 3, 25],
                    [<farmers_future_delight:raw_nickel>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/nickel_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:nickel_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_nickel>, 24, 5],
                    [<farmers_future_delight:raw_nickel>, 12, 25],
                    [<farmers_future_delight:raw_nickel>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_nickel>, 24, 5],
                    [<farmers_future_delight:raw_nickel>, 12, 25],
                    [<farmers_future_delight:raw_nickel>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/platinum",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:platinum_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_platinum>, 6, 5],
                    [<farmers_future_delight:raw_platinum>, 3, 25],
                    [<farmers_future_delight:raw_platinum>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_platinum>, 6, 5],
                    [<farmers_future_delight:raw_platinum>, 3, 25],
                    [<farmers_future_delight:raw_platinum>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/platinum_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:platinum_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_platinum>, 24, 5],
                    [<farmers_future_delight:raw_platinum>, 12, 25],
                    [<farmers_future_delight:raw_platinum>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_platinum>, 24, 5],
                    [<farmers_future_delight:raw_platinum>, 12, 25],
                    [<farmers_future_delight:raw_platinum>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/iridium",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:iridium_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_iridium>, 6, 5],
                    [<farmers_future_delight:raw_iridium>, 3, 25],
                    [<farmers_future_delight:raw_iridium>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_iridium>, 6, 5],
                    [<farmers_future_delight:raw_iridium>, 3, 25],
                    [<farmers_future_delight:raw_iridium>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/iridium_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:iridium_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_iridium>, 24, 5],
                    [<farmers_future_delight:raw_iridium>, 12, 25],
                    [<farmers_future_delight:raw_iridium>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_iridium>, 24, 5],
                    [<farmers_future_delight:raw_iridium>, 12, 25],
                    [<farmers_future_delight:raw_iridium>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/mithril",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:mithril_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_mithril>, 6, 5],
                    [<farmers_future_delight:raw_mithril>, 3, 25],
                    [<farmers_future_delight:raw_mithril>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_mithril>, 6, 5],
                    [<farmers_future_delight:raw_mithril>, 3, 25],
                    [<farmers_future_delight:raw_mithril>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/mithril_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:mithril_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_mithril>, 24, 5],
                    [<farmers_future_delight:raw_mithril>, 12, 25],
                    [<farmers_future_delight:raw_mithril>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_mithril>, 24, 5],
                    [<farmers_future_delight:raw_mithril>, 12, 25],
                    [<farmers_future_delight:raw_mithril>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/uranium",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:uranium_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_uranium>, 6, 5],
                    [<farmers_future_delight:raw_uranium>, 3, 25],
                    [<farmers_future_delight:raw_uranium>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_uranium>, 6, 5],
                    [<farmers_future_delight:raw_uranium>, 3, 25],
                    [<farmers_future_delight:raw_uranium>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/uranium_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:uranium_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_uranium>, 24, 5],
                    [<farmers_future_delight:raw_uranium>, 12, 25],
                    [<farmers_future_delight:raw_uranium>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_uranium>, 24, 5],
                    [<farmers_future_delight:raw_uranium>, 12, 25],
                    [<farmers_future_delight:raw_uranium>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/osmium",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:osmium_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_osmium>, 6, 5],
                    [<farmers_future_delight:raw_osmium>, 3, 25],
                    [<farmers_future_delight:raw_osmium>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_osmium>, 6, 5],
                    [<farmers_future_delight:raw_osmium>, 3, 25],
                    [<farmers_future_delight:raw_osmium>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/osmium_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:osmium_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_osmium>, 24, 5],
                    [<farmers_future_delight:raw_osmium>, 12, 25],
                    [<farmers_future_delight:raw_osmium>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_osmium>, 24, 5],
                    [<farmers_future_delight:raw_osmium>, 12, 25],
                    [<farmers_future_delight:raw_osmium>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/irradium",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:irradium_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_irradium>, 6, 5],
                    [<farmers_future_delight:raw_irradium>, 3, 25],
                    [<farmers_future_delight:raw_irradium>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_irradium>, 6, 5],
                    [<farmers_future_delight:raw_irradium>, 3, 25],
                    [<farmers_future_delight:raw_irradium>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/irradium_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:irradium_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_irradium>, 24, 5],
                    [<farmers_future_delight:raw_irradium>, 12, 25],
                    [<farmers_future_delight:raw_irradium>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_irradium>, 24, 5],
                    [<farmers_future_delight:raw_irradium>, 12, 25],
                    [<farmers_future_delight:raw_irradium>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/obsidian",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:obsidian_honeycomb",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [<minecraft:obsidian>, 6, 5],
                        [<minecraft:obsidian>, 3, 25],
                        [<minecraft:obsidian>, 1, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [<minecraft:obsidian>, 6, 5],
                        [<minecraft:obsidian>, 3, 25],
                        [<minecraft:obsidian>, 1, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 100]]
            }],
            "time": 200
        }
    );

    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/obsidian_block",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:obsidian_honeycomb_block",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [<minecraft:obsidian>, 24, 5],
                        [<minecraft:obsidian>, 12, 25],
                        [<minecraft:obsidian>, 4, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [<minecraft:obsidian>, 24, 5],
                        [<minecraft:obsidian>, 12, 25],
                        [<minecraft:obsidian>, 4, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 400]]
            }],
            "time": 800
        }
    );

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/glowstone",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:glowstone_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<minecraft:glowstone_dust>, 6, 5],
                    [<minecraft:glowstone_dust>, 3, 25],
                    [<minecraft:glowstone_dust>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<minecraft:glowstone_dust>, 6, 5],
                    [<minecraft:glowstone_dust>, 3, 25],
                    [<minecraft:glowstone_dust>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/glowstone_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:glowstone_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<minecraft:glowstone_dust>, 24, 5],
                    [<minecraft:glowstone_dust>, 12, 25],
                    [<minecraft:glowstone_dust>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<minecraft:glowstone_dust>, 24, 5],
                    [<minecraft:glowstone_dust>, 12, 25],
                    [<minecraft:glowstone_dust>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

if (!oreDict.get("dustIronwood").empty) {
    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/ironwood",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:ironwood_honeycomb",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [oreOutput("dustIronwood", ""), 6, 5],
                        [oreOutput("dustIronwood", ""), 3, 25],
                        [oreOutput("dustIronwood", ""), 1, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [oreOutput("dustIronwood", ""), 6, 5],
                        [oreOutput("dustIronwood", ""), 3, 25],
                        [oreOutput("dustIronwood", ""), 1, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 100]]
            }],
            "time": 200
        }
    );
}

if (!oreDict.get("dustIronwood").empty) {
    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/ironwood_block",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:ironwood_honeycomb_block",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [oreOutput("dustIronwood", ""), 24, 5],
                        [oreOutput("dustIronwood", ""), 12, 25],
                        [oreOutput("dustIronwood", ""), 4, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [oreOutput("dustIronwood", ""), 24, 5],
                        [oreOutput("dustIronwood", ""), 12, 25],
                        [oreOutput("dustIronwood", ""), 4, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 400]]
            }],
            "time": 800
        }
    );
}

if (!oreDict.get("dustFiery").empty) {
    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/fiery",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:fiery_honeycomb",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [oreOutput("dustFiery", ""), 6, 5],
                        [oreOutput("dustFiery", ""), 3, 25],
                        [oreOutput("dustFiery", ""), 1, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [oreOutput("dustFiery", ""), 6, 5],
                        [oreOutput("dustFiery", ""), 3, 25],
                        [oreOutput("dustFiery", ""), 1, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 100]]
            }],
            "time": 200
        }
    );
}

if (!oreDict.get("dustFiery").empty) {
    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/fiery_block",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:fiery_honeycomb_block",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [oreOutput("dustFiery", ""), 24, 5],
                        [oreOutput("dustFiery", ""), 12, 25],
                        [oreOutput("dustFiery", ""), 4, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [oreOutput("dustFiery", ""), 24, 5],
                        [oreOutput("dustFiery", ""), 12, 25],
                        [oreOutput("dustFiery", ""), 4, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 400]]
            }],
            "time": 800
        }
    );
}

if (!oreDict.get("dustKnightmetal").empty) {
    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/knightmetal",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:knightmetal_honeycomb",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [oreOutput("dustKnightmetal", ""), 6, 5],
                        [oreOutput("dustKnightmetal", ""), 3, 25],
                        [oreOutput("dustKnightmetal", ""), 1, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [oreOutput("dustKnightmetal", ""), 6, 5],
                        [oreOutput("dustKnightmetal", ""), 3, 25],
                        [oreOutput("dustKnightmetal", ""), 1, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 100]]
            }],
            "time": 200
        }
    );
}

if (!oreDict.get("dustKnightmetal").empty) {
    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/knightmetal_block",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:knightmetal_honeycomb_block",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [oreOutput("dustKnightmetal", ""), 24, 5],
                        [oreOutput("dustKnightmetal", ""), 12, 25],
                        [oreOutput("dustKnightmetal", ""), 4, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [oreOutput("dustKnightmetal", ""), 24, 5],
                        [oreOutput("dustKnightmetal", ""), 12, 25],
                        [oreOutput("dustKnightmetal", ""), 4, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 400]]
            }],
            "time": 800
        }
    );
}

    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/steeleaf",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:steeleaf_honeycomb",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [<twilightforest:steeleaf_ingot>, 6, 5],
                        [<twilightforest:steeleaf_ingot>, 3, 25],
                        [<twilightforest:steeleaf_ingot>, 1, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [<twilightforest:steeleaf_ingot>, 6, 5],
                        [<twilightforest:steeleaf_ingot>, 3, 25],
                        [<twilightforest:steeleaf_ingot>, 1, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 100]]
            }],
            "time": 200
        }
    );

    ResourcefulBees.addRecipe(
        "mystic_star:centrifuge/steeleaf_block",
        {
            "type": "resourcefulbees:centrifuge",
            "ingredient": "resourcefulbees:steeleaf_honeycomb_block",
            "itemOutputs": [
                {
                    "chance": 0.8,
                    "pool": [
                        [<twilightforest:steeleaf_ingot>, 24, 5],
                        [<twilightforest:steeleaf_ingot>, 12, 25],
                        [<twilightforest:steeleaf_ingot>, 4, 50]
                    ]
                },
                {
                    "chance": 0.3,
                    "pool": [
                        [<twilightforest:steeleaf_ingot>, 24, 5],
                        [<twilightforest:steeleaf_ingot>, 12, 25],
                        [<twilightforest:steeleaf_ingot>, 4, 50]
                    ]
                }
            ],
            "fluidOutputs": [{
                "pool": [[<liquid:honey>, 400]]
            }],
            "time": 800
        }
    );

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/starlight",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:starlight_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_astral_starmetal>, 6, 5],
                    [<farmers_future_delight:raw_astral_starmetal>, 3, 25],
                    [<farmers_future_delight:raw_astral_starmetal>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_astral_starmetal>, 6, 5],
                    [<farmers_future_delight:raw_astral_starmetal>, 3, 25],
                    [<farmers_future_delight:raw_astral_starmetal>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/starlight_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:starlight_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<farmers_future_delight:raw_astral_starmetal>, 24, 5],
                    [<farmers_future_delight:raw_astral_starmetal>, 12, 25],
                    [<farmers_future_delight:raw_astral_starmetal>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<farmers_future_delight:raw_astral_starmetal>, 24, 5],
                    [<farmers_future_delight:raw_astral_starmetal>, 12, 25],
                    [<farmers_future_delight:raw_astral_starmetal>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/refined_obsidian",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:refined_obsidian_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<mekanism:ingot:0>, 6, 5],
                    [<mekanism:ingot:0>, 3, 25],
                    [<mekanism:ingot:0>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<mekanism:nugget:0>, 6, 5],
                    [<mekanism:nugget:0>, 3, 25],
                    [<mekanism:nugget:0>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/refined_obsidian_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:refined_obsidian_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<mekanism:ingot:0>, 24, 5],
                    [<mekanism:ingot:0>, 12, 25],
                    [<mekanism:ingot:0>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<mekanism:nugget:0>, 24, 5],
                    [<mekanism:nugget:0>, 12, 25],
                    [<mekanism:nugget:0>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/refined_glowstone",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:refined_glowstone_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<mekanism:ingot:3>, 6, 5],
                    [<mekanism:ingot:3>, 3, 25],
                    [<mekanism:ingot:3>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<mekanism:nugget:3>, 6, 5],
                    [<mekanism:nugget:3>, 3, 25],
                    [<mekanism:nugget:3>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/refined_glowstone_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:refined_glowstone_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<mekanism:ingot:3>, 24, 5],
                    [<mekanism:ingot:3>, 12, 25],
                    [<mekanism:ingot:3>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<mekanism:nugget:3>, 24, 5],
                    [<mekanism:nugget:3>, 12, 25],
                    [<mekanism:nugget:3>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/void_metal",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:void_metal_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<thaumcraft:nugget:7>, 6, 5],
                    [<thaumcraft:nugget:7>, 3, 25],
                    [<thaumcraft:nugget:7>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<thaumcraft:nugget:7>, 6, 5],
                    [<thaumcraft:nugget:7>, 3, 25],
                    [<thaumcraft:nugget:7>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/void_metal_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:void_metal_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<thaumcraft:nugget:7>, 24, 5],
                    [<thaumcraft:nugget:7>, 12, 25],
                    [<thaumcraft:nugget:7>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<thaumcraft:nugget:7>, 24, 5],
                    [<thaumcraft:nugget:7>, 12, 25],
                    [<thaumcraft:nugget:7>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/brass",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:brass_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<thaumcraft:nugget:8>, 6, 5],
                    [<thaumcraft:nugget:8>, 3, 25],
                    [<thaumcraft:nugget:8>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<thaumcraft:nugget:8>, 6, 5],
                    [<thaumcraft:nugget:8>, 3, 25],
                    [<thaumcraft:nugget:8>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/brass_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:brass_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<thaumcraft:nugget:8>, 24, 5],
                    [<thaumcraft:nugget:8>, 12, 25],
                    [<thaumcraft:nugget:8>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<thaumcraft:nugget:8>, 24, 5],
                    [<thaumcraft:nugget:8>, 12, 25],
                    [<thaumcraft:nugget:8>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/andesite_alloy",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:andesite_alloy_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 1, 1]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 1, 1]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/andesite_alloy_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:andesite_alloy_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 4, 1]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 4, 1]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/neutronium",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:neutronium_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<avaritia:resource:3>, 6, 5],
                    [<avaritia:resource:3>, 3, 25],
                    [<avaritia:resource:3>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<avaritia:resource:3>, 6, 5],
                    [<avaritia:resource:3>, 3, 25],
                    [<avaritia:resource:3>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/neutronium_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:neutronium_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<avaritia:resource:3>, 24, 5],
                    [<avaritia:resource:3>, 12, 25],
                    [<avaritia:resource:3>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<avaritia:resource:3>, 24, 5],
                    [<avaritia:resource:3>, 12, 25],
                    [<avaritia:resource:3>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/infinity",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:infinity_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<contenttweaker:infinity_nugget>, 6, 5],
                    [<contenttweaker:infinity_nugget>, 3, 25],
                    [<contenttweaker:infinity_nugget>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<contenttweaker:infinity_nugget>, 6, 5],
                    [<contenttweaker:infinity_nugget>, 3, 25],
                    [<contenttweaker:infinity_nugget>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/infinity_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:infinity_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<contenttweaker:infinity_nugget>, 24, 5],
                    [<contenttweaker:infinity_nugget>, 12, 25],
                    [<contenttweaker:infinity_nugget>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<contenttweaker:infinity_nugget>, 24, 5],
                    [<contenttweaker:infinity_nugget>, 12, 25],
                    [<contenttweaker:infinity_nugget>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/andesite_alloy_honeycomb",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:andesite_alloy_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 6, 5],
                    [<cogworkbridge:andesite_alloy>, 3, 25],
                    [<cogworkbridge:andesite_alloy>, 1, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 6, 5],
                    [<cogworkbridge:andesite_alloy>, 3, 25],
                    [<cogworkbridge:andesite_alloy>, 1, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/andesite_alloy_honeycomb_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:andesite_alloy_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.8,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 24, 5],
                    [<cogworkbridge:andesite_alloy>, 12, 25],
                    [<cogworkbridge:andesite_alloy>, 4, 50]
                ]
            },
            {
                "chance": 0.3,
                "pool": [
                    [<cogworkbridge:andesite_alloy>, 24, 5],
                    [<cogworkbridge:andesite_alloy>, 12, 25],
                    [<cogworkbridge:andesite_alloy>, 4, 50]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:honey>, 400]]
        }],
        "time": 800
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/starry_honeycomb",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:starry_honeycomb",
        "itemOutputs": [
            {
                "chance": 0.4,
                "pool": [
                    [<astralsorcery:itemcraftingcomponent>, 5, 1000],
                    [<minecraft:nether_star>, 1, 4],
                    [<astralsorcery:itemcraftingcomponent:2>, 1, 50],
                    [<advanced_botany:itemabresource:6>, 2, 10]
                ]
            },
            {
                "chance": 0.1,
                "pool": [
                    [<astralsorcery:itemcraftingcomponent>, 5, 1000],
                    [<minecraft:nether_star>, 1, 4],
                    [<astralsorcery:itemcraftingcomponent:2>, 1, 50],
                    [<advanced_botany:itemabresource:6>, 2, 10]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:resourcefulbees_starry_honey>, 100]]
        }],
        "time": 200
    }
);

ResourcefulBees.addRecipe(
    "mystic_star:centrifuge/starry_honeycomb_block",
    {
        "type": "resourcefulbees:centrifuge",
        "ingredient": "resourcefulbees:starry_honeycomb_block",
        "itemOutputs": [
            {
                "chance": 0.4,
                "pool": [
                    [<astralsorcery:itemcraftingcomponent>, 20, 1000],
                    [<minecraft:nether_star>, 4, 4],
                    [<astralsorcery:itemcraftingcomponent:2>, 4, 50],
                    [<advanced_botany:itemabresource:6>, 8, 10]
                ]
            },
            {
                "chance": 0.1,
                "pool": [
                    [<astralsorcery:itemcraftingcomponent>, 20, 1000],
                    [<minecraft:nether_star>, 4, 4],
                    [<astralsorcery:itemcraftingcomponent:2>, 4, 50],
                    [<advanced_botany:itemabresource:6>, 8, 10]
                ]
            }
        ],
        "fluidOutputs": [{
            "pool": [[<liquid:resourcefulbees_starry_honey>, 400]]
        }],
        "time": 800
    }
);
