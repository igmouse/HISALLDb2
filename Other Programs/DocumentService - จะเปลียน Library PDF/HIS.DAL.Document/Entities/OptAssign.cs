using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;
using NHibernate.Id;

namespace HIS.DAL.Document.Entities
{
    public class OptAssign
    {       
        public virtual OptAssignId Id { get; set; }
        public virtual string DoctorCode { get; set; }
        public virtual string DoctorCompanyCode { get; set; }
    }

    public class OptAssignId
    {
        public virtual string CompanyCode { get; set; }
        public virtual string HospitalNumber { get; set; }
        public virtual DateTime VisitDate { get; set; }
        public virtual int VisitNumber { get; set; }
        public virtual DateTime AssignDate { get; set; }
        public virtual int AssignNumber { get; set; }

        public override bool Equals(object obj)
        {
            if (obj == null)
                return false;
            OptAssignId id;
            id = (OptAssignId)obj;
            if (id == null)
                return false;
            if (CompanyCode == id.CompanyCode && HospitalNumber == id.HospitalNumber && VisitDate == id.VisitDate
                && VisitNumber == id.VisitNumber && AssignDate == id.AssignDate && AssignNumber == id.AssignNumber)
                return true;
            return false;
        }

        public override int GetHashCode()
        {
            return
                (CompanyCode + "*" + HospitalNumber + "*" + VisitDate.ToString("yyyy-MM-dd") + "*" +
                 VisitNumber.ToString() + "*" + AssignDate.ToString("yyyy-MM-dd") + "*" +
                 AssignNumber.ToString()).GetHashCode();
        }
    }

    public class OptAssignMap : ClassMap<OptAssign>
    {
        public OptAssignMap()
        {
            Table("OPT_ASSIGN");
            Map(x => x.Id.CompanyCode, "PB_CMP_CD");
            Map(x => x.Id.HospitalNumber, "OP_HN");
            Map(x => x.Id.VisitDate, "OP_VT_DATE");
            Map(x => x.Id.VisitNumber, "OP_VT_NO");
            Map(x => x.Id.AssignDate, "OP_ASGN_DATE");
            Map(x => x.Id.AssignNumber, "OP_ASGN_NO");
            Map(x => x.DoctorCode, "DR_CD");
            Map(x => x.DoctorCompanyCode, "DR_CMP_CD");
            //HasMany<OpmType>(type => type.Id);
        }   
    }    
}
