using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class DocumentTopic
    {
        public virtual int Id { get; set; }
        public virtual string CompanyId { get; set; }
        public virtual string TopicName { get; set; }
        public virtual string RootPath { get; set; }
        public virtual int IsEncrypted { get; set; }
    }

    public class DocumentTopicMap : ClassMap<DocumentTopic>
    {
        public DocumentTopicMap()
        {
            //Table("\"DocumentTopic\"");
            Table("DocumentTopic");
            Id(x => x.Id);
            Map(x => x.CompanyId);
            Map(x => x.TopicName);
            Map(x => x.RootPath);
            Map(x => x.IsEncrypted);            
        }
    }
}
