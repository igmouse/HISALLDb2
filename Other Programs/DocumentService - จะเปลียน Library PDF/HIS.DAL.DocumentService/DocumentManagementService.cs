using System;
using System.Collections.Generic;
using System.Configuration;
using System.Drawing;
using System.Drawing.Imaging;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Linq.Expressions;
using System.Threading;
using DocumentModel;
using DocumentService.Models;
using FluentNHibernate.Cfg.Db;
using HIS.DAL.Document.Entities;
using HIS.DAL.DocumentService.DTOs;
using Microsoft.Win32;
using Microsoft.WindowsAPICodePack.Shell;
using NHibernate;
using NHibernate.Criterion;
using NHibernate.Hql.Ast.ANTLR;
using NHibernate.Linq;
using NHibernate.Mapping;
using NHibernate.Transform;

namespace HIS.DAL.DocumentService
{
    public class DocumentManagementService : IDocumentManagementService
    {
        private ISession Session { get; set; }
        private string RootPath { get; set; }
        private string ConpanyCode { get; set; }
        private string FileTemp { get; set; }

        private string _imageShow="";

        //private string RootPath="";
        //private string ConpanyCode="";
        //private string FileTemp="";

        private DocumentManagementService()
        {            
            
        }
        
        public DocumentManagementService(ISession session, string companyCode)
        {
            Session = session;
            DocumentTopic documentTopic = Session.CreateCriteria<DocumentTopic>()
                    .Add(Restrictions.Eq("TopicName", "root"))
                    .Add(Restrictions.Eq("CompanyId", companyCode))
                    .List<DocumentTopic>().FirstOrDefault();
            ConpanyCode = companyCode;
            RootPath = documentTopic.RootPath;//.Replace(@"\", @"/");
            _imageShow = ConfigurationManager.AppSettings["ImageShow"].ToString();
        }

        public DocumentData GetDocumentThumbnailById(int Id)
        {
            return GetDocument(Id, true);
        }

        public IList<DocumentOpmType> GetTypeId()
        {
            IList<OpmType> opmtypes =
                Session.CreateCriteria<OpmType>().List<OpmType>().OrderBy(x => x.OrderNumber).ToList().Where(u => u.ScanStatus != "N").ToList();
            IList<DocumentOpmType> documentOpmTypes = new List<DocumentOpmType>();
            opmtypes.ForEach(type =>
                             {
                                DocumentOpmType documentOpmType = new DocumentOpmType();
                                documentOpmType.Id = type.Id;
                                documentOpmType.OrderNumber = type.OrderNumber;
                                documentOpmType.Description1 = type.Description1;
                                documentOpmType.Description = type.Description;
                                documentOpmType.Status = type.Status;
                                documentOpmTypes.Add(documentOpmType);
                             });
            return documentOpmTypes;
        }


        public string GetDoctorName(string companyCode, string doctorCode)
        {
            var x =
                Session.CreateSQLQuery(
                    "select (pb_pfx_des||' '||em_name||'  '||em_sname) as name from EMM_EMPLOYEE where em_type='D' and pb_dep_cmp_cd='" 
                    +companyCode + "' and em_cd='" + doctorCode + "'")
                    .SetResultTransformer(Transformers.AliasToBean(typeof(Dortor)));
            return x.List<Dortor>().Single().NAME.Trim();
        }

        class DocumentGroupX
        {
            public string DOCUMENTGROUP { get; set; }
        }
        public string GetDocumentGroup(string companyCode, string userName, string password)
        {
            var x =
                Session.CreateSQLQuery(
                    "select DocumentGroup from v_GroupUserName where  UserName='" + userName + "' and CompanyCode='" + companyCode + "' and Password='" + password + "'")
                    .SetResultTransformer(Transformers.AliasToBean(typeof(DocumentGroupX)));
            if (x == null)
            {
                return "CANCEL";
            }
            return x.List<DocumentGroupX>().Single().DOCUMENTGROUP.Trim();
        }

