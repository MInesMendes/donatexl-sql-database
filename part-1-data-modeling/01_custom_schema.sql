/*==============================================================*/
/* DBMS name:      Microsoft SQL Server 2008                    */
/* Created on:     09/10/2022 10:42:41                          */
/*==============================================================*/


if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('CONTAINERS') and o.name = 'FK_CONTAINE_COINTANER_LOCAL_WA')
alter table CONTAINERS
   drop constraint FK_CONTAINE_COINTANER_LOCAL_WA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('COUNTDOWN') and o.name = 'FK_COUNTDOW_TYPE_OF_P_PROMOTIO')
alter table COUNTDOWN
   drop constraint FK_COUNTDOW_TYPE_OF_P_PROMOTIO
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DONATED_ITEMS') and o.name = 'FK_DONATED__CONTAINER_CONTAINE')
alter table DONATED_ITEMS
   drop constraint FK_DONATED__CONTAINER_CONTAINE
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DONATED_ITEMS') and o.name = 'FK_DONATED__REUSED_IT_SOCIAL_P')
alter table DONATED_ITEMS
   drop constraint FK_DONATED__REUSED_IT_SOCIAL_P
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DONATED_ITEMS') and o.name = 'FK_DONATED__STORE_DON_STORES')
alter table DONATED_ITEMS
   drop constraint FK_DONATED__STORE_DON_STORES
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('LOCAL_WAREHOUSE') and o.name = 'FK_LOCAL_WA_LW___NDC_NDC')
alter table LOCAL_WAREHOUSE
   drop constraint FK_LOCAL_WA_LW___NDC_NDC
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('PROMOTIONS') and o.name = 'FK_PROMOTIO_PROMOTION_STORES')
alter table PROMOTIONS
   drop constraint FK_PROMOTIO_PROMOTION_STORES
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('SEASONAL') and o.name = 'FK_SEASONAL_TYPE_OF_P_PROMOTIO')
alter table SEASONAL
   drop constraint FK_SEASONAL_TYPE_OF_P_PROMOTIO
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('STORES') and o.name = 'FK_STORES_STORE___N_NDC')
alter table STORES
   drop constraint FK_STORES_STORE___N_NDC
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('STORES_MENTIONED') and o.name = 'FK_STORES_M_STORES_ME_NEWSLETT')
alter table STORES_MENTIONED
   drop constraint FK_STORES_M_STORES_ME_NEWSLETT
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('STORES_MENTIONED') and o.name = 'FK_STORES_M_STORES_ME_STORES')
alter table STORES_MENTIONED
   drop constraint FK_STORES_M_STORES_ME_STORES
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('CONTAINERS')
            and   name  = 'COINTANER___LW_FK'
            and   indid > 0
            and   indid < 255)
   drop index CONTAINERS.COINTANER___LW_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('CONTAINERS')
            and   type = 'U')
   drop table CONTAINERS
go

if exists (select 1
            from  sysobjects
           where  id = object_id('COUNTDOWN')
            and   type = 'U')
   drop table COUNTDOWN
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DONATED_ITEMS')
            and   name  = 'REUSED_ITEMS_FK'
            and   indid > 0
            and   indid < 255)
   drop index DONATED_ITEMS.REUSED_ITEMS_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DONATED_ITEMS')
            and   name  = 'STORE_DONATIONS_FK'
            and   indid > 0
            and   indid < 255)
   drop index DONATED_ITEMS.STORE_DONATIONS_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DONATED_ITEMS')
            and   name  = 'CONTAINER_DONATIONS_FK'
            and   indid > 0
            and   indid < 255)
   drop index DONATED_ITEMS.CONTAINER_DONATIONS_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('DONATED_ITEMS')
            and   type = 'U')
   drop table DONATED_ITEMS
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('LOCAL_WAREHOUSE')
            and   name  = 'LW___NDC_FK'
            and   indid > 0
            and   indid < 255)
   drop index LOCAL_WAREHOUSE.LW___NDC_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('LOCAL_WAREHOUSE')
            and   type = 'U')
   drop table LOCAL_WAREHOUSE
go

