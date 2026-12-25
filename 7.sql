CREATE database apple;
USE apple;
CREATE table appledata(
mdlid int,
mdlname varchar(100),
mdlmfg int,
mdlloc varchar(50)
);
select * from appledata;

INSERT INTO appledata (mdlid, mdlname, mdlmfg, mdlloc) values (231, "iphone12", 2019, "caf");
INSERT INTO appledata (mdlid, mdlname, mdlmfg, mdlloc) values (236, "iphone14pro", 2021, "ind");
INSERT INTO appledata (mdlid, mdlname, mdlmfg, mdlloc) values (222, "iphone16plus", 2024, "bax");
INSERT INTO appledata (mdlid, mdlname, mdlmfg, mdlloc) values (230, "iphoneair", 2025, "chi");
