Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438892;
	b=pxwOCaLu2Jy4W/bM0SsAjM2usFgyqnfuJUeuyep67rHBOm4Ors9OS4XXPx1J0WgwSMui
	 qQ49LdvDgvTkB2TSwauobvPSpfra3wORmzfJVAe6rWwFQLbF9aMJAmQ5tLwvFLqbn2Oxv
	 zgfEolg+7oi4o5KQiI9LYSvHSNBuQI5UdA+/FWaZaxD12uSb9kGd+aA5uFGKMbW3LOate
	 /q53F2JLpT/kV0OQxFyuvaNGicBko4b84frlQyR+ZBAnvv0Y7A/XlKK13TD9D/I7bZpxf
	 eB76ylPbxe/hQorrFPsYbos6tBifM0+0QIhjkS3elD9DfovFCWjf3YUNmHsP1T4x1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fcdiOA7AKtJXUDQapDYm4px7xk12lDMQAUclnM75New=;
	b=y3xufdxPV7u8YiggPNshF9U3dPoUYhlJ+kEWCTx+NxlkA3opzVSbvJyhQu0xRJ7hykUh
	 Szuma9UESrgT9QEMKT5bkno2tKDRNB/gyOaeQ0naUVH/sBh8IUqnSDW8fEBmajp499Fkm
	 msfdr4jRhy0zdksEWNRad/onLfqBQ9CdRpsf7VP6nPb97+DY0NYsGpZ4Ic5RpJ5wx5zhn
	 GHvcHig0zO4MlJiFPdl4avXVIGUuBf73KHarBJKhzq6qGkOqVhPLL+5NW7HxPWbI5ZGvW
	 1mn73gQSNuSSEa4gHNL13/xIt/iCWmTkRfFfCu6Oa/bXhdDSfuag0li1PVqUhNNRoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwtgBm95;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04E8606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwtgBm95
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so4230795e9.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438890; x=1798043690; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fcdiOA7AKtJXUDQapDYm4px7xk12lDMQAUclnM75New=;
        b=mwtgBm9514q72kmY6aP0RvcB8mvaOSEiNlg5OW5MYUlw/gJKv4bJ8EibqG1i5h5o1s
         eKnHwHsU9loLdMQFrydMjw97gS7/r5YPPdhhLzdZbGeoO19hXK3OWHK2ACQuhTL+f/Fw
         1m3KWMZgvzWiKy9GutVz3ZkzC6Qpcf7ABlKv8vsO7XrUdkdLaSYYakpSIK81ZmZVGwf+
         udml6PWfqdC/fgm/nsg2Ha+5jvNIHshDLJ5FZa7VXYmETCYjWE/2J3zuce4BhlejuDts
         U6lzzn4n83DU3SYxgZvH4Sb4rrXJ2nykgQQhmkhGoA/hBi793rv2t4FZD9jlD3RYXlK2
         e5/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438890; x=1798043690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcdiOA7AKtJXUDQapDYm4px7xk12lDMQAUclnM75New=;
        b=1LpE6NYIy0iGi/bKw7w6mPbirD+K48q98wy1c0Kc22MlrkA9qnZ+2C3275Yl7Wa+bc
         fShiM7S5K7MEiGUBdGC5ggLgc/LNswCDKQJ0KkxDs6V2ePdBe0DtGUARDEFzPq+o78Ad
         sVKFic3T6AOB15xzMbzd/MC+OCjKLN68U7/tH61liEzibgnLOdzTqFiHWTA9yjaIbElA
         I32Oix2IOjpZafT6RbvG6dKgVdiUs3hf4QISy1F67hixFTJWZ+F3LLtKduJnMf91QK+5
         qKUBWsINRG+G0RpZZ4J4EK30MMe912vuo5f7vqIj++tDiNNfVlfANi7GOrKHQZk+btI6
         3Gaw==
X-Forwarded-Encrypted: i=1; AL+hErEE6nm3ixPxlHY7PyHUcX8O3i9RgXMmKRjs1gT6aSrtYeXHsozmXdvrEiizhC9gm8Nyign9CZ/zaZf/vJ2/B3Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uHRlClzIlNjj8ZdmxJPzn0uM31O+uND/YgBcW5y+lQNg36y+iL1
	W4NINA1x5QD+CG4J2XufbePTILmnvG7PKxXwxwfDkiA+/8Vr9SEDiT63
