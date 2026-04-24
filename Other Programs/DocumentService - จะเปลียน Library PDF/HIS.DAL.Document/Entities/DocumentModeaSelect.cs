using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using FluentNHibernate.Mapping;

namespace HIS.DAL.Document.Entities
{
    public class DocumentMediaSelect
    {
        public virtual int Id { get; set; }
        public virtual string CompanyId { get; set; }
        public virtual string HospitalNumber { get; set; }
        public virtual string AdmissionNumber { get; set; }
        public virtual int PageNumber { get; set; }
        public virtual int TypeId { get; set; }
        public virtual int? VisitNo { get; set; }
        public virtual DateTime? VisitDate { get; set; }
        public virtual int? AssignNo { get; set; }
        public virtual DateTime? AssignDate { get; set; }
        public virtual string MediaId { get; set; }
        public virtual string MediaType { get; set; }
        public virtual int Version { get; set; }
        public virtual string UserCreate { get; set; }
        public virtual string UserLast { get; set; }
        public virtual string UserNow { get; set; }
        public virtual OpmType OpmType { get; set; }
        public virtual string Memo { get; set; }
        public virtual string Status { get; set; }
        public virtual string Security { get; set; }

        //public DocumentMedia()
        //{
        //    OpmType = new OpmType();
        //}
    }

    public class DocumentMediaSelectMap : ClassMap<DocumentMediaSelect>
    {
        public DocumentMediaSelectMap()
        {
            Table("opt_document_media");
            Id(x => x.Id);
            Map(x => x.CompanyId, "pb_cmp_cd");
            Map(x => x.HospitalNumber, "op_hn");
            Map(x => x.AdmissionNumber, "ip_an");
            Map(x => x.PageNumber, "Page_no");
            Map(x => x.TypeId, "Type_Id");
            Map(x => x.VisitNo, "op_vt_no");
            Map(x => x.VisitDate, "op_vt_date");
            Map(x => x.AssignNo, "op_asgn_no");
            Map(x => x.AssignDate, "op_asgn_date");
            Map(x => x.MediaId, "media_id");
            Map(x => x.MediaType, "media_type");
            Map(x => x.UserCreate, "pb_user_create");
            Map(x => x.UserLast, "pb_user_last");
            Map(x => x.UserNow, "pb_user_now");
            Map(x => x.Memo, "pb_memo");
            Map(x => x.Status, "op_status");
            Map(x => x.Security, "op_security");
            Version(x => x.Version);
            References(x => x.OpmType).Column("Type_Id").LazyLoad().Cascade.All();
        }
    }
}
