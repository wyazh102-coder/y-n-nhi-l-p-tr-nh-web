using System.Data.Entity;
using TraSuaYN.Models;
using TraSuaYN.Services;
namespace TraSuaYN.Data
{
    public class TeaInitializer : CreateDatabaseIfNotExists<TeaContext>
    {
        protected override void Seed(TeaContext db)
        {
            var milk = new Category { Name = "Trà sữa" };
            var fresh = new Category { Name = "Trà trái cây" };
            var special = new Category { Name = "Pha kiểu Tầng Trà" };
            db.Categories.AddRange(new[] { milk, fresh, special });
            db.Products.AddRange(new[] {
                new Product { Name="Hồng trà kem muối", Price=41000, Category=milk, Color="amber", Badge="Đề xuất", Description="Hồng trà đậm vị, phủ một lớp kem sữa mặn nhẹ. Thành phần có sữa." },
                new Product { Name="Matcha dừa non", Price=52000, Category=special, Color="jade", Badge="Món đặc biệt", Description="Matcha hòa với sữa dừa, thêm thạch dừa non mềm." },
                new Product { Name="Trà sữa mè đen", Price=47000, Category=milk, Color="slate", Badge="", Description="Mè đen rang thơm bùi, pha với trà đen và sữa. Thành phần có sữa." },
                new Product { Name="Ô long vải hồng", Price=45000, Category=fresh, Color="rose", Badge="Thanh mát", Description="Ô long thanh cùng vải mọng, điểm một chút si rô hoa hồng." },
                new Product { Name="Trà tắc mật ong", Price=36000, Category=fresh, Color="gold", Badge="", Description="Trà xanh pha tắc tươi và mật ong, chua nhẹ và thơm vỏ tắc." },
                new Product { Name="Trà sữa gạo rang", Price=44000, Category=milk, Color="cream", Badge="", Description="Trà gạo rang phảng phất mùi cốm, vị sữa dịu. Thành phần có sữa." },
                new Product { Name="Cacao cam đắng", Price=49000, Category=special, Color="cocoa", Badge="", Description="Cacao đậm với hương vỏ cam, cân bằng bằng sữa lạnh. Thành phần có sữa." },
                new Product { Name="Trà mận hibiscus", Price=46000, Category=fresh, Color="plum", Badge="", Description="Trà hoa bụp giấm chua thanh với mận đỏ, uống ngon khi lạnh." }
            });
            db.Customers.Add(new Customer { Name="Khách trải nghiệm Tầng Trà", Email="demo@yntea.test", PasswordHash=PasswordService.Hash("YN-Demo!2026") });
            db.SaveChanges();
        }
    }
}
