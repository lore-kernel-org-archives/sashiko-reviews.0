Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282720;
	b=AN8FkeNrBuiiuGM3ZrutCz0i6RyAjz6RdsLYeDQ9NPI9sIKfYMXX0sS3Q4k1dXJaTgwd
	 +SOIf8rEvFNp8GGPj+sJqmp/1l3lw6PVfvpxaxnti0dYTbKOFCTc/0GN0iPIKeBvpBGok
	 7jkrmHmAy14hxnYvXHdhq4IYePlRo650LXlKJ/FgMA68moPkmv+stxe4dlF1NFqcrk+K+
	 NVRR7ZTZx1ofKTAFkcUpb4cNQJkR3WRU0+IKXtW778C/Y1skgVRTKIFGvad4cn/cfXcNZ
	 XErjmlRAB8E2Iq3eNPqZdo23EcHFmsaI33UivHhJJAIlmuLV7NtmePa0L/Dykk7PJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1eoemevOPKn2mcI7okk+gvnPnV2w6Q46OsdHrMImlE=;
	b=jsMO8jZP9aIoNbCQa724d37Cd+9XXnps5RdHo2YIys24ENLM7sqWgYckWmV2dU3W0xTk
	 Hlx+Ni+82q63VFTySQMUgCy4/OYV/RP4IHSzaoBz9iAi20RFjevGsEyNZ2GfUN53hU6P2
	 uIXsBmRg/O3Q0gEixX9jvt8GApaKKKjlJ2cVuFDrsGrEJqBQShPgTl+CfzdEW1Ndzr+ip
	 v4soVqAfxsy58DrRxtwxXO1bbSc2hsVXz5p42IF0RjcsukpygC0MpIJ7W47UZ0KOmRQVa
	 2x2A5fAFDi5jjkpG3/Yir+qiye4NCPAeQsVHHeWWY08Y6ZRmq3bHkGUqbP9hT4/AJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqffu+gv;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3219B606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3219B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqffu+gv
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so86073c88.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 13:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282719; x=1797887519; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1eoemevOPKn2mcI7okk+gvnPnV2w6Q46OsdHrMImlE=;
        b=oqffu+gvx6kqytr4K/f/QJ1P8X8laOLv5Zl9ckYn9uMeHUUIQ0Kxk1xfI189EqY71S
         mRzTewSenOCgm6ynchfYrq1MkpaaBjsB0TlyK8IlElTU8OYx4vNh7E648h5KZmhrEH+x
         bxd73BOVOdBPApAFqfK9bb/15x+Cj0SnoNNv3s8BqQgefpTeRBPF2F56kSqTeNIv89f/
         GUWg4OJxDloFqAz61VsvzSeVuUf+Dv4EnZjzquo8wLkV69lm7TdSXDmioEG0fS4tRTpm
         5WXY0VD3ABMj7dSiHaBdQcGfKcOh4zjd3Bc4OfMTJSCVSe9sH/9wBSeG/cLCSexg0YE/
         5NpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282719; x=1797887519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1eoemevOPKn2mcI7okk+gvnPnV2w6Q46OsdHrMImlE=;
        b=B+5AJJAmVazxIWuEqFyYvztvMDu/RLZI1fhEUbsDAcZDv1unu67yBl6LRlUkMP2Eef
         haHI5uWcO1lbS8YnSoFgnbUaB+gQ1hU+61AIgqVzf+Eb8M/u50RRczY8IZuWdsgov7bV
         MjxNqrKCBLCX0bZ22HQ/qxFbQBfHBxVGfOTjN66y/bSqgyPbEMadCADmW8nTz3oeiGGv
         SepLHUbnVbNHNcwak4aCecpU6zUtp96S1jnbJAXONoN9LV6ZYxoePIF99JIWCR4LsR0j
         5X+07jjsXfWn5gJ4FmpRkZ/RUpOOcBESC9XCbLj2Cc2f2PffShsPwZmAUI5YiKMWG8rk
         ET5w==
X-Forwarded-Encrypted: i=1; AL+hErHlrYMW3PIjnhq9DOTvLiy5VY0hqnUs++gaZALtvml4SKXeuriSz2FgkWqOUEyTG7IMWO8PXXP5NkoUV4Iw9sM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEo53DmScV1I+qNJC7z2AwNbTDq4Md/lQPA+/G4Hzmbo03zSo59
	8d3hVCbegc/Zi959EEF8lL/JHO/zkwGyTTtAykIqrv6yduC2lAAl79308pn4J2pX
