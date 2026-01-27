using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;

namespace RandomWebApi.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class RandomController : ControllerBase
    {
        private static readonly string[] WeatherForecasts = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        // GET: api/Random
        [HttpGet]
        public IEnumerable<WeatherForecast> Get()
        {
            return Enumerable.Range(1, 5).Select(index => new WeatherForecast
            {
                Date = DateTime.Now.AddDays(index),
                TemperatureC = Random.Shared.Next(-20, 55),
                Summary = WeatherForecasts[Random.Shared.Next(WeatherForecasts.Length)]
            })
            .ToArray();
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public ActionResult<WeatherForecast> Get(int id)
        {
            var rng = Random.Shared;
            return new WeatherForecast
            {
                Date = DateTime.Now.AddDays(id),
                TemperatureC = rng.Next(-20, 55),
                Summary = WeatherForecasts[rng.Next(WeatherForecasts.Length)]
            };
        }

        // POST: api/Random
        [HttpPost]
        public void Post([FromBody] string value)
        {
            // Implementation for creating a new item
        }

        // PUT: api/Random/5
        [HttpPut("{id}")]
        public void Put(int id, [FromBody] string value)
        {
            // Implementation for updating an existing item
        }

        // DELETE: api/Random/5
        [HttpDelete("{id}")]
        public void Delete(int id)
        {
            // Implementation for deleting an item
        }
    }

    public class WeatherForecast
    {
        public DateTime Date { get; set; }
        public int TemperatureC { get; set; }
        public int TemperatureF => 32 + (int)(TemperatureC / 0.5556);
        public string? Summary { get; set; }
    }
}