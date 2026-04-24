using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HIS.DAL.DocumentService
{
    public class DoctorNumber
    {
        public Int64 ID { get; set; }
        public string COMPANYCODE { get; set; }
        public string HOSPITALNUMBER { get; set; }
        public int VISITNUMBER { get; set; }
        public DateTime VISITDATE { get; set; }
        public int ASSIGNNUMBER { get; set; }
        public DateTime ASSIGNDATE { get; set; }
        public string DOCTORCODE { get; set; }
        public string DOCTORCOMPANYCODE { get; set; }
        public int TYPEID { get; set; }
        public string DESCRIPTION { get; set; }
        public int ORDERNUMBER { get; set; }
        public string MEMO { get; set; }
        public string STATUS { get; set; }
        public string MEDIAID { get; set; }
        public string SECURITY { get; set; }
    }

}
