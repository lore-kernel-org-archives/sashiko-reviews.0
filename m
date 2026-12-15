Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334824;
	b=QM6lhENTKihy3DqpSu6bHnxuiPaT3Fjs83uodbs3/SjLDHCYKRESD89+aKEj86/FVG80
	 E3UcOLyllmrp9viftFo/n9Z5TmxR3BGGOg1JUICK+dXYqImgnZ0WDBkt2/WGxDFNnNTFz
	 rmi3BPUhcDc9kDbRo9XJ/kBWiPs/5wVx7CLFK6oB7P4IOwv8YtdqoDMW/VsywwfPLumU8
	 zf3KtAKRsfH5Hi6tEcwCggCXIsa9TVH90qJ2GZ1RtiVjt+/FbGxCT7hYvioM1aa8sEFks
	 dY56YzbDQAbNwcSLidKgyf3lJl6VBz6KXGbKCAfN0fHfJ6Z2wKdRxmHRl4TLGBhEFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqNCyMP3nI34aFL0ODGUQ26fvr3P3DPI4ArgxLszdpA=;
	b=qfiiTvcCuCWTPvLWxlbptGNbPXfkT0cnBtrr8pAyoeLomhEHriLtOQFoth5Y8M+RT1nj
	 OlqUtfCIM7koGORXUnamFPYpKJSptJzKAYYL5xmcOqnvDrj0EhZ7E9KbMynj3NPeuDcFN
	 L0g5vwT81SEaIrJFhb6xT132dPr+W2tRofAyoxFlSL/fUV0iu1ZCt2Mpc/t0Qk3C9WXtO
	 k4UZ40qvE8LyJA8P9mNEORdXjHf2WVu12ozZJljdlOGfrqUK6scAzsifLd29bOekZ+wOd
	 fAeQIkUXcgbAbD4EX6+m9qe3Xhy49050T0BpawvA+t9CMtzks5rH2iMKx9jjXKd3htA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/X3hZ66";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02223606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02223606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/X3hZ66
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a43c0b706so801770eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334822; x=1797939622; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqNCyMP3nI34aFL0ODGUQ26fvr3P3DPI4ArgxLszdpA=;
        b=B/X3hZ66an1qPIIZ1nc9Kx09kg09hjrl4ouALKFwakTU0bJJzSrU96hQXEWzFO42kR
         NW6AVodsypCr654xu9QKXCA+zykdQrQawYLq8iscQB7DzU+5YXj5jajaIiA78btVSRwQ
         7G1bGFtup/LEYu28IQJKJgPoD7RalUs9B9YGmddQBbZFBb0EPfH9Lh0bFUTmQ67ynjb4
         jSE984eez2ghBKU9Ob69h4exELWSL0DglvoRbOS2ts0FIvGPHOlxD0i1KpYH67ni2vbf
         pLFwEGUiBfwgHG4GK8qWnHg7GE7n+Y3TLC/Jt3ps08D+mwBh+EQ5BvdOMAnB+bd+AYBQ
         Id2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334822; x=1797939622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqNCyMP3nI34aFL0ODGUQ26fvr3P3DPI4ArgxLszdpA=;
        b=IHbpKcOGyPz9PWWVwZyVLueEzlF38Y/amkMDnnvNOuTcWgvLi9Dd+qKN/KXiyG+Fxt
         RD6idqts9TRS5IVEq5qVakvbYGYIZ+yl9DHZf/irYZPYhYvVBQKE3olRQHyNov52SVyO
         ldSbNs7dNxbIDTPMpfDk178STS6IN9vtP5c6QcbqAjY78eLo2o2CP+VKiGCUdldvE27f
         LH/HzrJ4BvKHtr1YrGWjt6an2hUbf776jMGhIBiWkqfvoZOGpcXniCZErUXAmDyfMfpw
         ji5k8rlqisPKh7ncdhd+UxjurSEJh7dMc8dIfVRZgNu6aCqzrdZhqicyX9fqLMmsh6Lh
         OO0A==
