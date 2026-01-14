using System.ComponentModel.DataAnnotations;

namespace ConferenceAttendees.API.Data
{
    public class Attendee : BaseEntity
    {
        [MaxLength(50)]
        public string FirstName { get; set; } = string.Empty;

        [MaxLength(50)]
        public string LastName { get; set; } = string.Empty;

        [MaxLength(150)]
        public string EmailAddress { get; set; } = string.Empty;

        [MaxLength(14)]
        public string PhoneNumber { get; set; } = string.Empty;

        [MaxLength(150)]
        public string CompanyName { get; set; } = string.Empty;

        // Relaciones con otras entidades.

        // Relación uno a muchos entre ReferralSource y Attendee.
        // Propiedad de Navegabilidad N -> 1.
        public ReferralSource? ReferralSource { get; set; }
        public Guid ReferralSourceId { get; set; }

        // Relación uno a muchos entre JobRole y Attendee.
        // Propiedad de Navegabilidad N -> 1.
        public JobRole? JobRole { get; set; }
        public Guid JobRoleId { get; set; }

        // Relación uno a muchos entre Gender y Attendee.
        // Propiedad de Navegabilidad N -> 1.
        public Gender? Gender { get; set; }
        public Guid GenderId { get; set; }
    }
}