using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;
using FluentNHibernate.MappingModel;

namespace HIS.DAL.Document.Entities
{
    public class DocumentInfo
    {
        public virtual int Id { get; set; }
        public virtual string DocumentId { get; set; }
        public virtual string Ghn { get; set; }
        public virtual string FilePath { get; set; }
        public virtual string DocumentType { get; set; }
        public virtual DateTime? CreateDate { get; set; }
        public virtual DateTime? ModifyDate { get; set; }
        //public virtual DocumentTopic DocumentTopic { get; set; }
        public virtual int DocumentTopic_id { get; set; }
        //public virtual DocumentMedia Document { get; set; }
    }

    public class DocumentInfoMap : ClassMap<DocumentInfo>
    {
        public DocumentInfoMap()
        {
            //Table("\"DocumentInfo\"");
            Table("DocumentInfo");
            Id(x => x.Id);
            Map(x => x.DocumentId);
            Map(x => x.CreateDate);
            Map(x => x.DocumentTopic_id);
            Map(x => x.DocumentType);
            Map(x => x.FilePath);
            Map(x => x.Ghn);
            Map(x => x.ModifyDate);
        }
    }
}
