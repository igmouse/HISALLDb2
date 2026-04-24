using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class DocumentGroupSecurityDetail
    {
        public virtual int Id { get; set; }
        public virtual string GroupCode { get; set; }
        public virtual string SecurityCode { get; set; }
        public virtual string Status { get; set; }

        //public virtual DocumentGroupSecurityHead DocumentGroupSecurityHead { get; set; }
        //public DocumentGroupSecurityDetail()
        //{
        //    DocumentGroupSecurityHead = new List<DocumentGroupSecurityHead>();
        //}
    }
    public class DocumentGroupSecurityDetailMap : ClassMap<DocumentGroupSecurityDetail>
    {
        public DocumentGroupSecurityDetailMap()
        {
            Table("opm_grp_security_detail");
            Id(x => x.Id, "Id");
            Map(x => x.GroupCode, "pb_grp_cd");
            Map(x => x.SecurityCode, "pb_security_cd");
            Map(x => x.Status, "pb_status");
            //References(x => x.DocumentGroupSecurityHead).Column("pb_grp_cd").LazyLoad().Cascade.All();
        }
    }

}
