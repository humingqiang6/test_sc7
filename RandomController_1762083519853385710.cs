using Microsoft.AspNetCore.Mvc;

namespace WebApplication.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        // GET: api/sample
        [HttpGet]
        public IActionResult Get()
        {
            _logger.LogInformation("GET request received");
            return Ok(new { message = "Hello from Web API controller!", timestamp = DateTime.UtcNow });
        }

        // GET: api/sample/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            _logger.LogInformation($"GET request for ID: {id}");
            return Ok(new { id = id, name = $"Item {id}", description = "Sample item description" });
        }

        // POST: api/sample
        [HttpPost]
        public IActionResult Post([FromBody] SampleModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            _logger.LogInformation($"POST request with data: {model?.Name}");
            return CreatedAtAction(nameof(Get), new { id = 1 }, model);
        }

        // PUT: api/sample/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] SampleModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            _logger.LogInformation($"PUT request for ID: {id} with data: {model?.Name}");
            return Ok(model);
        }

        // DELETE: api/sample/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"DELETE request for ID: {id}");
            return NoContent();
        }
    }

    public class SampleModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }
}