using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class LNEjOQosVSController : ControllerBase
    {
        private readonly ILogger<LNEjOQosVSController> _logger;

        public LNEjOQosVSController(ILogger<LNEjOQosVSController> logger)
        {
            _logger = logger;
        }

        // GET: api/lnejooqosvs
        [HttpGet]
        public IActionResult Get()
        {
            var items = new[]
            {
                new { Id = 1, Name = "Random Item 1", Description = "This is a randomly generated item" },
                new { Id = 2, Name = "Random Item 2", Description = "This is another randomly generated item" },
                new { Id = 3, Name = "Random Item 3", Description = "Yet another randomly generated item" }
            };

            return Ok(items);
        }

        // GET: api/lnejooqosvs/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Random Item {id}", Description = $"This is item {id} from the random controller" };
            
            if (item == null)
            {
                return NotFound();
            }

            return Ok(item);
        }

        // POST: api/lnejooqosvs
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            // In a real application, you would validate and process the input
            _logger.LogInformation("Creating a new random item");
            
            var newItem = new 
            { 
                Id = new Random().Next(100, 1000), 
                Name = value?.name?.ToString() ?? "New Random Item",
                Description = value?.description?.ToString() ?? "New random item description"
            };

            return CreatedAtAction(nameof(Get), new { id = newItem.Id }, newItem);
        }

        // PUT: api/lnejooqosvs/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            // In a real application, you would update the item with the given id
            _logger.LogInformation($"Updating random item with ID: {id}");
            
            var updatedItem = new 
            { 
                Id = id, 
                Name = value?.name?.ToString() ?? $"Updated Random Item {id}",
                Description = value?.description?.ToString() ?? $"Updated description for random item {id}"
            };

            return Ok(updatedItem);
        }

        // DELETE: api/lnejooqosvs/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would delete the item with the given id
            _logger.LogInformation($"Deleting random item with ID: {id}");
            
            return NoContent();
        }
    }
}