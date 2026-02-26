class Contact < ApplicationRecord
  validates :name,  presence: { message: "El nombre es obligatorio " }
  validates :phone, presence: { message: "El teléfono es obligatorio " }
  validates :email, presence: { message: "El email es obligatorio " },
                    format: { with: URI::MailTo::EMAIL_REGEXP,
                              message: "debe tener un formato válido (ej. a@b.com)" }
end
