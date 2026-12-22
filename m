Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953587;
	b=rYsuqQUrbqxLWG90FYFgTGx3vJX+a1fv9yQogANGg6R7ZtwxjhDGJqb34YAr2FrIVrEM
	 p0Amw3aoKwvkdHxc19CfbubcBaTXAsMchyZcXQOSOWEmQ83ytdVPtymdJHwiqo5Y306bD
	 WAxZ5PAZ1ZX25jZJCIYdfToT+7KoRVUxu9HYCfgsLJ2YUQWgqDWwgPp8lzlq2nI5JCByY
	 Vp+KmfcGbAWDw2KVRUtXp4NghPjV9cxZfmCXMO6Bsa1r2jxBc/bJ5rwQSuvGuVDjrfheS
	 ZwbP3U/COrF1Bs5nF/Tsf2agkNTjKC+9SXy4Jhh/UphRtQdlj6N2G233woPtjiJmR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=H4QvB0OET5AFQ8DK4SoMYB99aG5QcmQ0Tmm7F9aLGS8=;
	b=dQ73L/tu+Xkj84ERINHQiz0aSRAp3yMuRLvZeG8cUHPlg1CNoQFu9gwNpEu811M9oylG
	 1yHWq8y828bYCFb7E06w1TGpy4pWj7TieDoRAMqtj0FVoqt9c1OsHFzWMRb9OvOIaL/kN
	 uA9Nmc5k+pR2vAgzQccQymCBwgadN0lnUy9LjDQ63BlHuSa2khhurkQ8oz/Bwb9lWF7Jo
	 mTwilzDu0X/O1mgPqqKw3G0mEVCUHIFY5sHnQoC9VXm/NDA3le5Ws3jH4LyHOXYSqzTIk
	 yPgUJMI7+Jtrkus6pWWhTJQXcPmfIqkuxoQCT+2eFlVRUZWz8BhAO7i+fxvxPAjTfmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UdyN3Jxj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6A6606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 15:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6A6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UdyN3Jxj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso6439915e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 07:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797953585; x=1798558385; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H4QvB0OET5AFQ8DK4SoMYB99aG5QcmQ0Tmm7F9aLGS8=;
        b=UdyN3Jxj2vvOJD+PJy5nU+fVNpw/5dcoEbvRnBJirltqfg2gDAfqIy6ork1dTLXGgt
         lkyENLmmifxeKflQYsMKT56oA4Y+X0XvkotIMQGceBcLDMYff/P33gPtLylUKZPXdFW+
         50fGaCI0y/UCL7RhU8eJrz2UuiWeR9ml7C+CdPTMUQ8CpXwM6cnlEB5iPw1IeUkMl6zB
         pXMpKWgNc8SDCU9+x9y2hHpRkfDHT+6MLE2ZDdhJQC4EAbkI/cSTg/Je40PePfE6uDlp
         Y5xYYkakj0/vaG7jvFTq9ZycxPr9yn+ydlWdxVrH6namZ36wb58f+3vTXDlVFBxwT6f7
         tTmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953585; x=1798558385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H4QvB0OET5AFQ8DK4SoMYB99aG5QcmQ0Tmm7F9aLGS8=;
        b=VHqb0E7y2NpldmiorWz9abAdDE09IiRKjoaPJGB2G5C8AWO64r/STYqUIuF95FL2Bb
         5IxFldOLjEEea6ZAgKrE+M7+NptkFlbN4HMQdijVa/QQPRyZCr+qyIj9edxx/Ux80KB+
         5qqUIefGUfr7y3J76PLUnyRvApJ7DvEYjahPCV5K50qNtk+XhULf+z4s0vsIcOB2pbl8
         RnuwP2j999tjRYnQw58Y4dtw4ir7z5SIfgwNWQO6V6OJ2p8eevLWEQBrgX+bDN0B5oPy
         o3ZInKRZE+cjS3seRlc4aHeD0qf0Fd43c5kCvSFKXKJY5hOpHFCk0+SfHbIteC7SeNHh
         jRnQ==
