using System;
using System.Linq;
using System.Web.Mvc;
using System.Web.Security;
using TraSuaYN.Models;
using TraSuaYN.Services;

namespace TraSuaYN.Controllers
{
    public class AccountController : BaseController
    {
        [HttpGet] public ActionResult Login(string returnUrl) { if (User.Identity.IsAuthenticated) return RedirectToAction("Index", "Products"); return View(new LoginViewModel { ReturnUrl = returnUrl }); }
        [HttpPost, ValidateAntiForgeryToken]
        public ActionResult Login(LoginViewModel model)
        {
            if (!ModelState.IsValid) return View(model);
            var blockedUntil = Session["LoginBlockedUntil"] as DateTime?;
            if (blockedUntil.HasValue && blockedUntil.Value > DateTime.UtcNow) { ModelState.AddModelError("", "Bạn thử đăng nhập nhiều lần. Vui lòng đợi 1 phút."); return View(model); }
            var email = model.Email.Trim().ToLowerInvariant();
            var customer = Db.Customers.FirstOrDefault(x => x.Email == email);
            if (customer == null || !PasswordService.Verify(model.Password, customer.PasswordHash))
            {
                var failures = (int)(Session["LoginFailures"] ?? 0) + 1;
                Session["LoginFailures"] = failures;
                if (failures >= 5) { Session["LoginBlockedUntil"] = DateTime.UtcNow.AddMinutes(1); Session["LoginFailures"] = 0; }
                ModelState.AddModelError("", "Email hoặc mật khẩu chưa đúng.");
                return View(model);
            }
            Session.Remove("LoginFailures"); Session.Remove("LoginBlockedUntil");
            FormsAuthentication.SetAuthCookie(customer.Id.ToString(), false);
            if (Url.IsLocalUrl(model.ReturnUrl)) return Redirect(model.ReturnUrl);
            return RedirectToAction("Index", "Products");
        }
        [HttpGet]
        public ActionResult Register(string returnUrl)
        {
            if (User.Identity.IsAuthenticated) return RedirectToAction("Index", "Products");
            return View(new RegisterViewModel { ReturnUrl = returnUrl });
        }

        [HttpPost, ValidateAntiForgeryToken]
        public ActionResult Register(RegisterViewModel model)
        {
            if (User.Identity.IsAuthenticated) return RedirectToAction("Index", "Products");
            if (!ModelState.IsValid) return View(model);

            var email = model.Email.Trim().ToLowerInvariant();
            var name = model.Name.Trim();
            if (name.Length == 0)
            {
                ModelState.AddModelError("Name", "Vui lòng nhập họ và tên.");
                return View(model);
            }

            if (Db.Customers.Any(x => x.Email == email))
            {
                ModelState.AddModelError("Email", "Email này đã được dùng. Bạn có thể đăng nhập bằng tài khoản hiện có.");
                return View(model);
            }

            var customer = new Customer { Name = name, Email = email, PasswordHash = PasswordService.Hash(model.Password) };
            Db.Customers.Add(customer);
            try { Db.SaveChanges(); }
            catch (System.Data.Entity.Infrastructure.DbUpdateException ex)
            {
                var sql = ex.GetBaseException() as System.Data.SqlClient.SqlException;
                if (sql == null || (sql.Number != 2601 && sql.Number != 2627)) throw;
                ModelState.AddModelError("Email", "Email này đã được dùng. Bạn có thể đăng nhập bằng tài khoản hiện có.");
                return View(model);
            }

            FormsAuthentication.SetAuthCookie(customer.Id.ToString(), false);
            if (Url.IsLocalUrl(model.ReturnUrl)) return Redirect(model.ReturnUrl);
            return RedirectToAction("Index", "Products");
        }


        [HttpPost, ValidateAntiForgeryToken]
        public ActionResult Logout() { FormsAuthentication.SignOut(); Session.Clear(); return RedirectToAction("Index", "Home"); }
    }
}