X-Gm-Gg: AZFdTZfS2zhNFmNnbvSFlpGNwudZzS5xDp4y+PWm5MUbdyBJUsCdITAlrBaOzicsIGz
	ODo+GID/LX7z/HvLkW8sHHUDOeqYODZJ47CsGVxzQPaLePVoiOUtFyIck0A1WCLdv+XGzwPgEVD
	mbuD1z2N2i7vycbdr0YMXTWhhR/gnb0i2BLD6tG6pYQhluSK5XLfbXAe+/y+ogfako0o3zW6dx4
	v4+WTgbnOdfQxfTV019CFVf+ltWzVz17rIvtQKT0awnDt1oNFbwRxWqwxdojw9eaZ+n5I0FlKE3
	8PbxflHulFV24vjzHaCLijFr4cihvkPR4ROq/Ggi0XQp01+22/XSids8c/ym3LcVblkNkAoLQKj
	NMei9yGyxweAvk/RuEm7686cS47VtEfeytDsETPVTlgan07e0D3jBBkMoPf2qg7IWMo42HAGy8W
	pWhBRIYBmHtcOZkrwFcb6X3eRBwEJ53XlelskYOKBLG2tLE5ywiI7bJ9LTuQog4QjfA6YJ71O0i
	ORjN4eYBhj/cAvIQDSbvHoFZgTSx1F3rX8GH5Wre2zrf8N1bwFczz9TwW9GzKJGJ2zMblKsZmRE
	iznioipPT+T+cEBoLzA20pEgniEPgT1yAwMxQV4bnWZagFxoMNdVjE8qnjO+shDXmS4NBBEh/Or
	Mefo3u/OuaGdfZo0nDeJ5TyYSMFFzhNr746KGCjjE6xR2LKrhVQCaOhoGyFo0yW70Spg=
X-Received: by 2002:a05:7300:f694:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-389fc936443mr8719728eec.19.1797282719057;
        Mon, 14 Dec 2026 13:11:59 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm48171061eec.18.2026.12.14.13.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:11:58 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-usb@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	trintaeoitogc@gmail.com
Subject: Re: [PATCH] usb: gadget: midi2: disable endpoints in the disable callback
Date: Mon, 14 Dec 2026 18:11:50 -0300
Message-ID: <20261214211150.23784-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-268142@kernel.org>
References: <sashiko-outbox-268142@kernel.org>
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

> > diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
> > index c02d6f11be14f..f285e6ea2dd40 100644
> > --- a/drivers/usb/gadget/function/f_midi2.c
> > +++ b/drivers/usb/gadget/function/f_midi2.c
> > @@ -1453,11 +1453,24 @@ static int f_midi2_setup(struct usb_function *fn,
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
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
> > +	for (i = 0; i < midi2->num_eps; i++) {
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
> > +	}
> >  	midi2->operation_mode = MIDI_OP_MODE_UNSET;
> >  }
> 
> [Severity: High]
> Can the new f_midi2_usb_ep_disable() calls race with concurrent
> usb_ep_queue() calls from transmit or completion paths?
> 
> f_midi2_disable() disables all endpoints without locking while
> midi2->operation_mode is still active, and usb_ep_disable() clears
> ep->enabled only after ep->ops->disable() returns.  A concurrent ALSA
> rawmidi write can pass both checks and race with endpoint disable:
> 
> CPU0                               CPU1
> f_midi2_disable()
>                                    f_midi2_ump_trigger()
>                                      process_ump_transmit()
>                                        usb_ep_queue()
>                                          dummy_queue()
>                                            /* ep->desc != NULL */
>   f_midi2_usb_ep_disable()
>     usb_ep_disable()
>       dummy_disable()
>         ep->desc = NULL
>         nuke(dum, ep)
>                                            spin_lock(&dum->lock)
>                                            list_add_tail(&req->queue, ...)
>                                            spin_unlock(&dum->lock)
>       ep->enabled = false
>   midi2->operation_mode = UNSET
> f_midi2_unbind()
>   f_midi2_free_ep()
>     usb_ep_free_request()          <-- WARN_ON / use-after-free
> 
> On dummy_hcd, dummy_queue() checks ep->desc outside dum->lock and then
> queues the request under dum->lock, leaving it linked on the disabled
> endpoint.  When f_midi2_unbind() frees the requests, dummy_free_request()
> hits WARN_ON(!list_empty(&req->queue)) and triggers a use-after-free.

I spent a lot of time attempting to reproduce the possible bug appointed,
without success.

I applied the bot suggestion:
> Setting midi2->operation_mode to MIDI_OP_MODE_UNSET before disabling the
> endpoints and synchronizing usb_ep_queue() against endpoint disable would
> close this race.

test with my previous repro.c, and the use-after-free is still fixed.
So, I will send a v2.

thanks,
guilherme
