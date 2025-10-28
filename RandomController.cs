using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }
            
            var randomValue = new { 
                Id = id, 
                Value = $"Random Value {id}",
                Description = $"This is a randomly generated value with ID {id}",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null.");
            }

            var result = new {
                Id = new Random().Next(1, 1000),
                InputValue = input.Value,
                ProcessedAt = DateTime.UtcNow,
                Status = "Processed"
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null.");
            }

            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            var result = new {
                Id = id,
                InputValue = input.Value,
                UpdatedAt = DateTime.UtcNow,
                Status = "Updated"
            };

            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            _logger.LogInformation($"Deleting random item with ID: {id}");
            
            return NoContent();
        }
    }

    public class RandomInputModel
    {
        public string? Value { get; set; }
        public string? Description { get; set; }
    }
}