using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using BookStore.Models; 

public class HomeController : Controller 
{
    
    BookStoreEntities data = new BookStoreEntities();

    
    public ActionResult DsSach()
    {
        // Lấy toàn bộ Sách từ CSDL
        var dsSach = data.SACHes.ToList();

        // Trả về View, truyền danh sách sách sang
        return View(dsSach);
    }

    [HttpGet]
    public ActionResult ThemMoiSach()
    {
        
        ViewBag.MaCD = new SelectList(data.CHUDEs.ToList().OrderBy(n => n.TenChuDe), "MaCD", "TenChuDe");
        
        ViewBag.MaNXB = new SelectList(data.NHAXUATBANs.ToList().OrderBy(n => n.TenNXB), "MaNXB", "TenNXB");

        return View();
    }

   
    [HttpPost]
    [ValidateInput(false)] 
    public ActionResult ThemMoiSach(SACH sach, HttpPostedFileBase fileupload)
    {
        
        ViewBag.MaCD = new SelectList(data.CHUDEs.ToList().OrderBy(n => n.TenChuDe), "MaCD", "TenChuDe");
        ViewBag.MaNXB = new SelectList(data.NHAXUATBANs.ToList().OrderBy(n => n.TenNXB), "MaNXB", "TenNXB");

        
        if (fileupload == null)
        {
            ViewBag.Thongbao = "Vui lòng chọn ảnh bìa!";
            return View(); 
        }

        
        if (ModelState.IsValid)
        {
            
            var filename = Path.GetFileName(fileupload.FileName);

            
            var path = Path.Combine(Server.MapPath("~/Hinhsanpham"), filename);

            
            if (System.IO.File.Exists(path))
            {
                ViewBag.Thongbao = "Hình ảnh đã tồn tại";
            }
            else
            {
                
                fileupload.SaveAs(path);
            }

            
            sach.AnhBia = filename;

          
            data.SACHes.Add(sach);
            data.SaveChanges();
        }

       
        return RedirectToAction("DsSach");


    }
    public ActionResult Chitietsach(int id)
    {
        
        SACH sach = data.SACHes.SingleOrDefault(n => n.MaSach == id);

        if (sach == null)
        {
            
            return HttpNotFound();
        }

        
        ViewBag.Masach = sach.MaSach;

       
        return View(sach);
    }

    [HttpGet]
    public ActionResult Xoasach(int id)
    {
        
        SACH sach = data.SACHes.SingleOrDefault(n => n.MaSach == id);

        if (sach == null)
        {
            
            return HttpNotFound();
        }

        
        ViewBag.Masach = sach.MaSach;

       
        return View(sach);
    }

    
   
    [HttpPost, ActionName("Xoasach")]
    public ActionResult Xacnhanxoa(int id)
    {
        
        SACH sach = data.SACHes.SingleOrDefault(n => n.MaSach == id);

        if (sach == null)
        {
            return HttpNotFound();
        }

        
        data.SACHes.Remove(sach);         

                  
        data.SaveChanges();                 

        
        return RedirectToAction("DsSach");
    }

    [HttpGet]
    public ActionResult Suasach(int? id)
    {
        if (id == null)
        {
            return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
        }

        SACH sach = data.SACHes.SingleOrDefault(n => n.MaSach == id);
        if (sach == null)
        {
            return HttpNotFound();
        }

        // Load Dropdown và chọn giá trị hiện tại của sách
        ViewBag.MaCD = new SelectList(data.CHUDEs.ToList().OrderBy(n => n.TenChuDe), "MaCD", "TenChuDe", sach.MaCD);
        ViewBag.MaNXB = new SelectList(data.NHAXUATBANs.ToList().OrderBy(n => n.TenNXB), "MaNXB", "TenNXB", sach.MaNXB);

        return View(sach);
    }

    
    [HttpPost]
    [ValidateInput(false)]
    public ActionResult Suasach(SACH sach, HttpPostedFileBase fileUpload)
    {
       
        ViewBag.MaCD = new SelectList(data.CHUDEs.ToList().OrderBy(n => n.TenChuDe), "MaCD", "TenChuDe", sach.MaCD);
        ViewBag.MaNXB = new SelectList(data.NHAXUATBANs.ToList().OrderBy(n => n.TenNXB), "MaNXB", "TenNXB", sach.MaNXB);

        if (ModelState.IsValid)
        {
            
            if (fileUpload != null && fileUpload.ContentLength > 0)
            {
                var filename = Path.GetFileName(fileUpload.FileName);
                var path = Path.Combine(Server.MapPath("~/Hinhsanpham"), filename);

                
                fileUpload.SaveAs(path);
                
                sach.AnhBia = filename;
            }
            

            
            data.Entry(sach).State = EntityState.Modified;

            
            data.SaveChanges();

            return RedirectToAction("DsSach");
        }

   
        return View(sach);
    }

    // Giải phóng bộ nhớ DbContext
    protected override void Dispose(bool disposing)
    {
        if (disposing)
        {
            data.Dispose();
        }
        base.Dispose(disposing);
    }
}