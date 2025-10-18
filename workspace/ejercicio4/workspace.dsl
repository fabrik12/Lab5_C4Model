workspace "ACME Store v2" "Un modelo del sistema de comercio electrónico ACME Store v2." {

    model {
        // --- Actor (Persona) ---
        customer = person "Customer" "Cliente del ecommerce."


        // --- Límite Empresarial (El "cuadradito") ---
        group "ACME Enterprise" {
            // --- Sistema Principal ---
            acmeStore = softwareSystem "ACME Store" "Aplicación web de venta de productos online." {
                tags "Principal"
            }

            // --- Sistemas de Software Internos ---
            erpSystem = softwareSystem "ERP" "Sistema desde el cual se gestiona el catálogo de productos e inventario." {
                tags "Internal"
            }
        
            paymentService = softwareSystem "Payment Service" "Servicio de procesamiento de pagos." {
                tags "Internal"
            }

            authSystem = softwareSystem "Keycloak" "Servicio de autenticación y autorización." {
                tags "Internal"
            }
        
            emailSender = softwareSystem "Email Sender" "Servicio de envío de emails." {
                tags "Internal"
            }
        }

        // --- Sistemas de Software Externos ---
        shippingProvider = softwareSystem "Fedex" "Proveedor de paquetería." {
            tags "External"
        }

        // --- Relaciones ---
        customer -> acmeStore "Usa" "HTTPS"
    
        acmeStore -> erpSystem "Gestiona el inventario a través de" "API REST/HTTPS"
        acmeStore -> paymentService "Procesa los pagos usando" "API REST/HTTPS"
        acmeStore -> authSystem "Autentica los usuarios con" "OAuth2/HTTPS"
        acmeStore -> emailSender "Envía notificaciones por email usando" "API REST/HTTPS"
        acmeStore -> shippingProvider "Agenda los envíos de paquetes con" "API SOAP/XML"
    }

    views {
        systemContext acmeStore "ContextoACMEStoreV2" "Diagrama de Contexto para el ecosistema ACME Store v2." {
            include *
            autoLayout lr
        }

        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Principal" {
                background #2B20C0
                color #ffffff
            }
            element "SoftwareSystem" {
                background #6d43a1
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }


}