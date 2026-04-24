using System;
using System.Collections;
using System.Collections.Generic;
using System.Data.Entity;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Imaging;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Web;
using System.Web.Http;
using System.Xml.Linq;
using DocumentModel;
using DocumentService.Models;
using FluentNHibernate.Cfg;
using FluentNHibernate.Cfg.Db;
using HIS.DAL.Document.Entities;
using HIS.DAL.DocumentService;
using Microsoft.Win32;
using NHibernate;
using System.Configuration;
using FluentNHibernate.Automapping;
using PdfSharp;
using PdfSharp.Drawing;
using PdfSharp.Drawing.Layout;
using PdfSharp.Pdf;
using DocumentModel;
using HIS.DAL.DocumentService.DTOs;
using Newtonsoft.Json;

namespace DocumentService.Controllers
{
    public class DocumentController : ApiController
    {
        private ISession Session { get; set; }
        private string DirectoryName { get; set; }
        private string FolderName { get; set; }
        private string RootTempName { get; set; }
        private string PathName { get; set; }
        public string _localImageShow;

        private string _waterMark = "";
        //private string DirectoryName = "";
        //private string FolderName = "";
        //private string RootTempName = "";
        //private string PathName = "";

        private string _server;
        private string _database;
        private string _username;
        private string _password;

        private ISession GenerateMapping()
        {          
   
            _server = ConfigurationManager.AppSettings["Server"].ToString();
            _database = ConfigurationManager.AppSettings["Database"].ToString();
            _username = ConfigurationManager.AppSettings["UserName"].ToString();
            _password = ConfigurationManager.AppSettings["Password"].ToString();
            _waterMark = ConfigurationManager.AppSettings["Watermark"].ToString();
            ISessionFactory sessionFactory = null;
            try
            {
                if (ConfigurationManager.AppSettings["SQL"].ToString() == "SQLSERVER")
                {
                    //StreamWriter streamWriter = new StreamWriter("Debug.txt");
                    //streamWriter.WriteLine(_server);
                    //streamWriter.WriteLine(_database);
                    //streamWriter.WriteLine(_username);
                    //streamWriter.WriteLine(_password);
                    //streamWriter.WriteLine(_waterMark);
                    //streamWriter.Flush();
                    //streamWriter.Close();
                    sessionFactory = Fluently.Configure()
                    .Database(
                        MsSqlConfiguration.MsSql2008.ConnectionString(u=>u
                            .Server(_server)
                            .Database(_database)
                            .Username(_username)
                            .Password(_password))
                    )
                    .Mappings(x => x.FluentMappings.AddFromAssemblyOf<DocumentInfo>())
                    .BuildSessionFactory();
                }
                else if (ConfigurationManager.AppSettings["SQL"].ToString() == "DB2")
                {
                    sessionFactory = Fluently.Configure()
                    .Database(
                        DB2Configuration.Standard.ConnectionString(u => u
                            .Server(_server)
                            .Database(_database)
                            .Username(_username)
                            .Password(_password))
                    )
                    .Mappings(x => x.FluentMappings.AddFromAssemblyOf<DocumentInfo>())
                    .BuildSessionFactory();
                }
                
            }
            catch (Exception exception)
            {
                //streamWriter.WriteLine(exception.InnerException.Message);
                //streamWriter.WriteLine(exception.InnerException.Message);
                //streamWriter.WriteLine(exception.InnerException.Message);
            }
            finally
            {
                //streamWriter.Flush();
                //streamWriter.Close();
            }
            return sessionFactory.OpenSession();            
        }

        [HttpGet]
        public HttpResponseMessage GetAuthorizationUser(string companyCode, string userName, string password)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            AuthorizationModel authorizationModel = docService.GetAuthorizationUser(companyCode, userName, password);
            if (authorizationModel == null)
            {
                AuthorizationModel authorizationModel1 = new AuthorizationModel();
                return Request.CreateResponse<AuthorizationModel>(HttpStatusCode.Created, authorizationModel1);
            }
            return Request.CreateResponse<AuthorizationModel>(HttpStatusCode.Created, authorizationModel);
        }

        private void Initial()
        {
            Thread.CurrentThread.CurrentCulture = new CultureInfo("en-US");
            DirectoryName = ConfigurationManager.AppSettings["DirectoryName"].ToString();
            FolderName = ConfigurationManager.AppSettings["FolderName"].ToString();
            RootTempName = ConfigurationManager.AppSettings["RootTempName"].ToString();
            _localImageShow = ConfigurationManager.AppSettings["LocalImageShow"].ToString();
            PathName = DirectoryName + FolderName;
            if (!Directory.Exists(RootTempName))
            {
                Directory.CreateDirectory(RootTempName);
            }
            Session = GenerateMapping();
         }

        public DocumentController()
        {
            
            Initial();
        }

