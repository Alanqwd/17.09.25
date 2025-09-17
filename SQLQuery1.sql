use Airport;
  
  go

  Create Table Tickets 
  (
  id int Identity(1,1) Primary Key,
  goods_id nvarchar(max),
  amount nvarchar(max),
  sale_id int,
  discount nvarchar(max)
  );

  go

  Create Table balances
  (
  id int identity(1,1) Primary key,
  goods_id nvarchar(100),
  amount nvarchar(100)
  );

  go
  Create table goods
  (
  id int identity(1,1) primary key,
  name nvarchar(100),
  price money,
  articl nvarchar(100),
  type_id int,
  age_limit int

  );
  go

Create TRIGGER goods_for_ticket_exist
On tickets
Instead Of Insert /* After - после запроса работает, Instead - вместо запроса Insert */
As
Begin
 /* Inserted - служебная табл с инфой о том что что пытались вставить в табл */
 Insert into tickets(goods_id,amount,sale_id,discount)
 Select ins.goods_id, ins.amount, ins.sale_id, ins.discount
 From inserted As ins left join balances As bal On bal.goods_id = ins.goods_id
 Where ins.amount <= bal.amount

 Update b Set amount = b.amount - i.amount
 from
 balances As b left join inserted As i on b.goods_id = i.goods_id
 Where i.amount <= b.amount
 If Exists
 (
  Select *
 From inserted As ins left join balances As bal On bal.goods_id = ins.goods_id
 Where bal.goods_id is null or ins.amount > bal.amount
 )
 Begin
 Raiserror('недостаточно товаров или товар не существует',16,1);

    END
End;

/*
для insert триггеров у нас есть таблица inserted
для delete триггеров у нас есть таблица deleted 
для update триггеров у нас есть таблица old и new -- inserted и deleted 
*/