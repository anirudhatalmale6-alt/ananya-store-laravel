@include('emails.partials.header')
@php($cur = config('store.currency'))

<h2 style="font-family:Georgia,serif;color:#5c1616;margin:0 0 14px;font-size:20px">{{ $forAdmin ? 'New Order Received' : 'Your order is confirmed' }}</h2>

@if($forAdmin)
    <p style="font-size:14px;color:#4b4b4b;margin:0 0 8px">A new order has just been placed on the Ananya store.</p>
@else
    <p style="font-size:14px;color:#4b4b4b;margin:0 0 8px">Hi {{ \Illuminate\Support\Str::of($order->shipping_name)->explode(' ')->first() }}, thank you for shopping with Ananya! We've received your order and it is now being processed.</p>
@endif

<div style="background:#fff;border:1px solid #e7d4a3;border-radius:10px;padding:16px;margin:14px 0">
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Order Number:</span> <strong style="color:#5c1616">{{ $order->order_number }}</strong></p>
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Customer:</span> <strong style="color:#5c1616">{{ $order->shipping_name }}</strong></p>
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Order Date:</span> <strong style="color:#5c1616">{{ $order->created_at->format('d M Y, h:i A') }}</strong></p>
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Payment:</span> <strong style="color:#5c1616">{{ ucfirst($order->payment_method ?? 'Cash on Delivery') }}</strong></p>
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Current Status:</span> <strong style="color:#5c1616">{{ ucfirst($order->status) }}</strong></p>
    @if($forAdmin)
        <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Contact:</span> <strong style="color:#5c1616">{{ $order->shipping_email }} · {{ $order->shipping_phone }}</strong></p>
    @endif
</div>

<h3 style="font-family:Georgia,serif;color:#5c1616;font-size:16px;margin:16px 0 4px">Order Summary</h3>
<table style="width:100%;border-collapse:collapse;margin:8px 0 4px">
    @foreach($order->orderItems as $item)
        <tr>
            <td style="padding:6px 0;border-bottom:1px solid #eadfc4;color:#5c1616;font-size:14px">{{ $item->product_name }} <span style="color:#a08a5c">× {{ $item->quantity }}</span></td>
            <td style="padding:6px 0;border-bottom:1px solid #eadfc4;text-align:right;color:#5c1616;font-size:14px;white-space:nowrap">{{ $cur }}{{ number_format($item->total, 2) }}</td>
        </tr>
    @endforeach
    <tr>
        <td style="padding:6px 0;text-align:right;color:#8a7a5c;font-size:13px">Subtotal</td>
        <td style="padding:6px 0;text-align:right;color:#5c1616;font-size:13px;white-space:nowrap">{{ $cur }}{{ number_format($order->subtotal, 2) }}</td>
    </tr>
    <tr>
        <td style="padding:2px 0;text-align:right;color:#8a7a5c;font-size:13px">Shipping</td>
        <td style="padding:2px 0;text-align:right;color:#5c1616;font-size:13px;white-space:nowrap">{{ (float) $order->shipping_cost == 0.0 ? 'FREE' : $cur . number_format($order->shipping_cost, 2) }}</td>
    </tr>
    <tr>
        <td style="padding-top:10px;text-align:right;color:#5c1616;font-weight:bold">Total</td>
        <td style="padding-top:10px;text-align:right;color:#5c1616;font-weight:bold;white-space:nowrap">{{ $cur }}{{ number_format($order->total, 2) }}</td>
    </tr>
</table>

<div style="margin-top:16px">
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Shipping To:</span>
    <strong style="color:#5c1616">{{ collect([$order->shipping_address, $order->shipping_city, $order->shipping_state, $order->shipping_zip])->filter()->implode(', ') }}</strong></p>
</div>

@if($forAdmin)
    <p style="margin-top:18px"><a href="{{ url('/admin/orders/' . $order->id) }}" style="background:#5c1616;color:#faf5ec;text-decoration:none;padding:10px 18px;border-radius:8px;font-size:13px;display:inline-block">Manage Order</a></p>
@else
    <p style="margin-top:18px;font-size:13px;color:#8a7a5c">You can track your order anytime from your account dashboard. We'll email you as the status changes.</p>
@endif

@include('emails.partials.footer')
