Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426468;
	b=0AmTu62OrfVlqqwBJNf9GR22suPTIn3/valgryNpGiwC11vhT/X8/TFZHX+zixyf4XeY
	 ndZxx36adz45IcaOZhH6rW/htcUXvUb9a7+ziXrP8ckfWLYagECBwtsCom58CILYE8r1T
	 +y4aXxZfiR2oJe4uyYOPVBUs731XSdJL9af68xSS2pS5fYag9q9QdGwQafuxvgdSAYr6i
	 PPJJPgKMNcvn6Lk9+zoriitE0jYUGv0fB6O6xZLobbCROL8lgvTVgLzVjeys2JZj6NNL8
	 73zkmwbw56eIykxw/mG4/fdEZreoGY5AmvfyG/7HXxb9bITwR6poUiGgsnGBHkeHW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Kfp2JB8BOAjmTsrmtupNtTUC+dINRGta5BO+GYNm/i4=;
	b=Ey8ErsU7zlnBKMhtnhZ8pkjcQNN543QbAtaKgu5jPryqj6c8BorSCGiFSXNZ7HyINFBs
	 VBZMY9zYGhc3j9f4iK6VpWRuYcz0+9G8zB3jeVAbpDrIXLFKWKQfph9g0OrGurRbHkDNr
	 3tGKpPMCdqoxBvj8Of0IQtie7RAvAblNNtsKH1xTYBq8jnW7TE3GQ8ylIMWDtBQpsj9GW
	 qRTGLgAKgeAzKjMZ+G8jT/ZtOcWOkiXQOyI2u9a19t2vnAOYPERtd5+xdFlijNLyFV2zC
	 qMw7faozi1uFiFpEMeFuhqgDvGxz/Wdiw134S2UuYCi0HLD3qv3YRvA1d6c240L4PUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=A4GP8VYz;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BA7606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 13:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BA7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=A4GP8VYz
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1223420f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797426466; x=1798031266; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kfp2JB8BOAjmTsrmtupNtTUC+dINRGta5BO+GYNm/i4=;
        b=A4GP8VYzTB8IXk8VQZlnXFZw/Bep7fzCI17hPCIYpRv1chBLEwN0HvZR6VUZh18vA9
         vSeG6/DoalYRG6WSTt1f7BIO0MNtI4IubkHpH+6mKJtL3T5xWL6tzK+F+niAhAFmcj3C
         JXL+xRrFmjWO+PAXpN/8dsDj4YTJTZd+XBMh50RjNXWLork7sYXGr8T17qd9ePm/Oyqn
         Qvzz46dK3jNhFu7/1vfIFb3FYkQdd1wDz501ZeCv8JBftGJEIQcNZfI1jB/LBm9UCQMW
         Ipex87h/2gUcU2tl58XHVyy4Xh48CPVWt01l2BQYMaywVH6akwHc7HOVLTogEsL7dWFI
         Cf2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426466; x=1798031266;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kfp2JB8BOAjmTsrmtupNtTUC+dINRGta5BO+GYNm/i4=;
        b=LqL6KKdxNFqXmxdX8gjarNuQIR+VXaL9EyeESnw8WTteWXOZ+8nu2/TFxNfXbs+9Qa
         tUmx8wtYxmY8ZbUxVxfjq6WJv2we3SpsovZQcGB1rhxhaYHDphqE4zg9177rYjpVDlR7
         SlmPa3r44D/qWyJJk6nKM0fFG7IpuPK4agqedji2xqjplUpAA+XHdpuOS+PSsnO8xdYf
         OgrccG1vx1BFirLn9JUbQrKrEy/2U98jIiMPJDnWXSI8spIai+ShqV8xtQPgnpb3Z45E
         Vhgd3hPyf6O72H0vEG4anOsOXyhzqgnS2gDbbReFl1q9Tt2lQ7cUN1R7nv9Ieiyw3suU
         13lg==
X-Gm-Message-State: AB4q+uE0GNkvzhrlD48eRKj7AHZTUbwlZzujX78jSA/CvyX7akHf+paK
	w6Awg9Ca+Eb25WRo7mUWfBonfFYp7Ch8FBScM6eicAN/rG/UylqfWQx2wrSuZDZWeTU=
X-Gm-Gg: AZFdTZeEhlIy/OIi/hOpjsMMxANp4iC1M8BK8uPG7CuPJp1FWo5fMmpylw+dm+2AVCn
	avqeWmttZz6BknSTZKwbcFO8YJREz+zW+wtKybf2br+MQobwLIC0rK7//zeXYnVgNPnO7o0orDb
	YDhskcdA6B9F5BFQLu5riQwvSW6rs+nIusohJDaQzwYI5z5/acKE95/mK8QPoolvh9lwL8JC4vO
	B28je86cMsIdSmnyP+ZkM7t0uqNZsrHxHnROdBqAtBjwP7fFXCQrjMD4/73NUPHSyMnLUdFCEMJ
	CkY2LOCthgJN+WaxWdJhscBdILCQ6yUF6GMWgNpnsBNcO1HVRCfdq3SVxZ+UM7UeAkrC78m8erW
	0064lUoKEol+zrQD+YnfuhFECNmP9kQrukMg2KHDA94y3E9QlEVZIROvtSHKcpFVepLO9LNKmoI
	5+6vocBJSH+Oajl9GSXeMV3YlpryCw3q7Hook3yS2es5hyJzlgK6n3YWarezsPQh3MW6mfKKQNM
	SiqrdRmapP3anTBVnFcrxEisVKJNNBZPtaRd4bX5zpUD+edLbpxR5XVmWSUWRpOIYboCN2onF0u
	/T/6ezJKuTxTooEpkJNdrRljo0VHDDEVrl78SvhJyn+Fr047HZ7Y
X-Received: by 2002:a05:6000:420d:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4ea7f47fdb1mr5335197f8f.31.1797426465999;
        Wed, 16 Dec 2026 05:07:45 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm6616861f8f.19.2026.12.16.05.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:07:45 -0800 (PST)
Date: Wed, 16 Dec 2026 14:07:43 +0100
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
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <ayKNH7ysjjCKWmzb@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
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
In-Reply-To: <axtvvtUrDj1iA3eX@chrisdown.name>

On Thu 2026-12-10 22:36:30, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> >fires on writes?
> 
> v8 only warned on writes. v9 warns on reads as well because Joel asked for
> that [0] given that the sysctl is meant to go away entirely. It does mean
> that the first sysctl -a after boot prints the warning, though, and
> 90f3c123247e ("panic: only warn about deprecated panic_print on write
> access") went the other way for panic_print a few weeks after that
> discussion, for the reason given in the report.
> 
> Joel, Petr, would you rather keep the warning on reads, or do the same as
> panic_print? I think following panic_print is the safer choice, but it was
> your request, so I'd like to hear what you think first.

I prefer to keep it even for reads. It will help people to learn about
the new interface.

We could always change it later when people complains.

Best Regards,
Petr