        [HttpGet]
        public HttpResponseMessage GetThumbnailById( string companyCode, int id)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            DocumentData docData = docService.GetDocumentThumbnailById(id);
            HttpResponseMessage result = null;
            if (docData == null)
            {
                result = new HttpResponseMessage(HttpStatusCode.NotFound);
                return result;
            }
            byte[] fileBytes = docData.Data;
            MemoryStream ms = new MemoryStream();
            result = new HttpResponseMessage(HttpStatusCode.OK);
            result.Content = new ByteArrayContent(fileBytes);
            result.Content.Headers.ContentType = new MediaTypeHeaderValue(docData.MimeType);
            return result;
        }

        [HttpGet]
        public HttpResponseMessage GetThumbnailByVisitDate(string companyCode, string hospitalNumber, DateTime visitDate)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = docService.GetDocumentThumbnailByHospitalNumberByVisitDate(hospitalNumber, visitDate);            
            return Request.CreateResponse<IList<DocumentData>>(HttpStatusCode.Created, docDatas);
        }

        [HttpGet]
        public HttpResponseMessage GetThumbnailByFetchRecord(string companyCode, string hospitalNumber, int counts)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = docService.GetDocumentThumbnailByHospitalNumberByFetchRecord(hospitalNumber, counts);
            return Request.CreateResponse<IList<DocumentData>>(HttpStatusCode.Created, docDatas);
        }

        [HttpGet]
        public HttpResponseMessage GetThumbnailByFetchRecordTest(string companyCode, string hospitalNumber, int counts)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = docService.GetDocumentThumbnailByHospitalNumberByFetchRecord(hospitalNumber, counts);
            return Request.CreateResponse(HttpStatusCode.Created, docDatas.FirstOrDefault().Data);
        }

        //[HttpGet]
        //public HttpResponseMessage GetThumbnailByFetchRecordPage(string companyCode, int projectRID, int fileGroupRID, int page, int counts)
        //{
        //    DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
        //    IList<DocumentData> docDatas = docService.GetDocumentThumbnailByHospitalNumberByFetchRecordPage1(projectRID, fileGroupRID, page, counts);
        //    return Request.CreateResponse<IList<DocumentData>>(HttpStatusCode.Created, docDatas);
        //}
        [HttpGet]
        public HttpResponseMessage GetThumbnailByFetchRecordPage(string companyCode, string hospitalNumber, int TypeId, int page, int counts)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = docService.GetDocumentThumbnailByHospitalNumberByFetchRecordPage(hospitalNumber, TypeId, page, counts);                        
            return Request.CreateResponse<IList<DocumentData>>(HttpStatusCode.Created, docDatas);
        }

        [HttpGet]
        public HttpResponseMessage GetTypeId(string companyCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentOpmType> documentOpmTypes = docService.GetTypeId();
            return Request.CreateResponse<IList<DocumentOpmType>>(HttpStatusCode.Created, documentOpmTypes);
        }

        [HttpGet]
        public HttpResponseMessage GetTypeId(string companyCode, int viewItem)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            DocumentOpmType documentOpmType = docService.GetTypeId(viewItem);
            return Request.CreateResponse<DocumentOpmType>(HttpStatusCode.Created, documentOpmType);
        }

        [HttpGet]
        public HttpResponseMessage GetLocalHospitalnumberByHospitalNumber(string companyCode, string hospitalNumber)
        {            
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string result = docService.GetLocalHospitalNumberByHospitalNumber(hospitalNumber);
            return Request.CreateResponse(HttpStatusCode.Created, result);
        }

        [HttpGet]
        public HttpResponseMessage GetNewLocalHospitalnumberByHospitalNumber(string companyCode, string hospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string result = docService.GetLocalHospitalNumberByHospitalNumber(hospitalNumber);
            LocalHospitalNumber lhospitalNumber = new LocalHospitalNumber();
            lhospitalNumber.Id = 1;
            lhospitalNumber.LHospitalNumber = result;
            return Request.CreateResponse<LocalHospitalNumber>(HttpStatusCode.Created, lhospitalNumber);
        }

        [HttpGet]
        public HttpResponseMessage GetHospitalnumberByLocalHospitalnumber(string companyCode, string localHospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string result = docService.GetHospitalnumberByLocalHospitalnumber(localHospitalNumber);
            return Request.CreateResponse(HttpStatusCode.Created, result);
        }

        [HttpGet]
        public HttpResponseMessage GetNewHospitalnumberByLocalHospitalnumber(string companyCode, string localHospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string result = docService.GetHospitalnumberByLocalHospitalnumber(localHospitalNumber);
            GlobalHospitalNumber globalHospitalNumber = new GlobalHospitalNumber();
            globalHospitalNumber.Id = 1;
            globalHospitalNumber.GHospitalNumber = result;
            return Request.CreateResponse<GlobalHospitalNumber>(HttpStatusCode.Created, globalHospitalNumber);
        }

        [HttpGet]
        public HttpResponseMessage GetPatientInfomationByLocalHospitalnumber(string companyCode, string localHospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string result = docService.GetPatientInfomationByLocalHospitalnumber(localHospitalNumber);
            return Request.CreateResponse(HttpStatusCode.Created, result);
        }

        [HttpGet]
        public HttpResponseMessage GetNewPatientInfomationByLocalHospitalnumber(string companyCode, string localHospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string result = docService.GetPatientInfomationByLocalHospitalnumber(localHospitalNumber);
            Patient patientInfomation = new Patient();
            patientInfomation.Id = 1;
            patientInfomation.PatientInfo = result;            
            return Request.CreateResponse<Patient>(HttpStatusCode.Created, patientInfomation);            
        }

        [HttpGet]
        public HttpResponseMessage GetDocumentGroup(string companyCode, string userName, string password)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string s = docService.GetDocumentGroup(companyCode, userName, password);
            return Request.CreateResponse(HttpStatusCode.Created, s);
        }

        [HttpGet]
        public HttpResponseMessage GetFetchRecordPage(string companyCode, string hospitalNumber, int TypeId, int page, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = docService.GetDocumentHospitalNumberByFetchRecordPage(hospitalNumber, TypeId, page, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);

            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                return Request.CreateResponse(HttpStatusCode.Created, bytes);
            }
            else
            {
                document.Close();
                return Request.CreateResponse(HttpStatusCode.Created, "");
            }            
        }

        [HttpGet]
        public HttpResponseMessage GetDoctorName(string companyCode, string doctorCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            string doctorName = docService.GetDoctorName(companyCode, doctorCode);
            return Request.CreateResponse(HttpStatusCode.Created, doctorName);
        }

        [HttpGet]
        public HttpResponseMessage GetDocumentMediaByVisitDateAll(string companyCode, string hospitalNumber, int item)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DateTime> list = docService.GetDocumentByVisitDateAll(hospitalNumber, item);
            if (list.Count == 0)
                return Request.CreateResponse(HttpStatusCode.Created, "");
            return Request.CreateResponse(HttpStatusCode.Created, list);
        }

        [HttpGet]
        public HttpResponseMessage GetDocumentMediaByVisitDate(string companyCode, string hospitalNumber, int item)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DateTimeData> list = docService.GetDocumentByVisitDate(hospitalNumber, item);if (list.Count == 0)
                return Request.CreateResponse(HttpStatusCode.Created, "");
            return Request.CreateResponse(HttpStatusCode.Created, list);
        }

        [HttpGet]
        public HttpResponseMessage GetNewDocumentMediaByVisitDate(string companyCode, string hospitalNumber, int item)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DateTimeData> list = docService.GetDocumentByVisitDate(hospitalNumber, item);
            return Request.CreateResponse(HttpStatusCode.Created, list);
        }        

        [HttpGet]
        public HttpResponseMessage GetNewDocumentMediaByDoctorVisitDate(string companyCode, string hospitalNumber, string doctorCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DateTimeData> list = docService.GetDocumentByDoctorVisitDate(hospitalNumber, doctorCode);
            return Request.CreateResponse(HttpStatusCode.Created, list);
        }        
        
        [HttpGet]
        public HttpResponseMessage GetPDFByVisitDateRecordPage(string companyCode, string hospitalNumber, int item, DateTime visitDateTime, string securityCode)
        {            
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            if (item != 1)
            {
                docDatas = docService.GetDocumentMediaByVisitDate(hospitalNumber, visitDateTime, item);
            }
            else
            {
                docDatas = docService.GetDocumentMediaOpdbyHn(hospitalNumber);
            }
            
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);

            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                return Request.CreateResponse(HttpStatusCode.Created, bytes);
            }
            else
            {
                document.Close();
                return Request.CreateResponse(HttpStatusCode.Created, "");
            }
        }
        

        //[HttpGet]
        //public HttpResponseMessage GetPDFByVisitDateRecordPage(string companyCode, string hospitalNumber, int item)
        //{
        //    DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
        //    IList<DocumentData> docDatas = null;
        //    if (item != 1)
        //    {
        //        docDatas = docService.GetDocumentMediaByVisitDate(hospitalNumber, item);
        //    }
        //    else
        //    {
        //        docDatas = docService.GetDocumentMediaOpdbyHn(hospitalNumber);
        //    }

        //    bool hasPage = false;
        //    PdfDocument document = new PdfDocument();
        //    foreach (var doc in docDatas)
        //    {
        //        PdfPage p = new PdfPage();
        //        document.Pages.Add(p);
        //        XGraphics gfx = XGraphics.FromPdfPage(p);
        //        if (File.Exists(doc.FilePath))
        //        {
        //            XImage image = XImage.FromFile(doc.FilePath);
        //            Rectangle rectangle = new Rectangle(0, 0, image.PixelWidth, image.PixelHeight);
        //            p.Width = image.PixelWidth;
        //            p.Height = image.PixelHeight;
        //            gfx.DrawImage(image, rectangle);
        //        }
        //        XFont font = new XFont("Angsana New", 50, XFontStyle.Regular);

        //        string watermark1 = doc.Description.ToUpper();
        //        XSize size1 = gfx.MeasureString(watermark1, font);
        //        XGraphicsPath path1 = new XGraphicsPath();
        //        path1.AddString(watermark1, font.FontFamily, XFontStyle.BoldItalic, p.Width / 5,
        //            new XPoint((p.Width - size1.Width) / 2, 60),
        //            XStringFormat.Center);
        //        XPen pen1 = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        XBrush brush1 = new XSolidBrush(XColor.FromArgb(60, 106, 90, 205));
        //        //switch (doc.TypeId)
        //        //{
        //        //    case 1: pen1 = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        //            brush1 = new XSolidBrush(XColor.FromArgb(70, 255, 10, 10));
        //        //            break;
        //        //    case 2: pen1 = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        //            brush1 = new XSolidBrush(XColor.FromArgb(70, 10, 255, 10));
        //        //            break;
        //        //    case 3: pen1 = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        //            brush1 = new XSolidBrush(XColor.FromArgb(70, 10, 10, 255));
        //        //            break;
        //        //    case 4: pen1 = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        //            brush1 = new XSolidBrush(XColor.FromArgb(70, 150, 150, 10));
        //        //            break;
        //        //    case 5: pen1 = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        //            brush1 = new XSolidBrush(XColor.FromArgb(70, 150, 10, 150));
        //        //            break;                        
        //        //}

        //        if (doc.Memo != null)
        //        {
        //            XFont font1 = new XFont("Tahoma", 42, XFontStyle.Regular);
        //            XTextFormatter tf = new XTextFormatter(gfx);
        //            XRect rect = new XRect(p.Width - 300, 0, 300, 400);
        //            tf.Alignment = XParagraphAlignment.Left;
        //            tf.DrawString(doc.Memo, font1, XBrushes.BlueViolet, rect, XStringFormats.TopLeft);
        //        }


        //        gfx.DrawPath(pen1, brush1, path1);
        //        if (doc.VisitDate == null)
        //        {
        //            gfx.DrawString(doc.Description, font, XBrushes.Blue, new XPoint(20, 40));
        //        }
        //        else
        //        {
        //            gfx.DrawString(doc.Description, font, XBrushes.Blue, new XPoint(20, 40));
        //            DateTime visitdate = doc.VisitDate.GetValueOrDefault();
        //            int visitNo = doc.VisitNo.GetValueOrDefault();
        //            gfx.DrawString("Visit Date : " + visitdate.ToString("dd/MM/yyyy") + " - Visit No. : " + visitNo.ToString("#,##0"), font, XBrushes.Blue,
        //                new XPoint(20, 70));
        //            DateTime assignDate = doc.AssignDate.GetValueOrDefault();
        //            int assignNo = doc.AssignNo.GetValueOrDefault();
        //            gfx.DrawString("Assign Date : " + assignDate.ToString("dd/MM/yyyy") + "Assign No. : " + assignNo.ToString("#,##0"), font, XBrushes.Blue,
        //                new XPoint(20, 100));
        //        }

        //        gfx.DrawString(doc.OrderNumber.ToString(), font, XBrushes.Blue, new XPoint(20, 150));

        //        //XFont font1 = new XFont("Angsana New", 50, XFontStyle.BoldItalic);
        //        string watermark = _waterMark;
        //        XSize size = gfx.MeasureString(watermark, font);
        //        gfx.TranslateTransform(p.Width / 2, p.Height / 2);
        //        gfx.RotateTransform(-Math.Atan(p.Height / p.Width) * 180 / Math.PI);
        //        gfx.TranslateTransform(-p.Width / 2, -p.Height / 2);
        //        XGraphicsPath path = new XGraphicsPath();
        //        path.AddString(watermark, font.FontFamily, XFontStyle.BoldItalic, Math.Sqrt(Math.Pow(p.Width, 2) + Math.Pow(p.Height, 2)) / 8,
        //            new XPoint((p.Width - size.Width) / 2, (p.Height - size.Height) / 2),
        //            XStringFormat.Center);
        //        XPen pen = new XPen(XColor.FromArgb(50, 75, 0, 130), 5);
        //        XBrush brush = new XSolidBrush(XColor.FromArgb(50, 106, 90, 205));
        //        gfx.DrawPath(pen, brush, path);
        //        hasPage = true;
        //    }
        //    if (hasPage)
        //    {
        //        MemoryStream memoryStream = new MemoryStream();
        //        memoryStream.Position = 0;
        //        document.Save(memoryStream, false);
        //        byte[] bytes = memoryStream.ToArray();
        //        memoryStream.Close();
        //        document.Close();
        //        return Request.CreateResponse(HttpStatusCode.Created, bytes);
        //    }
        //    else
        //    {
        //        document.Close();
        //        return Request.CreateResponse(HttpStatusCode.Created, "");
        //    }
        //}

        [HttpGet]
        public int GetPDFAllByVisitDateRecord(string companyCode, string hospitalNumber, int item,
            DateTime visitDateTime)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            return docService.GetDocumentMediaAllByVisitDate(hospitalNumber, visitDateTime, item);
        }

        //[HttpGet]
        //public int GetAllPDFByVisitDateRecord(string companyCode, string hospitalNumber)
        //{
        //    DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
        //    return docService.GetAllDocumentMediaAllByVisitDate(hospitalNumber);
        //}

        //[HttpGet]
        //public int GetPDFAllByOPDCardRecord(string companyCode, string hospitalNumber)
        //{
        //    DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
        //    return docService.GetDocumentMediaAllByOPDCard(hospitalNumber);
        //}



        [HttpGet]
        public HttpResponseMessage GetNewPDFAllByVisitDateRecord(string companyCode, string hospitalNumber, int item,
            DateTime visitDateTime)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            int maxcount = docService.GetDocumentMediaAllByVisitDate(hospitalNumber, visitDateTime, item);
            MaxCountModel maxCountModel = new MaxCountModel() { MaxCount = maxcount };
            return Request.CreateResponse(HttpStatusCode.Created, maxCountModel);
        }

        [HttpGet]
        public HttpResponseMessage GetNewPDFAllCountByDoctorRecord(string companyCode, string hospitalNumber, string doctorCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            int maxcount = docService.GetDocumentMediaAllCountByDoctor(hospitalNumber, doctorCode);
            MaxCountModel maxCountModel = new MaxCountModel() { MaxCount = maxcount };
            return Request.CreateResponse(HttpStatusCode.Created, maxCountModel);
        }

        [HttpGet]
        public HttpResponseMessage GetNewPDFAllCountByDoctorDateRecord(string companyCode, string hospitalNumber, string doctorCode, DateTime visitDate)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            int maxcount = docService.GetDocumentMediaAllCountByDoctorDate(hospitalNumber, doctorCode, visitDate);
            MaxCountModel maxCountModel = new MaxCountModel() { MaxCount = maxcount };
            return Request.CreateResponse(HttpStatusCode.Created, maxCountModel);
        }        

        //[HttpGet]
        //public HttpResponseMessage GetNewPDFAllByVisitDateRecord(string companyCode, string hospitalNumber)
        //{
        //    DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
        //    int maxcount = docService.GetAllDocumentMediaAllByVisitDate(hospitalNumber);
        //    MaxCountModel maxCountModel = new MaxCountModel() { MaxCount = maxcount };
        //    return Request.CreateResponse(HttpStatusCode.Created, maxCountModel);
        //}

        [HttpGet]
        public HttpResponseMessage GetNewPDFAllByVisitDateRecord(string companyCode, string hospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            int maxcount = docService.GetAllDocumentMediaAllByVisitDate(hospitalNumber);
            MaxCountModel maxCountModel = new MaxCountModel() { MaxCount = maxcount };
            return Request.CreateResponse(HttpStatusCode.Created, maxCountModel);
        }

        [HttpGet]
        public HttpResponseMessage GetNewPDFAllByVisitDateRecord(string companyCode, string hospitalNumber, int item)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            int maxcount = docService.GetDocumentMediaAllByVisitDate(hospitalNumber, item);
            MaxCountModel maxCountModel = new MaxCountModel() { MaxCount = maxcount };
            return Request.CreateResponse(HttpStatusCode.Created, maxCountModel);
        }

        [HttpGet]
        public HttpResponseMessage GetPDFPageByVisitDateRecord(string companyCode, string hospitalNumber, int item, DateTime visitDateTime, int pages, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            docDatas = docService.GetDocumentMediaPageByVisitDate(hospitalNumber, visitDateTime, item, pages, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null || securityCode == "")
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                return Request.CreateResponse(HttpStatusCode.Created, bytes);
            }
            else
            {
                document.Close();
                return Request.CreateResponse(HttpStatusCode.Created, "");
            }
        }


           /// <summary>
        /// Doctor
        /// </summary>
        /// <param name="companyCode"></param>
        /// <param name="hospitalNumber"></param>
        /// <param name="item"></param>
        /// <param name="visitDateTime"></param>
        /// <param name="pages"></param>
        /// <param name="counts"></param>
        /// <returns></returns>        
        [HttpGet]
        public HttpResponseMessage GetPDFPageByClassVisitDateRecord(string companyCode, string hospitalNumber, int item, DateTime visitDateTime, int pages, int counts, string securityCode)
        {           
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            docDatas = docService.GetDocumentMediaPageByVisitDate(hospitalNumber, visitDateTime, item, pages, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);                
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = bytes;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
            else
            {
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;pdfModel.PDFBytes = null;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
        }        

        //public PdfDocument GetPDF(IList<DocumentData> docDatas, IList<DocumentGroupSecurityDetail> documentGroupSecurityDetails, ref bool hasPage)
        //{
        //    //bool 
        //    //List<XDocumentSecurity> documentSecurities = null;
        //    //if (securityCode != null)
        //    //{
        //        //documentSecurities = Newtonsoft.Json.JsonConvert.DeserializeObject<List<XDocumentSecurity>>(securityCode);
        //    //}
        //    hasPage = false;
        //    using (PdfDocument document = new PdfDocument())
        //    {
        //        foreach (var doc in docDatas)
        //        {
        //            PdfPage p = new PdfPage();
        //            document.Pages.Add(p);
        //            using (XGraphics gfx = XGraphics.FromPdfPage(p))
        //            {
        //                Rectangle rectangle = Rectangle.Empty;
        //                int havePage = 0;
        //                if (XImage.ExistsFile(doc.FilePath))
        //                {
        //                    using (XImage image = XImage.FromFile(doc.FilePath))
        //                    {
        //                        rectangle = new Rectangle(0, 0, image.PixelWidth, image.PixelHeight);
        //                        p.Width = image.PixelWidth;
        //                        p.Height = image.PixelHeight;
        //                        havePage = 1;
        //                        if (doc.Security == "")
        //                        {
        //                            if (image != null)
        //                                gfx.DrawImage(image, rectangle);
        //                        }
        //                        else
        //                        {
        //                            if (documentGroupSecurityDetails == null)
        //                            {
        //                                XRect rect = new XRect(rectangle);
        //                                XStringFormat format = new XStringFormat();
        //                                gfx.DrawRectangle(XBrushes.Red, rectangle);
        //                                XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
        //                                    new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                                format.Alignment = XStringAlignment.Center;
        //                                gfx.DrawString("Click Login viewer to login user.", font2, XBrushes.Blue, rect,
        //                                    format);
        //                            }
        //                            else
        //                            {
        //                                DocumentGroupSecurityDetail xDocumentSecurity =
        //                                    documentGroupSecurityDetails.SingleOrDefault(u => u.SecurityCode == doc.Security);
        //                                if (xDocumentSecurity == null)
        //                                {
        //                                    XRect rect = new XRect(rectangle);
        //                                    XStringFormat format = new XStringFormat();
        //                                    gfx.DrawRectangle(XBrushes.Red, rectangle);
        //                                    XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
        //                                        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                                    format.Alignment = XStringAlignment.Center;
        //                                    gfx.DrawString("Click Login viewer to login user.", font2, XBrushes.Blue, rect,
        //                                        format);
        //                                }
        //                                else
        //                                {
        //                                    if (image != null)
        //                                        gfx.DrawImage(image, rectangle);
        //                                }
        //                            }
        //                        }                               
        //                    }
        //                }
        //                else
        //                {
        //                    rectangle = new Rectangle(0, 0, 2000, 1700);
        //                    p.Width = 1500;
        //                    p.Height = 2000;
        //                    havePage = 0;
        //                }

        //                XFont font = new XFont("Tahoma", 24, XFontStyle.Regular,
        //                        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                if (doc.Status.Trim() != "")
        //                {
        //                    XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
        //                        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                    gfx.DrawString("Final", font2, XBrushes.Red,
        //                        new XPoint(20, 80));
        //                }

        //                if (doc.Memo != null)
        //                {
        //                    XFont font1 = new XFont("Tahoma", 42, XFontStyle.Regular,
        //                        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                    XTextFormatter tf = new XTextFormatter(gfx);
        //                    XRect rect = new XRect(p.Width - 300, 0, 300, 400);
        //                    tf.Alignment = XParagraphAlignment.Left;
        //                    tf.DrawString(doc.Memo, font1, XBrushes.BlueViolet, rect, XStringFormats.TopLeft);
        //                }

        //                gfx.DrawString(doc.Description, font, XBrushes.Blue, new XPoint(20, 40));
        //                if (doc.VisitDate != null)
        //                {
        //                    DateTime visitdate = doc.VisitDate.GetValueOrDefault();
        //                    int visitNo = doc.VisitNo.GetValueOrDefault();
        //                    DateTime assignDate = doc.AssignDate.GetValueOrDefault();
        //                    int assignNo = doc.AssignNo.GetValueOrDefault();
        //                    gfx.DrawString(
        //                        "VD : " + visitdate.ToString("dd/MM/yyyy") + " - VN : " + visitNo.ToString("#,##0") +
        //                        " * PD : " +
        //                        assignDate.ToString("dd/MM/yyyy") + " - PN : " + assignNo.ToString("#,##0"), font,
        //                        XBrushes.Blue,
        //                        new XPoint(20, 70));
        //                }

        //                //if (havePage == 0)
        //                //{
        //                //    XFont font1 = new XFont("Tahoma", 60, XFontStyle.Regular,
        //                //        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //    XFont font2 = new XFont("Tahoma", 35, XFontStyle.Regular,
        //                //        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //    gfx.DrawString(
        //                //        "-------- ไม่มีข้อมูล --------", font1, XBrushes.Green,
        //                //        new XPoint(20, 200));
        //                //    gfx.DrawString(
        //                //        doc.FilePath, font2, XBrushes.Green,
        //                //        new XPoint(20, 250));
        //                //}
        //                //else if (havePage == 1)
        //                //{
        //                //    XFont font1 = new XFont("Tahoma", 60, XFontStyle.Regular,
        //                //        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //    gfx.DrawString(
        //                //        "Normal", font1, XBrushes.Blue,
        //                //        new XPoint(20, 200));
        //                //    gfx.DrawString(
        //                //        "X " + image.PixelWidth + "Y " + image.PixelHeight, font1, XBrushes.Blue,
        //                //        new XPoint(20, 400));
        //                //}
        //                //else if (havePage == 2)
        //                //{
        //                //    XFont font1 = new XFont("Tahoma", 60, XFontStyle.Regular,
        //                //        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //    XFont font2 = new XFont("Tahoma", 35, XFontStyle.Regular,
        //                //        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //    gfx.DrawString(
        //                //        "-------- Error --------", font1, XBrushes.Red,
        //                //        new XPoint(20, 200));
        //                //    gfx.DrawString(
        //                //        doc.FilePath, font2, XBrushes.Red,
        //                //        new XPoint(20, 250));
        //                //}

        //                string watermark = _waterMark;
        //                XSize size = gfx.MeasureString(watermark, font);
        //                gfx.TranslateTransform(p.Width / 2, p.Height / 2);
        //                gfx.RotateTransform(-Math.Atan(p.Height / p.Width) * 180 / Math.PI);
        //                gfx.TranslateTransform(-p.Width / 2, -p.Height / 2);
        //                XGraphicsPath path = new XGraphicsPath();
        //                path.AddString(watermark, font.FontFamily, XFontStyle.BoldItalic,
        //                    Math.Sqrt(Math.Pow(p.Width, 2) + Math.Pow(p.Height, 2)) / 16,
        //                    new XPoint(((p.Width - size.Width) / 2) + 100, (p.Height - size.Height) / 2),
        //                    XStringFormat.Center);
        //                XPen pen = new XPen(XColor.FromArgb(50, 106, 90, 205), 1);
        //                XBrush brush = new XSolidBrush(XColor.FromArgb(50, 106, 90, 205));
        //                gfx.DrawPath(pen, brush, path);
        //                hasPage = true;

        //                return document;

        //                //using (XImage image = new XImage())
        //                //{
        //                //    //Rectangle rectangle = Rectangle.Empty;
        //                //    //int havePage = 0;
        //                //    if (XImage.ExistsFile(doc.FilePath))
        //                //    {
        //                //        try
        //                //        {
        //                //            image = XImage.FromFile(doc.FilePath);
        //                //            rectangle = new Rectangle(0, 0, image.PixelWidth, image.PixelHeight);
        //                //            p.Width = image.PixelWidth;
        //                //            p.Height = image.PixelHeight;
        //                //            havePage = 1;
        //                //        }
        //                //        catch (Exception e)
        //                //        {
        //                //            havePage = 2;
        //                //        }
        //                //    }
        //                //    else
        //                //    {
        //                //        rectangle = new Rectangle(0, 0, 2000, 1700);
        //                //        p.Width = 1500;
        //                //        p.Height = 2000;
        //                //        havePage = 0;
        //                //    }

        //                //    if (doc.Security == "")
        //                //    {
        //                //        if (image != null)
        //                //            gfx.DrawImage(image, rectangle);
        //                //    }
        //                //    else
        //                //    {
        //                //        if (documentGroupSecurityDetails == null)
        //                //        {
        //                //            XRect rect = new XRect(rectangle);
        //                //            XStringFormat format = new XStringFormat();
        //                //            gfx.DrawRectangle(XBrushes.Red, rectangle);
        //                //            XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
        //                //                new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //            format.Alignment = XStringAlignment.Center;
        //                //            gfx.DrawString("Click Login viewer to login user.", font2, XBrushes.Blue, rect,
        //                //                format);
        //                //        }
        //                //        else
        //                //        {
        //                //            DocumentGroupSecurityDetail xDocumentSecurity =
        //                //                documentGroupSecurityDetails.SingleOrDefault(u => u.SecurityCode == doc.Security);
        //                //            if (xDocumentSecurity == null)
        //                //            {
        //                //                XRect rect = new XRect(rectangle);
        //                //                XStringFormat format = new XStringFormat();
        //                //                gfx.DrawRectangle(XBrushes.Red, rectangle);
        //                //                XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
        //                //                    new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //                format.Alignment = XStringAlignment.Center;
        //                //                gfx.DrawString("Click Login viewer to login user.", font2, XBrushes.Blue, rect,
        //                //                    format);
        //                //            }
        //                //            else
        //                //            {
        //                //                if (image != null)
        //                //                    gfx.DrawImage(image, rectangle);
        //                //            }
        //                //        }
        //                //    }

        //                //    XFont font = new XFont("Tahoma", 24, XFontStyle.Regular,
        //                //        new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //    if (doc.Status.Trim() != "")
        //                //    {
        //                //        XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        gfx.DrawString("Final", font2, XBrushes.Red,
        //                //            new XPoint(20, 80));
        //                //    }

        //                //    if (doc.Memo != null)
        //                //    {
        //                //        XFont font1 = new XFont("Tahoma", 42, XFontStyle.Regular,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        XTextFormatter tf = new XTextFormatter(gfx);
        //                //        XRect rect = new XRect(p.Width - 300, 0, 300, 400);
        //                //        tf.Alignment = XParagraphAlignment.Left;
        //                //        tf.DrawString(doc.Memo, font1, XBrushes.BlueViolet, rect, XStringFormats.TopLeft);
        //                //    }

        //                //    gfx.DrawString(doc.Description, font, XBrushes.Blue, new XPoint(20, 40));
        //                //    if (doc.VisitDate != null)
        //                //    {
        //                //        DateTime visitdate = doc.VisitDate.GetValueOrDefault();
        //                //        int visitNo = doc.VisitNo.GetValueOrDefault();
        //                //        DateTime assignDate = doc.AssignDate.GetValueOrDefault();
        //                //        int assignNo = doc.AssignNo.GetValueOrDefault();
        //                //        gfx.DrawString(
        //                //            "VD : " + visitdate.ToString("dd/MM/yyyy") + " - VN : " + visitNo.ToString("#,##0") +
        //                //            " * PD : " +
        //                //            assignDate.ToString("dd/MM/yyyy") + " - PN : " + assignNo.ToString("#,##0"), font,
        //                //            XBrushes.Blue,
        //                //            new XPoint(20, 70));
        //                //    }

        //                //    if (havePage == 0)
        //                //    {
        //                //        XFont font1 = new XFont("Tahoma", 60, XFontStyle.Regular,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        XFont font2 = new XFont("Tahoma", 35, XFontStyle.Regular,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        gfx.DrawString(
        //                //            "-------- ไม่มีข้อมูล --------", font1, XBrushes.Green,
        //                //            new XPoint(20, 200));
        //                //        gfx.DrawString(
        //                //            doc.FilePath, font2, XBrushes.Green,
        //                //            new XPoint(20, 250));
        //                //    }
        //                //    else if (havePage == 1)
        //                //    {
        //                //        XFont font1 = new XFont("Tahoma", 60, XFontStyle.Regular,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        gfx.DrawString(
        //                //            "Normal", font1, XBrushes.Blue,
        //                //            new XPoint(20, 200));
        //                //        gfx.DrawString(
        //                //            "X " + image.PixelWidth + "Y " + image.PixelHeight, font1, XBrushes.Blue,
        //                //            new XPoint(20, 400));
        //                //    }
        //                //    else if (havePage == 2)
        //                //    {
        //                //        XFont font1 = new XFont("Tahoma", 60, XFontStyle.Regular,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        XFont font2 = new XFont("Tahoma", 35, XFontStyle.Regular,
        //                //            new XPdfFontOptions(PdfFontEncoding.Unicode));
        //                //        gfx.DrawString(
        //                //            "-------- Error --------", font1, XBrushes.Red,
        //                //            new XPoint(20, 200));
        //                //        gfx.DrawString(
        //                //            doc.FilePath, font2, XBrushes.Red,
        //                //            new XPoint(20, 250));
        //                //    }

        //                //    string watermark = _waterMark;
        //                //    XSize size = gfx.MeasureString(watermark, font);
        //                //    gfx.TranslateTransform(p.Width / 2, p.Height / 2);
        //                //    gfx.RotateTransform(-Math.Atan(p.Height / p.Width) * 180 / Math.PI);
        //                //    gfx.TranslateTransform(-p.Width / 2, -p.Height / 2);
        //                //    XGraphicsPath path = new XGraphicsPath();
        //                //    path.AddString(watermark, font.FontFamily, XFontStyle.BoldItalic,
        //                //        Math.Sqrt(Math.Pow(p.Width, 2) + Math.Pow(p.Height, 2)) / 16,
        //                //        new XPoint(((p.Width - size.Width) / 2) + 100, (p.Height - size.Height) / 2),
        //                //        XStringFormat.Center);
        //                //    XPen pen = new XPen(XColor.FromArgb(50, 106, 90, 205), 1);
        //                //    XBrush brush = new XSolidBrush(XColor.FromArgb(50, 106, 90, 205));
        //                //    gfx.DrawPath(pen, brush, path);
        //                //    hasPage = true;
        //                //}
        //                //return document;
        //            }
        //        }
        //    }
        //}

        public PdfDocument GetPDF(IList<DocumentData> docDatas, IList<DocumentGroupSecurityDetail> documentGroupSecurityDetails, ref bool hasPage)
        {
            hasPage = false;
            using (PdfDocument document = new PdfDocument())
            {
                foreach (var doc in docDatas)
                {
                    PdfPage p = new PdfPage();
                    document.Pages.Add(p);
                    using (XGraphics gfx = XGraphics.FromPdfPage(p))
                    {
                        Rectangle rectangle = Rectangle.Empty;
                        int havePage = 0;
                        if (XImage.ExistsFile(doc.FilePath))
                        {
                            using (XImage image = XImage.FromFile(doc.FilePath))
                            {
                                rectangle = new Rectangle(0, 0, image.PixelWidth, image.PixelHeight);
                                p.Width = image.PixelWidth;
                                p.Height = image.PixelHeight;
                                havePage = 1;
                                if (doc.Security == "")
                                {
                                    if (image != null)
                                        gfx.DrawImage(image, rectangle);
                                }
                                else
                                {
                                    if (documentGroupSecurityDetails == null)
                                    {
                                        XRect rect = new XRect(rectangle);
                                        XStringFormat format = new XStringFormat();
                                        gfx.DrawRectangle(XBrushes.Red, rectangle);
                                        XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
                                            new XPdfFontOptions(PdfFontEncoding.Unicode));
                                        format.Alignment = XStringAlignment.Center;
                                        gfx.DrawString("Click Login viewer to login user.", font2, XBrushes.Blue, rect,
                                            format);
                                    }
                                    else
                                    {
                                        DocumentGroupSecurityDetail xDocumentSecurity =
                                            documentGroupSecurityDetails.SingleOrDefault(
                                                u => u.SecurityCode == doc.Security);
                                        if (xDocumentSecurity == null)
                                        {
                                            XRect rect = new XRect(rectangle);
                                            XStringFormat format = new XStringFormat();
                                            gfx.DrawRectangle(XBrushes.Red, rectangle);
                                            XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
                                                new XPdfFontOptions(PdfFontEncoding.Unicode));
                                            format.Alignment = XStringAlignment.Center;
                                            gfx.DrawString("Click Login viewer to login user.", font2, XBrushes.Blue,
                                                rect,
                                                format);
                                        }
                                        else
                                        {
                                            if (image != null)
                                                gfx.DrawImage(image, rectangle);
                                        }
                                    }
                                }
                            }
                        }
                        else
                        {
                            rectangle = new Rectangle(0, 0, 2000, 1700);
                            p.Width = 1500;
                            p.Height = 2000;
                            havePage = 0;
                        }

                        XFont font = new XFont("Tahoma", 24, XFontStyle.Regular,
                            new XPdfFontOptions(PdfFontEncoding.Unicode));
                        if (doc.Status.Trim() != "")
                        {
                            XFont font2 = new XFont("Tahoma", 42, XFontStyle.Bold,
                                new XPdfFontOptions(PdfFontEncoding.Unicode));
                            gfx.DrawString("Final", font2, XBrushes.Red,
                                new XPoint(20, 80));
                        }

                        if (doc.Memo != null)
                        {
                            XFont font1 = new XFont("Tahoma", 42, XFontStyle.Regular,
                                new XPdfFontOptions(PdfFontEncoding.Unicode));
                            XTextFormatter tf = new XTextFormatter(gfx);
                            XRect rect = new XRect(p.Width - 300, 0, 300, 400);
                            tf.Alignment = XParagraphAlignment.Left;
                            tf.DrawString(doc.Memo, font1, XBrushes.BlueViolet, rect, XStringFormats.TopLeft);
                        }

                        gfx.DrawString(doc.Description, font, XBrushes.Blue, new XPoint(20, 40));
                        if (doc.VisitDate != null)
                        {
                            DateTime visitdate = doc.VisitDate.GetValueOrDefault();
                            int visitNo = doc.VisitNo.GetValueOrDefault();
                            DateTime assignDate = doc.AssignDate.GetValueOrDefault();
                            int assignNo = doc.AssignNo.GetValueOrDefault();
                            gfx.DrawString(
                                "VD : " + visitdate.ToString("dd/MM/yyyy") + " - VN : " + visitNo.ToString("#,##0") +
                                " * PD : " +
                                assignDate.ToString("dd/MM/yyyy") + " - PN : " + assignNo.ToString("#,##0"), font,
                                XBrushes.Blue,
                                new XPoint(20, 70));
                        }

                        string watermark = _waterMark;
                        XSize size = gfx.MeasureString(watermark, font);
                        gfx.TranslateTransform(p.Width / 2, p.Height / 2);
                        gfx.RotateTransform(-Math.Atan(p.Height / p.Width) * 180 / Math.PI);
                        gfx.TranslateTransform(-p.Width / 2, -p.Height / 2);
                        XGraphicsPath path = new XGraphicsPath();
                        path.AddString(watermark, font.FontFamily, XFontStyle.BoldItalic,
                            Math.Sqrt(Math.Pow(p.Width, 2) + Math.Pow(p.Height, 2)) / 16,
                            new XPoint(((p.Width - size.Width) / 2) + 100, (p.Height - size.Height) / 2),
                            XStringFormat.Center);
                        XPen pen = new XPen(XColor.FromArgb(50, 106, 90, 205), 1);
                        XBrush brush = new XSolidBrush(XColor.FromArgb(50, 106, 90, 205));
                        gfx.DrawPath(pen, brush, path);
                        hasPage = true;                        
                    }                
                }
                return document;
            }
        }

        [HttpGet]
        public HttpResponseMessage GetPDFPageByClassByDoctorVisitDateRecord(string companyCode, string hospitalNumber, string doctorCode, DateTime visitDateTime, int pages, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            
            docDatas = docService.GetDocumentMediaPageByDoctorVisitDate(hospitalNumber, doctorCode, visitDateTime,
                    pages, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode!=null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }
            
            bool hasPage = false;            
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = bytes;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
            else
            {
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = null;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
        }        

        [HttpGet]
        public HttpResponseMessage GetPDFPageByClassRecordAll(string companyCode, string hospitalNumber, int pages, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            docDatas = docService.GetDocumentMediaPageByAll(hospitalNumber, pages, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = bytes;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
            else
            {
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = null;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
        }

        [HttpGet]
        public HttpResponseMessage GetPDFPageByClassRecordDoctor(string companyCode, string hospitalNumber, string doctorCode, int pages, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            docDatas = docService.GetDocumentMediaPageByDoctor(hospitalNumber, doctorCode, pages, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = bytes;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
            else
            {
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = null;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
        }        

        [HttpGet]
        public HttpResponseMessage GetPDFPageByClassVisitDateRecord(string companyCode, string hospitalNumber, int pages, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            docDatas = docService.GetDocumentMediaPageByVisitDate(hospitalNumber, pages, counts);
            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = bytes;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
            else
            {
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = null;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
        }

        
        
        [HttpGet]
        public HttpResponseMessage GetPDFPageByClassVisitDateRecord(string companyCode, string hospitalNumber, int item, int pages, int counts, string securityCode)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = null;
            docDatas = docService.GetDocumentMediaPageByVisitDate(hospitalNumber, item, pages, counts);

            IList<DocumentGroupSecurityDetail> securityDetails = null;
            if (securityCode != null)
            {
                securityDetails = docService.DocumentGroupSecurityDetails(securityCode);
            }

            bool hasPage = false;
            PdfDocument document = GetPDF(docDatas, securityDetails, ref hasPage);
            if (hasPage)
            {
                MemoryStream memoryStream = new MemoryStream();
                memoryStream.Position = 0;
                document.Save(memoryStream, false);
                byte[] bytes = memoryStream.ToArray();
                memoryStream.Close();
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = bytes;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
            else
            {
                document.Close();
                PDFModel pdfModel = new PDFModel();
                pdfModel.Id = 1;
                pdfModel.PDFBytes = null;
                return Request.CreateResponse(HttpStatusCode.Created, pdfModel);
            }
        }

        [HttpGet]
        public HttpResponseMessage GetThumbnailReturnCount(string companyCode, string hospitalNumber, int typeId)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            int count = docService.GetDocumentThumbnailByHospitalNumberReturnCount1(hospitalNumber, typeId);
            return Request.CreateResponse(HttpStatusCode.Created, count);
        }

        [HttpGet]
        public HttpResponseMessage GetMediaByVisitDate(string companyCode, string hospitalNumber, DateTime visitDate)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<DocumentData> docDatas = docService.GetDocumentThumbnailByHospitalNumberByVisitDate(hospitalNumber, visitDate);            
            return Request.CreateResponse<IList<DocumentData>>(HttpStatusCode.Created, docDatas);
        }

        [HttpGet]
        public HttpResponseMessage GetMediaById(string companyCode, int id)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            DocumentData docData = docService.GetDocumentMediaById(id);
            return Request.CreateResponse<DocumentData>(HttpStatusCode.Created, docData);            
        }

        [HttpGet]
        public HttpResponseMessage GetMedia(string companyCode, string admisionNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<MediaShow> mediaShows = docService.GetMediaList(companyCode, admisionNumber, 15);
            return Request.CreateResponse<IList<MediaShow>>(HttpStatusCode.Created, mediaShows);            
        }


        [HttpGet]
        public HttpResponseMessage GetPatientInformationByKeyWord(string companyCode, string keyword)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            IList<PatientInformationDto> informationDtos = docService.GetPatientInformationByKeyWord(companyCode, keyword, _localImageShow);
            return Request.CreateResponse<IList<PatientInformationDto>>(HttpStatusCode.Created, informationDtos);            
        }

        [HttpGet]
        public HttpResponseMessage GetPatientInformationByVisit(string companyCode, string visitDate, int visitNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            DateTime lvisitDate;
            if (!DateTime.TryParse(visitDate, out lvisitDate))
            {
                return Request.CreateResponse(HttpStatusCode.Created, false);
            }
            PatientInformationVisitDto informationDto = docService.GetPatientInformationByVisit(companyCode, lvisitDate, visitNumber, _localImageShow);
            return Request.CreateResponse(HttpStatusCode.OK, informationDto);
        }

        [HttpGet]
        public HttpResponseMessage GetPatientInformationByAssign(string companyCode, string visitDate, int asgnNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            DateTime lvisitDate;
            if (!DateTime.TryParse(visitDate, out lvisitDate))
            {
                return Request.CreateResponse(HttpStatusCode.Created, false);
            }
            PatientInformationAssignDto informationDto = docService.GetPatientInformationByAssign(companyCode, lvisitDate, asgnNumber, _localImageShow);
            return Request.CreateResponse(HttpStatusCode.OK, informationDto);
        }

        [HttpGet]
        public HttpResponseMessage GetPatientInformationByLocalHospitalNumber(string companyCode, string localHospitalNumber)
        {
            DocumentManagementService docService = new DocumentManagementService(Session, companyCode);
            PatientInformationVisitDto informationDto = docService.GetPatientInformationByLocalHospitalNumber(companyCode, localHospitalNumber, _localImageShow);
            return Request.CreateResponse(HttpStatusCode.OK, informationDto);
        }

        [HttpPost]
        public async Task<HttpResponseMessage> PostDocument()
        {
            if (!Request.Content.IsMimeMultipartContent())
            {
                throw new HttpResponseException(HttpStatusCode.UnsupportedMediaType);
            }
            
            Thread.CurrentThread.CurrentCulture = new CultureInfo("en-US");
            var provider = new MultipartFormDataStreamProvider(RootTempName);
            try
            {
                await Request.Content.ReadAsMultipartAsync(provider);                
                PatientInfo patientInfo = new PatientInfo();
                patientInfo.Topic = provider.FormData.Get("Topic");
                patientInfo.CompanyId = provider.FormData.Get("CompanyId");
                patientInfo.HospitalNumber = provider.FormData.Get("HospitalNumber");
                patientInfo.TypeId = Convert.ToInt32(provider.FormData.Get("TypeId"));
                patientInfo.AdmissionNumber = provider.FormData.Get("AdmissionNumber");
                patientInfo.VisitNumber = Convert.ToInt32(provider.FormData.Get("VisitNumber"));
                patientInfo.VisitDate = Convert.ToDateTime(provider.FormData.Get("VisitDate"));
                patientInfo.AssignNumber = Convert.ToInt32(provider.FormData.Get("AssignNumber"));
                patientInfo.AssignDate = Convert.ToDateTime(provider.FormData.Get("AssignDate"));
                patientInfo.UserCode = provider.FormData.Get("UserCode");
                if (provider.FormData.Get("Status") != null)
                {
                    patientInfo.Status = provider.FormData.Get("Status");
                }
                else
                {
                    patientInfo.Status = "";
                }
                UTF7Encoding utf = new UTF7Encoding();
                byte[] winByte = Encoding.GetEncoding(1256).GetBytes(provider.FormData.Get("Memo"));
                string result = utf.GetString(winByte);
                patientInfo.Memo = result;
                DocumentManagementService documentManagementService = new DocumentManagementService(Session, patientInfo.CompanyId);
                foreach (var file in provider.FileData)
                {
                    string fileExtension = Path.GetExtension(file.Headers.ContentDisposition.FileName.Replace("\"", ""));
                    FileInfo fileInfo = new FileInfo(file.LocalFileName);
                    documentManagementService.AddDocument(patientInfo, fileInfo.FullName, fileExtension);
                }
            }
            catch (Exception e)
            {
                return Request.CreateResponse(HttpStatusCode.BadRequest);
            }
            finally
            {

            }
            return Request.CreateResponse(HttpStatusCode.OK);            
        }
       
        //public async Task<HttpResponseMessage> PostDocument()
        //{
        //    if (!Request.Content.IsMimeMultipartContent())
        //    {
        //        throw new HttpResponseException(HttpStatusCode.UnsupportedMediaType);
        //    }
        //    var provider = new MultipartFormDataStreamProvider(RootTempName);
        //    try
        //    {
        //        await Request.Content.ReadAsMultipartAsync(provider);
        //        PatientInfo patientInfo = new PatientInfo();
        //        patientInfo.Topic = provider.FormData.Get("Topic");
        //        patientInfo.CompanyId = provider.FormData.Get("CompanyId");
        //        patientInfo.HospitalNumber = provider.FormData.Get("HospitalNumber");
        //        patientInfo.AdmissionNumber = provider.FormData.Get("AdmissionNumber");
        //        patientInfo.VisitNumber = Convert.ToInt32(provider.FormData.Get("VisitNumber"));
        //        patientInfo.VisitDate = Convert.ToDateTime(provider.FormData.Get("VisitDate"));
        //        patientInfo.AssignNumber = Convert.ToInt32(provider.FormData.Get("AssignNumber"));
        //        patientInfo.AssignDate = Convert.ToDateTime(provider.FormData.Get("AssignDate"));
        //        patientInfo.UserCode = provider.FormData.Get("UserCode");
        //        DocumentManagementService documentManagementService = new DocumentManagementService(Session, patientInfo.CompanyId);
        //        foreach (var file in provider.FileData)
        //        {
        //            string fileExtension = Path.GetExtension(file.Headers.ContentDisposition.FileName.Replace("\"", ""));                    
        //            FileInfo fileInfo = new FileInfo(file.LocalFileName);
        //            documentManagementService.AddDocument(patientInfo, fileInfo.FullName, fileExtension);
        //        }      
        //    }
        //    finally
        //    {
                
        //    }
                                                                    
        //    return Request.CreateResponse(HttpStatusCode.OK);
        //}
    }
}
