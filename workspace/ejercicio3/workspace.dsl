workspace "ACME Store" "Un modelo del sistema de comercio electrónico ACME Store v1." {

    model {
        // --- Actor (Persona) ---
        customer = person "Customer" "Un cliente que compra productos online."

        // --- Límite Empresarial (El "cuadradito") ---
        group "ACME Enterprise" {
            // --- Sistemas de Software Internos ---
            acmeStore = softwareSystem "ACME Store" "Aplicación web de venta de productos online." {
                tags "Internal"
            }
            erpSystem = softwareSystem "ERP" "ERP desde el cual se gestiona el catálogo de productos e inventario." {
                tags "Internal"
            }
        }

        // --- Sistemas de Software Externos ---
        mailchimp = softwareSystem "Mailchimp" "Proveedor externo de envío de correo electrónico." {
            tags "External"
        }
        fedex = softwareSystem "Fedex" "Proveedor de paquetería." {
            tags "External"
        }
        stripe = softwareSystem "Stripe" "Pasarela de pago." {
            tags "External"
        }
        paypal = softwareSystem "PayPal" "Pasarela de pago." {
            tags "External"
        }
        googleAuth = softwareSystem "Google" "Servicio de autenticación." {
            tags "External"
        }
        facebookAuth = softwareSystem "Facebook" "Servicio de autenticación." {
            tags "External"
        }

        // --- Relaciones ---
        customer -> acmeStore "Uses" "HTTPS"
        
        acmeStore -> mailchimp "Sends marketing e-mails using" "API REST/HTTPS"
        acmeStore -> fedex "Schedules product shipments using" "API SOAP/XML"
        acmeStore -> stripe "Processes credit card payments using" "API REST/HTTPS"
        acmeStore -> paypal "Processes PayPal payments using" "API REST/HTTPS"
        acmeStore -> googleAuth "Authenticates users using" "OAuth2/HTTPS"
        acmeStore -> facebookAuth "Authenticates users using" "OAuth2/HTTPS"
        acmeStore -> erpSystem "Gets product catalog and inventory information from" "API REST/HTTPS"
        
    }

    views {
        systemContext acmeStore "ContextoACMEStoreV1" "Diagrama de Contexto para el ecosistema ACME Store." {
            include *
            autoLayout tb 
        }

        styles {
            element "Person" {
                shape Person
                background #08427b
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
            element "Boundary" {
                strokeWidth 5
            }
        }
    }

}