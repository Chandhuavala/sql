create database Instagram;
use Instagram;
create table Users(
Id int primary key auto_increment,
Name varchar(100),
EmailId varchar(255),
PhoneNumber varchar(25),
createdAt datetime default now()
);

insert into Users(Name, EmailId, PhoneNumber)values("Chandu", "chandu@gmail.com", 9502239340);
insert into Users(Name, EmailId, PhoneNumber)values("Bobby", "bobs@gmail.com", 63759834573);
insert into Users(Name, EmailId, PhoneNumber)values("Himanth", "hima@gmail.com", "346237647");

select * from Users where Name like '%an%';
-- function
select Count(*) as usercount from Users;
select Count(*) from Users;
select upper(Name) as NAMES from Users;
select * from Users;

create table UserMetadata(
Id int primary key auto_increment,
UserId int,
followersCount int default 0,
followingCount int default 0,
PostsCount int default 0,
Bio varchar(255),
foreign key (UserId) references
Users(Id)
);

insert into UserMetadata(UserId, followersCount, followingCount, PostsCount, Bio)
values(1, 373, 272, 7, "OM NAMAH SHIVAYA");
insert into UserMetadata(UserId, followersCount, followingCount, PostsCount, Bio)
values(2, 678, 400, 16, "SARVAM SHIVAM");

update UserMetadata set followersCount=372 where UserId=1;
update UserMetadata set followersCount=700 where UserId=2;

-- delete from UserMetadata where UserId=2;

-- filtering
select * from UserMetadata where followersCount in (372,46,700);
select * from UserMetadata where followersCount Between 200 and 400;

-- function aggregate
select sum(followersCount)as followersum from UserMetadata;
select avg(followersCount) as followerAvg from UserMetadata;
select min(followingCount) as FollowingMin from UserMetadata;
select max(followingCount) as FollowingMax from UserMetadata;

select * from UserMetadata;

create table Posts(
Id int primary key auto_increment,
UserId int,
PostDes varchar(1000),
LikesCount int default 0,
CommentsCount int default 0,
PostedDate datetime default now(),
foreign key (UserId) references
Users(Id)
);
insert into Posts(UserId, PostDes, LikesCount, CommentsCount)
values(1, "Hii", 60, 5);
select * from Posts;

create table PostMedia(
Id int primary key auto_increment,
PostId int,
ImageLink varchar(255),
foreign key (PostId) references
Posts(Id)
);

insert into PostMedia(PostId, ImageLink)values(1, "google.com/image");
insert into PostMedia(PostId, ImageLink)values(1, "google.com/image1");
select * from PostMedia;

create table PostComments(
Id int primary key auto_increment,
PostId int,
CommentedBy int,
Comment varchar(255),
CommentedOn datetime default now(),
foreign key (PostId) references
Posts(Id),
foreign key (CommentedBy) references
Users(Id)
);
insert into PostComments(PostId, CommentedBy, Comment)
values(1, 2, "SuperBro");
select * from PostComments;

create table Userfollowers(
Id int primary key auto_increment,
UserId int,
followerId int,
foreign key (UserId) references
Users(Id),
foreign key (UserId) references
Users(Id)
);

create table userfollowing(
Id int primary key auto_increment,
UserId int,
followingId int,
foreign key (UserId) references
Users(Id),
foreign key(UserId) references
Users(Id)
);

-- Views:
create view vw_Users as select * from Users;
select * from vw_Users;
create view vw_userMetadata as select * from UserMetadata;
select * from vw_userMetadata;

-- JOINS:
select * from Posts p INNER JOIN Users u on p.UserId=u.Id;
select * from Posts p LEFT JOIN Users u on p.UserId=u.Id;
select * from Posts p RIGHT JOIN Users u on p.UserId=u.Id;