X-Forwarded-Encrypted: i=1; AL+hErEdm8z+Hv7CBT4Pe89hA1cAV4wYR6rNV5K0PLSorfIYK+OSr6p4iInV3s2nnsv36Rg1z9hNfoltRNCLCsbkPdQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGWD5UZq76eg6F1d9gNnUhG1xBgnCRykfuv702tlXmnweo403Ei
	MgsaQcRPHLEFm7mwynNxlarb6BDcnX4ctwIrf2TDkIH1Duuv5AW+OGDl
X-Gm-Gg: AZFdTZcJx85o6DzhDHCzWzpzqLBJhk3SMZ/EipPb8Mo5NsMVjRrQXDUj4gj+Qhr0xy6
	M4cejF9/VIUOG7/wuBztiHVhLSqqcS1eEOw2H8UPFsJPOPvdvy+3ve28L1hZeUqqHa/tFRRha9v
	uhGR+8rq3V9IxQ4mtb9dkvqB3ZWyvAee/q2tJvJT3PRMcILYbtHOkC6z0O4FNz4L7kFHdmlF1et
	rY3zAntpeIh1HlVO8tWrw3m39fdHlIMyRxOgXbgeT7pjOUuvQ9mLarHMU1Dmhj9bUuLUVa+PM4j
	SzIXA7WCVsTdkzNS/OXeT7w2t7qHwZeEicMNciAGE1d9ZqNT1V/aPmk/8XN3GVEfT0yYzhju87+
	JoOznFeY+2Nq8OZ4Mw+Vh2MQeRaE+TCAEdKb4t+L6H8JBIW7Hwxe/PXv0pF8YyHrZ7O6AzOBAju
	cQfrn1JP9FTDMl8ygz9xq4JvW97IcLJYeZT9VC7k11Xd51KWR7KmoWEMhaMLWYaqxWYwBARLSEK
	Ol+Wt1qaBvfXa3EnT95VvYgxTJx+ECpw14G//8mUHGMHW/KL37SDciRfNLZ6/O43ZTrEx80jyk3
	L47BRensGOEqtbNdYh3YWWK7Le3XANxO1DCmsqGdCSy47PQNMEFjwLZx2kDoT2ahmfK9NzGj2X1
	y8SyjSmogvSz5QbrpEM+ZMsT1PYAr7UgseYIhFQL6UAttGA==
X-Received: by 2002:a05:7300:3b0c:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389fc90eb09mr10892095eec.6.1797334821603;
        Tue, 15 Dec 2026 03:40:21 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a34425sm5669056eec.18.2026.12.15.03.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:21 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-usb@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	trintaeoitogc@gmail.com
Subject: Re: [PATCH V2] usb: gadget: midi2: disable endpoints in the disable callback
Date: Tue, 15 Dec 2026 08:40:10 -0300
Message-ID: <20261215114010.52110-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-269517@kernel.org>
References: <sashiko-outbox-269517@kernel.org>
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