X-Gm-Gg: AZFdTZcWMU9UD15pFTUOHnLvcGbVYPPjdNc69+QQbQL0uMh4b40SJBCpUxCzXGZ08gz
	eFpHkmy5ca98118IqYgYrRG/8OGe+mgr2NSZ21XQWizusTt/VMf0RiYUT6poGEpVCkDIZ9WddCI
	2fHLr94V9JRpYHF4Co4qCiK/bmm51+jHCRj4TOZ1MF/QwNvdrahtDXkLSUxBkGffaRBnmzE77et
	a2Bk4WHplceArIWzJ8uBZATOs39i7WyKrv4VpZ0lu/3lDiRrT0TFINGwKwNBPczuSJ1XC9kGlfI
	mIlUQFsWdCt7oXMCHxq4BVBTFkFR3RI1rCf5Cuy1k1DBMSQN2MlBksWgYpJeBOrQzILCqmJn80b
	WZ+vFGsBFsu1lmCGEBqzcOM9kpDZbMPKnhXmOf/juvxNRoVwMOQuzB1vCwa+dbvGC+6M/7X7uMO
	FvApZrmf/yFN3Nnk1XNPB9kvPbnpmRvsokoZJ66xyIMZrl0P37l/tlpX2ld0cxiurlN64HkCyeq
	m/jRRa/TX3m5wrwCFa09RihuAfaAvFUoV+Q/ThU7swIe+e9o0r/nswsBzdAGCh1Z99KUuHp+z0p
	Gqv7vO2DGg1/LzYA6YR3S7VOHosbWqSweffnHcoWio5IOM0zM9NwUoJ3PWIp4Y2LtjWKt+CbHPc
	Lw34DHSflXJw=
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr49363015e9.26.1797438889896;
        Wed, 16 Dec 2026 08:34:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm2227765e9.1.2026.12.16.08.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:34:49 -0800 (PST)
Date: Wed, 16 Dec 2026 16:34:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Petr Mladek <pmladek@suse.com>
Cc: Chris Down <chris@chrisdown.name>, sashiko-reviews@lists.linux.dev, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, John
 Ogness <john.ogness@linutronix.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Tony Lindgren <tony.lindgren@linux.intel.com>,
 kernel-team@fb.com, Joel Granados <joel.granados@kernel.org>,
 printk@lists.linux.dev, Breno Leitao <leitao@debian.org>, Xuanqiang Luo
 <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <20261216163448.523dacd7@pumpkin>
In-Reply-To: <ayKNH7ysjjCKWmzb@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
	<7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
	<sashiko-outbox-253307@kernel.org>
	<axtvvtUrDj1iA3eX@chrisdown.name>
	<ayKNH7ysjjCKWmzb@pathway.suse.cz>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 14:07:43 +0100
Petr Mladek <pmladek@suse.com> wrote:

> On Thu 2026-12-10 22:36:30, Chris Down wrote:
> > sashiko-bot@kernel.org writes: =20
> > >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> > >fires on writes? =20
> >=20
> > v8 only warned on writes. v9 warns on reads as well because Joel asked =
for
> > that [0] given that the sysctl is meant to go away entirely. It does me=
an
> > that the first sysctl -a after boot prints the warning, though, and
> > 90f3c123247e ("panic: only warn about deprecated panic_print on write
> > access") went the other way for panic_print a few weeks after that
> > discussion, for the reason given in the report.
> >=20
> > Joel, Petr, would you rather keep the warning on reads, or do the same =
as
> > panic_print? I think following panic_print is the safer choice, but it =
was
> > your request, so I'd like to hear what you think first. =20
>=20
> I prefer to keep it even for reads. It will help people to learn about
> the new interface.
>=20
> We could always change it later when people complains.

You need to give people a chance to update any startup scripts.
Especially if they need to be able to run old and new kernels
with the same userspace.

Even a message might be a problem since the level might be being set
very low very early in order to avoid too much data being sent to a
serial console.

=46rom a point of 'not breaking userspace' can you even remove it?

David

>=20
> Best Regards,
> Petr
>=20

