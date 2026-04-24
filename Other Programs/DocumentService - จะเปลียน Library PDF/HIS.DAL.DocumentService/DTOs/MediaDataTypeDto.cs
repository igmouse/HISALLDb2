using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HIS.DAL.DocumentService.DTOs
{
    public class MediaDataTypeDto
    {
        public Int64 Id { get; set; }
        public byte[] Bytes { get; set; }
        public string CompanyCode { get; set; }
        public int RecordNumber { get; set; }
        public int TypeId { get; set; }
        public string HospitalNumber { get; set; }
        public string AdminsionNumber { get; set; }
        public DateTime VisitDate { get; set; }
        public int VisitNumber { get; set; }
        public DateTime AssignDate { get; set; }
        public int AssignNumber { get; set; }
        public string Status { get; set; }
        public byte[] Encrypt { get; set; }
        public DateTime DischargeDate { get; set; }
        public DateTime AdminssionDate { get; set; }
        public string Memo { get; set; }
    }
}
