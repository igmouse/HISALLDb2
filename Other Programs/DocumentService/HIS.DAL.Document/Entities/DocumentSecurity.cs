using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class DocumentSecurity
    {
        public virtual int Id { get; set; }
        public virtual string DocumentSecurityCode { get; set; }
        public virtual string DocumentSecurityDescription { get; set; }
        public virtual string Status { get; set; }
    }

    public class DocumentSecurityMap : ClassMap<DocumentSecurity>
    {
        public DocumentSecurityMap()
        {
            Table("opm_document_security");
            Id(x => x.Id);            
            Map(x => x.DocumentSecurityCode, "pb_document_cd");
            Map(x => x.DocumentSecurityDescription, "pb_document_des");
            Map(x => x.Status, "pb_status");            
        }
    }
}
