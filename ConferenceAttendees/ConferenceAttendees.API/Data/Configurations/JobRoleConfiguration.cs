using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace ConferenceAttendees.API.Data.Configurations
{
    public class JobRoleConfiguration : IEntityTypeConfiguration<JobRole>
    {
        public void Configure(EntityTypeBuilder<JobRole> builder)
        {
            builder.HasData(
                new
                {
                    Id = Guid.Parse("a542b320-85cb-4def-83ec-71e8801f2bf2"),
                    Name ="Manager"
                },
                new
                {
                    Id = Guid.Parse("f1136f60-d074-4170-98d5-f4e919869e0b"),
                    Name ="Supervisor"
                },
                new
                {
                    Id = Guid.Parse("e96a72fd-bf91-42aa-a377-b4b19d76524c"),
                    Name ="Sales"
                },
                new
                {
                    Id = Guid.Parse("da2ffcc1-d3d5-4cfa-b170-8420d9a5f383"),
                    Name ="Operations"
                }
            );
        }
    }
}