if exists (select 1
            from  sysobjects
           where  id = object_id('NDC')
            and   type = 'U')
   drop table NDC
go

if exists (select 1
            from  sysobjects
           where  id = object_id('NEWSLETTER')
            and   type = 'U')
   drop table NEWSLETTER
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('PROMOTIONS')
            and   name  = 'PROMOTIONS_IN_STORES_FK'
            and   indid > 0
            and   indid < 255)
   drop index PROMOTIONS.PROMOTIONS_IN_STORES_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('PROMOTIONS')
            and   type = 'U')
   drop table PROMOTIONS
go

if exists (select 1
            from  sysobjects
           where  id = object_id('SEASONAL')
            and   type = 'U')
   drop table SEASONAL
go

if exists (select 1
            from  sysobjects
           where  id = object_id('SOCIAL_PROJECT')
            and   type = 'U')
   drop table SOCIAL_PROJECT
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('STORES')
            and   name  = 'STORE___NDC_FK'
            and   indid > 0
            and   indid < 255)
   drop index STORES.STORE___NDC_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('STORES')
            and   type = 'U')
   drop table STORES
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('STORES_MENTIONED')
            and   name  = 'STORES_MENTIONED2_FK'
            and   indid > 0
            and   indid < 255)
   drop index STORES_MENTIONED.STORES_MENTIONED2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('STORES_MENTIONED')
            and   name  = 'STORES_MENTIONED_FK'
            and   indid > 0
            and   indid < 255)
   drop index STORES_MENTIONED.STORES_MENTIONED_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('STORES_MENTIONED')
            and   type = 'U')
   drop table STORES_MENTIONED
go

/*==============================================================*/
/* Table: CONTAINERS                                            */
/*==============================================================*/
create table CONTAINERS (
   ID_CONTAINER         numeric              identity,
   ID_LW                numeric              not null,
   LATITUDE             decimal              not null,
   LONGITUDE            decimal              not null,
   "FULL"               binary(1)            not null,
   constraint PK_CONTAINERS primary key nonclustered (ID_CONTAINER),
   constraint AK_IDENTIFIER_2_CONTAINE unique (LATITUDE, LONGITUDE)
)
go

/*==============================================================*/
/* Index: COINTANER___LW_FK                                     */
/*==============================================================*/
create index COINTANER___LW_FK on CONTAINERS (
ID_LW ASC
)
go

/*==============================================================*/
/* Table: COUNTDOWN                                             */
/*==============================================================*/
create table COUNTDOWN (
   ID_PROMOTION         numeric              not null,
   PRICE                money                not null,
   STARTDATE            datetime             not null,
   DISCOUNTPERDAY       money                not null,
   constraint PK_COUNTDOWN primary key (ID_PROMOTION)
)
go

/*==============================================================*/
/* Table: DONATED_ITEMS                                         */
/*==============================================================*/
create table DONATED_ITEMS (
   ID_ITEMS             numeric              identity,
   ID_INSTITUTION       numeric              null,
   ID_STORE             numeric              null,
   ID_CONTAINER         numeric              null,
   DONATIONSTYPE        varchar(50)          not null
      constraint CKC_DONATIONSTYPE_DONATED_ check (DONATIONSTYPE in ('Used Clothes','Shoes','Accessories')),
   "USE"                varchar(50)          not null
      constraint CKC_USE_DONATED_ check ("USE" in ('Resale','Recycling','Reuse','Elimination')),
   CATEGORY             varchar(50)          not null
      constraint CKC_CATEGORY_DONATED_ check (CATEGORY in ('Clothing','Accessory','Shoes','Jewerly','Interior Textiles','Stuffed Animal')),
   SUBCATEGORY          varchar(50)          null
      constraint CKC_SUBCATEGORY_DONATED_ check (SUBCATEGORY is null or (SUBCATEGORY in ('Shirt','Pants','Skirt'))),
   SIZE                 varchar(10)          null
      constraint CKC_SIZE_DONATED_ check (SIZE is null or (SIZE in ('XS','S','M','L','XL','XXL'))),
   SEASON               varchar(20)          null
      constraint CKC_SEASON_DONATED_ check (SEASON is null or (SEASON in ('Summer','Fall','Winter','Spring'))),
   SECTION              varchar(20)          null
      constraint CKC_SECTION_DONATED_ check (SECTION is null or (SECTION in ('Man','Woman','Kids'))),
   BRAND                varchar(50)          null,
   PREMIUM              binary(10)           null,
   PRICE                money                null,
   constraint PK_DONATED_ITEMS primary key nonclustered (ID_ITEMS)
)
go

