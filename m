Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996983;
	b=cHO1rU0HRaxdcd2z/DjxcZIzrKx0dSqndPFEDAPIyy0POE+i/E2Y0qJDELCUWHburnRK
	 dzjJcFOtftUmvEZpp92bES1VEyxhq++mZI5lA63cGxMhoh9/WWqSs1pozZ6h+eZt/g9+U
	 qbvzzrPQq4nbQllOJVtuEUTu3VNtEzpmYEqmlEObkB1VhPYKfZolgPC/t6GMVujIFt9/n
	 1S399m9YhfWTmXtEaPlUGNRRufusYQGIES9NvMD3fa6JzJKX+viRXgVFIYQRtckzxkNj1
	 0IAZa/fHcF25m7lReP9Avol3ks0yFYzqJT6OW7E3DzAJ4KJuF/vwSPQL0A6I5jPCX5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nxigdO1ayG8qp+xVXX8DeTmohZLrYAe5Pqd/ywDlybs=;
	b=35uVLQCkIlQsIyAs/ueR8LcsZsv7y4SLl+vh4djrpikd1pTXO3zqK/8XWoVtTq0yoypi
	 mPX4kQFaCHKQsSROL+GuDZi9I4T5zJc4El2aak2VYvc0D0frIx/eH+njHHE6+/pVD2JSv
	 WQHFUNMbBKLyGX2ZTpmlXNPL+xfizoTLTEboN5ae0XWCse03tiDdnff6cEqklLYvSaMJB
	 GbVQFd3gkEPWXm73H1kniTRdax6cTxOP/RghSjVuwZcTFhl9oX0vEWPZTiu/3eegVOQtg
	 Iu321Vu5q1W/JKM8HgFXLMUcW8eRdgOUx7euSRrqKzBjzP1v8Pvo6RWfSiHQANA7X4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TQ5agVde;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F141606A331
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F141606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TQ5agVde
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so521425f8f.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796996981; x=1797601781; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxigdO1ayG8qp+xVXX8DeTmohZLrYAe5Pqd/ywDlybs=;
        b=TQ5agVdeDS7rxxqtYt0bKbQcE41U1AOFzhJJckgjhc21zt+kDqRCtiXU1k/iJqTz9L
         XHSqZhluyZll1sWDPAP5aA3SUDYnZI6tLAcUWppvQebybfZ0Thb2Fg+1tomi04sthQjY
         4ZdH88WLWXmIfcVsLFzaHwp+7DL0nFBpIKZfk0skR5tgnEwBkLTpgJothT6LrgYlKO99
         DGWJIvzf6VrSuXLUC42ERNpDtpJWclJ89lzZhnjWDogOe+nAN3WK1ObR1Ixj/p8DbLZd
         IfPgeIu7xlXFjt81JWIIl9AXFToPeMt8sIR/udd5FcHd9JfQS+m7MY8qGtQXFaire6mK
         6wqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996981; x=1797601781;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxigdO1ayG8qp+xVXX8DeTmohZLrYAe5Pqd/ywDlybs=;
        b=KVUnvnLaoYfATvUVHPqr9mF92pH1dxThS4ZrQiEZz+D+IbzndgRacYKpgKuQ3xyBon
         tHLuJiZeMbtiD+N+iubR5jKUUT49y5z8ymj8MUY4lqETifJDTrSaH9+aLguAs/b+kyvB
         BqNHzdjLIKR3MGIKBtAT8R8b2xcx/M+F+Y5zA7lzHHgxptDeyPl0pWDWc4RKR5IxzalS
         tmOg7/Vm3dN9+jVAUvSYCqKQ89YZkX5QwhSf7eB+hu8cbjEquoQwbEGwdE4Dd/RAZ2s4
         eJDuPMbz/u86Pjk+veRNwBGc5SZAFxswYWeXkFqKcorkjG/da4Qb7w3VrTsUQoGMfNhq
         RBPQ==
X-Gm-Message-State: AB4q+uGulXWqIdDomvLu2DSPKTZ0yfj9wfIt6sN4di6jv8P4x/wyjrFX
	SmNWZd7QhbdpofOIckAOU5bFgDHoIBBSo0f9qc32Fp4ElKqzm/lSh8WsedVvHshx2KA=
