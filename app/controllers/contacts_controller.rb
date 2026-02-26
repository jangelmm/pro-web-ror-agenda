class ContactsController < ApplicationController
  def index
    @contacts = Contact.all
  end

  def show
    @contact = Contact.find(params[:id])
  end

  def new
    @contact = Contact.new
  end

  def create
    @contact = Conctact.new(contact_params)

    if @contact.save
      redirect_to contacts_path, notice: "Contacto guardado"
    else
      render :new, status: :unaprocessable_entity
    end
  end

  def edit
    @contact = Contact.find(params[:id])
  end

  def update
    @contact = Contact.find(params[:id])

    if @contact.update(contact_params)
      redirect_to contacts_path, notice: "Contacto actualizado"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @contact = Contact.find(params[:id])
    @contact.destroy
    redirect_to contacts_path, notice: "Contacto eliminado"
  end

  private
    def contact_params
      params.require(:contact).permit(:name, :phone, :email)
    end
end
