using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace ConferenceAttendees.API.Data.Configurations
{
    public class GenderConfiguration : IEntityTypeConfiguration<Gender>
    {
        public void Configure(EntityTypeBuilder<Gender> builder)
        {
            builder.HasData(
                new Gender
                {
                    Id = Guid.Parse("c9b917e0-43ae-472f-8609-29c71a8b05f5"),
                    Name = "Male"
                },
                new Gender
                {
                    Id = Guid.Parse("0c90c113-23d2-4dae-ab4d-e1c61295b174"),
                    Name = "Female"
                }
            );
        }
    }
}