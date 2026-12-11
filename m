Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003102;
	b=u9k7C8j8kubTaSxMyyRJWgnOoS42pNWfwrsNknWc/Y9kdALgkiRfefIRG7CXw3eJedWP
	 CBwc3boPjCnNet7KuFvjsbGXCX7560WclNiP1nyPiuy1Hy+hoDztnQZECGJfMDuhO+4Er
	 LPWPNEzzjAW7RGAYoT9GLcy6kO7zr5cIro8pLCFBhkX9TKvCALNZ3kX5SHVL7cY1Q2bLt
	 98uUKhTSvBpieRvCxxeB5XDOPI8SibdMZ09iZtus/FigF8x2ggAvxGZHKPRzWyNf3orud
	 6X/Jh2xnxth1OEZngaqY+IQW1mWd2B1rd23tA26xfTVbdAm3V+w4qsqfOqpTjYhFaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tGD/5TLDtkH5Q1FA3FfvvLd5phd5LZlwDpyyKUckTDs=;
	b=3dSbtrQbHLZwZZwZGtCmNiAt57RBuGVt44uu+65IoCWtPygSmJVMXpAAKXZmYtzNDUnd
	 yNxdwG2v01g3RsjuF+q5TsaUrfLRIDc6wCYN4D6lyJEHi0wscv1dGZavMpCRcp8Iq0O7r
	 v6R4aI1UeNNc0RjvIKh1mlF4ZYM4ibHOT1ynbP6dMnAetsYO4z3P1rDJSvY8NvxHv7SjU
	 BH6RO1F9ctF5KRVjdeq1zUH4P4JGK5J9McjqkLCZxIEARieLMOZ0pEEVwei89E2SAnBZq
	 JiHxom4QFRSo6d4mnfsD1LnE54ia9gqfe3dwe3qwkcG/aLTn4l+B82oVsw1zn+FqmFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z2On73EZ;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACA2606A334
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACA2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z2On73EZ
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so169148166b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003101; x=1797607901; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGD/5TLDtkH5Q1FA3FfvvLd5phd5LZlwDpyyKUckTDs=;
        b=Z2On73EZ7YNv3Xdl5n32zjLbHS86A0rHxT+F6ZZybkCsr7WVp3GAococgohGfejIyf
         go2dhDXk8kAa8oOZZ0j3I3rU/OeMDP0ZGMn6QST24+WUlZDDW10NcJDqbi2thdgXGA2q
         +PVHv3zLeqzghM5K8brRA2A7HkO/MW1tjdjBgGpOz2jUR1rT9jrVISP3m0Cg+eEIq2/I
         +qCXKeQQM4TLszfMBKXICgNC1PKEVMgcoIyoexzKgLqSJy7j3gmL8BoeHmE9wjg0N6kr
         okyxuytHKx2vfkIcr7FGvLoWL0wpJlbiuHmiXhq7cSK6xJWZzWehOHpNkYxqTFBo993P
         l0iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003101; x=1797607901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGD/5TLDtkH5Q1FA3FfvvLd5phd5LZlwDpyyKUckTDs=;
        b=gyVB3DLryYjpM9YY55RVMw+h8p1I9cyBdNuKg33V7xrYnam5NBBMvdXYBhg39Oh4ib
         Saa0MJek8B1pWm9WdhTpCJ+QoYngRkUTVbWg07dWSY3g/Uwu38BXR9j5P90Wy+RRagDM
         Dv1zo5P/u8S8eRRJzXvs0Uub7m0p181TiktPp+SQbQy7B4LQgOqF4kLg/NLCXw5kaD1x
         C+apELiArXVV8b771ZMDJHrZd9h3WlGjAcACkEG3whNMBbThoDueXbPJbT8BfJHPB3eX
         ich0WX+9fSkzhk8uemoc2CNad37o3u67M9C+lA2To/B7RdTe7yuXJcOjBbYyOLv1YEoI
         iJrQ==
