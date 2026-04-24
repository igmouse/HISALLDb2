using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class DucumentGroupSecurityHead
    {
        public virtual int Id { get; set; }
        public virtual string Code { get; set; }
        public virtual string Description { get; set; }
        public virtual string Status { get; set; }        
    }
    public class DucumentGroupSecurityHeadMap : ClassMap<DucumentGroupSecurityHead>
    {
        public DucumentGroupSecurityHeadMap()
        {
            //Table("\"DocumentTopic\"");
            Table("opm_grp_security_head");
            Id(x => x.Id);
            Map(x => x.Code, "pb_grp_cd");
            Map(x => x.Description, "pb_grp_des");
            Map(x => x.Status, "pb_status");
            References(x => x.OpmType).Column("Type_Id").LazyLoad().Cascade.All();
        }
    }
}
