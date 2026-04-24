using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HIS.DAL.DocumentService
{
    interface IInformationService
    {
        void GetPatient(string hospitalNumber);
        void GetDoctor(string doctorCode);
    }
}
