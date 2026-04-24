using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HIS.DAL.DocumentService.DTOs
{
    public class PatientInformationVisitDto : PatientInformationDto 
    {
        public DateTime VISITDATE { get; set; }
        public int VISITNUMBER { get; set; }
    }
}
