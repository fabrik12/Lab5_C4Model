workspace "Plataforma de Cursos Online" "Un modelo de la plataforma EduPlatform" {

    model {
        // --- Actores (Personas) ---
        student = person "Estudiante" "Un estudiante que se inscribe y toma cursos."
        professor = person "Profesor" "Un profesor que crea y gestiona cursos."

        // --- Sistemas de Software ---
        eduPlatform = softwareSystem "Plataforma EduPlatform" "Permite a los estudiantes tomar cursos y a los profesores crearlos." {
            tags "Internal"
        }

        paymentGateway = softwareSystem "Pasarela de Pagos" "Procesa la inscripción y pago de los cursos." {
            tags "External"
        }

        authSystem = softwareSystem "Sistema de Autenticación" "Maneja el inicio de sesión único (SSO) de los usuarios." {
            tags "External"
        }

        // --- Relaciones ---
        student -> eduPlatform "Se inscribe y toma cursos" "HTTP/HTTPS"
        professor -> eduPlatform "Crea y gestiona cursos" "HTTP/HTTPS"

        eduPlatform -> paymentGateway "Procesa pagos de inscripción con" "API JSON/HTTPS"
        eduPlatform -> authSystem "Autentica usuarios vía" "OAuth2/HTTPS"
    }

    views {
        systemContext eduPlatform "ContextoEduPlatform" "Diagrama de Contexto para el Sistema EduPlatform." {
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