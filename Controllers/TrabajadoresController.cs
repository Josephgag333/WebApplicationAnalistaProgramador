using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using WebApplicationAnalistaProgramador.Data;
using WebApplicationAnalistaProgramador.Models;
using Microsoft.Data.SqlClient;
using System.Data;

namespace WebApplicationAnalistaProgramador.Controllers
{
    public class TrabajadoresController : Controller
    {
        private readonly GestionTrabajadoresContext _context;

        public TrabajadoresController(GestionTrabajadoresContext context)
        {
            _context = context;
        }


        // GET: TrabajadoresController
        public async Task<IActionResult> Index(string sexoFiltro)
        {
            var trabajadores = await _context.Trabajadores
                .FromSqlInterpolated($"EXEC dbo.sp_Trabajador_Listar {sexoFiltro}")
                .ToListAsync();

            ViewData["SexoFiltro"] = sexoFiltro;
            CargarCombos();
            return View(trabajadores);
        }

        // GET: TrabajadoresController/Details/5
        public ActionResult Details(int id)
        {
            return View();
        }

        // GET: TrabajadoresController/Create
        public IActionResult Create()
        {
            CargarCombos();
            return View();
        }

        // POST: TrabajadoresController/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(Trabajador model)
        {
            if (!ModelState.IsValid)
            {
                CargarCombos();
                return View(model);
            }

            var nuevoIdParam = new SqlParameter("@NuevoId", SqlDbType.Int)
            {
                Direction = ParameterDirection.Output
            };

            await _context.Database.ExecuteSqlInterpolatedAsync(
                $"EXEC dbo.sp_Trabajador_Insertar {model.Nombres}, {model.Apellidos}, {model.TipoDocumento}, {model.NumeroDocumento}, {model.Sexo}, {model.FechaNacimiento}, {model.FotoUrl}, {model.Direccion}, {nuevoIdParam} OUT");



            int nuevoId = 0;

            // Llamada a SP de inserción
            if (nuevoIdParam.Value != DBNull.Value && nuevoIdParam.Value != null)
            {
                nuevoId = Convert.ToInt32(nuevoIdParam.Value);
            }

            // No lo usamos, pero ya no rompe
            return RedirectToAction(nameof(Index));
        }

        // GET: TrabajadoresController/Edit/5
        public async Task<IActionResult> Edit(int id)
        {
            var trabajadores = await _context.Trabajadores
                .FromSqlInterpolated($"EXEC dbo.sp_Trabajador_ObtenerPorId {id}")
                .AsNoTracking()
                .ToListAsync();

            var trabajador = trabajadores.FirstOrDefault();
            if (trabajador == null)
            {
                return NotFound();
            }

            CargarCombos();
            return View(trabajador);
        }

        // POST: TrabajadoresController/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, Trabajador model)
        {
            if (id != model.TrabajadorId)
                return BadRequest();

            if (!ModelState.IsValid)
            {
                CargarCombos();
                return View(model);
            }

            await _context.Database.ExecuteSqlInterpolatedAsync(
                $"EXEC dbo.sp_Trabajador_Actualizar {model.TrabajadorId}, {model.Nombres}, {model.Apellidos}, {model.TipoDocumento}, {model.NumeroDocumento}, {model.Sexo}, {model.FechaNacimiento}, {model.FotoUrl}, {model.Direccion}");

            return RedirectToAction(nameof(Index));
        }

        // GET: TrabajadoresController/Delete/5
        public async Task<IActionResult> Delete(int id)
        {
            var trabajadores = await _context.Trabajadores
                .FromSqlInterpolated($"EXEC dbo.sp_Trabajador_ObtenerPorId {id}")
                .AsNoTracking()
                .ToListAsync();

            var trabajador = trabajadores.FirstOrDefault();
            if (trabajador == null)
            {
                return NotFound();
            }

            return View(trabajador);
        }

        // POST: TrabajadoresController/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            await _context.Database.ExecuteSqlInterpolatedAsync(
                $"EXEC dbo.sp_Trabajador_Eliminar {id}");

            return RedirectToAction(nameof(Index));
        }

        private void CargarCombos()
        {
            ViewBag.TiposDocumento = new List<string> { "DNI", "CE", "PAS" };
            ViewBag.Sexos = new List<(string Valor, string Texto)>
            {
                ("M", "Masculino"),
                ("F", "Femenino")
            };
        }
    }
}
