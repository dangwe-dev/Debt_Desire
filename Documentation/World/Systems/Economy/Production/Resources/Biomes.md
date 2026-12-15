
## Biomes & Resources

The resources in the city are at the core of everything. Every resource can be used in many industries so the entities who have control over them are essentially the most powerful groups in the world of "Debt & Desire".
The lands where these resources hail from are separated into six types and these types are called "Biomes". When these biomes are brought together, they make up the entire ressource landscape of the "Debt & Desire" world.
The Biome types are;

- Fields
- Pastures
- Forests
- Highlands
- Waters
- Wetlands


### Fields

This biome represents wide meadows and extensive agricultural acreage. Fields are mainly used for agricultural purposes. Hence its industry obligations point to industries who rely on agricultural products.

#### Fields =={blue}Industry Obligations==

##### - Agriculture
##### - Food Processing
##### - Textiles
##### - Chemicals


### Pastures

This biome,is mostly used to breed animals and for farming. So its industry obligations have to do with industries relying on animal products.

#### Pastures =={blue}Industry Obligations==

##### - Food Processing
##### - Leather


### Forests

Forests are a great source of foods, fruits and a variety of plants but mainly they provide wood. The forest biome's industry obligations are straight forward. They point to wood productions and food.

#### Forests =={blue}Industry Obligations==
##### - Food Processing
##### - Forestry


### Highlands

This biome is the backbone of Victorian economy. Its mountain like regions where mining and excavating takes place aliment the energy sector and this sector is the sector in which the player operates. Furthermore Highlands are the biomes with the most financial success overall. The basin in which the city is located implies heavy amounts of mines.

#### Highlands =={blue}Industry Obligations==

##### - Mining
##### - Metals
##### - Chemicals


### Waters

This biome, is where the fishing and diving takes place. The biome contains water and sand and so the industry obligations linear in logic

#### Waters =={blue}Industry Obligations==

##### - Fish
##### - Glass


### Wetlands

This biome is home to minerals and other resources you can find in humid lands.

#### Wetlands =={blue}Industry Obligations==

##### - Ceramics
##### - Mining
##### - Metals
##### - Fish
##### - Food Processing


# Biome Distribution


Biomes refer to the different types of land found on estates. every estate, has 5 active biome slots. Every slot can be occupied by one out of the 6 biomes available in the system.
The distribution process is done by a loop that starts out selecting a random biome and then loops back to select another one until the 5 slots are filled. Each slot selection decreases the likeliness of the next slot getting a different biome. 
Different Aristocratic titles provide average outcomes for lands they own. 
Meaning every title carries with it its own parameters for biome selection. The highest titles are more likely to have 5 different biomes active on their lands and the lowest titles are lucky to get 2. No land can contain all of the 6 biomes. 

This way all biomes are present at the start of the game with higher titles being more likely to have richer lands and lower titles modest lands. 


As Estates are generated, the first biome selected for a given estate depends on the biome minimum requirements. The system as a whole respects a value representing the minimum required biomes active at the beginning of the game.  This ensures every biome is selected equally on first selection only. The result of that system is the first biome slot will check the minimum requirement for biomes and fulfill one. Then the other four slots will be filled. Onto the next estate the first slot will again check for minimum requirements only this time they will be more complete. The first slot again fills up the first slot by looking at the minimum biome requirements. Biome instancing weights are always being used to select which biome fills the slot whether we are dealing with minimum requirements or random biome selection after having checked the first slot.

 

 
### Biome Minimum Requirements
Biomes are relevant to estates. Estates, are relevant to the aristocracy. The aristocracy, has around 20 active families in Victoria at the population baseline count. Meaning at 1000 citizens which is the baseline there are around 20 aristocratic families. This coupled with the 6 available biomes makes it so every biome has a minimum of 3 instances per game. 

#### Biome Minimum Requirement = 3

## Biome Instancing Weights


| Biome     | Weight         |
| --------- | -------------- |
| Fields    | 15% Spawn Rate |
| Pastures  | 15% Spawn Rate |
| Forests   | 15% Spawn Rate |
| Highlands | 25% Spawn Rate |
| Waters    | 15% Spawn Rate |
| Wetlands  | 15% Spawn Rate |

The weights allow for biome variety. Victoria, is located within a large basin with the surrounding environment being rocky in majority. Hence the Highlands have more chances of occupying a biome slot. 
