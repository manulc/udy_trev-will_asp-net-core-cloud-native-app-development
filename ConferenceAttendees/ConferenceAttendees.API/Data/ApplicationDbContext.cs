using ConferenceAttendees.API.Data.Configurations;
using Microsoft.EntityFrameworkCore;

namespace ConferenceAttendees.API.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : base(options)
        {
            
        }

        public DbSet<Attendee> Attendees { get; set; }
        public DbSet<Gender> Genders { get; set; }
        public DbSet<JobRole> JobRoles { get; set; }
        public DbSet<ReferralSource> ReferralSources { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.ApplyConfiguration(new GenderConfiguration());
            modelBuilder.ApplyConfiguration(new JobRoleConfiguration());
            modelBuilder.ApplyConfiguration(new ReferralSourceConfiguration());

            base.OnModelCreating(modelBuilder);
        }
    }
}
