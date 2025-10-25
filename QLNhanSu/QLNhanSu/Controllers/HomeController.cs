// Thêm các thư viện (using) cần thiết
// Thay thế "QLNhanSu" bằng tên namespace (tên dự án) của bạn
using QLNhanSu.Models;
using System.Collections.Generic; // Dùng cho List<SelectListItem> (Giới tính)
using System.Data.Entity; // Dùng cho EntityState.Modified (khi Sửa)
using System.IO;          // Dùng cho Path (upload file)
using System.Linq;
using System.Net;         // Dùng cho HttpNotFound (lỗi 404)
using System.Web;
using System.Web.Mvc;

namespace QLNhanSu.Controllers
{
    public class NhanVienController : Controller
    {
        // Khai báo biến DbContext
        // Thay "QLNhanSuEntities" bằng tên class Context của bạn
        QLNhanSuEntities db = new QLNhanSuEntities();

        // --- CHỨC NĂNG 1: HIỂN THỊ DANH SÁCH (Trang 69 - BẢNG EMPLOYEE) ---
        // Đây là trang chính, hiển thị TẤT CẢ nhân viên
        public ActionResult Index()
        {
            // Lấy danh sách phòng ban để hiển thị Sidebar (theo Trang 70)
            ViewBag.Departments = db.tbl_Department.ToList();

            // Lấy danh sách tất cả nhân viên
            var employees = db.tbl_Employee.ToList();
            return View(employees);
        }

        // --- CHỨC NĂNG ĐẶC BIỆT: HIỂN THỊ SIDEBAR PHÒNG BAN (Trang 70) ---
        // Đây là Partial View, sẽ được gọi từ Layout hoặc View
        [ChildActionOnly] // Chỉ được gọi từ bên trong 1 View
        public ActionResult SideBarDept()
        {
            var departments = db.tbl_Department.ToList();
            return PartialView("_SideBarDept", departments);
            // Sẽ tạo file _SideBarDept.cshtml
        }

        // --- CHỨC NĂNG ĐẶC BIỆT: LỌC NHÂN VIÊN THEO PHÒNG BAN (Trang 70) ---
        // Đây là trang "EMPLOYEES LIST"
        public ActionResult ShowEmplParameter(int id) // id ở đây là DeptId
        {
            // Lấy danh sách phòng ban (cho Sidebar)
            ViewBag.Departments = db.tbl_Department.ToList();

            // Lấy danh sách nhân viên CHỈ thuộc phòng ban đó
            var employees = db.tbl_Employee.Where(e => e.DeptId == id).ToList();

            // Lấy tên phòng ban để hiển thị (nếu cần)
            ViewBag.DeptName = db.tbl_Department.Find(id)?.Name;

            return View(employees);
        }


        // --- CHỨC NĂNG 2: THÊM MỚI (GET - HIỂN THỊ FORM) (Trang 69) ---
        [HttpGet]
        public ActionResult Create()
        {
            // Load dữ liệu cho Dropdown Phòng ban (DeptId)
            ViewBag.DeptId = new SelectList(db.tbl_Department.ToList().OrderBy(n => n.Name), "DeptId", "Name");

            // Tạo danh sách cho Dropdown Giới tính (Gender)
            List<SelectListItem> genderList = new List<SelectListItem>
            {
                new SelectListItem { Text = "Nam", Value = "Nam" },
                new SelectListItem { Text = "Nữ", Value = "Nữ" }
            };
            ViewBag.GenderList = new SelectList(genderList, "Value", "Text");

            return View();
        }

        // --- CHỨC NĂNG 2: THÊM MỚI (POST - XỬ LÝ THÊM) ---
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create(tbl_Employee employee, HttpPostedFileBase fileUpload)
        {
            // Load lại Dropdowns (phòng khi có lỗi)
            ViewBag.DeptId = new SelectList(db.tbl_Department.ToList().OrderBy(n => n.Name), "DeptId", "Name", employee.DeptId);
            List<SelectListItem> genderList = new List<SelectListItem>
            {
                new SelectListItem { Text = "Nam", Value = "Nam" },
                new SelectListItem { Text = "Nữ", Value = "Nữ" }
            };
            ViewBag.GenderList = new SelectList(genderList, "Value", "Text", employee.Gender);

            // Kiểm tra file
            if (fileUpload == null)
            {
                ViewBag.Thongbao = "Vui lòng chọn ảnh!";
                return View(employee);
            }

            if (ModelState.IsValid)
            {
                var filename = Path.GetFileName(fileUpload.FileName);
                // Giả sử lưu ảnh vào thư mục /Images/
                var path = Path.Combine(Server.MapPath("~/Images"), filename);

                if (System.IO.File.Exists(path))
                {
                    ViewBag.Thongbao = "Hình ảnh đã tồn tại";
                }
                else
                {
                    fileUpload.SaveAs(path);
                }

                employee.Image = filename; // Lưu tên file vào CSDL

                db.tbl_Employee.Add(employee);
                db.SaveChanges();

                return RedirectToAction("Index");
            }

            return View(employee);
        }

