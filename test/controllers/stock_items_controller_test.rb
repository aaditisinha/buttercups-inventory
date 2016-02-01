require 'test_helper'

class StockItemsControllerTest < ActionController::TestCase
  setup do
    @stock_item = stock_items(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:stock_items)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create stock_item" do
    assert_difference('StockItem.count') do
      post :create, stock_item: { barcode: @stock_item.barcode, exchange_id: @stock_item.exchange_id, inward: @stock_item.inward, old_serial: @stock_item.old_serial, order_id: @stock_item.order_id, outward: @stock_item.outward, return_id: @stock_item.return_id, stock_id: @stock_item.stock_id }
    end

    assert_redirected_to stock_item_path(assigns(:stock_item))
  end

  test "should show stock_item" do
    get :show, id: @stock_item
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @stock_item
    assert_response :success
  end

  test "should update stock_item" do
    patch :update, id: @stock_item, stock_item: { barcode: @stock_item.barcode, exchange_id: @stock_item.exchange_id, inward: @stock_item.inward, old_serial: @stock_item.old_serial, order_id: @stock_item.order_id, outward: @stock_item.outward, return_id: @stock_item.return_id, stock_id: @stock_item.stock_id }
    assert_redirected_to stock_item_path(assigns(:stock_item))
  end

  test "should destroy stock_item" do
    assert_difference('StockItem.count', -1) do
      delete :destroy, id: @stock_item
    end

    assert_redirected_to stock_items_path
  end
end
