using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;

namespace WCFImageRegService
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the interface name "IService1" in both code and config file together.
    [ServiceContract]
    public interface IImageRegService
    {
        [OperationContract]
        byte[] GetFacePartImage(string HN, int StartPosition, int Length);

        [OperationContract]
        long GetFaceImageSize(string HN);

        [OperationContract]
        int SaveFaceFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string HN);

        [OperationContract]
        byte[] GetBackIDPartImage(string HN, int StartPosition, int Length);

        [OperationContract]
        long GetBackIDImageSize(string HN);

        [OperationContract]
        int SaveBackIDFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string HN);

        [OperationContract]
        byte[] GetFrontIDPartImage(string HN, int StartPosition, int Length);

        [OperationContract]
        int SaveFrontIDFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string HN);

        [OperationContract]
        long GetFrontIDImageSize(string HN);
    }
}
