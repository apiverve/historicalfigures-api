using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.HistoricalFigures
{
    /// <summary>
    /// Query options for the Historical Figures API
    /// </summary>
    public class HistoricalFiguresQueryOptions
    {
        /// <summary>
        /// Name to search, e.g. Abraham Lincoln; aliases and surnames also match
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// APIVerve person id from an earlier response (the id field)
        /// </summary>
        [JsonProperty("id")]
        public string Id { get; set; }

        /// <summary>
        /// Occupation to filter by, e.g. physicist, painter or president
        /// </summary>
        [JsonProperty("occupation")]
        public string Occupation { get; set; }

        /// <summary>
        /// Country of citizenship to filter by, e.g. France or Roman Empire
        /// </summary>
        [JsonProperty("country")]
        public string Country { get; set; }

        /// <summary>
        /// Century the person lived in: 19, 19th, or 5bc for the 5th century BC
        /// </summary>
        [JsonProperty("century")]
        public string Century { get; set; }

        /// <summary>
        /// Maximum people to return (1-10)
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