X-Gm-Message-State: APuU4Z+DkdQXsnRmCXKw+5wvb4pcwKV7L2UB/kOwYJ3F9LFixQ6vRsaW
	b/B/o2j67GNUJs5PB3rMZS63NLelFk1LgMKzeS328kSD2u+BGVG/jyXazzN7IS8zCDpWmAjB34v
	SB94a6Sw=
X-Gm-Gg: AZFdTZe+5ddRT2bchfNQ/EKgzTQEGZmfV6p9IUG0lOae9GIHovzRhE6VGDc6qXrGqN2
	FhYNR6vRCif0Xv6Wj7kM4bqUWjXd/AxUONO8kZ6TMHhvZeOx20W9/iMLIAp+E+MTN5ewkRc7Xp6
	Ignta4TbqOLBxe9Voq0YlqcsEpZpHmqyRqaqYKIriMlfXLAN4D6+2+XCxC6gngP0L5O6xNiQlSD
	jFQwOCR7pZ41Dlrjrd/AfdMAd2AWolfiCfrnaCx+wHKo7ho+5RLYeysSt/trV3eQ6tTvf88vbVf
	otKSgtFs4EuxMxl4YTRAmIWMmfL3meZCqeprMjk3/rAgPC+4Wl7pgrbjrSGdA4ViXR+r8ZMXHXY
	0Q8qGSd4KkLZhzBz7MB4YM5u81QDOl1LLbZDxCu1jqiCKY2rONPVsDwUOFgg6R2h6krPpSs57HI
	B1in1KhCkNTKMzlV/Zv9kIInWbBCuAbt8jGH3v9FgKCRbCnf1MvrChZDWwhbX3ylIWLvVybpWeU
	rCwPIrsytYu+cpgFjmdxI/yd8plVy/Cnfk4FWXEk2JAtFVyCml1CCjJCj4pDNl7nGazYlTE74GW
	bAcZvqJt+U2myX/snLuX
X-Received: by 2002:a17:907:2d2c:b0:c55:913c:f80b with SMTP id a640c23a62f3a-c55d1105179mr231275866b.22.1797003100786;
        Fri, 11 Dec 2026 07:31:40 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6623634f8f.12.2026.12.11.07.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:31:40 -0800 (PST)
Date: Fri, 11 Dec 2026 16:31:37 +0100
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
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified configuration
 over platform defaults
Message-ID: <axwXWV7-9o0Jxhge@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253285@kernel.org>
 <axtvqwtVUCr2bBxf@chrisdown.name>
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
In-Reply-To: <axtvqwtVUCr2bBxf@chrisdown.name>

On Thu 2026-12-10 22:36:11, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Can this overwrite c->options when a braille console entry matches an
> >already-added console?
> 
> It can, but I don't think skipping the update is the right fix. In
> console=brl,ttyS0,57600o8 the options are the serial settings for the port
> the braille device is on. When ttyS0 was already added, we drop the brl
> part of that entry, because brl_options is only stored for a new entry. So
> one gets a normal console on the braille port with or without this patch,
> and the patch only changes its baud rate.
> 
> Petr's preferred console cleanup makes such an entry update brl_options
> [0], and with that the braille console needs the options from the same
> entry to come up with the right settings. So I'd rather leave this as it
> is and get it right when rebasing onto the cleanup.

I am a bit confused. What do you mean with "leave this as it is"? ;-)
Do you want to remove this patch?
Or do you want to keep this patch as is?

I do not have strong opinion. The inconsistent handling of Braille
consoles does not look critical. IMHO, there are only few users
and they configure the serial port just for the Braille console.

Anyway, there is a risk that this change might break some particular setup
when the options on the command line are wrong. But the new behavior
makes sense. And we should try this change in linux-next and some -rc phase, ...

> [0]: https://lore.kernel.org/r/20261111154816.71103-15-pmladek@suse.com

Best Regards,
Petr
