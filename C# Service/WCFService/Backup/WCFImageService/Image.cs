using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
//using WCFImageService;

namespace WCFImageRegService
{
    public class Image
    {
        public byte[] GetFile(string FileName, int StartPosition, int Length)
        {
            FileStream fileStream = new FileStream(FileName, FileMode.Open, FileAccess.Read, FileShare.Read);
            byte[] reader = new byte[Length];
            fileStream.Position = StartPosition;
            fileStream.Read(reader, 0, Length);
            fileStream.Flush();
            fileStream.Close();
            fileStream.Dispose();
            return reader;
        }

        public long GetFileSize(string FileName)
        {
            FileStream fileStream = new FileStream(FileName, FileMode.Open, FileAccess.Read, FileShare.Read);
            long size = fileStream.Length;
            fileStream.Flush();
            fileStream.Close();
            fileStream.Dispose();
            return size;
        }

        public int SaveFilePart(byte[] ImageBytes, long StartPosition, long Length, long FileSize, string FileName)
        {                     
            if (!Directory.Exists(Path.GetDirectoryName(FileName)))
            {
                Directory.CreateDirectory(Path.GetDirectoryName(FileName));
            }
            
            FileStream fileStream = null;
            int result = 0;
            try
            {
                if (StartPosition == 0)
                {
                    fileStream = new FileStream(FileName, FileMode.Create);
                    fileStream.SetLength(FileSize);
                    fileStream.Position = 0;
                    fileStream.Write(ImageBytes, 0, (int)Length);
                }
                else
                {
                    fileStream = new FileStream(FileName, FileMode.Open, FileAccess.Write, FileShare.Write);
                    fileStream.Position = StartPosition;
                    fileStream.Write(ImageBytes, 0, (int)Length);
                }
            }
            catch
            {
                result = 1;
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

            return result;
        }
    }
}