using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;

namespace WCFImageRegService
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service1" in code, svc and config file together.
    public class ImageRegService : IImageRegService
    {
        private string PathImage { get; set; }
        private Image _image;

        public ImageRegService()
        {
            PathImage = ConfigurationManager.ConnectionStrings["PathImageReg"].ToString();            
            _image = new Image();
        }

        public byte[] GetFacePartImage(string HN, int StartPosition, int Length)
        {
            string fileName = PathImage + HN + @"\Face\Face.jpg";
            if (File.Exists(fileName))
            {
                return _image.GetFile(fileName, StartPosition, Length);
            }
            return new byte[0];
        }

        public int SaveFaceFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string HN)
        {
            string fileName = PathImage + HN + @"\Face\Face.jpg";
            return _image.SaveFilePart(ImageBytes, StartPosition, Length, FileSize, fileName);
        }

        public long GetFaceImageSize(string HN)
        {
            string fileName = PathImage + HN + @"\Face\Face.jpg";
            if (File.Exists(fileName))
            {
                return _image.GetFileSize(fileName);
            }
            return 0;
        }

        public byte[] GetBackIDPartImage(string HN, int StartPosition, int Length)
        {
            string fileName = PathImage + HN + @"\ID\Back.jpg";
            if (File.Exists(fileName))
            {
                return _image.GetFile(fileName, StartPosition, Length);
            }
            return new byte[0];
        }

        public int SaveBackIDFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string HN)
        {
            string fileName = PathImage + HN + @"\ID\Back.jpg";
            return _image.SaveFilePart(ImageBytes, StartPosition, Length, FileSize, fileName);            
        }

        public long GetBackIDImageSize(string HN)
        {
            string fileName = PathImage + HN + @"\ID\Back.jpg";
            if (File.Exists(fileName))
            {
                return _image.GetFileSize(fileName);
            }
            return 0;
        }

        public byte[] GetFrontIDPartImage(string HN, int StartPosition, int Length)
        {
            string fileName = PathImage + HN + @"\ID\Front.jpg";
            if (File.Exists(fileName))
            {
                return _image.GetFile(fileName, StartPosition, Length);
            }
            return new byte[0];
        }

        public int SaveFrontIDFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string HN)
        {
            string fileName = PathImage + HN + @"\ID\Front.jpg";
            return _image.SaveFilePart(ImageBytes, StartPosition, Length, FileSize, fileName);            
        }

        public long GetFrontIDImageSize(string HN)
        {
            string fileName = PathImage + HN + @"\ID\Front.jpg";
            if (File.Exists(fileName))
            {
                return _image.GetFileSize(fileName);
            }
            return 0;
        }        
    }
}
