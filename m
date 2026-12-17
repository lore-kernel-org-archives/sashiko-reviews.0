Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518481;
	b=mE+ENkUkGZNbOxe1cUuVQ1XzSLtUaPgxfESb7XEahvtEourS7vENTg3E+xTsAiHDgsr1
	 mT5PLIkLjmgedR4mck22M2NBI0z+Yvv+sbzs5fDTfv7rFW2kzRt0t7YjykIQGlVoKxA0M
	 dA7mg/i0qSHblHqCSCRnZTtTcuG9lgubbKbMQ06PGta8HbcPJVHv6y9VFUcZogV4DH6W6
	 Ikqjzodq0JdjgJyeE2QA0dqxVkvI3cIYZR7mlxPGzZG161EmmUXnbEqOiWhUONET3l7zs
	 nXX8JRL4H0Tk5ahLVlLaVJs4jmfAy/XYnkRcUaeUmo0AhluraLqe7WMdI4TAt8oLPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZSdVktnc6v44ggCwYcKM9F6QGRo2ulVCoHHzuG2vRiY=;
	b=jzE4r6gvJUCoG2D/JSi+0Fzge8fCv/goT00UQ/Om/9X4bbAIpiIBxtYMUpntp+oX3Hgn
	 1dKCxy0hc4YEfAcMslHXwKAsjZuNei3Wb2M0lixPwgKXeS/e58W+cYTu0ddLSVBeJtkPU
	 MwonWG/5LHv400MA3J428BkgmwER2ixR8i0WX1xBXFP2dmdKyFB5TbsRLLXjtpsJihc6Q
	 wutEUoliDX6mYsp80xrMWHDdX8UIxdUBWtGes31K45xZ4rvp7ccDGhwpSQsy2c0i25TSS
	 67gMD7px/J4Y8tfQB6yjViBSqr62c39La9pQufEieDKwQQNfY0wvrfkjClYmW6AuonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Haqlo61F;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97099606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97099606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Haqlo61F
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8521475e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797518479; x=1798123279; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSdVktnc6v44ggCwYcKM9F6QGRo2ulVCoHHzuG2vRiY=;
        b=Haqlo61FhNBKhhtdvlmI50YYhS2JFnUdJValXQ6fNj6uf0XFfZYDk+JczZL/87VxLS
         JzGzqwjvTSJphO47JxezaJuMxdBAwJ8tJ7WYmTYCN5cgkh0rk2XJTnXZ9ZvgXlxhS8AP
         FqwpgGOcurZt4dGUCbaMA3b53PsA6A49GrMEXpc9a92zq1QklNEMIS9FSwz/MFYlZ9i3
         5VFM/F1Nwb2YL5VA48r++2gFUv4vgSj/mkLKWOnCrCieW/qFIL9WAU343FRXPJl21uj3
         2PMcD+aAHT6u+MSKex9Ou2DJNVebbuHGcfy35T5UOugmW+eL7SE3yoatp5izNli04x8o
         JxMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518479; x=1798123279;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSdVktnc6v44ggCwYcKM9F6QGRo2ulVCoHHzuG2vRiY=;
        b=D5zrYZFMSZ5IJldTAQ5KjfErgvWGIySqeJirnKuHZXLHfV288/T+9G/nkmXZ36/3we
         NBT8Gvdat7S+O5uPQkhPJlMjzFtpW1E7+RKLCrXGiZMOtCwqR8LuH5D4OLsl81+dyeKE
         M6umWpK/7RMsCE7RSIGRvciOBB3d986s3iD2pcIz68p9PulbZUeZUBdji4Q9pv1EdzrQ
         zhHsXNF3M9JOhDitTG4mgGjJYHn3h0aFeqqRVtHgpnNSzQzr7VJ8xBuQ+DX0r224iS4v
         V3uz6ASMHM9Oh7dA4ZUp96BFZlebsvesJwBlRx+FYlhkgIsyFyVcjVOc4LsKLkYOuL9h
         0qQQ==
