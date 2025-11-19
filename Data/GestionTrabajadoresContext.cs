using Microsoft.EntityFrameworkCore;
using WebApplicationAnalistaProgramador.Models;

namespace WebApplicationAnalistaProgramador.Data
{
    public class GestionTrabajadoresContext: DbContext
    {
        public GestionTrabajadoresContext(DbContextOptions<GestionTrabajadoresContext> options): base(options) { }
        public DbSet<Trabajador> Trabajadores { get; set; }
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Trabajador>(entity =>
            {
                entity.ToTable("Trabajadores");

                entity.HasKey(e => e.TrabajadorId);

                entity.Property(e => e.Nombres)
                      .HasMaxLength(100)
                      .IsRequired();

                entity.Property(e => e.Apellidos)
                      .HasMaxLength(100)
                      .IsRequired();

                entity.Property(e => e.TipoDocumento)
                      .HasMaxLength(10)
                      .IsRequired();

                entity.Property(e => e.NumeroDocumento)
                      .HasMaxLength(20)
                      .IsRequired();

                entity.Property(e => e.Sexo)
                      .HasMaxLength(1)
                      .IsRequired();

                entity.Property(e => e.FotoUrl)
                      .HasMaxLength(300);
            });
        }

    }
}
