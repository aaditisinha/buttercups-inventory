require 'test_helper'

class StocksControllerTest < ActionController::TestCase
  setup do
    @stock = stocks(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:stocks)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create stock" do
    assert_difference('Stock.count') do
      post :create, stock: { color_id: @stock.color_id, product_id: @stock.product_id, quantity_exchange: @stock.quantity_exchange, quantity_inward: @stock.quantity_inward, quantity_outward: @stock.quantity_outward, quantity_received: @stock.quantity_received, quantity_return: @stock.quantity_return, quantity_total: @stock.quantity_total, size_id: @stock.size_id }
    end

    assert_redirected_to stock_path(assigns(:stock))
  end

  test "should show stock" do
    get :show, id: @stock
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @stock
    assert_response :success
  end

  test "should update stock" do
    patch :update, id: @stock, stock: { color_id: @stock.color_id, product_id: @stock.product_id, quantity_exchange: @stock.quantity_exchange, quantity_inward: @stock.quantity_inward, quantity_outward: @stock.quantity_outward, quantity_received: @stock.quantity_received, quantity_return: @stock.quantity_return, quantity_total: @stock.quantity_total, size_id: @stock.size_id }
    assert_redirected_to stock_path(assigns(:stock))
  end

  test "should destroy stock" do
    assert_difference('Stock.count', -1) do
      delete :destroy, id: @stock
    end

    assert_redirected_to stocks_path
  end
end
