using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DocumentModel
{
    public class MediaShow
    {
        public int Id { get; set; }
        public DateTime ReceptDate { get; set; }
        public string Thumbnail { get; set; }
        public string MediaFile { get; set; }
    }
}
