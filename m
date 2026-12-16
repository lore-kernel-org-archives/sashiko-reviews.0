Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418796;
	b=f4vWqEsGUeAYdrW6oGCaHrqpSUjxE7ErIPW1mlSCcKTthsaIbnt4I3Fz/VeI39YDankJ
	 fo07h9dWJ0EAW2vg6H6erEp41wa+2D9pKn1qPBsLrJZPR4wDqQqRqcpPR62yG45ny/xRs
	 rq/UsWBWSDLDadHwbejQCJcaUyJOqebGgPznTamJRwb0TmWS3KesNZuD3avW03M8Do9MF
	 NYNlipUxugcl4DRBfI3BnBHxM0G24kKMFAqv3K2kNApMvghzewzxRZymNP1iotWHMavNw
	 rPPfS4vnHZqAkPO43qVXmPQGqSCKaNa22eL2T2XU+PvAc5RMIvYsKT4Yjy4KGMXrtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6exmdErWg68f2BBR7qd0vyxxf/cMltqTG7vIQPLtaBI=;
	b=f8/yjpUN+gC2A9JJ0RNQPw5KFGUOFLoE6r6+zOiadtz/qm+D5m2vsYg5p/eoTb46QS11
	 cc33eXjfQyWkWRgp19//n0zOuXMxkyu4HboPYdNMT+5+QQvZqxx+mLAYcWw0TsRaWcJNG
	 AOIy/Rr+ySBnnCMN0pbkkBtLLzTC1ptQ0pRmdwTf13k2o9IbQsnj4SlpYVsGvoyvmb3cw
	 kquKxqCB8a8NJ8LbFSjGQzy/uFvVPca5CLi7D8lyLNbwHvtUlWhn+43HAkiDCAO8jFViT
	 Okn39rjjxi+ZcPVpKZZNu6AkZQJpOBMFO2DBKx83PkOE9VytjAQw1fTqaFAF+r7Mycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UbfLXuWn;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AB6606A33B
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AB6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UbfLXuWn
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so12367425e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 02:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797418794; x=1798023594; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6exmdErWg68f2BBR7qd0vyxxf/cMltqTG7vIQPLtaBI=;
        b=UbfLXuWnxl4/bcPXSC6qYm+wMP1C0sDfwVf9gxYoF4YKUNlPCYMvj+fs64mQZ1Ettd
         StuwloPvdiJDCuqbfAT5hVlcw9wyBt6aqE3YNWHUzqEACvzNJQCYDjGMjeKub+M8Uxze
         en/5zffshfCghsrPIt+0LQ1Q4wvxn3JqxtoAXK3n0uk/+viBrc18sLJmk0VtGh4Z9cvK
         pN3YU1u7MQwrRrySoIlY0Y9glgDsav5ucFBlVaxtdCMvQ6dY06hwNbBcZCJCSP9Bajei
         LvYn5/FD2dcnU3QcBT3XiNLQ3hv+zGOh7AU1mD8I1N/0oTv4N7CPhfM8+9S9Q6MUGD6G
         uYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418794; x=1798023594;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6exmdErWg68f2BBR7qd0vyxxf/cMltqTG7vIQPLtaBI=;
        b=tObfcAN09va6KTQmGd0hHjOoMeoWwrM04qOGfBwgRDbSEgh0RLdik6vw5d3tFvqwyR
         liLWm0yhKb+9av4ltEa38iT/4AqakzFrPGLCunErfvB25avPHx+h+d7juMGPz+o4hXiF
         CdhksZxtkG6IZ6CYspKkXCClRSVit4L2CfKcYWsEf+HPDNRnJvk/8G5gKZ8qPpI/hE+S
         NUe4fuP3tTqYQs7t8zbXirPy5dVmYoahHeT2gd25VArW/cbJIGghMpdKI+c//KVYFF3T
         MVMKEtvKuntx5wYEQEmNxPiYIulD/qWsrncE8nt5IVXf5zgIaeBSlnuYNsN7rHPjtQCo
         x3HQ==
X-Gm-Message-State: AB4q+uFnC42SZcsiJsewLMULuz1OVSyo90OINbAzTG7Hmq44WBcm3rgi
	vLQhBnHsNq5FnvaNd0nm0Y0H0vrR03AZJv25Xs1CyCHZ6VvokU9wro1DpLJAfN8N8eY=