        public IList<MediaShow> GetMediaList(string componentCode, string adminsionNumber, int typeId)
        {
            //IList<OpmType> opmtypes =
            int id = 1;
            string rootPath = _imageShow;
                //Session.Query<DocumentTopic>()
            //    .Where(u => u.CompanyId == componentCode && u.TopicName == "root")
            //    .FirstOrDefault().RootPath;
            IList<MediaShow> mediaShows = new List<MediaShow>();
            Session.Query<DocumentMedia>()
                .Where(u=>u.CompanyId==componentCode && u.AdmissionNumber==adminsionNumber && u.TypeId==typeId)
                .ForEach(delegate(DocumentMedia media)
                         {
                             DocumentInfo documentInfo = Session.Query<DocumentInfo>()
                                .Where(u => u.DocumentId == media.MediaId).ToList().FirstOrDefault();
                             {
                                 string fileName = rootPath + documentInfo.FilePath.Replace(@"\", "/");
                                 string v = fileName.Replace(Path.GetFileName(fileName), "");                                 
                                 string thumbnailName = v + @"thumbnail/" +
                                                        Path.GetFileNameWithoutExtension(fileName).Replace(@"\", "/") + ".jpg";
                                 // @"\", "/";
                                 MediaShow mediaShow = new MediaShow() { Id = id, MediaFile = fileName, ReceptDate = (DateTime)documentInfo.CreateDate, Thumbnail = thumbnailName};
                                 mediaShows.Add(mediaShow);
                                 id++;
                             }
                         });
            return mediaShows;
        }

        public IList<DocumentGroupSecurityDetail> DocumentGroupSecurityDetails(string groupCode)
        {
            IList<DocumentGroupSecurityDetail> list = Session.Query<DocumentGroupSecurityDetail>().Where(u => u.GroupCode == groupCode).ToList();
            return list;
        }

        public DocumentOpmType GetTypeId(int viewItem)
        {
            OpmType opmtypes =
                Session.Get<OpmType>(id: viewItem);
            DocumentOpmType documentOpmType = new DocumentOpmType();
            documentOpmType.Id = opmtypes.Id;
            documentOpmType.Description = opmtypes.Description;
            documentOpmType.Description1 = opmtypes.Description1;
            documentOpmType.Status = opmtypes.Status;
            return documentOpmType;
        }

        public IList<DateTime> GetDocumentByVisitDateAll(string hospitalNumber, int item)
        {
            IList<DateTime> list1 = new List<DateTime>();
            switch (item)
            {
                case 0:
                        Session.CreateCriteria<DocumentMedia>()
                        .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                        .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                        .Add(Restrictions.Eq("Status", ""))
                        .List<DocumentMedia>()
                        .Where(u => u.VisitDate != null)
                        .Select(u => u.VisitDate)
                        .OrderByDescending(x => x)
                        .ForEach(delegate(DateTime? time)
                        {
                            if (time != null)
                            {
                                DateTime dateTime = new DateTime();
                                dateTime = (DateTime)time;
                                list1.Add(dateTime);
                            }
                        });
                    break;                
                default:
                    Session.CreateCriteria<DocumentMedia>()
                    .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                    .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                    .Add(Restrictions.Eq("TypeId", item))
                    .Add(Restrictions.Eq("Status", ""))
                    .List<DocumentMedia>()
                    .Where(u => u.VisitDate != null)
                    .Select(u => u.VisitDate)
                    .OrderByDescending(x => x)
                    .ForEach(delegate(DateTime? time)
                    {
                        if (time != null)
                        {
                            DateTime dateTime = new DateTime();
                            dateTime = (DateTime)time;
                            list1.Add(dateTime);
                        }
                    });
                    break;
            }

            return list1.Distinct().ToList();
        }

        public IList<DateTimeData> GetDocumentByVisitDate(string hospitalNumber, int item)
        {
            IList<DateTime> list1 = new List<DateTime>();
            switch (item)
            {
                case 0:
                    Session.CreateCriteria<DocumentMedia>()
                    .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                    .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                    .Add(Restrictions.Eq("Status", ""))
                    .List<DocumentMedia>()
                    .Where(u => u.VisitDate != null)
                    .Select(u => u.VisitDate)
                    .OrderByDescending(x => x)
                    .ForEach(delegate(DateTime? date)
                    {
                        if (date != null)
                        {
                            DateTime dateTime = new DateTime();
                            dateTime = (DateTime)date;
                            list1.Add(dateTime);
                        }
                    });
                    break;
                default:
                    Session.CreateCriteria<DocumentMedia>().Add(Restrictions.Eq("CompanyId", ConpanyCode))
                            .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                            .Add(Restrictions.Eq("TypeId", item))
                            .Add(Restrictions.Eq("Status", ""))
                            .List<DocumentMedia>()
                            .Where(u => u.VisitDate != null)
                            .Select(u => u.VisitDate)
                            .OrderByDescending(x => x)
                            .ForEach(delegate(DateTime? date)
                            {
                                if (date != null)
                                {
                                    DateTime dateTime = new DateTime();
                                    dateTime = (DateTime)date;
                                    list1.Add(dateTime);
                                }
                            });
                    
                    break;
            }

            IList<DateTime> list = list1.Distinct().ToList();
            IList<DateTimeData> list2 = new List<DateTimeData>();

            foreach (DateTime dateTime in list)
            {
                DateTimeData dateTimeData = new DateTimeData();
                dateTimeData.DateTime = dateTime;
                dateTimeData.StringDateTime = dateTimeData.DateTime.ToString("dd/MM/yyyy");
                list2.Add(dateTimeData);
            }

            return list2;
        }        

        public IList<DocumentData> GetDocumentMediaOpdbyHn(string hospitalNumber)
        {
            IList<DocumentMediaSelect> documentMedias = null;
            documentMedias = Session.CreateCriteria<DocumentMediaSelect>()
                    .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                    .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                    .Add(Restrictions.Eq("TypeId", 1))
                    .AddOrder(Order.Desc("Id"))
                    .List<DocumentMediaSelect>();
            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                documentData.Description = documentMedia.OpmType.Description;
                documentData.TypeId = documentMedia.TypeId;
                documentData.VisitDate = documentMedia.VisitDate;
                documentData.VisitNo = documentMedia.VisitNo;
                documentData.AssignDate = documentMedia.AssignDate;
                documentData.AssignNo = documentMedia.AssignNo;
                documentData.Memo = documentMedia.Memo;
                documentData.Security = documentMedia.Security;
                if (documentMedia.Status == null)
                {
                    documentData.Status = "";
                }
                else
                {
                    documentData.Status = documentMedia.Status;    
                }                
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }


        public IList<PatientInformationDto> GetPatientInformationByKeyWord(string companycode, string keyword, string uri)
        {
            string command = "select ID, HOSPITALNUMBER, PATIENTNAME, AGES, '" + uri + "'||op_hn||'/face/face.jpg' as IMAGEFILE, COMPANYCODE, op_sex as SEX from v_patientinfo where companycode='"
                + companycode + "' and (op_hn_local like '%" 
                + keyword+"%' OR op_name like '%"+keyword+"%' OR op_sname like '%"+keyword+"%')";
            IList<PatientInformationDto> informationDtos = Session.CreateSQLQuery(command)
                .SetResultTransformer(Transformers.AliasToBean(typeof(PatientInformationDto))).List<PatientInformationDto>();
            return informationDtos;
        }

        public PatientInformationVisitDto GetPatientInformationByVisit(string companycode, DateTime visitDate, int visitNumber, string uri)
        {
            string command = "select ID, HOSPITALNUMBER, PATIENTNAME, AGES, '" + uri +
                             "'||op_hn||'/face/face.jpg' as IMAGEFILE, COMPANYCODE, op_sex as SEX, visitDate, visitNumber from v_patientinfobyvisit where companycode='"
                             + companycode + "' and visitDate='" + visitDate.ToString("yyyy-MM-dd") +
                             "' and visitNumber=" + visitNumber.ToString();
            IList<PatientInformationVisitDto> informationDtos = Session.CreateSQLQuery(command)
                .SetResultTransformer(Transformers.AliasToBean(typeof(PatientInformationVisitDto))).List<PatientInformationVisitDto>();
            return informationDtos.FirstOrDefault();
        }

        public PatientInformationAssignDto GetPatientInformationByAssign(string companycode, DateTime visitDate, int asgnNumber, string uri)
        {
            string command = "select ID, HOSPITALNUMBER, PATIENTNAME, AGES, '" + uri +
                             "'||op_hn||'/face/face.jpg' as IMAGEFILE, COMPANYCODE, op_sex as SEX, visitDate, asgnNumber from v_patientinfobyassign where companycode='"
                             + companycode + "' and visitDate='" + visitDate.ToString("yyyy-MM-dd") +
                             "' and asgnNumber=" + asgnNumber.ToString();
            IList<PatientInformationAssignDto> informationDtos = Session.CreateSQLQuery(command)
                .SetResultTransformer(Transformers.AliasToBean(typeof(PatientInformationAssignDto))).List<PatientInformationAssignDto>();
            return informationDtos.FirstOrDefault();
        }

        public PatientInformationVisitDto GetPatientInformationByLocalHospitalNumber(string companycode, string localHospitalNumber, string uri)
        {
            string command = "select ID, HOSPITALNUMBER, PATIENTNAME, AGES, '" + uri
                             +
                             "'||op_hn||'/face/face.jpg' as IMAGEFILE, COMPANYCODE, op_sex as SEX, visitDate, visitNumber from v_patientinfobyvisit where companycode='"
                             + companycode + "' and hospitalnumber='" + localHospitalNumber + "' order by visitDate DESC, visitNumber fetch first 1 rows only";
            IList<PatientInformationVisitDto> informationDtos = Session.CreateSQLQuery(command)
                .SetResultTransformer(Transformers.AliasToBean(typeof(PatientInformationVisitDto))).List<PatientInformationVisitDto>();
            return informationDtos.FirstOrDefault();
        }

        public IList<DocumentData> GetDocumentMediaByVisitDate(string hospitalNumber, DateTime visitDate, int item)
        {
            IList<DocumentMediaSelect> documentMediasOPD = null;
            IList<DocumentMediaSelect> documentMedias = null;
            if (item == 0)
            {
                try
                {
                    documentMedias = Session.CreateCriteria<DocumentMediaSelect>()
                        .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                        .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                        .Add(Restrictions.Eq("VisitDate", visitDate))                        
                        .AddOrder(Order.Desc("AssignDate"))
                        .AddOrder(Order.Desc("AssignNo"))
                        .AddOrder(Order.Desc("Id"))                        
                        .List<DocumentMediaSelect>()
                        .OrderBy(@select => select.OpmType.OrderNumber)
                        .ToList();
                }
                catch(Exception e)
                {
                }

                documentMediasOPD = Session.CreateCriteria<DocumentMediaSelect>()
                    .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                    .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                    .Add(Restrictions.IsNull("VisitDate"))
                    .Add(Restrictions.IsNull("AssignDate"))
                    .AddOrder(Order.Desc("AssignDate"))
                    .AddOrder(Order.Desc("AssignNo"))
                    .AddOrder(Order.Desc("Id"))
                    .List<DocumentMediaSelect>()
                    .OrderBy(@select => select.OpmType.OrderNumber)
                    .ToList();
            }
            else
            {
                documentMedias = Session.CreateCriteria<DocumentMediaSelect>()
                    .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                    .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                    .Add(Restrictions.Eq("VisitDate", visitDate))
                    .Add(Restrictions.Eq("TypeId", item))
                    .AddOrder(Order.Desc("AssignDate"))
                    .AddOrder(Order.Desc("AssignNo"))
                    .AddOrder(Order.Desc("Id"))
                    .List<DocumentMediaSelect>()
                    .OrderBy(@select => select.OpmType.OrderNumber)
                    .ToList();

                documentMediasOPD = Session.CreateCriteria<DocumentMediaSelect>()
                    .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                    .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                    .Add(Restrictions.IsNull("VisitDate"))
                    .Add(Restrictions.IsNull("AssignDate"))
                    .Add(Restrictions.Eq("TypeId", item))
                    .AddOrder(Order.Desc("AssignDate"))
                    .AddOrder(Order.Desc("AssignNo"))
                    .AddOrder(Order.Desc("Id"))
                    .List<DocumentMediaSelect>()
                    .OrderBy(@select => select.OpmType.OrderNumber)
                    .ToList();
            }
            IList<DocumentData> documentDatas = new List<DocumentData>();

            foreach (var documentMedia in documentMediasOPD)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                documentData.Description = documentMedia.OpmType.Description;
                documentData.TypeId = documentMedia.TypeId;
                documentData.OrderNumber = documentMedia.OpmType.OrderNumber;
                documentDatas.Add(documentData);
            }

            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                documentData.Description = documentMedia.OpmType.Description;
                documentData.TypeId = documentMedia.TypeId;
                documentData.OrderNumber = documentMedia.OpmType.OrderNumber;
                documentData.VisitDate = documentMedia.VisitDate;
                documentData.VisitNo = documentMedia.VisitNo;
                documentData.AssignDate = documentMedia.AssignDate;
                documentData.AssignNo = documentMedia.AssignNo;
                documentData.Memo = documentMedia.Memo;
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }        

        private IList<DocumentData> CopyToDocumentData(IList<DocumentMediaSelect> documentMedias)
        {
            IList<DocumentData> documentDatas = new List<DocumentData>();

            foreach (var documentMedia in documentMedias)
            {                
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                //if (documentData.Description != null)
                {
                    documentData.Description = documentMedia.OpmType.Description;
                    documentData.TypeId = documentMedia.TypeId;
                    documentData.OrderNumber = documentMedia.OpmType.OrderNumber;
                    documentData.VisitDate = documentMedia.VisitDate;
                    documentData.VisitNo = documentMedia.VisitNo;
                    documentData.AssignDate = documentMedia.AssignDate;
                    documentData.AssignNo = documentMedia.AssignNo;
                    documentData.Memo = documentMedia.Memo;
                    documentData.Status = documentMedia.Status;
                    documentData.Security = documentMedia.Security;
                    documentDatas.Add(documentData);
                }
            }
            return documentDatas;
        }

        private IList<DocumentData> CopyToDocumentData(IList<DoctorNumber> documentMedias)
        {
            IList<DocumentData> documentDatas = new List<DocumentData>();

            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MEDIAID))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                //if (documentData.Description != null)
                {
                    documentData.Description = documentMedia.DESCRIPTION;
                    documentData.TypeId = documentMedia.TYPEID;
                    documentData.OrderNumber = documentMedia.ORDERNUMBER;documentData.VisitDate = documentMedia.VISITDATE;
                    documentData.VisitNo = documentMedia.VISITNUMBER;
                    documentData.AssignDate = documentMedia.ASSIGNDATE;
                    documentData.AssignNo = documentMedia.ASSIGNNUMBER;
                    documentData.Memo = documentMedia.MEMO;
                    documentData.Status = documentMedia.STATUS;
                    //documentData.Status = documentMedia.STATUS;
                    documentData.Security = documentMedia.SECURITY;
                    documentDatas.Add(documentData);
                }
            }
            return documentDatas;
        }

        public IList<DocumentData> GetDocumentMediaPageByVisitDate(string hospitalNumber, DateTime visitDate, int item, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            IList<DocumentMediaSelect> documentMedias2 = null;            
            IList<DocumentMediaSelect> documentMedias = null;

            if (item == 0)
            {
                documentMedias = new List<DocumentMediaSelect>();
                    Session.Query<DocumentMediaSelect>()
                            .Where(u => u.CompanyId == ConpanyCode &&
                                        u.HospitalNumber == hospitalNumber &&
                                        u.VisitDate == visitDate &&
                                        u.TypeId != 1 &&
                                        u.Status == ""
                                        ) 
                        //.OrderBy(u => u.OpmType.OrderNumber)
                        //.ThenByDescending(u => u.Id)
                            .OrderByDescending(u => u.Id)
                            .Skip(counts * (page - 1))
                            .Take(counts)                            
                            .ToList()
                            .ForEach(delegate(DocumentMediaSelect @select)
                            {
                                documentMedias.Add(select);
                            });                
                return CopyToDocumentData(documentMedias);                
            }            
            else
            {
                documentMedias = new List<DocumentMediaSelect>();
                Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.VisitDate == visitDate &&
                                    u.TypeId == item &&
                                    u.Status == "")
                    //.OrderBy(u => u.OpmType.OrderNumber)
                    //.ThenByDescending(u => u.Id)
                        .OrderByDescending(u => u.Id)
                        .Skip(counts * (page - 1)).Take(counts)                        
                        .ToList()
                        .ForEach(delegate(DocumentMediaSelect @select)
                        {
                            documentMedias.Add(select);
                        });
                return CopyToDocumentData(documentMedias);                
            }
        }        

        public IList<DocumentData> GetDocumentMediaPageByVisitDate(string hospitalNumber, string doctorCode, int item, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            IList<DocumentMediaSelect> documentMedias2 = null;
            IList<DocumentMediaSelect> documentMedias = null;
            
            documentMedias = new List<DocumentMediaSelect>();
            Session.Query<DocumentMediaSelect>()
                    .Where(u => u.CompanyId == ConpanyCode &&
                                u.HospitalNumber == hospitalNumber &&                                    
                                u.TypeId != 1 &&
                                u.Status == "")                    
                    .OrderByDescending(u => u.Id)
                    .Skip(counts * (page - 1))
                    .Take(counts)
                    .ToList()
                    .ForEach(delegate(DocumentMediaSelect @select)
                    {
                        documentMedias.Add(select);
                    });
            return CopyToDocumentData(documentMedias);        
        }

        //public IList<DocumentData> GetDocumentMediaPageByVisitDate(string hospitalNumber, DateTime visitDate, int item, int page, int counts)
        //{
        //    IList<DocumentMediaSelect> documentMedias1 = null;
        //    IList<DocumentMediaSelect> documentMedias2 = null;
        //    IList<DocumentMediaSelect> documentMedias = null;
        //    if (item == 0)
        //    {
        //        if (page != 1)
        //        {
        //            // Get Type=1 OPD CARD
        //            documentMedias1 = Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.TypeId == 1)//.OrderBy(u => u.OpmType.OrderNumber)
        //                //.ThenByDescending(u => u.Id)
        //                .OrderByDescending(u => u.Id)
        //                .Take((page - 1) * counts)
        //                .ToList();
        //            if ((page - 1) * counts > documentMedias1.Count)
        //            {
        //                Session
        //                    .Query<DocumentMediaSelect>()
        //                    .Where(u => u.CompanyId == ConpanyCode &&
        //                                u.HospitalNumber == hospitalNumber &&
        //                                u.AssignDate == visitDate &&
        //                                u.TypeId != 1)
        //                    //.OrderBy(u => u.OpmType.OrderNumber)
        //                    .OrderByDescending(u => u.Id)
        //                    //.ThenByDescending(u => u.Id)
        //                    .Take((page - 1) * counts - documentMedias1.Count)
        //                    .ToList()
        //                    .ForEach(delegate(DocumentMediaSelect @select)
        //                    {
        //                        documentMedias1.Add(select);
        //                    });
        //            }

        //            documentMedias2 = Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.TypeId == 1)
        //                //.OrderBy(u => u.OpmType.OrderNumber)
        //                //.ThenByDescending(u => u.Id)
        //                .OrderByDescending(u => u.Id)
        //                .Take(page * counts)
        //                .ToList();
        //            Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.VisitDate == visitDate &&
        //                            u.TypeId != 1)
        //                //.OrderBy(u => u.OpmType.OrderNumber)
        //                //.ThenByDescending(u => u.Id)
        //                .OrderByDescending(u => u.Id)
        //                .Take(page * counts - documentMedias2.Count)
        //                .ToList()
        //                .ForEach(delegate(DocumentMediaSelect @select)
        //                {
        //                    documentMedias2.Add(select);
        //                });

        //            documentMedias = documentMedias2.Except(documentMedias1).ToList();
        //            return CopyToDocumentData(documentMedias);
        //        }
        //        else
        //        {
        //            documentMedias = Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.TypeId == 1)
        //                //.OrderBy(u => u.OpmType.OrderNumber)
        //                //.ThenByDescending(u => u.Id)
        //                .OrderByDescending(u => u.Id)
        //                .Take(counts)
        //                .ToList();
        //            if (documentMedias.Count < counts)
        //            {
        //                Session.Query<DocumentMediaSelect>()
        //                    .Where(u => u.CompanyId == ConpanyCode &&
        //                                u.HospitalNumber == hospitalNumber &&
        //                                u.VisitDate == visitDate &&
        //                                u.TypeId != 1)
        //                    //.OrderBy(u => u.OpmType.OrderNumber)
        //                    //.ThenByDescending(u => u.Id)
        //                    .OrderByDescending(u => u.Id)
        //                    .Take(counts - documentMedias.Count)
        //                    .ToList()
        //                    .ForEach(delegate(DocumentMediaSelect @select)
        //                    {
        //                        documentMedias.Add(select);
        //                    });
        //            }
        //        }
        //        return CopyToDocumentData(documentMedias);
        //    }
        //    else
        //    {
        //        if (page != 1)
        //        {
        //            documentMedias1 = Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.AssignDate == visitDate &&
        //                            u.TypeId == item)
        //                .OrderBy(u => u.OpmType.OrderNumber)
        //                .ThenByDescending(u => u.VisitDate)
        //                .ThenByDescending(u => u.VisitNo)
        //                .ThenByDescending(u => u.Id)
        //                .Take((page - 1) * counts)
        //                .ToList();

        //            documentMedias2 = Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.AssignDate == visitDate &&
        //                            u.TypeId == item)
        //                .OrderBy(u => u.OpmType.OrderNumber)
        //                .ThenByDescending(u => u.VisitDate)
        //                .ThenByDescending(u => u.VisitNo)
        //                .ThenByDescending(u => u.Id)
        //                .Take(page * counts)
        //                .ToList();

        //            documentMedias = documentMedias2.Except(documentMedias1).ToList();
        //            return CopyToDocumentData(documentMedias);
        //        }
        //        else
        //        {
        //            documentMedias = Session.Query<DocumentMediaSelect>()
        //                .Where(u => u.CompanyId == ConpanyCode &&
        //                            u.HospitalNumber == hospitalNumber &&
        //                            u.AssignDate == visitDate &&
        //                            u.TypeId == item)
        //                .OrderBy(u => u.OpmType.OrderNumber)
        //                .ThenByDescending(u => u.VisitDate)
        //                .ThenByDescending(u => u.VisitNo)
        //                .ThenByDescending(u => u.Id)
        //                .Take(counts)
        //                .ToList();
        //        }
        //        return CopyToDocumentData(documentMedias);
        //    }
        //}

        public IList<DocumentData> GetDocumentMediaPageByAll(string hospitalNumber, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            //IList<DocumentMediaSelect> documentMedias2 = null;
            //IList<DocumentMediaSelect> documentMedias = null;
            documentMedias1 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber)
                //.OrderBy(u => u.Id)
                .OrderByDescending(u=>u.Id)
                .ThenByDescending(u => u.VisitDate)                
                .ThenBy(u => u.VisitNo)
                .Skip((page-1)*counts)
                .Take(counts).ToList();            
            return CopyToDocumentData(documentMedias1);            
        }

        public IList<DocumentData> GetDocumentMediaPageByDoctor(string hospitalNumber, string doctorCode, int page, int counts)
        {
            IList<DoctorNumber> doctorNumbers = null;
            //IList<DocumentMediaSelect> documentMedias2 = null;
            //IList<DocumentMediaSelect> documentMedias = null;
            doctorNumbers = GetDocumentMediaAllByDoctor(hospitalNumber, doctorCode, page, counts);
            return CopyToDocumentData(doctorNumbers);}

        public IList<DocumentData> GetDocumentMediaPageByDoctorVisitDate(string hospitalNumber, string doctorCode, DateTime visitDate, int page, int counts)
        //public string GetDocumentMediaPageByDoctorVisitDate(string hospitalNumber, string doctorCode, DateTime visitDate, int page, int counts)
        {
            IList<DoctorNumber> doctorNumbers = null;
            doctorNumbers = GetDocumentMediaAllByDoctorVisitDate(hospitalNumber, doctorCode, visitDate, page, counts);
            return CopyToDocumentData(doctorNumbers);
        }

        public IList<DocumentData> GetDocumentMediaPageByVisitDate(string hospitalNumber, int item, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            IList<DocumentMediaSelect> documentMedias2 = null;
            IList<DocumentMediaSelect> documentMedias = null;
            
            documentMedias1 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber &&
                            u.TypeId == item &&
                            u.Status == "")
                .OrderBy(u => u.OpmType.OrderNumber)
                .ThenByDescending(u => u.Id)
                .Take(page * counts)
                .ToList();
            documentMedias2 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber &&
                            u.TypeId == item &&
                            u.Status == "")
                .OrderBy(u => u.OpmType.OrderNumber)
                .ThenByDescending(u => u.Id)
                .Take(((page-1) * counts)-documentMedias1.Count)
                .ToList();
            documentMedias = documentMedias1.Except(documentMedias2).ToList();
            return CopyToDocumentData(documentMedias);
        }

        public IList<DocumentMediaSelect> FirstDocumentMediaPage(string hospitalNumber, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            IList<DocumentMediaSelect> documentMedias2 = null;
            IList<DocumentMediaSelect> documentMedias = null;
            documentMedias1 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber &&
                            u.TypeId == 1 &&
                            u.Status == "")
                .OrderBy(u => u.OpmType.OrderNumber)
                .ThenByDescending(u => u.Id)
                .Take(1)
                .ToList();
            documentMedias2 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber &&
                            u.VisitDate!=null &&
                            u.TypeId != 1 &&
                            u.Status == "")
                .OrderBy(u => u.OpmType.OrderNumber)
                .ThenByDescending(u => u.Id)
                .Take((page*counts)-documentMedias1.Count)
                .ToList();
            documentMedias = documentMedias1.Union(documentMedias2).ToList();
            return documentMedias;
        }

        public IList<DocumentMediaSelect> LastDocumentMediaPage(string hospitalNumber, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            IList<DocumentMediaSelect> documentMedias2 = null;
            IList<DocumentMediaSelect> documentMedias = null;
            
            documentMedias1 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber &&
                            u.TypeId == 1 &&
                            u.Status == "")
                .OrderBy(u => u.OpmType.OrderNumber)
                .ThenByDescending(u => u.Id)
                .Take(1)
                .ToList();
            documentMedias2 = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode &&
                            u.HospitalNumber == hospitalNumber &&
                            u.VisitDate != null &&
                            u.TypeId != 1 &&
                            u.Status == "")
                .OrderBy(u => u.OpmType.OrderNumber)
                .ThenByDescending(u => u.Id)
                .Take(((page - 1)*counts) - documentMedias1.Count)
                .ToList();
            documentMedias = documentMedias1.Union(documentMedias2).ToList();
            
            return documentMedias;
        }

        public IList<DocumentData> GetDocumentMediaPageByVisitDate(string hospitalNumber, int page, int counts)
        {
            //IList<DocumentMediaSelect> documentMedias1 = null;
            //IList<DocumentMediaSelect> documentMedias2 = null;
            //IList<DocumentMediaSelect> documentMedias = null;

            //documentMedias1 = FirstDocumentMediaPage(hospitalNumber, page, counts);
            //if (page != 1)
            //{
            //    documentMedias2 = LastDocumentMediaPage(hospitalNumber, page, counts);
            //    documentMedias = documentMedias1.Except(documentMedias2).ToList();
            //}
            //else
            //{
            //    documentMedias = documentMedias1;
            //}
            IList<DocumentMediaSelect> documentMedias = Session.Query<DocumentMediaSelect>()
                .Where(u => u.CompanyId == ConpanyCode && u.HospitalNumber == hospitalNumber && u.Status == "")
                .OrderByDescending(u=>u.Id)
                .Skip((page - 1)*counts)
                .Take(counts)
                .ToList();
            return CopyToDocumentData(documentMedias);
        }

        public IList<DocumentData> GetNewDocumentMediaPageByVisitDate(string hospitalNumber, DateTime visitDate, int item, int page, int counts)
        {
            IList<DocumentMediaSelect> documentMedias1 = null;
            IList<DocumentMediaSelect> documentMedias2 = null;
            IList<DocumentMediaSelect> documentMedias = null;
            // if Item index = 0 is every thing            
            if (item == 0)
            {
                if (page != 1)
                {
                    // Get Type Status=T                                        
                    documentMedias1 = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.OpmType.Status == "T" &&
                                    u.Status == ""
                                    )
                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.Id)
                        .Take((page - 1) * counts)
                        .ToList();
                    if ((page - 1) * counts > documentMedias1.Count)
                    {
                        Session
                            .Query<DocumentMediaSelect>()
                            .Where(u => u.CompanyId == ConpanyCode &&
                                        u.HospitalNumber == hospitalNumber &&
                                        u.VisitDate == visitDate &&
                                        u.OpmType.Status != "T" &&
                                        u.Status == "")
                            .OrderBy(u => u.OpmType.OrderNumber)
                            .ThenByDescending(u => u.Id)
                            .Take((page - 1) * counts - documentMedias1.Count)
                            .ToList()
                            .ForEach(delegate(DocumentMediaSelect @select)
                            {
                                documentMedias1.Add(select);
                            });

                    }

                    documentMedias2 = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.OpmType.Status == "T" &&
                            u.Status == "")
                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.Id)
                        .Take(page * counts)
                        .ToList();
                    Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.VisitDate == visitDate &&
                                    u.OpmType.Status != "T" &&
                            u.Status == "")


                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.Id)
                        .Take(page * counts - documentMedias2.Count)
                        .ToList()
                        .ForEach(delegate(DocumentMediaSelect @select)
                        {
                            documentMedias2.Add(select);
                        });

                    documentMedias = documentMedias2.Except(documentMedias1).ToList();
                    return CopyToDocumentData(documentMedias);
                }
                else
                {
                    documentMedias = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.OpmType.Status == "T" &&
                            u.Status == "")
                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.Id)
                        .Take(counts)
                        .ToList();
                    if (documentMedias.Count < counts)
                    {
                        Session.Query<DocumentMediaSelect>()
                            .Where(u => u.CompanyId == ConpanyCode &&
                                        u.HospitalNumber == hospitalNumber &&
                                        u.VisitDate == visitDate &&
                                        u.OpmType.Status != "T" &&
                            u.Status == "")
                            .OrderBy(u => u.OpmType.OrderNumber)
                            .ThenByDescending(u => u.Id)
                            .Take(counts - documentMedias.Count)
                            .ToList()
                            .ForEach(delegate(DocumentMediaSelect @select)
                            {
                                documentMedias.Add(select);
                            });
                    }
                }
                return CopyToDocumentData(documentMedias);
            }
            else
            {
                if (page != 1)
                {
                    documentMedias1 = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.AssignDate == visitDate &&
                                    u.TypeId == item &&
                            u.Status == "")
                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.VisitDate)
                        .ThenByDescending(u => u.VisitNo)
                        .ThenByDescending(u => u.Id)
                        .Take((page - 1) * counts)
                        .ToList();

                    documentMedias2 = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.AssignDate == visitDate &&
                                    u.TypeId == item &&
                            u.Status == "")
                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.VisitDate)
                        .ThenByDescending(u => u.VisitNo)
                        .ThenByDescending(u => u.Id)
                        .Take(page * counts)
                        .ToList();

                    documentMedias = documentMedias2.Except(documentMedias1).ToList();
                    return CopyToDocumentData(documentMedias);
                }
                else
                {
                    documentMedias = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.AssignDate == visitDate &&
                                    u.TypeId == item&&
                            u.Status == "")
                        .OrderBy(u => u.OpmType.OrderNumber)
                        .ThenByDescending(u => u.VisitDate)
                        .ThenByDescending(u => u.VisitNo)
                        .ThenByDescending(u => u.Id)
                        .Take(counts)
                        .ToList();
                }
                return CopyToDocumentData(documentMedias);
            }
        }

        //public int GetDocumentMediaAllByOPDCard(string hospitalNumber)
        //{
        //    int a1 = Session.Query<DocumentMediaSelect>()
        //        .Where(u => u.CompanyId == ConpanyCode &&
        //                    u.HospitalNumber == hospitalNumber &&
        //                    u.TypeId == 1)
        //        .ToList().Count;
        //    return a1;
        //}

        public int GetDocumentMediaAllCountByDoctor(string hospitalNumber, string doctorCode)
        {            
            var x = Session.CreateSQLQuery("select ID from V_Doctor_Number where COMPANYCODE='"
                    + ConpanyCode + "' and HOSPITALNUMBER='" + hospitalNumber + "' and DOCTORCODE='" + doctorCode+"'")
                    .SetResultTransformer(Transformers.AliasToBean(typeof(DoctorNumber)));
            return x.List<DoctorNumber>().Count();
        }

        public IList<DoctorNumber> GetDocumentMediaAllByDoctor(string hospitalNumber, string doctorCode, int page, int count)
        {
            string command = "select ID, COMPANYCODE, HOSPITALNUMBER, VISITNUMBER, VISITDATE, ASSIGNNUMBER, ASSIGNDATE, "
                             + "DOCTORCODE, DOCTORCOMPANYCODE, TYPEID, DESCRIPTION, ORDERNUMBER, MEMO, STATUS, MEDIAID, SECURITY from V_Doctor_Number where COMPANYCODE='"
                             + ConpanyCode + "' and HOSPITALNUMBER='" + hospitalNumber + "' and DOCTORCODE='" +
                             doctorCode + "' and STATUS='' order by ID desc";
            var x = Session.CreateSQLQuery(command).SetResultTransformer(Transformers.AliasToBean(typeof(DoctorNumber)));
            int i = x.List().Count;
            var v = x.List<DoctorNumber>().Skip(count*(page-1)).Take(count).ToList();
            return v;
        }

               
        public IList<DoctorNumber> GetDocumentMediaAllByDoctorVisitDate(string hospitalNumber, string doctorCode, DateTime visitDate, int page, int count)
        //public string GetDocumentMediaAllByDoctorVisitDate(string hospitalNumber, string doctorCode, DateTime visitDate, int page, int count)
        {

            
            string command = "select ID, COMPANYCODE, HOSPITALNUMBER, VISITNUMBER, VISITDATE, ASSIGNNUMBER, ASSIGNDATE, " +
                                 "DOCTORCODE, DOCTORCOMPANYCODE, TYPEID, DESCRIPTION, ORDERNUMBER, MEMO, STATUS, MEDIAID, SECURITY from V_Doctor_Number where COMPANYCODE='"
                                 + ConpanyCode + "' and HOSPITALNUMBER='" + hospitalNumber + "' and DOCTORCODE='" +
                                 doctorCode + "' and VISITDATE='" + visitDate.ToString("yyyy-MM-dd") + "' and STATUS='' order by ID desc";           
            
            //if (!File.Exists("debug.txt"))
            //{
            //    // Create a file to write to.
            //    using (StreamWriter sw = File.CreateText("c:\\temp\\debug.txt"))
            //    {
            //        sw.WriteLine(command);
            //        sw.Flush();}

            //}else
            //{
            //    using (StreamWriter sw = File.AppendText("c:\\temp\\debug.txt"))
            //    {
            //        sw.WriteLine(command);
            //        sw.Flush();
            //    }}            
            try
            {
                var x =
                    Session.CreateSQLQuery(command)
                        .SetResultTransformer(Transformers.AliasToBean(typeof (DoctorNumber)));
                //int i = x.List().Count;
                var v = x.List<DoctorNumber>().Skip(count*(page - 1)).Take(count).ToList();
                return v;
            }
            catch (Exception exception)
            {
                throw new Exception(exception.Message);
                //DoctorNumber doctorNumber = new DoctorNumber();
                //doctorNumber.ID = -1;
                //doctorNumber.DOCTORCODE = "-1";
                //List<DoctorNumber> v = new List<DoctorNumber>();
                //v.Add(doctorNumber);
                //return v;
            }            
        }

        public int GetDocumentMediaAllByVisitDate(string hospitalNumber, DateTime visitDate, int item)
        {            
            if (item == 0)
            {
                //int a1 = Session.Query<DocumentMediaSelect>()
                //        .Where(u => u.CompanyId == ConpanyCode &&
                //                    u.HospitalNumber == hospitalNumber &&//                    u.TypeId == 1)                                            
                //        .ToList().Count;
                int a2 = Session.Query<DocumentMediaSelect>()
                    .Where(u => u.CompanyId == ConpanyCode &&
                                u.HospitalNumber == hospitalNumber &&
                                u.AssignDate == visitDate &&
                                u.TypeId != 1 &&
                            u.Status == "")
                    .ToList().Count;

                //return a1 + a2;
                return a2;
            }
            if (item == 1){
                int a1 = Session.Query<DocumentMediaSelect>()
                         .Where(u => u.CompanyId == ConpanyCode &&
                                     u.HospitalNumber == hospitalNumber &&
                                     u.TypeId == 1 &&
                            u.Status == "")
                         .ToList().Count;
                return a1;
            }                        
            else
            {
                int a1 = Session.Query<DocumentMediaSelect>()
                        .Where(u => u.CompanyId == ConpanyCode &&
                                    u.HospitalNumber == hospitalNumber &&
                                    u.AssignDate == visitDate &&
                                    u.TypeId == item &&
                            u.Status == "")                
                        .ToList().Count;
                return a1;
            }
        }

        public int GetDocumentMediaAllByVisitDate(string hospitalNumber, int item)
        {            
            int a1 = Session.Query<DocumentMediaSelect>()
                    .Where(u => u.CompanyId == ConpanyCode &&
                                u.HospitalNumber == hospitalNumber &&
                                u.TypeId == item &&
                            u.Status == "")
                    .ToList().Count;
            return a1;            
        }

        public string GetLocalHospitalNumberByHospitalNumber(string hospitalNumber)
        {
            var x = Session.CreateSQLQuery("select op_hn_local as HOSPITALNUMBER from prt_reg_scancard where pb_cmp_cd='" + ConpanyCode +
                                   "' and op_hn='" + hospitalNumber + "'").SetResultTransformer(NHibernate.Transform.Transformers.AliasToBean(typeof(HospitalNumberX)));
            return x.List<HospitalNumberX>().Single().HOSPITALNUMBER.Trim();
        }

        public class PatientInfoX
        {
            public string PATIENTINFO { get; set; }
        }

        public class HospitalNumberX
        {
            public string HOSPITALNUMBER { get; set; }
        }

        public DocumentManagementService(ISession session, string rootPath, string conpanyCode, string fileTemp)
        {
            Session = session;
            RootPath = rootPath;
            ConpanyCode = conpanyCode;
            FileTemp = fileTemp;
        }

        public string GetPatientInfomationByLocalHospitalnumber(string localHospitalNumber)
        {
            //IQuery x = Session.CreateSQLQuery("select (pt_name||' '||op_addr) as Patientinfo from prt_reg_scancard where pb_cmp_cd='" + ConpanyCode +
            IQuery x = Session.CreateSQLQuery("select PATIENTINFO from prt_reg_scancard1 where pb_cmp_cd='" + ConpanyCode +
                                   "' and op_hn_local='" + localHospitalNumber + "'");
            x.SetResultTransformer(Transformers.AliasToBean(typeof(PatientInfoX)));
            //x.AddEntity("Patientinfo", typeof(PatientInfoX));
            IList<PatientInfoX> infoX = x.List<PatientInfoX>().ToList();
            //string xx = x.List<PatientInfoX>().Single().Patientinfo;
            return infoX.Single().PATIENTINFO.Trim();
            //return infoX.FirstOrDefault().Patientinfo;
        }

        public string GetHospitalnumberByLocalHospitalnumber(string localHospitalNumber)
        {
            var x = Session.CreateSQLQuery("select op_hn as HOSPITALNUMBER from prt_reg_scancard where pb_cmp_cd='" + ConpanyCode +
                                   "' and op_hn_local='" + localHospitalNumber + "'").SetResultTransformer(Transformers.AliasToBean(typeof(HospitalNumberX)));
            return x.List<HospitalNumberX>().Single().HOSPITALNUMBER.Trim();
        }

        public IList<DocumentData> GetDocumentThumbnailByHospitalNumberByFetchRecord(string hospitalNumber, int counts)
        {
            IList<DocumentMedia> documentMedias = Session.CreateCriteria<DocumentMedia>()
                .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))                
                .SetMaxResults(counts)
                .AddOrder(Order.Desc("Id"))
                .List<DocumentMedia>();
            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocument(documentInfo.Id, true);
                //documentData.VisitDate = documentMedia.VisitDate;
                //documentData.VisitNo = documentMedia.VisitNo;
                //documentData.AssignDate = documentMedia.AssignDate;
                //documentData.AssignNo = documentMedia.AssignNo;                
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }


        public IList<DocumentData> GetDocumentThumbnailByHospitalNumberByFetchRecordPage(string hospitalNumber, int typeId, int page, int counts)
        {
            IList<DocumentMedia> ids = null;
            if (page != 1)
            {
                ids = Session.CreateCriteria<DocumentMedia>()
                                       .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                       .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                       .Add(Restrictions.Eq("TypeId", typeId))
                                       .SetMaxResults((page - 1) * counts)
                                       .AddOrder(Order.Desc("PageNumber"))
                                       //.AddOrder(Order.Desc("Id"))
                                       .List<DocumentMedia>();
            }

            IList<DocumentMedia> documentMedias;
            if (ids != null)
            {
                IList<DocumentMedia> documentMedias2 = Session.CreateCriteria<DocumentMedia>()
                                                              .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                                              .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                                              .Add(Restrictions.Eq("TypeId", typeId))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("PageNumber"))
                                                              //.AddOrder(Order.Desc("Id"))
                                                              .List<DocumentMedia>();
                documentMedias = documentMedias2.Except(ids).ToList();
            }
            else
            {
                IList<DocumentMedia> documentMedias2 = Session.CreateCriteria<DocumentMedia>()
                                                              .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                                              .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                                              .Add(Restrictions.Eq("TypeId", typeId))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("PageNumber"))
                                                              //.AddOrder(Order.Desc("Id"))
                                                              .List<DocumentMedia>();
                documentMedias = documentMedias2;
            }

            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocument(documentInfo.Id, true);
                documentData.VisitDate = documentMedia.VisitDate;
                documentData.VisitNo = documentMedia.VisitNo;
                documentData.AssignDate = documentMedia.AssignDate;
                documentData.AssignNo = documentMedia.AssignNo;
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }

        public IList<DocumentData> GetDocumentHospitalNumberByFetchRecordPage(string hospitalNumber, int typeId, int page, int counts)
        {
            IList<DocumentMedia> ids = null;
            if (page != 1)
            {
                ids = Session.CreateCriteria<DocumentMedia>()
                                       .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                       .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                       .Add(Restrictions.Eq("TypeId", typeId))
                                       .SetMaxResults((page - 1) * counts)
                                       .AddOrder(Order.Desc("PageNumber"))
                    //.AddOrder(Order.Desc("Id"))
                                       .List<DocumentMedia>();
            }

            IList<DocumentMedia> documentMedias;
            if (ids != null)
            {
                IList<DocumentMedia> documentMedias2 = Session.CreateCriteria<DocumentMedia>()
                                                              .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                                              .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                                              .Add(Restrictions.Eq("TypeId", typeId))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("PageNumber"))
                    //.AddOrder(Order.Desc("Id"))
                                                              .List<DocumentMedia>();
                documentMedias = documentMedias2.Except(ids).ToList();
            }
            else
            {
                IList<DocumentMedia> documentMedias2 = Session.CreateCriteria<DocumentMedia>()
                                                              .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                                              .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                                              .Add(Restrictions.Eq("TypeId", typeId))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("PageNumber"))
                    //.AddOrder(Order.Desc("Id"))
                                                              .List<DocumentMedia>();
                documentMedias = documentMedias2;
            }

            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                documentData.VisitDate = documentMedia.VisitDate;
                documentData.VisitNo = documentMedia.VisitNo;
                documentData.AssignDate = documentMedia.AssignDate;
                documentData.AssignNo = documentMedia.AssignNo;
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }

        public IList<DocumentData> GetDocumentHospitalNumberByVisitDateFetchRecordPage(string hospitalNumber, int typeId, DateTime visitDate, int page, int counts)
        {
            IList<DocumentMedia> ids = null;
            if (page != 1)
            {
                ids = Session.CreateCriteria<DocumentMedia>()
                                       .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                       .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                       .Add(Restrictions.Eq("TypeId", typeId))
                                       .Add(Restrictions.Eq("TypeId", typeId))
                                       .SetMaxResults((page - 1) * counts)
                                       .AddOrder(Order.Desc("PageNumber"))
                    //.AddOrder(Order.Desc("Id"))
                                       .List<DocumentMedia>();
            }

            IList<DocumentMedia> documentMedias;
            if (ids != null)
            {
                IList<DocumentMedia> documentMedias2 = Session.CreateCriteria<DocumentMedia>()
                                                              .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                                              .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                                              .Add(Restrictions.Eq("TypeId", typeId))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("PageNumber"))
                    //.AddOrder(Order.Desc("Id"))
                                                              .List<DocumentMedia>();
                documentMedias = documentMedias2.Except(ids).ToList();
            }
            else
            {
                IList<DocumentMedia> documentMedias2 = Session.CreateCriteria<DocumentMedia>()
                                                              .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                                                              .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                                                              .Add(Restrictions.Eq("TypeId", typeId))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("PageNumber"))
                    //.AddOrder(Order.Desc("Id"))
                                                              .List<DocumentMedia>();
                documentMedias = documentMedias2;
            }

            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocumentFile(documentInfo.Id);
                documentData.VisitDate = documentMedia.VisitDate;
                documentData.VisitNo = documentMedia.VisitNo;
                documentData.AssignDate = documentMedia.AssignDate;
                documentData.AssignNo = documentMedia.AssignNo;
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }

        public IList<DocumentData> GetDocumentThumbnailByHospitalNumberByFetchRecordPage1(int projectRID, int fileGroupRID, int page, int counts)
        {
            IList<DocumentInfo> ids = null;
            if (page != 1)
            {
                ids = Session.CreateCriteria<DocumentInfo>()
                                       .Add(Restrictions.Eq("DocumentTopic_id", Convert.ToInt32(ConpanyCode)))
                                       .Add(Restrictions.Eq("ProjectRID", projectRID))
                                       .Add(Restrictions.Eq("FileGroupRID", fileGroupRID))
                                       .SetMaxResults((page - 1) * counts)
                                       .AddOrder(Order.Desc("ProjectRID"))
                                       .AddOrder(Order.Desc("Id"))
                                       .List<DocumentInfo>();
            }

            IList<DocumentInfo> documentMedias;
            if (ids != null)
            {
                IList<DocumentInfo> documentMedias2 = Session.CreateCriteria<DocumentInfo>()
                                                              .Add(Restrictions.Eq("DocumentTopic_id", Convert.ToInt32(ConpanyCode)))
                                                              .Add(Restrictions.Eq("ProjectRID", projectRID))
                                                              .Add(Restrictions.Eq("FileGroupRID", fileGroupRID))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("ProjectRID"))
                                                              .AddOrder(Order.Desc("Id"))
                                                              .List<DocumentInfo>();
                documentMedias = documentMedias2.Except(ids).ToList();
            }
            else
            {
                IList<DocumentInfo> documentMedias2 = Session.CreateCriteria<DocumentInfo>()
                                                              .Add(Restrictions.Eq("DocumentTopic_id", Convert.ToInt32(ConpanyCode)))
                                                              .Add(Restrictions.Eq("ProjectRID", projectRID))
                                                              .Add(Restrictions.Eq("FileGroupRID", fileGroupRID))
                                                              .SetMaxResults(page * counts)
                                                              .AddOrder(Order.Desc("ProjectRID"))
                                                              .AddOrder(Order.Desc("Id"))
                                                              .List<DocumentInfo>();
                documentMedias = documentMedias2;
            }

            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("Id", documentMedia.Id))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocument(documentInfo.Id, true);
                documentData.VisitDate = DateTime.Now;
                documentData.VisitNo = 1;
                documentData.AssignDate = DateTime.Now;
                documentData.AssignNo = 1;
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }
       
        public int GetDocumentThumbnailByHospitalNumberReturnCount(string HospitalNumber)
        {
            return Session.CreateCriteria<DocumentMedia>()
                .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                .Add(Restrictions.Eq("HospitalNumber", HospitalNumber))            
                .List<DocumentMedia>().Count;
        }

        public int GetDocumentThumbnailByHospitalNumberReturnCount1(string hospitalNumber, int typeId)
        {
            return Session.CreateCriteria<DocumentMedia>()
                .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                .Add(Restrictions.Eq("TypeId", typeId))
                .List<DocumentMedia>().Count;
        }

        //public int GetDocumentThumbnailByHospitalNumberReturnCount1(int projectRID, int fileGroupRID)
        //{
        //    return Session.CreateCriteria<DocumentInfo>()
        //        .Add(Restrictions.Eq("DocumentTopic_id", Convert.ToInt32(ConpanyCode)))
        //        .Add(Restrictions.Eq("ProjectRID", projectRID))
        //        .Add(Restrictions.Eq("FileGroupRID", fileGroupRID))
        //        .List<DocumentInfo>().Count;
        //}

        public IList<DocumentData> GetDocumentThumbnailByHospitalNumberByVisitDate(string HospitalNumber, DateTime visitDate)
        {
            IList<DocumentMedia> documentMedias = Session.CreateCriteria<DocumentMedia>()
                .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                .Add(Restrictions.Eq("HospitalNumber", HospitalNumber))
                .Add(Restrictions.Eq("VisitDate", visitDate))
                .List<DocumentMedia>();
            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocument(documentInfo.Id, true);
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }

        public IList<DocumentData> GetDocumentByHospitalNumberByVisitDatePage(string hospitalNumber, DateTime visitDate,
            int page, int counts)
        {
            IList<DocumentMedia> documentMedias = Session.CreateCriteria<DocumentMedia>()
                .Add(Restrictions.Eq("CompanyId", ConpanyCode))
                .Add(Restrictions.Eq("HospitalNumber", hospitalNumber))
                .Add(Restrictions.Eq("VisitDate", visitDate))
                .List<DocumentMedia>();
            IList<DocumentData> documentDatas = new List<DocumentData>();
            foreach (var documentMedia in documentMedias)
            {
                DocumentInfo documentInfo = Session.CreateCriteria<DocumentInfo>()
                     .Add(Restrictions.Eq("DocumentId", documentMedia.MediaId))
                     .List<DocumentInfo>()
                     .FirstOrDefault();
                DocumentData documentData = GetDocument(documentInfo.Id, true);
                documentDatas.Add(documentData);
            }
            return documentDatas;
        }

        public DocumentData GetDocumentMediaById(int Id)
        {
            return GetDocument(Id, false);
        }

        private DocumentData GetDocument(int Id, bool isThumbnail)
        {
            DocumentInfo docInfo = Session.Get<DocumentInfo>(Id);
            
            if (docInfo != null)
            {
                //string fileNameFull = Path.GetFileName(RootPath + @"\" + docInfo.FilePath);                    
                string fileNameFull = Path.GetFullPath(RootPath+ @"\" + docInfo.FilePath);                
                DocumentData documentData = new DocumentData();
                documentData.Id = Id;                
                if (!isThumbnail)
                {
                    documentData.MimeType = GetContentType(fileNameFull).ToLower();                    
                }
                else
                if (isThumbnail)
                {
                    string fileName = Path.GetFileName(fileNameFull);
                    string ext = Path.GetExtension(fileName);
                    fileName = fileName.Replace(ext, "")+".jpg";
                    //fileNameFull = fileNameFull.Replace(fileName, "") + "/thumbnail/" + fileName;
                    fileNameFull = Path.GetDirectoryName(fileNameFull) + @"\thumbnail\" + fileName;
                    documentData.MimeType = "image/jpeg";                    
                }
                if (File.Exists(fileNameFull))
                    documentData.Data = File.ReadAllBytes(fileNameFull);
                return documentData;
            }
            return null;
        }

        private DocumentData GetDocumentFile(int Id)
        {
            DocumentInfo docInfo = Session.Get<DocumentInfo>(Id);

            if (docInfo != null)
            {
                //string fileNameFull = Path.GetFileName(RootPath + @"\" + docInfo.FilePath);                    
                string fileNameFull = Path.GetFullPath(RootPath + @"\" + docInfo.FilePath);
                DocumentData documentData = new DocumentData();
                documentData.Id = Id;
                documentData.MimeType = GetContentType(fileNameFull).ToLower();
                documentData.FilePath = fileNameFull;
                return documentData;
            }
            return null;
        }

        //public IList<DocumentData> GetDocumentThumbnails(IList<string> documentIds)
        //{
        //    if (documentIds.Count > 0)
        //    {
        //        IList<DocumentData> returnDocList = new List<DocumentData>();
        //        foreach (string documentId in documentIds)
        //        {
        //            returnDocList.Add(GetDocument(documentId, true));
        //        }
        //        return returnDocList;
        //    }
        //    return null;
        //}
        
        public string GetContentType(string fname)
        {
            // set a default mimetype if not found.
            string contentType = "application/octet-stream";
            try
            {
                // get the registry classes root
                RegistryKey classes = Registry.ClassesRoot;

                // find the sub key based on the file extension
                RegistryKey fileClass = classes.OpenSubKey(Path.GetExtension(fname));
                contentType = fileClass.GetValue("Content Type").ToString();
            }
            catch
            {

            }
            return contentType;
        }

        private void CreateVideoThumbnail(string filePathName, string thumbnailPath, string documentId)
        {
            string thumbnailFilePath = Path.Combine(thumbnailPath, documentId + ".jpg");
            ShellFile shellFile = ShellFile.FromFilePath(filePathName);
            Bitmap shellThumb = shellFile.Thumbnail.Bitmap;

            Size canvasSize = new Size(150, 150);
            Size thumbSize = SizeForAspectFit(canvasSize, shellThumb.Size);

            Image thumb = shellThumb.GetThumbnailImage(thumbSize.Width, thumbSize.Height, () => false, IntPtr.Zero);
            thumb.Save(thumbnailFilePath, ImageFormat.Jpeg);
        }

        private Size SizeForAspectFit(Size canvasSize, Size imageSize)
        {
            float nPercent = 0;
            float nPercentW = 0;
            float nPercentH = 0;

            nPercentW = ((float)canvasSize.Width / (float)imageSize.Width);
            nPercentH = ((float)canvasSize.Height / (float)imageSize.Height);

            if (nPercentH < nPercentW)
                nPercent = nPercentH;
            else
                nPercent = nPercentW;

            int destWidth = (int)(imageSize.Width * nPercent);
            int destHeight = (int)(imageSize.Height * nPercent);
            return new Size(destWidth, destHeight);
        }

        private void CreateImageThumbnail(string filePathName, string thumbnailPath, string documentId)
        {
            string thumbnailFilePath = Path.Combine(thumbnailPath, documentId + ".jpg");

            Image image = Image.FromFile(filePathName);
            Size canvasSize = new Size(150, 150);
            Size thumbSize = SizeForAspectFit(canvasSize, image.Size);
            Image thumb = image.GetThumbnailImage(thumbSize.Width, thumbSize.Height, () => false, IntPtr.Zero);
            thumb.Save(thumbnailFilePath, ImageFormat.Jpeg);
        }

        public bool SavePathFile(PatientInfo patientInfo, string fileTemp, string fileExtension)
        {
            
            //Thread.CurrentThread.CurrentCulture = new CultureInfo("en-US");
            //string destinationPath = Path.Combine(RootPath,
            //                                      patientInfo.CompanyId,
            //                                      DateTime.Now.Year.ToString("0000"),
            //                                      DateTime.Now.Month.ToString("00"),
            //                                      DateTime.Now.Day.ToString("00"));
            
            //if (!Directory.Exists(destinationPath))
            //{
            //    Directory.CreateDirectory(destinationPath);
            //}
            //Guid g = Guid.NewGuid();
            //string guidString = Convert.ToBase64String(g.ToByteArray()).ToUpper();
            //guidString = guidString.Replace("=", "A").Replace("+", "B").Replace("/", "C");
            //string fileName = DateTime.Now.ToString("yyMMddHHmmssffffff") + guidString.ToUpper();
            //string fileNameFull = destinationPath + @"\" + fileName + fileExtension;
            //File.Move(fileTemp, fileNameFull);
            //string contentType = GetContentType(fileNameFull).ToLower();
            //string thumbnailPath = Path.Combine(destinationPath, "thumbnail");
            //if (!Directory.Exists(thumbnailPath))
            //{
            //    Directory.CreateDirectory(thumbnailPath);
            //}            
            //if (contentType == "image/png" ||
            //    contentType == "image/jpeg" ||
            //    contentType == "image/tiff")
            //{
            //    CreateImageThumbnail(fileNameFull, thumbnailPath, fileName);
            //}
            //else if (contentType == "video/mp4" ||
            //    contentType == "video/quicktime")
            //{
            //    CreateVideoThumbnail(fileNameFull, thumbnailPath, fileName);
            //}
            bool result = true;
            Thread.CurrentThread.CurrentCulture = new CultureInfo("en-US");
            string destinationPath = Path.Combine(RootPath,
                                                  patientInfo.CompanyId,
                                                  DateTime.Now.Year.ToString("0000"),
                                                  DateTime.Now.Month.ToString("00"),
                                                  DateTime.Now.Day.ToString("00"));


            if (!Directory.Exists(destinationPath))
            {
                Directory.CreateDirectory(destinationPath);
            }
            Guid g = Guid.NewGuid();
            string guidString = Convert.ToBase64String(g.ToByteArray()).ToUpper();
            guidString = guidString.Replace("=", "A").Replace("+", "B").Replace("/", "C");
            string fileName = DateTime.Now.ToString("yyMMddHHmmssffffff") + guidString.ToUpper();
            string fileNameFull = destinationPath + @"\" + fileName + fileExtension;
            string contentType = GetContentType(fileNameFull).ToLower();
            using (var trans = Session.BeginTransaction())
            {
                try
                {
                    string filePath = fileNameFull.Replace(RootPath, "");
                    filePath = filePath.Substring(1, filePath.Length - 1);
                    DocumentTopic documentTopicId = Session.CreateCriteria<DocumentTopic>()
                        .Add(Restrictions.Eq("CompanyId", patientInfo.CompanyId))
                        .Add(Restrictions.Eq("TopicName", "root"))
                        .List<DocumentTopic>()
                        .FirstOrDefault();
                    DateTime dateTime = DateTime.Now;
                    DocumentInfo docInfo = new DocumentInfo();
                    docInfo.DocumentId = fileName;
                    docInfo.Ghn = patientInfo.HospitalNumber;                    
                    docInfo.FilePath = filePath;
                    docInfo.DocumentType = contentType;
                    docInfo.CreateDate = dateTime;
                    docInfo.ModifyDate = dateTime;
                    docInfo.DocumentTopic_id = documentTopicId.Id;                    
                    Session.Save(docInfo);
                    //OpmType opmType = Session.Get<OpmType>(patientInfo.TypeId);
                    DocumentMedia documentMedia = new DocumentMedia();
                    documentMedia.MediaId = fileName;                    
                    documentMedia.AdmissionNumber = patientInfo.AdmissionNumber;
                    documentMedia.MediaType = contentType;
                    //documentMedia.OpmType = opmType;
                    documentMedia.TypeId = patientInfo.TypeId;                    
                    documentMedia.PageNumber = 0;
                    if (patientInfo.VisitNumber == 0)
                    {
                        documentMedia.VisitNo = null;
                        documentMedia.VisitDate = null;
                        documentMedia.AssignNo = null;
                        documentMedia.AssignDate = null;
                    }
                    else
                    {
                        documentMedia.VisitNo = patientInfo.VisitNumber;
                        documentMedia.VisitDate = patientInfo.VisitDate;
                        documentMedia.AssignNo = patientInfo.AssignNumber;
                        documentMedia.AssignDate = patientInfo.AssignDate;    
                    }
                    
                    documentMedia.HospitalNumber = patientInfo.HospitalNumber;
                    documentMedia.UserCreate = patientInfo.UserCode;
                    documentMedia.UserLast = patientInfo.UserCode;
                    documentMedia.UserNow = patientInfo.UserCode;
                    documentMedia.Security = "";
                    documentMedia.CompanyId = patientInfo.CompanyId;
                    documentMedia.Memo = patientInfo.Memo;
                    documentMedia.Status = patientInfo.Status;
                    Session.Save(documentMedia);
                    trans.Commit();                    
                    
                    File.Move(fileTemp, fileNameFull);                    
                    string thumbnailPath = Path.Combine(destinationPath, "thumbnail");
                    if (!Directory.Exists(thumbnailPath)){
                        Directory.CreateDirectory(thumbnailPath);
                    }
                    if (contentType == "image/png" ||
                        contentType == "image/jpeg" ||
                        contentType == "image/tiff")
                    {
                        CreateImageThumbnail(fileNameFull, thumbnailPath, fileName);
                    }
                    else if (contentType == "video/mp4" ||
                        contentType == "video/quicktime")
                    {
                        CreateVideoThumbnail(fileNameFull, thumbnailPath, fileName);
                    }
                }
                catch (Exception e)
                {
                    trans.Rollback();
                    result = false;
                }
            }

            return result;
        }

        public AuthorizationModel GetAuthorizationUser(string companyCode, string userName, string password)
        {
            string commandText = "select a.pb_cmp_cd as \"CompanyCode\", a.pb_user as \"UserName\", a.em_cd as \"EmployeeCode\", b.PB_USER_PWD as \"Password\""
                                 + ", b.PB_USER_TYPE as \"UserType\", c.PB_DEP_CD as \"UserDepartmentCode\" from SCM_USER_DETAIL a "
                                 + "left join SCM_USER b on(a.PB_USER=b.PB_USER) "
                                 + "left join EMM_EMPLOYEE c on(c.EM_CD=a.EM_CD and c.EM_CMP_CD=a.EM_CMP_CD) where a.pb_cmp_cd='"
                                 + companyCode + "' and "
                                 + "a.pb_user='" + userName + "' and b.PB_USER_PWD='" + password + "' and a.PB_SCAN_STS='1'";
            AuthorizationModel authorizationModel =
                Session.CreateSQLQuery(commandText)
                    .SetResultTransformer(Transformers.AliasToBean(typeof(AuthorizationModel)))
                    .List<AuthorizationModel>().SingleOrDefault();

            return authorizationModel;
        }

        public bool AddDocument(PatientInfo patientInfo, string fileTemp, string fileExtension)
        {
            return SavePathFile(patientInfo, fileTemp, fileExtension);            
        }

        public int GetAllDocumentMediaAllByVisitDate(string hospitalNumber)
        {
            int a = Session.Query<DocumentMediaSelect>()
                    //.Where(u => u.TypeId != 1 && u.HospitalNumber == hospitalNumber && u.CompanyId == ConpanyCode)
                    .Where(u => u.HospitalNumber == hospitalNumber && u.CompanyId == ConpanyCode)
                    .ToList().Count + 1;
            return a;
        }

        public int GetDocumentMediaAllCountByDoctorDate(string hospitalNumber, string doctorCode, DateTime visitDate)
        {
            var x = Session.CreateSQLQuery("select ID from V_Doctor_Number where COMPANYCODE='"
                    + ConpanyCode + "' and HOSPITALNUMBER='" + hospitalNumber + "' and DOCTORCODE='"
                    + doctorCode + "' and VISITDATE='" + visitDate.ToString("yyyy-MM-dd") + "' and STATUS=''")
                    .SetResultTransformer(Transformers.AliasToBean(typeof(DoctorNumber)));
            return x.List<DoctorNumber>().Count();
        }
        public IList<DateTimeData> GetDocumentByDoctorVisitDate(string hospitalNumber, string doctorCode)
        {
            string cmd = "select distinct visitdate from V_Doctor_Number where COMPANYCODE='"
                         + ConpanyCode + "' and HOSPITALNUMBER='" + hospitalNumber + "' and DOCTORCODE='" + doctorCode +
                         "'";
            var x = Session.CreateSQLQuery(cmd).SetResultTransformer(Transformers.AliasToBean(typeof(DoctorVisitDate)));
            IList<DateTimeData> list = new List<DateTimeData>();x.List<DoctorVisitDate>().ForEach(delegate(DoctorVisitDate date)
                                              {        
                                                  DateTimeData data = new DateTimeData();
                                                  data.DateTime = date.VISITDATE;
                                                  list.Add(data);
                                              });
            return list;
        }
    }
}
