class BooksController < ApplicationController
  before_action :correct_user, only: [:edit, :update, :destroy]

  def create
    @book = Current.user.books.new(book_params)
    if @book.save
      flash[:notice] = "You have created book successfully."
      redirect_to @book
    else
      @books = Book.all
      render "books/index", status: :unprocessable_entity
    end
  end 

  def index
    @books = Book.all
    @book = Book.new
  end

  def show
    @book = Book.find(params[:id])
  end

  def edit
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      redirect_to @book, notice: "You have updated book successfully."
    else
      # エラー時はフォームを再表示
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = Book.find(params[:id])
    book.destroy
    redirect_to books_path
  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end

  def correct_user
    @book = Current.user.books.find_by_id(params[:id])
    redirect_to books_path unless @book
  end
end
