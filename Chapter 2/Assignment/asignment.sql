use cape_codd;

select i.SKU, i.SKU_Description, i.WarehouseID, w.WarehouseCity, w.WarehouseState from INVENTORY i, WAREHOUSE w where i.WarehouseID = w.WarehouseID and (w.WarehouseCity = 'Atlanta' or w.WarehouseCity = 'Bangor' or w.WarehouseCity = 'Chicago'); -- 2.40
select i.SKU, i.SKU_Description, i.WarehouseID, w.WarehouseCity, w.WarehouseState from INVENTORY i, WAREHOUSE w where i.WarehouseID = w.WarehouseID and w.WarehouseCity in ('Atlanta', 'Bangor', 'Chicago');-- 2.41 
select i.SKU, i.SKU_Description, i.WarehouseID, w.WarehouseCity, w.WarehouseState from INVENTORY i, WAREHOUSE w where i.WarehouseID = w.WarehouseID and (w.WarehouseCity != 'Atlanta' or w.WarehouseCity <> 'Bangor' or w.WarehouseCity <> 'Chicago'); -- 2.42 
select i.SKU, i.SKU_Description, i.WarehouseID, w.WarehouseCity, w.WarehouseState from INVENTORY i, WAREHOUSE w where i.WarehouseID = w.WarehouseID and w.WarehouseCity not in ('Atlanta', 'Bangor', 'Chicago');-- 2.43
select CONCAT(i.SKU_Description, ' is located in ', w.WarehouseCity) as ItemLocation from INVENTORY i, WAREHOUSE w where i.WarehouseID = w.WarehouseID ;-- 2.44 
select SKU, SKU_Description, WarehouseID from INVENTORY where WarehouseID in (select WarehouseID from WAREHOUSE where Manager = 'Lucille Smith');-- 2.45 
select i.SKU, i.SKU_Description, i.WarehouseID from INVENTORY i, WAREHOUSE w where  i.WarehouseID = w.WarehouseID and w.Manager = 'Lucille Smith';-- 2.46
select i.SKU, i.SKU_Description, i.WarehouseID from INVENTORY i join WAREHOUSE w on  i.WarehouseID = w.WarehouseID and w.Manager = 'Lucille Smith';-- 2.47 
select WarehouseID, AVG(QuantityOnHand) from INVENTORY where WarehouseID in (select WarehouseID from WAREHOUSE where Manager = 'Lucille Smith') group by WarehouseID;-- 2.48 
select i.WarehouseID, AVG(i.QuantityOnHand) from INVENTORY i, WAREHOUSE w where i.WarehouseID = w.WarehouseID and w.Manager = 'Lucille Smith' group by i.WarehouseID;-- 2.49 
select i.WarehouseID, AVG(i.QuantityOnHand) from INVENTORY i join WAREHOUSE w on i.WarehouseID = w.WarehouseID and w.Manager = 'Lucille Smith' group by i.WarehouseID;-- 2.50 
select w.WarehouseID, w.WarehouseCity, w.WarehouseState, w.Manager, i.SKU, i.SKU_Description, i.QuantityOnHand from INVENTORY i join WAREHOUSE w on i.WarehouseID = w.WarehouseID where w.Manager = 'Lucille Smith';-- 2.51
select WarehouseID, QuantityOnOrder, SUM(QuantityOnOrder) as TotalItemsOnOrder, SUM(QuantityOnHand) as TotalItemsOnHand from INVENTORY group by WarehouseID, QuantityOnOrder; -- 2.52 
select w.WarehouseID, w.WarehouseCity, w.WarehouseState, w.Manager, w.SquareFeet, i.SKU, i.SKU_Description, i.QuantityOnHand, i.QuantityOnOrder from WAREHOUSE w left join INVENTORY i on w.WarehouseID = i.WarehouseID;-- 2.55 