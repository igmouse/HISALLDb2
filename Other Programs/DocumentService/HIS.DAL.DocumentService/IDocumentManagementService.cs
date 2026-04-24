using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using DocumentService.Models;
using HIS.DAL.Document.Entities;
using NHibernate.Impl;
using DocumentModel;

namespace HIS.DAL.DocumentService
{
    interface IDocumentManagementService
    {
        bool AddDocument(PatientInfo patientInfo, string fileTemp, string fileExtension);
        DocumentData GetDocumentThumbnailById(int Id);
        DocumentData GetDocumentMediaById(int Id);
        string GetLocalHospitalNumberByHospitalNumber(string hospitalNumber);
        string GetPatientInfomationByLocalHospitalnumber(string localHospitalNumber);
        string GetHospitalnumberByLocalHospitalnumber(string localHospitalNumber);
        IList<DocumentData> GetDocumentThumbnailByHospitalNumberByVisitDate(string hospitalNumber, DateTime visitDate);
        IList<DocumentData> GetDocumentThumbnailByHospitalNumberByFetchRecord(string hospitalNumber, int counts);
        IList<DocumentData> GetDocumentThumbnailByHospitalNumberByFetchRecordPage(string hospitalNumber, int typeId,int page, int counts);
        IList<DocumentData> GetDocumentByHospitalNumberByVisitDatePage(string hospitalNumber, DateTime visitDate, int page, int counts);
        int GetDocumentThumbnailByHospitalNumberReturnCount(string hospitalNumber);
        int GetDocumentThumbnailByHospitalNumberReturnCount1(string hospitalNumber, int typeId);
        IList<DocumentOpmType> GetTypeId();
        IList<DocumentData> GetDocumentMediaOpdbyHn(string hospitalNumber);
        IList<DocumentData> GetDocumentMediaPageByVisitDate(string hospitalNumber, DateTime visitDate, int item,
            int page, int counts);

        IList<DocumentData> GetDocumentMediaPageByDoctorVisitDate(string hospitalNumber, string doctorCode,
            DateTime visitDate, int page, int counts);        
        int GetDocumentMediaAllByVisitDate(string hospitalNumber, DateTime visitDate, int item);
        string GetDoctorName(string companyCode, string doctorCode);
        IList<DocumentGroupSecurityDetail> DocumentGroupSecurityDetails(string groupCode);
    }
}
