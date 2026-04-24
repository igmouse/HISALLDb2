using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;

namespace WCFService
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the interface name "IService1" in both code and config file together.
    [ServiceContract]
    public interface IService1
    {

        [OperationContract]
        int GetAdd(int value1, int value2);

        [OperationContract]
        void StartData(string SaveFile, long FileSize);

        [OperationContract]
        bool GetData(byte[] imageBytes);

        [OperationContract]
        int SaveImage(byte[] ImageByte, string FileName);

        [OperationContract]
        byte[] GetImage(string FileName);

        [OperationContract]
        long GetImageSize(string FileName);

        [OperationContract]
        int SavePartImage(byte[] ImageByte, long Start, long End, long FileSize,string FileName);

        [OperationContract]
        byte[] GetFacePartImage(string HN, int StartPosition, int Length);

        [OperationContract]
        long GetFacePartImageSize(string HN);

        //[OperationContract]
        //CompositeType GetDataUsingDataContract(CompositeType composite);

        // TODO: Add your service operations here
    }


    // Use a data contract as illustrated in the sample below to add composite types to service operations.
    //[DataContract]
    //public class CompositeType
    //{
    //    bool boolValue = true;
    //    string stringValue = "Hello ";

    //    [DataMember]
    //    public bool BoolValue
    //    {
    //        get { return boolValue; }
    //        set { boolValue = value; }
    //    }

    //    [DataMember]
    //    public string StringValue
    //    {
    //        get { return stringValue; }
    //        set { stringValue = value; }
    //    }
    //}
}
