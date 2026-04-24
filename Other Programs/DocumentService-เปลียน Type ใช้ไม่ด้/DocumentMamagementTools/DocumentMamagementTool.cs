using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.Win32;

namespace DocumentMamagementTools
{
    public class DocumentMamagementTool
    {
        static public string GetContentType(string filename)
        {
            // set a default mimetype if not found.
            string contentType = "application/octet-stream";
            try
            {
                // get the registry classes root
                RegistryKey classes = Registry.ClassesRoot;

                // find the sub key based on the file extension
                RegistryKey fileClass = classes.OpenSubKey(Path.GetExtension(filename));
                contentType = fileClass.GetValue("Content Type").ToString();
            }
            catch
            {

            }
            return contentType;
        }

        //private DocumentData GetDocument(string documentId, bool isThumbnail)
        //{
        //    // check docId exist in db
        //    DocumentService.Models.
        //    DocumentInfo docInfo = Session.CreateCriteria<DocumentInfo>()
        //        .Add(Restrictions.Eq("DocumentId", @documentId))
        //        .List<DocumentInfo>().FirstOrDefault();

        //    //if exist            
        //    if (docInfo != null)
        //    {
        //        //get root path from db                
        //        DocumentTopic documentTopic = Session.CreateCriteria<DocumentTopic>()
        //            .Add(Restrictions.Eq("TopicName", "root"))
        //            .Add(Restrictions.Eq("CompanyId", docInfo.DocumentTopic.CompanyId))
        //            .List<DocumentTopic>().FirstOrDefault();

        //        OPT_DOCUMENT_MEDIA documentMedia = Session.CreateCriteria<OPT_DOCUMENT_MEDIA>()
        //            .Add(Restrictions.Eq("MEDIA_ID", documentId))
        //            .List<OPT_DOCUMENT_MEDIA>().FirstOrDefault();

        //        string fileNameFull = documentTopic.RootPath.Replace(@"\", @"/") + @"/" + docInfo.FilePath;
        //        DocumentData documentData = new DocumentData();
        //        if (!isThumbnail)
        //        {
        //            documentData.MimeType = GetContentType(fileNameFull).ToLower();
        //        }
        //        else
        //            if (isThumbnail)
        //            {
        //                string fileName = Path.GetFileName(fileNameFull);
        //                string path = fileNameFull.Replace(fileNameFull, fileName) + "/thumbnail/" + fileName;
        //                documentData.MimeType = "image/jpeg";
        //            }
        //        if (File.Exists(fileNameFull))
        //            documentData.Data = File.ReadAllBytes(fileNameFull);
        //        return documentData;
        //    }
        //    return null;
        //}
    }
}