        // --- CHỨC NĂNG 3: XEM CHI TIẾT (Trang 70) ---
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            tbl_Employee employee = db.tbl_Employee.Find(id);
            if (employee == null)
            {
                return HttpNotFound();
            }
            return View(employee);
        }

        // --- CHỨC NĂNG 4: SỬA (GET - HIỂN THỊ FORM SỬA) (Trang 70) ---
        [HttpGet]
        public ActionResult Edit(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            tbl_Employee employee = db.tbl_Employee.Find(id);
            if (employee == null)
            {
                return HttpNotFound();
            }

            // Load Dropdown Phòng ban và CHỌN phòng ban hiện tại
            ViewBag.DeptId = new SelectList(db.tbl_Department.ToList().OrderBy(n => n.Name), "DeptId", "Name", employee.DeptId);

            // Load Dropdown Giới tính và CHỌN giới tính hiện tại
            List<SelectListItem> genderList = new List<SelectListItem>
            {
                new SelectListItem { Text = "Nam", Value = "Nam" },
                new SelectListItem { Text = "Nữ", Value = "Nữ" }
            };
            ViewBag.GenderList = new SelectList(genderList, "Value", "Text", employee.Gender);

            return View(employee);
        }

        // --- CHỨC NĂNG 4: SỬA (POST - XỬ LÝ LƯU) ---
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit(tbl_Employee employee, HttpPostedFileBase fileUpload)
        {
            // Load lại Dropdowns (phòng khi lỗi)
            ViewBag.DeptId = new SelectList(db.tbl_Department.ToList().OrderBy(n => n.Name), "DeptId", "Name", employee.DeptId);
            List<SelectListItem> genderList = new List<SelectListItem>
            {
                new SelectListItem { Text = "Nam", Value = "Nam" },
                new SelectListItem { Text = "Nữ", Value = "Nữ" }
            };
            ViewBag.GenderList = new SelectList(genderList, "Value", "Text", employee.Gender);

            if (ModelState.IsValid)
            {
                // Xử lý file ảnh (NẾU CÓ file mới)
                if (fileUpload != null && fileUpload.ContentLength > 0)
                {
                    var filename = Path.GetFileName(fileUpload.FileName);
                    var path = Path.Combine(Server.MapPath("~/Images"), filename);
                    fileUpload.SaveAs(path);
                    employee.Image = filename; // Cập nhật tên ảnh mới
                }
                // Nếu fileUpload == null, tên ảnh cũ (từ HiddenFor) sẽ được giữ nguyên

                db.Entry(employee).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            return View(employee);
        }

        // --- CHỨC NĂNG 5: XÓA (GET - HIỂN THỊ FORM XÁC NHẬN) (Trang 70) ---
        [HttpGet]
        public ActionResult Delete(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            tbl_Employee employee = db.tbl_Employee.Find(id);
            if (employee == null)
            {
                return HttpNotFound();
            }
            return View(employee);
        }

        // --- CHỨC NĂNG 5: XÓA (POST - XỬ LÝ XÓA) ---
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            tbl_Employee employee = db.tbl_Employee.Find(id);
            if (employee == null)
            {
                return HttpNotFound();
            }

            // Xóa file ảnh trong thư mục (Nên có)
            var path = Server.MapPath("~/Images/" + employee.Image);
            if (System.IO.File.Exists(path))
            {
                System.IO.File.Delete(path);
            }

            db.tbl_Employee.Remove(employee);
            db.SaveChanges();
            return RedirectToAction("Index");
        }

        // Giải phóng DbContext
        protected override void Dispose(bool disposing)
        {
            if (disposing)
            {
                db.Dispose();
            }
            base.Dispose(disposing);
        }
    }
}