X-Gm-Gg: AZFdTZdJ5UZs4qxugA+bzJqjDB3S+eutkqm+NWkoDyW7R0/YcGYtKX72l+s9iT5oasi
	mRB30PIfXu28Vk9LsgAO2pu7FvmMFkpHXliaOb+yXIUjae16S+URfsyNwcfxIDE+Wl1JiNiarMD
	VbmuCnRxaclDm3Cp5BIyDrdY1/ZHk/YfVd3ozTzuAo4xyBPkzQw6vhJf9pZxLULVcfZG1AbS6Y5
	/+4jI6QNlJsCZ1qzpceEnKwjp8iOx22wrUryH00R/hrY3kXO9OccnGw9kp2u5msyBXBmSKdB59F
	roBBIRXeHdrFbMNsKy+LTLkIYEgxtLM5VGfWNYCIjZAWud7k/kuRevRiVmAwmQjdS0586GiL6Cx
	hNxoUkyoEDIHYCjOYNTSCWbr6qzwh1K7hW3vA54/rBxqIUgL9McWYKylvB0P5a48AZ5Mi6GDdqp
	5Kzw8bM2aYnT0T9X4fLkAl+XC644ZZLFmhb8YiN1d9xMyz8fNlcMsDQVPhiKqL/2PWkNXAPoEHs
	1jegpmxsznJf8IA5FIbTvIPfLoIxYcaxOhRU8E9v78Wx8YpyCnVwFdLowuHCiAkAQ18GaqvVLsV
	8zwvI+vKgDY4VC6NrsZEqs07oopqgon7nmi94BWqW+nnQgqLr9RO
X-Received: by 2002:a05:600c:474a:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bd936cc65fmr33365015e9.25.1797418794205;
        Wed, 16 Dec 2026 02:59:54 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm182648105e9.4.2026.12.16.02.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:59:53 -0800 (PST)
Date: Wed, 16 Dec 2026 11:59:51 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console
 loglevel via console= on cmdline
Message-ID: <ayJvJ51_WsJ769ZF@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253313@kernel.org>
 <axt0IsJAYH38hv8E@chrisdown.name>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axt0IsJAYH38hv8E@chrisdown.name>

On Thu 2026-12-10 22:55:14, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Does adding loglevel:<N> to the ttyS console= options format break the
> >earlycon console=uart[8250] alias?
> 
> Yes, it looks like it. earlycon gets the string before console_setup()
> strips the option.
> 
> Let me rethink this for v10.

It seems to be a rabbit hole:

There seems to be two main code paths:

A. earlycon= command line parameter with some value is
   handled by:

    + param_setup_earlycon()
      + setup_earlycon()
	+ register_earlycon()
	  + parse_options()
	    + uart_parse_earlycon()

  I think that we could call find_and_remove_loglevel_option() either
  in parse_options() or in uart_parse_earlycon():

     + The value can be stored in struct earlycon_device *device,
       similar to device->baud.

     + The option should get removed because the "buf" is later
       passed to to match->setup(&early_console_dev, buf) in
       register_earlycon(). Where match->setup() is newcon->setup().


B. "earlycon" parameter without any value might by handled via:

     + early_init_dt_scan_chosen_stdout()
       + of_setup_earlycon()

   We might want to call find_and_remove_loglevel_option() in
   of_setup_earlycon() and store the value in early_console_dev.level
   similar to early_console_dev.baud.

   My concern is that the "options" buffer, in
   early_init_dt_scan_chosen_stdout() commes from the DT framework.
   I am not sure if we are allowed to modify it. I guess that the same
   entry might later be need also by console= parameter.

   A solution might be to copy the *options string into some static
   buffer, e.g. add "char options[128]" into
   struct earlycon_device early_console_dev.

   Note that there might be only one early console registeted, see
   the "if (console_is_registered(&early_con))" check at the beginning
   of of_setup_earlycon().

Alternatively, we might ignore "earlycon" until anyone is really
interested into this feature. I hope that "earlycon" is used only
for debugging problems during boot and nobody uses it in production.
The per-console loglevel feature is less important here.

> >Can resetting found = false here leave an overlong loglevel option
> >unstripped in options?
> 
> Yes, also needs fixing for v10.

Great catch!

> >What happens if a single console= stanza specifies loglevel more than
> >once, such as console=ttyS0,9600,loglevel:3,loglevel:5?
> 
> In v10 I'll strip every loglevel option whether or not its value is usable,
> and the last valid one will win.

Sounds good.

Best Regards,
Petr
