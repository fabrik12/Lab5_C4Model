workspace "Sistema de Reservas de Hotel" "Un modelo del sistema HotelBooking" {
    model {
        // --- Actores (Personas) ---
        customer = person "Cliente" "Un cliente que busca y reserva habitaciones."

        // --- Sistemas de Software ---
        hotelBooking = softwareSystem "Sistema de Reservas HotelBooking" "Permite a los clientes buscar y reservar habitaciones de hotel." {
            tags "Internal"
        }

        paymentSystem = softwareSystem "Sistema de Pagos" "Procesa los pagos de las reservas." {
            tags "External"
        }

        notificationService = softwareSystem "Servicio de Notificaciones" "Envía confirmaciones por email y SMS a los clientes." {
            tags "External"
        }

        // --- Relaciones ---
        customer -> hotelBooking "Busca y reserva habitaciones" "HTTP/HTTPS"
        hotelBooking -> paymentSystem "Procesa el pago con" "API JSON/HTTPS"
        hotelBooking -> notificationService "Envía notificaciones a través de" "API JSON/HTTPS"
    }
    views {
        systemContext hotelBooking "ContextoHotelBooking" "Diagrama de Contexto para el Sistema HotelBooking." {
            include *
            autoLayout
        }
        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "SoftwareSystem" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }
}
