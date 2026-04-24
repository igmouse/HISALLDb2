using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class OpmType
    {
        public virtual int Id { get; set; }
        public virtual string Description { get; set; }
        public virtual string Description1 { get; set; }
        public virtual string Status { get; set; }
        public virtual int OrderNumber { get; set; }

        public virtual string ScanStatus { get; set; }
        //public virtual IList<DocumentMedia> DocumentMediaes { get; set; }

        //public OpmType()
        //{
        //    DocumentMediaes = new List<DocumentMedia>();
        //}
    }

    public class OpmTypeMap : ClassMap<OpmType>
    {
        public OpmTypeMap()
        {
            Table("opm_type");
            Id(x => x.Id, "Id");
            Map(x => x.Description, "Description");
            Map(x => x.Description1, "Description1");
            Map(x => x.Status, "Status");
            Map(x => x.OrderNumber, "order_number");
            Map(x => x.ScanStatus, "scan_status");

            //HasMany<OpmType>(type => type.Id);
        }
    }
}