/*==============================================================*/
/* Index: CONTAINER_DONATIONS_FK                                */
/*==============================================================*/
create index CONTAINER_DONATIONS_FK on DONATED_ITEMS (
ID_CONTAINER ASC
)
go

/*==============================================================*/
/* Index: STORE_DONATIONS_FK                                    */
/*==============================================================*/
create index STORE_DONATIONS_FK on DONATED_ITEMS (
ID_STORE ASC
)
go

/*==============================================================*/
/* Index: REUSED_ITEMS_FK                                       */
/*==============================================================*/
create index REUSED_ITEMS_FK on DONATED_ITEMS (
ID_INSTITUTION ASC
)
go

/*==============================================================*/
/* Table: LOCAL_WAREHOUSE                                       */
/*==============================================================*/
create table LOCAL_WAREHOUSE (
   ID_LW                numeric              identity,
   ID_NDC               numeric              not null,
   STREET_NAME          varchar(50)          not null,
   BUILDING_NUMBER      varchar(10)          not null,
   FLOOR_NUMBER         varchar(10)          not null,
   POSTAL_CODE          varchar(20)          not null,
   constraint PK_LOCAL_WAREHOUSE primary key nonclustered (ID_LW),
   constraint AK_AI_1_LOCAL_WA unique (STREET_NAME, BUILDING_NUMBER, FLOOR_NUMBER, POSTAL_CODE)
)
go

/*==============================================================*/
/* Index: LW___NDC_FK                                           */
/*==============================================================*/
create index LW___NDC_FK on LOCAL_WAREHOUSE (
ID_NDC ASC
)
go

/*==============================================================*/
/* Table: NDC                                                   */
/*==============================================================*/
create table NDC (
   ID_NDC               numeric              identity,
   COUNTRY              varchar(50)          null,
   constraint PK_NDC primary key nonclustered (ID_NDC)
)
go

/*==============================================================*/
/* Table: NEWSLETTER                                            */
/*==============================================================*/
create table NEWSLETTER (
   ID_NEWSLETTER        numeric              identity,
   FIRST_NAME           varchar(50)          not null,
   LAST_NAME            varchar(50)          not null,
   PHONE_NUMBER         varchar(20)          null,
   EMAIL                varchar(100)         not null,
   constraint PK_NEWSLETTER primary key nonclustered (ID_NEWSLETTER),
   constraint AK_AI_1_NEWSLETT unique (EMAIL)
)
go

/*==============================================================*/
/* Table: PROMOTIONS                                            */
/*==============================================================*/
create table PROMOTIONS (
   ID_PROMOTION         numeric              identity,
   ID_STORE             numeric              not null,
   START_DATE           datetime             not null,
   FINISH_DATE          datetime             not null,
   constraint PK_PROMOTIONS primary key nonclustered (ID_PROMOTION)
)
go

/*==============================================================*/
/* Index: PROMOTIONS_IN_STORES_FK                               */
/*==============================================================*/
create index PROMOTIONS_IN_STORES_FK on PROMOTIONS (
ID_STORE ASC
)
go

/*==============================================================*/
/* Table: SEASONAL                                              */
/*==============================================================*/
create table SEASONAL (
   ID_PROMOTION         numeric              not null,
   STOREWIDE            binary(1)            not null,
   __DISCOUNTS          numeric(3)           not null,
   constraint PK_SEASONAL primary key (ID_PROMOTION)
)
go

/*==============================================================*/
/* Table: SOCIAL_PROJECT                                        */
/*==============================================================*/
create table SOCIAL_PROJECT (
   ID_INSTITUTION       numeric              identity,
   NAME                 varchar(100)         null,
   POSTALCODE           varchar(20)          null,
   constraint PK_SOCIAL_PROJECT primary key nonclustered (ID_INSTITUTION),
   constraint AK_IDENTIFIER_2_SOCIAL_P unique (POSTALCODE)
)
go

