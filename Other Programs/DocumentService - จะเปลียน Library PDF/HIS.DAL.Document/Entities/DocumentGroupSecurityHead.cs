using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class DocumentGroupSecurityHead
    {
        public virtual int Id { get; set; }
        public virtual string Code { get; set; }
        public virtual string Description { get; set; }
        public virtual string Status { get; set; }
        public virtual List<DocumentGroupSecurityDetail> DocumentGroupSecurityDetails { get; set; }
    }

    public class DocumentSecurityHeadMap : ClassMap<DocumentGroupSecurityHead>
    {
        public DocumentSecurityHeadMap()
        {
            Table("opm_grp_security_head");
            Id(x => x.Id, "Id");
            Map(x => x.Code, "pb_grp_cd");
            Map(x => x.Description, "pb_grp_des");
            Map(x => x.Status, "pb_status");
            HasMany(x => x.DocumentGroupSecurityDetails).KeyColumn("pb_grp_cd").Inverse().Cascade.All(); 
        }
    }
}
