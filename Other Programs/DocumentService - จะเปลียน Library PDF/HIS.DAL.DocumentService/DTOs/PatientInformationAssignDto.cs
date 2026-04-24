using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HIS.DAL.DocumentService.DTOs
{
    public class PatientInformationAssignDto : PatientInformationDto 
    {
        public DateTime VISITDATE { get; set; }
        public int ASGNNUMBER { get; set; }
    }
}
