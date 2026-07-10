@include('emails.partials.header')
@php($cur = config('store.currency'))

<h2 style="font-family:Georgia,serif;color:#5c1616;margin:0 0 14px;font-size:20px">{{ $forAdmin ? 'Order Status Updated' : 'Update on your order ' . $order->order_number }}</h2>

@if($forAdmin)
    <p style="font-size:14px;color:#4b4b4b;margin:0 0 8px">The status of order {{ $order->order_number }} has been changed.</p>
@else
    <p style="font-size:14px;color:#4b4b4b;margin:0 0 8px">Hi {{ \Illuminate\Support\Str::of($order->shipping_name)->explode(' ')->first() }}, there's an update on your Ananya order.</p>
@endif

<div style="background:#fff;border:1px solid #e7d4a3;border-radius:10px;padding:16px;margin:14px 0">
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Order Number:</span> <strong style="color:#5c1616">{{ $order->order_number }}</strong></p>
    <p style="margin:8px 0;font-size:15px"><span style="color:#a08a5c">Status:</span> <span style="text-decoration:line-through;color:#a08a5c">{{ ucfirst($previousStatus) }}</span> &nbsp;&rarr;&nbsp; <strong style="color:#5c1616">{{ ucfirst($order->status) }}</strong></p>
    <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Date &amp; Time:</span> <strong style="color:#5c1616">{{ now()->format('d M Y, h:i A') }}</strong></p>
    @if(!empty($note))
        <p style="margin:3px 0;font-size:14px;color:#4b4b4b"><span style="color:#a08a5c">Remarks:</span> <strong style="color:#5c1616">{{ $note }}</strong></p>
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
        <td style="padding-top:10px;text-align:right;color:#5c1616;font-weight:bold">Total</td>
        <td style="padding-top:10px;text-align:right;color:#5c1616;font-weight:bold;white-space:nowrap">{{ $cur }}{{ number_format($order->total, 2) }}</td>
    </tr>
</table>

@if(!$forAdmin)
    <p style="margin-top:18px;font-size:13px;color:#8a7a5c">Track your order anytime from your account dashboard.</p>
@endif

@include('emails.partials.footer')