sashiko-bot <sashiko-bot@kernel.org> wrote:
> > diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
> > index c02d6f11be14f..295f8cb5c012b 100644
> > --- a/drivers/usb/gadget/function/f_midi2.c
> > +++ b/drivers/usb/gadget/function/f_midi2.c
> > @@ -1453,12 +1453,26 @@ static int f_midi2_setup(struct usb_function *fn,
> >  	return usb_ep_queue(cdev->gadget->ep0, req, GFP_ATOMIC);
> >  }
> >  
> > +static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
> > +{
> > +	if (usb_ep->usb_ep)
> > +		usb_ep_disable(usb_ep->usb_ep);
> > +}
> > +
> >  /* gadget function disable callback */
> >  static void f_midi2_disable(struct usb_function *fn)
> >  {
> >  	struct f_midi2 *midi2 = func_to_midi2(fn);
> > +	int i;
> >  
> >  	midi2->operation_mode = MIDI_OP_MODE_UNSET;
> > +
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
> > +	for (i = 0; i < midi2->num_eps; i++) {
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
> > +	}
> >  }
> 
> [Severity: High]
> Can f_midi2_disable() race with concurrent usb_ep_queue() calls from
> transmit and completion paths?
> 
> f_midi2_disable() updates midi2->operation_mode and calls usb_ep_disable()
> without acquiring midi2->queue_lock or synchronizing against active
> transmit or completion handlers.
> 
> In the write path, snd_rawmidi_kernel_write1() drops substream->lock before
> calling f_midi2_ump_trigger(), so a userspace writer can observe the old
> operation_mode and enter usb_ep_queue() while usb_ep_disable() runs.
> 
> CPU0                                CPU1
>                                     f_midi2_ump_trigger()
>                                       sees MIDI_OP_MODE_MIDI2
> f_midi2_disable()
>   operation_mode = UNSET
>   usb_ep_disable(ep)                process_ump_transmit()
>                                       usb_ep_queue(ep, req)
>                                         dummy_queue()
>                                           checks ep->desc != NULL
>     dummy_disable()
>       ep->desc = NULL
>       nuke(dum, ep)
>                                           lock(&dum->lock)
>                                           list_add_tail(&req->queue, ...)
>                                           <-- queued on disabled ep
>     ep->enabled = false
> 
> Because usb_ep_disable() clears ep->enabled only after ep->ops->disable()
> returns, the concurrent usb_ep_queue() bypasses the !ep->enabled check and
> links req onto the disabled endpoint's ep->queue on dummy_hcd.
> 
> Already-running completion callbacks such as f_midi2_ep_out_complete() and
> f_midi2_ep_in_complete() can hit the same race, because usb_ep_disable()
> does not wait for active callbacks and they queue requests without
> synchronizing on midi2->operation_mode.
> 
> This strands the request on ep->queue and, when f_midi2_unbind() later frees
> requests via f_midi2_free_ep(), can trigger WARN_ON(!list_empty(&req->queue)),
> corrupt the list, or cause a use-after-free.  Synchronizing operation_mode
> updates with transmit and completion queueing before disabling would close it.
If we involve the usb_ep_disable() in a spin_lock(&card->queue_lock), we will
ended in a deadlock because:
usb_ep_disable()
  -> ep->ops->disable() = dummy_disable()
       -> nuke()
            -> req->req.status = -ESHUTDOWN;
            -> dummy_giveback()
                 -> usb_gadget_giveback_request()
                      -> req->complete()

And inside complete callback of midi2:
```
static void f_midi2_ep_in_complete(struct usb_ep *usb_ep,
				   struct usb_request *req)
{
	...
	put_empty_request(req);   /* <-- always called*/
	...
```

and put_empty_request is the follow:
```
static void put_empty_request(struct usb_request *req)
{
	struct f_midi2_req_ctx *ctx = req->context;
	unsigned long flags;

	spin_lock_irqsave(&ctx->usb_ep->card->queue_lock, flags); /* <--- DEADLOCK */
	set_bit(ctx->index, &ctx->usb_ep->free_reqs);
	spin_unlock_irqrestore(&ctx->usb_ep->card->queue_lock, flags);
}
```

I was think that we can remove the lock from put_empty_request and involve this
on usb_ep_disable call, but obviously the put_empty_request is called in
several others places: queue_request_ep_raw(), process_ump_transmit(),
process_midi1_transmit(), etc.

Maybe for this commit the simple solutions is just:
```
static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
{
	if (usb_ep->usb_ep)
		usb_ep_disable(usb_ep->usb_ep);
}
```

If we want to handle race, maybe we need to do this in another commit and just
me can do this as a follow task.
I would like do this.

thanks,
guilherme
