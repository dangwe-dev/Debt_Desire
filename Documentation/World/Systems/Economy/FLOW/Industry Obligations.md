

There are 24 Industry Obligations, representing every industry present in Victoria. See [[Industry List]].
An industry obligation, is a container for the functions of industry. [[Functions of Industry]] defines five roles industries can have and assigns minimum one out of those five roles to every industry.
The obligations serve as the incarnation of these roles.

## How it Works

A obligation is the incarnation of an industry's entire set of functions.
The purpose of the obligation is to track the flow of currency and goods across the economy. The resources in the city are simplified to facilitate the economy structure of the game. There is no practical value in identifying every individual resource. The existing practical value that can be used within the project is the number of industries in Victoria. Hence these industries are given actors that can track whatever is produced in the world.
These actors are the Industry Obligations. 

## Tags

Tags, are taken from the "roles" in [[Functions of Industry]].
If an obligation has a "Producer" tag, it means this obligation generates something.
suppliers tags output, manufacturer tags receive, distributor and service tags mean the player and the NPC's can interact whatever the obligation is assigned to. 

##### Every Instance of an Industry Obligation, has its own parameters. Intrinsically, its the same. The tags on the obligation are constant so they cannot change but the value of the obligation instance can. 

##### Though the tags cannot change, they can be inactive. Tag activity is also a constant.

=={purple}##### See [[Tag Functions]] for "Tag Logic"==


### INDUSTRY OBLIGATION TABLE

| **INDUSTRY<br>**     | **TAGS**                                                                     | ESTATES<br>ACTIVITY                                            | FACTORIES<br>ACTIVITY                                          | COMMERCE<br>ENTITY<br>ACTIVITY                                 |
| ---------------- | ---------------------------------------------------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------- |
| **Agriculture**      | **- Producer<br>- Supplier<br>- Manufacturer**                               | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             | - VOID<br>- VOID<br>- VOID                                     |
| **Fishing**          | **- Producer<br>- Supplier<br>- Manufacturer**                               | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             | - VOID<br>- VOID<br>- VOID                                     |
| **Mining**           | **- Producer<br>- Supplier<br>- Manufacturer**                               | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             | - VOID<br>- VOID<br>- VOID                                     |
| **Forestry**         | **- Producer<br>- Supplier<br>- Manufacturer**                               | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             | - VOID<br>- VOID<br>- VOID                                     |
| **Food Processing**  | **- Producer<br>- Supplier<br>- Manufacturor<br>- Distributor<br>- Service** | - Active<br>- Active<br>- Inactive<br>- Inactive<br>- Inactive | - Inactive<br>- Active<br>- Active<br>- Inactive<br>- Inactive | - Inactive<br>- Inactive<br>- Inactive<br>- Active<br>- Active |
| **Textiles**         | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - Active<br>- Active<br>- Inactive<br>- Inactive               | - Inactive<br>- Active<br>- Active<br>- Inactive               | - Inactive<br>- Inactive<br>- Inactive<br>- Active             |
| **Leather**          | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - Active<br>- Active<br>- Inactive<br>- Inactive               | - Inactive<br>- Inactive<br>- Active<br>- Active               | - Inactive<br>- Inactive<br>- Inactive<br>- Active             |
| **Woodcraft**        | **- Supplier<br>- Manufacturer<br>- Distributor**                            | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             |
| **Stone craft**      | **- Supplier<br>- Manufacturer<br>- Distributor**                            | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             |
| **Ceramics**         | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - Active<br>- Active<br>- Inactive<br>- Inactive               | - Inactive<br>- Active<br>- Active<br>- Inactive               | - Inactive<br>- Inactive<br>- Active<br>- Active               |
| **Glass**            | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - VOID<br>- VOID<br>- VOID<br>- VOID                           | - Inactive<br>- Active<br>- Active<br>- Inactive               | - Inactive<br>- Inactive<br>- Inactive<br>- Active             |
| **Paper & Printing** | **- Supplier<br>- Manufacturer<br>- Distributor**                            | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Inactive<br>- Active                           |
| **Metals**           | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - Active<br>- Active<br>- Inactive<br>- Inactive               | - Inactive<br>- Active<br>- Active<br>- Inactive               | - Inactive<br>- Inactive<br>- Active<br>- Active               |
| **Steel**            | **- Supplier<br>- Manufacturer<br>- Distributor**                            | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             |
| **Machinery**        | **- Supplier<br>- Manufacturer<br>- Distributor**                            | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Inactive<br>- Active                           |
| **Chemicals**        | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - Active<br>- Active<br>- Inactive<br>- Inactive               | - Inactive<br>- Active<br>- Active<br>- Inactive               | - Inactive<br>- Active<br>- Active<br>- Active                 |
| **Construction**     | **- Service**                                                                | - VOID                                                         | - VOID                                                         | - Active                                                       |
| **Utilities**        | **- Service**                                                                | - VOID                                                         | - VOID                                                         | - Active                                                       |
| **Fuel**             | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor<br>- Service** | - Active<br>- Active<br>- Inactive<br>- Inactive<br>- Inactive | - Active<br>- Active<br>- Active<br>- Inactive<br>- Inactive   | - Active<br>- Active<br>- Active<br>- Active<br>- Active       |
| **Transportation**   | **- Manufacturor<br>- Distributor<br>- Service**                             | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Inactive<br>- Inactive                           | - Inactive<br>- Active<br>- Active                             |
| **Medicine**         | **- Manufacturer<br>- Distributor**                                          | - VOID<br>- VOID                                               | - VOID<br>- VOID                                               | - Active<br>- Active                                           |
| **Armory**           | **- Supplier<br>- Manufacturer<br>- Distributor**                            | - VOID<br>- VOID<br>- VOID                                     | - Active<br>- Active<br>- Inactive                             | - Inactive<br>- Active<br>- Active                             |
| **Imports**          | **- Supplier<br>- Distributor**                                              | - Active<br>- Inactive                                         | - VOID<br>- VOID                                               | - Inactive<br>- Active                                         |
| **Magic Tools**      | **- Producer<br>- Supplier<br>- Manufacturer<br>- Distributor**              | - VOID<br>- VOID<br>- VOID<br>- VOID                           | - VOID<br>- VOID<br>- VOID<br>- VOID                           | - Active<br>- Active<br>- Active<br>- Active                   |





	



