Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532275;
	b=tfzc/z2+LOr5MZX5/viLJbQLkTWwsCQpHu+/enjxBBk3Puw5GEow7thmb3kqL67Thu0h
	 sTWLPQE9I1zHmaepsxv11bo7HiPD4BeqPubxDamnh7/rDvb7Rt2GWwd0xMSuP98U4NRxJ
	 FhJ/y/BY2gZM73CbeqpC/qunAT3L5Hs5ayTTCZGL6FfaoJBxjOnJZVAU553P1b8JOar5S
	 SxJ7xddEpAcQ38+UrF0o2Wr6FKmD6vWl3CgxsVa2qI/YZ/L4BAV/fVpoZ9Y84kktZ2j+H
	 JEs4Qc6ADxrI8ZBzYKD0I5lk/kS8ATzKN9ehfUAI1Eeth0OnJScMjovHKZl6QouZVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UqWWPDev5aZDvD59AImzs5B1RgcSwwrrj7cD+mGW7jM=;
	b=fD2EZijWm8adDaxnXcSdrqFq7RZIElsshmBeecqPbZF2tPbWtS0oJQUZry9JaeuEYQNQ
	 DZSIY5p7n6BoVHSSlwPk+YOpW9iBE5m60/2QVONdDuaHNs/i/SDti+FWmxQkdr4UPhV8L
	 XI9X08U7mm/PDvSnGilPWlZxOeTzeF73/J5HMQvNVBd9w01tS/VDzbMHR58k2N+ju9WHm
	 F8NV64eKS+lKNWC4enYU8u769trh/jmcUBKQiU0kJZQ+0HBiyGwN9YhQ/G/lu3ZgGg6v+
	 +SGz906EPCAvXDOR82reqqiBII67bQ5BCVxnwBMXebFm2Q79NzeGzyhrBdj+td/Qm+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4sQMnV5;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54F7606A333
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4sQMnV5
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so468550b3a.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532274; x=1798137074; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UqWWPDev5aZDvD59AImzs5B1RgcSwwrrj7cD+mGW7jM=;
        b=v4sQMnV5XAs/hnQ92XgR0OU8XYqC+FWkq2/cNoCP6YplorS3OeQQdDsDudI8JlskAO
         7R/R+nl1A28CWjyQ4JU8saVehtgdfDMrvWoch/aERNXuWmgOL7M3aeGFW7uPSPRpbnU1
         r/UTJ2uNQkfEMMBLwsQWVRxDd2bG0yhpOvQG1R3ss9whc15+NKCpWWHZnIDLdFh/vEZF
         pGwxQGiMjf/ZIrNFAhJPMb9CJdRzLYCWa7s9k1N2BXlYZcqUVuZ8ZPfdVVOQ1Zk1lO5h
         ua4OX5DGARlp9fe8I7Vnr1K81itVixU+6FBiRYX71SYrBTBP1zsjnEEWNqTjl7St5eNX
         IMWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532274; x=1798137074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UqWWPDev5aZDvD59AImzs5B1RgcSwwrrj7cD+mGW7jM=;
        b=0WiI1QWx8F6UN5Y1e2m/OV0LRuuk7I6iIfa+np3WS43V1P0FGzA8V4DkH+CzPGEffk
         5KlWO5amNTE1HHEh4fEDxvI8cn9/hLEx6anPawDKPe7bRuMxx8GfJ9yrQE3f/Fpdhay7
         OyGGQ9c802w3hNqetHvdjclFbBOGkulOOjbr910nbzRBPq38PinwXjorP2HmOAfW7xjf
         I0e1KqIC6ZE9axSwR6HJf46S+gDh9/s1Obtvid00s4A1baWvp59Bd08ol52eJ7FhJWLh
         JAMAXh9GfXJVEdLScVCUqLLmW0V0Mke8OpNdJDG5jk0wr/aZCq55Y9GrFUZAomfXGklR
         Pn2Q==
X-Forwarded-Encrypted: i=1; AL+hErGPBNatRcPflfJEFZZNOMJBKWOuXzW290unc6ZLH/QdwqMK+yjcb1stCkX4D6x9rU3bC87O842VHsbwj589x24=@lists.linux.dev
X-Gm-Message-State: AB4q+uH069BhYQKzQZ8QCgUqQULCZ0muoNtY71BdlzV99I67oaZgru+C
	Ry7ACI8pCcx2EwVMchD5iYnj/jMXCwbHV8G82RqZQr0BPb6/cuZ1JOjQ
