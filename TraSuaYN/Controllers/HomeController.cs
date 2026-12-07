using System.Linq;
using System.Web.Mvc;
using TraSuaYN.Models;
namespace TraSuaYN.Controllers
{
    public class HomeController : BaseController
    {
        public ActionResult Index()
        {
            var categories = Db.Categories.OrderBy(c => c.Id).ToList();
            var available = Db.Products.Include("Category").Where(p => p.IsActive).OrderBy(p => p.Id).ToList();
            return View(new MenuViewModel { Categories = categories, Products = available.GroupBy(p => p.CategoryId).Select(g => g.First()).Take(3).ToList() });
        }
        public ActionResult About() { return View(); }
        public ActionResult Error() { Response.StatusCode = 500; return View(); }
    }
}

