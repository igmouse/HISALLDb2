using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DocumentService.Models
{
    public class PatientInfo
    {
        public string Topic { get; set; }
        public string CompanyId { get; set; }
        public int TypeId { get; set; }
        public string HospitalNumber { get; set; }
        public string AdmissionNumber { get; set; }
        public int? VisitNumber { get; set; }
        public DateTime? VisitDate { get; set; }
        public int? AssignNumber { get; set; }
        public DateTime? AssignDate { get; set; }
        public string UserCode { get; set; }
        public string Memo { get; set; }
        public string Status { get; set; }
    }
}