using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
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

        // GET: api/Random
        [HttpGet]
        public IActionResult Get()
        {
            var result = new
            {
                Message = "Hello from the Random Controller!",
                Timestamp = DateTime.UtcNow,
                Id = Guid.NewGuid()
            };
            
            return Ok(result);
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var result = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = $"This is item with ID {id}"
            };
            
            return Ok(result);
        }

        // POST: api/Random
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            var result = new
            {
                Success = true,
                Message = "Data received successfully",
                ReceivedData = value,
                Timestamp = DateTime.UtcNow
            };
            
            _logger.LogInformation($"Received POST request with data: {value}");
            
            return Ok(result);
        }

        // PUT: api/Random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            var result = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                Id = id,
                UpdatedData = value
            };
            
            _logger.LogInformation($"Received PUT request for ID {id} with data: {value}");
            
            return Ok(result);
        }

        // DELETE: api/Random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var result = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully",
                DeletedId = id
            };
            
            _logger.LogInformation($"Received DELETE request for ID {id}");
            
            return Ok(result);
        }
    }
}