using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HIS.DAL.DocumentService.DTOs
{
    public class PatientInformationDto
    {
        public string ID { get; set; }
        public string HOSPITALNUMBER { get; set; }
        public string PATIENTNAME { get; set; }
        public string AGES { get; set; }
        public string IMAGEFILE { get; set; }
        public string COMPANYCODE { get; set; }
        public string SEX { get; set; }
    }
}
