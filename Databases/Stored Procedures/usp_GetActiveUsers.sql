-- Sample stored procedure with inconsistent formatting
-- The pre-commit hook should auto-format this on commit

create procedure [dbo].[usp_GetActiveUsers]
    @MinAge int = 18,
    @MaxAge int = 99
as
begin
    set nocount on;

    select
        u.UserId,
        u.UserName,
        u.Email,
        p.DisplayName
    from dbo.Users u
    inner join dbo.Profiles p on u.UserId = p.UserId
    where u.IsActive = 1
        and u.Age between @MinAge and @MaxAge
    order by u.UserName;
end
go
