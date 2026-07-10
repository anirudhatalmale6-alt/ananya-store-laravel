<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Services\OrderMailer;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    /**
     * Display a paginated listing of orders with optional status filter.
     */
    public function index(Request $request)
    {
        $query = Order::with('user');

        // Filter by status
        if ($status = $request->input('status')) {
            $query->where('status', $status);
        }

        $orders = $query->latest()->paginate(15)->withQueryString();

        $statuses = ['pending', 'processing', 'shipped', 'delivered', 'cancelled'];

        return view('admin.orders.index', compact('orders', 'statuses'));
    }

    /**
     * Display the specified order with its items.
     */
    public function show(Order $order)
    {
        $order->load(['user', 'orderItems.product']);

        return view('admin.orders.show', compact('order'));
    }

    /**
     * Update the status of the specified order.
     */
    public function updateStatus(Request $request, Order $order, OrderMailer $mailer)
    {
        $validated = $request->validate([
            'status' => 'required|in:pending,processing,shipped,delivered,cancelled',
            'note'   => 'nullable|string|max:1000',
        ]);

        $previousStatus = $order->status;
        $order->update(['status' => $validated['status']]);

        // Notify the customer + admin of the status change (native PHP mail).
        if ($previousStatus !== $validated['status'] || ! empty($validated['note'])) {
            $mailer->statusChanged($order->fresh(), $previousStatus, $validated['note'] ?? null);
        }

        return redirect()
            ->back()
            ->with('success', 'Order status updated to "' . $validated['status'] . '". Customer & admin notified by email.');
    }
}