X-Gm-Gg: AZFdTZfe5u0S9X1ke1hlP7mWUcLmiQocWBiuNdyuDa6CxYgaevgdGNJIuhI7MPRXx+v
	ZI+H3zL3WqHJWdmcfi6DoYmx+3i31ApuMZTLkXul9nz47M4a4k4JyUvSG02uZs3o3TJeSD1cL1C
	yUhEb4CekSic873T5dQKGNKAzE8VK14tJ436FkpkZFdaQy/I8o/iKVYd543bP/DdHKJem9iodGq
	luBFJDM3tMA3L/OOFooSY3ZPDQm4M75IeMZ1ek04PBBBCHSjTpAJl2seA6BBysp6UppgiGfNpsh
	IZO6uiRhzCVxyTGW5tERAzyEdFbV5Jb5l/PEmaMSAQ7It0ELAth0F28fqqI1zhpsZwR0FuPWh+N
	M5qhG0VmtGaQVSwUP6qDSxcoIzGP9J4bbp7uoYR7LjqIi3xkfYDzhkTS3bGcc2gy+JJYvhX2peG
	zt8yJhD2FHx+sO6N6F7Kf+x1P2fQ8RwzjKuokJ+JG5myg9igaHkQJApDsttPNgusyAdo3dKh2OT
	FxnoINWAAt7iFhCkFGLCni40HZ4sczW/CDT9ep+qLaKW5q0q/o9qi/TWMbYcCsaxHnoc8gzouiP
	TQWAcGHF4wFy5gwbe8GU
X-Received: by 2002:a05:6000:2b89:b0:490:411a:1eed with SMTP id ffacd0b85a97d-4e33f5f895cmr3235714f8f.39.1796996981278;
        Fri, 11 Dec 2026 05:49:41 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm6139567f8f.55.2026.12.11.05.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:40 -0800 (PST)
Date: Fri, 11 Dec 2026 14:49:37 +0100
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
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
Message-ID: <axv_ccy3S-cfTG8K@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
 <axrdlRWteFEe_aDw@pathway>
 <axtvqROYYdIx1fvQ@chrisdown.name>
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
In-Reply-To: <axtvqROYYdIx1fvQ@chrisdown.name>

On Thu 2026-12-10 22:36:09, Chris Down wrote:
> Petr Mladek writes:
> >Good question. I believe that it should not be a real problem because
> >the boot consoles usually have another name. For example, the uartlite
> >console:
> >
> >    + early console is called "uartlite"
> >    + normal console is called "ttyUL"
> 
> That one is fine, but the report is about liteuart (the LiteX one), where
> the earlycon and the console are both called "liteuart", so both end up as
> liteuart0. I haven't found any other driver which does that, but.

Ah, I should have searched better.

Hmm, I am afraid that we could not change the name easily
without breaking the backward compatibility.

One solution might be to add some suffix to boot console names,
e.g. ":B" like the 'B' flag, so it might look like;

# ls -1 /sys/class/console/
tty0
uart8250:B

But it looks a bit ugly. And it is not consistent with

# cat /proc/consoles 
uart8250             RW- (ECB p  )
tty0                 -WU (E   p  )    4:1

A better solution might be to unregister the boot console when
a real console with the same "name" gets registered.

It should be rather easy. And it looks like the right think
to do.

> >I am not sure if this would help. Some parts of the sysfs removal
> >are asynchronous. But I might be too pessimistic.
> 
> From what I can see device_del() removes the directory before it returns,
> and only the release of the device can happen later. I also tried it with
> CONFIG_DEBUG_KOBJECT_RELEASE=y, which delays the release by a few seconds,
> and a console registered right after another one with the same name was
> unregistered gets its directory.

Sounds promising.

> >Well, we might solve this when anyone sees the problem in reality.
> >It should not be a critical failure.
> 
> Agreed that it's not critical. That said moving the call below the loop is
> a one line change though, so I'll do that in v10 unless you'd rather I left
> it alone. It doesn't help with keep_bootcon, where both consoles stay
> registered, but then the warning below covers it.

OK, let's rather move it in v10. Especially when there is
the name conflict with "liteuart".

> >We should warn about it. It will help to prevent introducing conflicting
> >names in the future.
> 
> sysfs already prints "cannot create duplicate filename" with a backtrace
> when this happens, but that doesn't mean much to someone who doesn't know
> where the directory comes from. I can add a warning which names the console
> in v10?

It would be nice.

Best Regards,
Petr
