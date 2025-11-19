using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace WebApplicationAnalistaProgramador.Models
{
    [Table("Trabajadores")]
    public class Trabajador
    {
        public int TrabajadorId { get; set; }

        [Required, StringLength(100)]
        public string Nombres { get; set; }

        [Required, StringLength(100)]
        public string Apellidos { get; set; }

        [Required, Display(Name = "Tipo de documento")]
        [StringLength(10)]
        public string TipoDocumento { get; set; }

        [Required, Display(Name = "Número de documento")]
        [StringLength(20)]
        public string NumeroDocumento { get; set; }

        [Required]
        [StringLength(1)]
        public string Sexo { get; set; }

        [Required, DataType(DataType.Date), Display(Name = "Fecha de nacimiento")]
        public DateTime FechaNacimiento { get; set; }

        [Display(Name = "Foto (URL)"), DataType(DataType.ImageUrl)]
        public string FotoUrl { get; set; }

        [StringLength(200)]
        public string Direccion { get; set; }
    }
}