X-Gm-Message-State: AB4q+uE0jEoFfNEFozkbPLhnkmcMTbhG8AM1rLhM9Z/GTYNZRU2p6BU+
	IOcUvhZh308eRKZy4hZP5jsgZJPIaaxPT0vR0p4yVn+Oi1bnwwaubaCTfKj+uoQtNV4=
X-Gm-Gg: AZFdTZccHiPmWMi8akSY03zRRDuiZl2IXeqNeyWUATAw6wqziVqiD3jrHAAVESrobZw
	RRUhKcq1cygg0oohhYmX6PpCkt8IMyZ72XlxqGNMT0u+cQMkzKwc+KH937AbP3Is7EOG/dDQ33u
	JmSz4yjJxfDCt7ArYJDV3dsH6Xp1pBiCrwRthgnOdebWOn7KkHD7U7m6Sai9Xo+EfkxFfKvkYCj
	eprh2se1lAz6KSS2hhomEjri+pqBDrFXM18bzJr92bF7S6nnYMS3+2+bPvMWAvyWyc2oXkAmW82
	j1g18OjGvKuDPk5kF3vxVCLkt+7yghQfG85wOr+iOnm7k9UqgehiwrKUAZeKKiAJccyrB2fE4EN
	eQHGBF3agVqfFfwyKx5N75I30J8cpCYJkfyXPOf7h6wpexJ81UPKxCbCjSZEXM4g+T2v+sIWNwz
	NNii20cKimEK89LiS1MWmsgQO087DPVZ7ZcWAner58LfgFWekz00sTh9CpjmKMM6YiCccjsV13C
	DB8/TnsVGmGVL92VEQ79dL8tYydNn0ppAjJh465HwyzxfCuUpj9oghGH34qkO2ARWwchgFP5nav
	oa6GGmNukCVJ2a7F6J0bYZOoIzSAPum8rAjy47m/xJgagXWCf4hM
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr48810225e9.13.1797953584771;
        Tue, 22 Dec 2026 07:33:04 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm306533625e9.7.2026.12.22.07.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:33:04 -0800 (PST)
Date: Tue, 22 Dec 2026 16:33:01 +0100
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
Message-ID: <ayqYLVIeGEyiy3lt@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
 <axrdlRWteFEe_aDw@pathway>
 <axtvqROYYdIx1fvQ@chrisdown.name>
 <axv_ccy3S-cfTG8K@pathway>
 <aylCqyo5cLfE7rKl@chrisdown.name>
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
In-Reply-To: <aylCqyo5cLfE7rKl@chrisdown.name>

On Mon 2026-12-21 15:15:55, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >A better solution might be to unregister the boot console when
> >a real console with the same "name" gets registered.
> >
> >It should be rather easy. And it looks like the right think
> >to do.
> 
> That sounds good to me, thanks!
> 
> One thought is with the call below the loop the boot console is already
> gone by then in the usual case, so this would be for keep_bootcon and for a
> real console which isn't the preferred one. Should it happen with
> keep_bootcon as well?

Good question. I would personally remove the conflicting bootcon even
with keep_bootcon.

IMHO, it does not make much sense to use keep the bootcon when the real
console driver gets registered as well. It would create a duplicate
output.

And we already have a "precedent". We ignore "keep_bootcon" when
a boot console uses a code from an init section, see printk_late_init().

> There a new preferred console starts at the next
> record without flushing the boot consoles first, so we'd also have to make
> sure that it picks up where the boot console got to.

I see. It would be nice to handle this case in get_init_console_seq().
We know that the conflicting bootcon will be removed even when
"keep_bootcon" is set...

> (This also changes which consoles stay registered, so I'd rather send it as
> its own patch than fold it into patch 1, if that's ok with you. The warning
> can cover what is left in the meantime.)

I agree that it would be better to handle this in a separate patch.
The temporary warning should be acceptable.

Best Regards,
Petr