X-Gm-Gg: AZFdTZcHgGo2IfBnbJ1tNItBQD2wFLCb7GDMvVrRZukv8etEVM7Vu4k+1+XSTpoD1Xo
	6NFgctJKRrKxt4d/ZG1svHj//d1ApDJbBPHLnEqDTNF+ciosCnFT9tXi1314jIwnoRylS+xhjxh
	wMW/B1IKaXzwKISgxkXazj57moNMSYLTf3ArcvkH6pGm1ZLe47cGcXQTV8SmqR48UjqIwlX4CPs
	A1LAgfuqdonqIwlb1puyFK9yX87yj6mEKa5htwygpvXSRUfszaDNpNzhixGB85AfrKWo2eT17CT
	aXZsnGbXUr98+Jx6/Zvp8zY47o4Z/xHtnh3x2ED+oZBfKuzmgsRWHuJzhjRnUYwDA7hyZ666VCF
	8+qzJoClL86K+++04E1O+LTFJXwJhwyLx5wKC2iLpVLX7JB2h6fmp2iM/MMEdrKNISVG3XBEOn0
	Ud/vPZIJMr+vfDCLGt469Ferjrp9xi8dyeOva8joXPRSEIA1cqhNrD+3xVABnyxW84Rc8FuLLXC
	YmmIU+jplfKNkINxAqdD8yjd8HSQeh45RIR2llcPsUIGA8Ws3tLMb3CqBQyde0gM0TU4O2KOvYB
	3ldjD8I/CvyJ6nubSgAP1yz8Sgio3Gb1i2ukAQpUTkjxZJQvuej5gyMy/twDlY110PZWUbcn5Uv
	efwpSOk8=
X-Received: by 2002:a05:6a00:23c3:b0:8e2:c860:db2e with SMTP id d2e1a72fcca58-8f211319515mr1990763b3a.54.1797532273987;
        Thu, 17 Dec 2026 10:31:13 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm7300652b3a.9.2026.12.17.10.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:31:13 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] usb: gadget: f_hid: reuse the IN request on repeated set_alt
Date: Thu, 17 Dec 2026 18:30:48 +0000
Message-ID: <20261217183048.550497-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217175938.485373-1-vineet789thakran@gmail.com>
References: <20261217175938.485373-1-vineet789thakran@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hidg_set_alt() allocates a new IN request and stores it in hidg->req
without looking at the old one. composite_setup() calls ->set_alt()
directly for SET_INTERFACE, without ->disable() in between, so a host
that sends SET_INTERFACE for the HID interface again while the function
is active loses the previous request and its buffer. hidg_disable() is
the only place that frees hidg->req.

Freeing the old request in set_alt is not safe: a writer in
f_hidg_write() may own it (write_pending set, between copy_from_user()
and usb_ep_queue()), and set_alt would also clear write_pending under
that writer, so a second writer could use the request concurrently.

Instead, keep the request. A repeated set_alt has just disabled the
endpoint, which completes anything queued, and the request depends only
on the endpoint and report_length, neither of which changes while the
function is bound. Allocate a request only when hidg->req is NULL (the
first set_alt, or after hidg_disable()), and leave write_pending alone
when the old request is kept.

Fixes: 749494b6bdbb ("usb: gadget: f_hid: fix: Move IN request allocation to set_alt()")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (review from sashiko-bot on v1):
     - v1 skipped the free while write_pending was set but still replaced hidg->req
       and cleared write_pending. The bot was right: a writer then queued a request
       nobody frees, and a later set_alt freed the request a second writer was using.
       v2 does not free or replace anything: a repeated set_alt keeps the existing
       request and only allocates when hidg->req is NULL.
     - subject and commit message reworded accordingly.
    
    Tested in QEMU (arm64, KASAN + kmemleak + lockdep), hid function on dummy_hcd
    (report_length 8, no_out_endpoint=1), host side USBDEVFS_SETINTERFACE:
    
     - 200 SET_INTERFACE in a row, then unbind and scan kmemleak twice:
         base kernel: 266 reports with hidg_set_alt() in the backtrace
         v2: 0 reports, no KASAN/BUG/WARNING, write to /dev/hidg0 afterwards ok
     - two processes looping write() to /dev/hidg0 while SET_INTERFACE is sent in
       a loop (250 sent), with a test-only msleep(20) after copy_from_user() in
       f_hidg_write() to widen the window (not part of the patch):
         v1: "BUG: KASAN: slab-use-after-free in f_hidg_write" and 637 kmemleak reports
         v2: 0 KASAN/BUG/WARNING, 0 kmemleak reports
    
    Not covered: real UDC hardware (only dummy_hcd), where usb_ep_disable() is
    relied on to complete queued requests as documented, same as hidg_disable().

 drivers/usb/gadget/function/f_hid.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 8f8247ac69e95..18e729661c3b5 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1067,10 +1067,13 @@ static int hidg_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 		}
 		hidg->in_ep->driver_data = hidg;
 
-		req_in = hidg_alloc_ep_req(hidg->in_ep, hidg->report_length);
-		if (!req_in) {
-			status = -ENOMEM;
-			goto disable_ep_in;
+		if (!hidg->req) {
+			req_in = hidg_alloc_ep_req(hidg->in_ep,
+						   hidg->report_length);
+			if (!req_in) {
+				status = -ENOMEM;
+				goto disable_ep_in;
+			}
 		}
 	}
 
@@ -1119,7 +1122,7 @@ static int hidg_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 	hidg->disabled = false;
 	spin_unlock_irqrestore(&hidg->read_spinlock, flags);
 
-	if (hidg->in_ep != NULL) {
+	if (req_in) {
 		spin_lock_irqsave(&hidg->write_spinlock, flags);
 		hidg->req = req_in;
 		hidg->write_pending = 0;
-- 
2.43.0

