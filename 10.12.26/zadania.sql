#zadanie1
select * from CLIENT
where CLIENT_ID not in (
select CLIENT_ID
from `ORDER`
where CLIENT_ID is not null;

select CLIENT.*
from CLIENT
left join `ORDER` on CLIENT.CLIENT_ID = `ORDER`.CLIENT_ID
where `ORDER`.ORDER_ID is null;


#zadanie2
select UNIT_OF_MEASUREMENT.UNIT_NAME
from INVENTORY
right join  UNIT_OF_MEASUREMENT on INVENTORY.UNIT_ID =   UNIT_OF_MEASUREMENT.UNIT_ID
where INVENTORY.UNIT_ID is null;

#zadanie3
select PRODUCT_NAME,
ROUND(avg(PRODUCT.PURCHASE_PRICE - ORDER_POSITION.SELL_PRICE),2) as srednia_roznica
from PRODUCT
inner join PRODUCT on `ORDER`.ORDER_ID = PRODUCT.ORDER_ID
ORDER BY srednia_roznica desc;



#zadanie4
























