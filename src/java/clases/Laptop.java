/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package clases;

/**
 *
 * @author Roberto
 */
public class Laptop extends Equipo{
    private String nro_de_serie;
    private String marca;
    private String modelo;

    public Laptop(String nro_de_serie, String marca, String modelo, String tipo_equipo, String especificaciones) {
        super( tipo_equipo, especificaciones);
        this.nro_de_serie = nro_de_serie;
        this.marca = marca;
        this.modelo = modelo;
    }
    
    
    
    

    public String getNro_de_serie() {
        return nro_de_serie;
    }

    public void setNro_de_serie(String nro_de_serie) {
        this.nro_de_serie = nro_de_serie;
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }
    
}
