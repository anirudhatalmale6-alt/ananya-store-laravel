<?php

namespace App\Services;

use App\Models\Order;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\View;

/**
 * Sends order notification emails to the customer and the administrator.
 *
 * Delivery uses PHP's built-in mail() function directly — no third-party
 * service or SMTP account is required. On any standard PHP host (cPanel,
 * shared hosting, VPS with sendmail/postfix) this works out of the box.
 */
class OrderMailer
{
    /**
     * Notify customer + admin that a new order has been placed.
     */
    public function orderPlaced(Order $order): void
    {
        $order->loadMissing('orderItems');

        $customerHtml = View::make('emails.order-placed', [
            'order' => $order,
            'forAdmin' => false,
        ])->render();

        $adminHtml = View::make('emails.order-placed', [
            'order' => $order,
            'forAdmin' => true,
        ])->render();

        $this->send(
            $order->shipping_email,
            "Your Ananya order {$order->order_number} is confirmed",
            $customerHtml
        );

        $this->send(
            config('store.admin_email'),
            "New order {$order->order_number} — " . config('store.currency') . number_format($order->total, 2),
            $adminHtml
        );
    }

    /**
     * Notify customer + admin that an order's status has changed.
     */
    public function statusChanged(Order $order, string $previousStatus, ?string $note = null): void
    {
        $order->loadMissing('orderItems');

        $customerHtml = View::make('emails.order-status', [
            'order' => $order,
            'previousStatus' => $previousStatus,
            'note' => $note,
            'forAdmin' => false,
        ])->render();

        $adminHtml = View::make('emails.order-status', [
            'order' => $order,
            'previousStatus' => $previousStatus,
            'note' => $note,
            'forAdmin' => true,
        ])->render();

        $this->send(
            $order->shipping_email,
            "Your Ananya order {$order->order_number} is now " . ucfirst($order->status),
            $customerHtml
        );

        $this->send(
            config('store.admin_email'),
            "Order {$order->order_number}: " . ucfirst($previousStatus) . ' → ' . ucfirst($order->status),
            $adminHtml
        );
    }

    /**
     * Low-level send via native PHP mail(). Failures are logged, never thrown,
     * so a mail issue can never break checkout or the admin panel.
     */
    protected function send(?string $to, string $subject, string $html): void
    {
        if (empty($to)) {
            return;
        }

        $fromEmail = config('store.mail_from');
        $fromName = config('store.mail_from_name');

        $headers = [
            'MIME-Version: 1.0',
            'Content-Type: text/html; charset=UTF-8',
            'From: ' . $this->encodeName($fromName) . " <{$fromEmail}>",
            'Reply-To: ' . $fromEmail,
            'X-Mailer: PHP/' . phpversion(),
        ];

        $subjectEncoded = '=?UTF-8?B?' . base64_encode($subject) . '?=';

        try {
            $ok = @mail($to, $subjectEncoded, $html, implode("\r\n", $headers));
            if (! $ok) {
                Log::warning("OrderMailer: mail() returned false for {$to} ({$subject})");
            }
        } catch (\Throwable $e) {
            Log::error('OrderMailer: mail() threw ' . $e->getMessage());
        }
    }

    protected function encodeName(string $name): string
    {
        return '=?UTF-8?B?' . base64_encode($name) . '?=';
    }
}