X-Forwarded-Encrypted: i=1; AL+hErGqxGoe9wU+UGouZ4w4R1Q8us6rTdFrF+c3uNXTIUk/R4cdXFePLlimBjX5FJjZjV2YXEz5YC/Im8s/Hwr9/8w=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtIqyZ4oEFEqpFqWpJzHekjYtSJpKJBdSjP/peIo7ppmvJFWlj
	muPKTdDK09RDVy4n0UeuXrHTPSm8laAr0flvif1S0qMNbggi1X8cgreBanMxGUs0Dk4=
X-Gm-Gg: AZFdTZeKNBEO+bf3zlrsWglH4UebYgU3E5J6pUwGR9GLd934CskRQIgMV+NKCU3wNR9
	efz2Q+TmOubgSUMJKApkJ3UsvwEgJmMEcIrm2eRekwE3g84pvhK6/OQpQSNL8xyEcZB2F2Tsz02
	bEE8fJk19rjg5RxCpVL/lsm++Rx3UOmXPKxr9Qwpg4nqWMvPx5u93sWMg6N2YWPy2T3U0kU/acH
	/ijut051dZKQ3Tz6VAEmuWgCnqcHztyFxFmVYL3vsqoyszHClF0AVct8Qihwh2iZMMijoYTWCsi
	XN2umubmxTavnwU9N0pEUa3Hay/hv/GfvDOrB86UesITuXNjNymnA8WhEB5rapISbR0fTD2vZya
	vvQoOL8VU7c/7hImqtzoGpUnSJO32+ijIQnj6VX7ClnEVrzDA5eMpCFi7aA2Digp6vqQBOenTrS
	zgjxC2sSjkKKUXtZpifmxhzDMWlFXj0YTuRNulqr2zSaDLW84FWLNnqqR5KXo3MEX4LhymHMAk4
	djznb3dhVGD9Fu28ZWyoYB67u5xzpsIHj8F0pNaZGUGcMebMfAzw9/5KSvAATG7vloNoM9NhDF5
	z9haLSecHWJRIbtWlbBpCTcRoXXlgcQ533+UJXI=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr33706265e9.18.1797518478656;
        Thu, 17 Dec 2026 06:41:18 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm248843245e9.8.2026.12.17.06.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:41:17 -0800 (PST)
Date: Thu, 17 Dec 2026 15:41:15 +0100
From: Petr Mladek <pmladek@suse.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Chris Down <chris@chrisdown.name>, sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <ayP0iyF0WFnGkmYj@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz>
 <20261216163448.523dacd7@pumpkin>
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
In-Reply-To: <20261216163448.523dacd7@pumpkin>

On Wed 2026-12-16 16:34:48, David Laight wrote:
> On Wed, 16 Dec 2026 14:07:43 +0100
> Petr Mladek <pmladek@suse.com> wrote:
> 
> > On Thu 2026-12-10 22:36:30, Chris Down wrote:
> > > sashiko-bot@kernel.org writes:  
> > > >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> > > >fires on writes?  
> > > 
> > > v8 only warned on writes. v9 warns on reads as well because Joel asked for
> > > that [0] given that the sysctl is meant to go away entirely. It does mean
> > > that the first sysctl -a after boot prints the warning, though, and
> > > 90f3c123247e ("panic: only warn about deprecated panic_print on write
> > > access") went the other way for panic_print a few weeks after that
> > > discussion, for the reason given in the report.
> > > 
> > > Joel, Petr, would you rather keep the warning on reads, or do the same as
> > > panic_print? I think following panic_print is the safer choice, but it was
> > > your request, so I'd like to hear what you think first.  
> > 
> > I prefer to keep it even for reads. It will help people to learn about
> > the new interface.
> > 
> > We could always change it later when people complains.
> 
> You need to give people a chance to update any startup scripts.
> Especially if they need to be able to run old and new kernels
> with the same userspace.
> 
> Even a message might be a problem since the level might be being set
> very low very early in order to avoid too much data being sent to a
> serial console.
> 
> From a point of 'not breaking userspace' can you even remove it?

Honestly, I am not sure. But the /etc/sys/kernel/printk interface
is really horrible. I believe that only few people know what the 4
numbers mean and how to set them.

Also it won't be sufficient when people start using per-console
loglevel, ...

Best Regards,
Petr
