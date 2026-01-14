using System.ComponentModel.DataAnnotations;

namespace ConferenceAttendees.API.Data
{
    public class Gender //: BaseEntity
    {
        public Guid Id { get; set; }
        
        [StringLength(50)]
        public string Name { get; set; } = null!; // "null!" -> Hace que la propiedad no sea nulable.
    }
}