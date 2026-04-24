using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Configuration;

namespace WCFService
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service1" in code, svc and config file together.
    public class Service1 : IService1
    {
        public string Path { get; set; }
        private byte[] Bytes { get; set; }
        private long Position { get; set; }
        private long MaxPosition { get; set; }
        private string SaveFile { get; set; }

        public void StartData(string SaveFile, long FileSize)
        {
            Bytes = new byte[FileSize];
            this.SaveFile = SaveFile;
            MaxPosition = FileSize;
            Position = 0;
        }

        public bool GetData(byte[] imageBytes)
        {
            foreach (byte imageByte in imageBytes)
            {
                Bytes[Position] = imageByte;
                Position++;
            }

            if (MaxPosition == Position)
            {
                MemoryStream memoryStream = new MemoryStream(Bytes);
                FileStream fs = File.OpenWrite(Path + SaveFile);
                fs.Write(memoryStream.GetBuffer(), 0, (int)memoryStream.Length);
                fs.Flush();
                fs.Close();
                return false;
            }
            return true;
        }

        public int GetAdd(int value1, int value2)
        {
            return value1*value2;
        }

        public int SaveImage(byte[] ImageByte, string FileName)
        {            
            MemoryStream memoryStream = new MemoryStream();
            int i = ImageByte.Length;
            memoryStream.Write(ImageByte, 0, i);
            FileStream fs = File.OpenWrite(Path + FileName);
            fs.Write(memoryStream.GetBuffer(), 0, (int)memoryStream.Length);
            fs.Flush();
            fs.Close();
            return 0;
        }

        public byte[] GetImage(string FileName)
        {
            if (!File.Exists(Path + FileName))
            {
                byte[] Null = new byte[0]{};
                return Null;
            }
            FileStream fileStream = new FileStream(Path + FileName, FileMode.Open);
            long i = fileStream.Length;
            byte[] bytes = new byte[i];
            fileStream.Read(bytes, 0, (int)i);
            fileStream.Close();
            return bytes;
        }

        public long GetImageSize(string FileName)
        {
            if (!File.Exists(Path + FileName))
            {                
                return 0;
            }
            FileStream fileStream = new FileStream(Path + FileName, FileMode.Open);
            long i = fileStream.Length;
            fileStream.Close();
            return i;
        }

        public Service1()
        {
            Path = ConfigurationManager.ConnectionStrings["FilePath"].ToString();
            SaveFile = "";
        }

        public byte[] GetFacePartImage(string HN, int StartPosition, int Length)
        {
            string fileName = Path + HN + @"\Face\Face.jpg";
            if (File.Exists(fileName))
            {
                FileStream fileStream = new FileStream(fileName, FileMode.Open, FileAccess.Read);
                byte[] reader = new byte[Length];
                fileStream.Position = StartPosition;
                fileStream.Read(reader, 0, Length);
                return reader;
            }            
            return new byte[0];
        }

        public long GetFacePartImageSize(string HN)
        {
            long size = 0;
            string fileName = Path + HN + @"\Face\Face.jpg";
            if (File.Exists(fileName))
            {
                FileStream fileStream = new FileStream(fileName, FileMode.Open, FileAccess.Read);
                size = fileStream.Length;
                fileStream.Dispose();
                return size;
            }
            return size;
        }

        public int SavePartImage(byte[] ImageBytes, long Start, long End, long FileSize, string FileName)
        {
            FileStream fileStream = null;
            try
            {
                if (Start == 0)
                {
                    fileStream = new FileStream(Path + FileName, FileMode.Create);
                    fileStream.SetLength(FileSize);
                    fileStream.Position = 0;
                    fileStream.Write(ImageBytes, 0, (int)End);
                }
                else
                {
                    fileStream = new FileStream(Path + FileName, FileMode.Open);
                    fileStream.Position = Start;
                    fileStream.Write(ImageBytes, 0, (int)End);
                }
            }
            finally
            {
                if (fileStream != null)
                {
                    fileStream.Flush();
                    fileStream.Close();
                    fileStream.Dispose();
                }
            }
            return 0;
        }
        
        //public string GetData(int value)
        //{
        //    return string.Format("You entered: {0}", value);
        //}

        //public CompositeType GetDataUsingDataContract(CompositeType composite)
        //{
        //    if (composite == null)
        //    {
        //        throw new ArgumentNullException("composite");
        //    }
        //    if (composite.BoolValue)
        //    {
        //        composite.StringValue += "Suffix";
        //    }
        //    return composite;
        //}
    }
}
