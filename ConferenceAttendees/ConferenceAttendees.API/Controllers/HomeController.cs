using Microsoft.AspNetCore.Mvc;

namespace ConferenceAttendees.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class HomeController : ControllerBase
    {
        private readonly IConfiguration _configuration;

        public HomeController(IConfiguration configuration) => _configuration = configuration;


        [HttpGet]
        public string Get() => _configuration["EnvironmentValue"] ?? "No Environment Value";
    }
}
