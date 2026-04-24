using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DocumentService.Models
{
    public class DocumentData
    {
        public Int64 Id { get; set; }
        public DateTime? VisitDate { get; set; }
        public int? VisitNo { get; set; }
        public DateTime? AssignDate { get; set; }
        public int? AssignNo { get; set; }        
        public string MimeType { get; set; }
        public string FilePath { get; set; }
        public int TypeId { get; set; }
        public string Description { get; set; }
        public byte[] Data { get; set; }
        public int OrderNumber { get; set; }
        public string Memo { get; set; }
        public string Status { get; set; }
        public string Security { get; set; }
    }
}
