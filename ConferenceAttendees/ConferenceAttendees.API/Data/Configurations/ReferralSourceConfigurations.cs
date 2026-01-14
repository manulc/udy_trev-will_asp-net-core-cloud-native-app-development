using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace ConferenceAttendees.API.Data.Configurations
{
    public class ReferralSourceConfiguration : IEntityTypeConfiguration<ReferralSource>
    {
        public void Configure(EntityTypeBuilder<ReferralSource> builder)
        {
            builder.HasData(
                new ReferralSource()
                {
                    Id = Guid.Parse("ae5ecdc5-eedc-4542-b2a5-b8df4d8fba94"),
                    Name = "Internet Advertisement"
                },
                new ReferralSource()
                {
                    Id = Guid.Parse("b9c25b55-863b-45ca-9c1f-610d451e8c7a"),
                    Name = "Television"
                },
                new ReferralSource()
                {
                    Id = Guid.Parse("4bcd2070-3cb9-44b2-834e-5557b8574b65"),
                    Name = "Newspaper Article"
                },
                new ReferralSource()
                {
                    Id = Guid.Parse("36d15511-7d5e-41d2-a95a-be44864014d5"),
                    Name = "Other"
                }
            );
        }
    }
}