/*==============================================================*/
/* Table: STORES                                                */
/*==============================================================*/
create table STORES (
   ID_STORE             numeric              identity,
   ID_NDC               numeric              not null,
   PREMIUM              binary(10)           not null,
   STREET_NAME          varchar(50)          not null,
   BUILDING_NUMBER      varchar(10)          not null,
   FLOOR_NUMBER         varchar(10)          not null,
   POSTAL_CODE          varchar(20)          not null,
   LATITUDE             decimal              not null,
   LONGITUDE            decimal              not null,
   constraint PK_STORES primary key nonclustered (ID_STORE),
   constraint AK_IDENTIFIER_1_STORES unique (STREET_NAME, BUILDING_NUMBER, FLOOR_NUMBER, POSTAL_CODE),
   constraint AK_IDENTIFIER_3_STORES unique (LATITUDE, LONGITUDE)
)
go

/*==============================================================*/
/* Index: STORE___NDC_FK                                        */
/*==============================================================*/
create index STORE___NDC_FK on STORES (
ID_NDC ASC
)
go

/*==============================================================*/
/* Table: STORES_MENTIONED                                      */
/*==============================================================*/
create table STORES_MENTIONED (
   ID_NEWSLETTER        numeric              not null,
   ID_STORE             numeric              not null,
   constraint PK_STORES_MENTIONED primary key (ID_NEWSLETTER, ID_STORE)
)
go

/*==============================================================*/
/* Index: STORES_MENTIONED_FK                                   */
/*==============================================================*/
create index STORES_MENTIONED_FK on STORES_MENTIONED (
ID_NEWSLETTER ASC
)
go

/*==============================================================*/
/* Index: STORES_MENTIONED2_FK                                  */
/*==============================================================*/
create index STORES_MENTIONED2_FK on STORES_MENTIONED (
ID_STORE ASC
)
go

alter table CONTAINERS
   add constraint FK_CONTAINE_COINTANER_LOCAL_WA foreign key (ID_LW)
      references LOCAL_WAREHOUSE (ID_LW)
go

alter table COUNTDOWN
   add constraint FK_COUNTDOW_TYPE_OF_P_PROMOTIO foreign key (ID_PROMOTION)
      references PROMOTIONS (ID_PROMOTION)
go

alter table DONATED_ITEMS
   add constraint FK_DONATED__CONTAINER_CONTAINE foreign key (ID_CONTAINER)
      references CONTAINERS (ID_CONTAINER)
go

alter table DONATED_ITEMS
   add constraint FK_DONATED__REUSED_IT_SOCIAL_P foreign key (ID_INSTITUTION)
      references SOCIAL_PROJECT (ID_INSTITUTION)
go

alter table DONATED_ITEMS
   add constraint FK_DONATED__STORE_DON_STORES foreign key (ID_STORE)
      references STORES (ID_STORE)
go

alter table LOCAL_WAREHOUSE
   add constraint FK_LOCAL_WA_LW___NDC_NDC foreign key (ID_NDC)
      references NDC (ID_NDC)
go

alter table PROMOTIONS
   add constraint FK_PROMOTIO_PROMOTION_STORES foreign key (ID_STORE)
      references STORES (ID_STORE)
go

alter table SEASONAL
   add constraint FK_SEASONAL_TYPE_OF_P_PROMOTIO foreign key (ID_PROMOTION)
      references PROMOTIONS (ID_PROMOTION)
go

alter table STORES
   add constraint FK_STORES_STORE___N_NDC foreign key (ID_NDC)
      references NDC (ID_NDC)
go

alter table STORES_MENTIONED
   add constraint FK_STORES_M_STORES_ME_NEWSLETT foreign key (ID_NEWSLETTER)
      references NEWSLETTER (ID_NEWSLETTER)
go

alter table STORES_MENTIONED
   add constraint FK_STORES_M_STORES_ME_STORES foreign key (ID_STORE)
      references STORES (ID_STORE)
go

