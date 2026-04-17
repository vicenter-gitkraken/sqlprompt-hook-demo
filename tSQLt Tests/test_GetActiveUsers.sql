-- tSQLt unit test with messy formatting

create procedure [TestUsers].[test_GetActiveUsers_ReturnsOnlyActive]
as
begin
    -- Assemble
    exec tSQLt.FakeTable @TableName = 'dbo.Users';
    exec tSQLt.FakeTable @TableName = 'dbo.Profiles';

    insert into dbo.Users (UserId, UserName, Email, IsActive, Age)
    values (1, 'alice', 'alice@test.com', 1, 25),
           (2, 'bob', 'bob@test.com', 0, 30);

    insert into dbo.Profiles (UserId, DisplayName)
    values (1, 'Alice A.'),
           (2, 'Bob B.');

    -- Act
    create table #Results (UserId int, UserName nvarchar(100), Email nvarchar(200), DisplayName nvarchar(100));
    insert into #Results exec dbo.usp_GetActiveUsers;

    -- Assert
    declare @count int;
    select @count = count(*) from #Results;

    exec tSQLt.AssertEquals @Expected = 1, @Actual = @count;
end
go
