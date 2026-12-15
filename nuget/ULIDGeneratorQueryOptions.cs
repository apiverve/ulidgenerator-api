using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.ULIDGenerator
{
    /// <summary>
    /// Query options for the ULID Generator API
    /// </summary>
    public class ULIDGeneratorQueryOptions
    {
        /// <summary>
        /// Number of ULIDs to generate
        /// </summary>
        [JsonProperty("count")]
        public int? Count { get; set; }

        /// <summary>
        /// Custom time for the ULID (optional, uses current time if not specified): Unix milliseconds, Unix seconds (any value under 100000000000 is read as seconds), or an ISO 8601 date such as 2024-01-15T10:30:00Z
        /// </summary>
        [JsonProperty("timestamp")]
        public string Timestamp { get; set; }
    }
}
