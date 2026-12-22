Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954778;
	b=2AW+M0m0jFwmmmhZXNm+jnxL7QIfaN3brqQNxevKyxTrldkGjmHB/blW2E+HEAWUrIcX
	 Dd+fUot/ASml+Jaby1MofPja73mQvmSvDB7SKEXdjRa1poMmWRghUyK0AIgaWqDi9yG0B
	 t/FVZKOTqCphP5obyS6JN3QrJlv0yxIRlTLi+l44CKD0/LOOOv//uHAJppDDe+jtzGRr2
	 7O1vvIdFrdPYGgdPfvHllBS15USHuo+z813rcNB3/guJYkZBF1KgIeAVkQMvwkpnuAG4v
	 OvDPkZ6eoqaOYqHKzsXRw0lKIQ90c3NV5Sdd4KSxIWc+CzLYMtt0mSGfLp83MlLKymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BBQnVK2yeu4OhNZn5+6WL4h/2lNvIftJ2LZ9OM3lfRk=;
	b=MylUwBj+YQ6UCmLFn6jR8jXT/xzOsE1EN6FPfKvK8GxJZRX6aQ7XiuTl56fNAvmkY7+i
	 EwWfyKWsmRlnLgsjUu6aD8iry/PwGZCrOmtMGVGaapFX6xV7TF1drZhAIwa0jeFkOI9Vd
	 1XcdP5JWP0m3bBtKR/YHbF4F61/RgBK54W3Zq2MjmwRuyEZZsutlB1cQr/pL2xSDCmwgn
	 gc3kAlKVQXZtStSJ63UxIUCZlQpCWMXq12E511bwmfl80BmrwgO1nxduAVHmjlWKSp4zm
	 cuPpSJU0cIP7T0aL4bXCllh4YaxYo/hhFflpoxHty7BmAhf1VG07eA++KgU/k5sOj1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Kv26Sr5n;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847E8606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 15:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Kv26Sr5n
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso763348f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 07:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797954777; x=1798559577; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBQnVK2yeu4OhNZn5+6WL4h/2lNvIftJ2LZ9OM3lfRk=;
        b=Kv26Sr5ngfaQCieXFwLhI23O1u90Dy9ZPzB/KoHiKw2zRJvwXHXVni2ItFDdpYtf0L
         Y8+8Q//Bopd3zhiRTl1NydVBY25zJouEWSwcE2RkTJfVSORFHxHP/NAX65dW48SHOaR5
         gSzdZOO1yd4Qi3Pbv5au6ZhqA53WWB+gex36beDWL9PtYTvXe+ihysIYiK4fJBAQJgyJ
         LyZOMNphZAsc/zsPKO2lxKt0DkrIomweVkU4QDyum6QHvp4V9qDjTFIrSpYS2fEgzRya
         i03tadf9OIUbucQOpwebawMx7vEucVaUW1YKDeRD51PbT15l890Q13Ls+VFhrLRRmtYz
         Y/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954777; x=1798559577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBQnVK2yeu4OhNZn5+6WL4h/2lNvIftJ2LZ9OM3lfRk=;
        b=BYuI1+PPvRDoSiHJpZ61JXNLzYQb1RvYXxMpLOCqOJ3fIHn8CxMNGHnCOZc/QIcQHN
         Lam3GkFFxgkoU/iWTOzZyHW6ILJg64Dt/q7wLpkDpx9gTM6Hyz4KqYctvfFnKMn7VTFf
         LWCCYDQl3eivikKfkOejNHpUxsPqW4XNJ5W1AYv6WmVhaL3DXF/PQ4ldWQCnf3GYfJPn
         NfhMwpHBbG9FpoCW2dNmNUqX3igRiXGF1EN+lpk4feC+xdll9U8ikYnXvxxsL9TMHKtT
         XfrXsQwswj2hd5q519GGifJGTOh86RZIFvRJOzDEqysUsxeRQlFzsKebJMa8cI1twA56
         KLNw==
X-Gm-Message-State: AB4q+uGRPNM5Je4S1wO4Qydb4VvUEVdqom9NFB1pENvfDeI/coJW48xp
	TSWwfKMJUUSdLl023VzFb7N3JAUFLPRBEL1s8FKbHrebGPsljFSVzmfEHSwN41t894Q=
X-Gm-Gg: AZFdTZfZvcwd+G7IXibtF1aYZkLz9B6mJ4fbnbFDRTkaFPrJ4FELfVQpxcTNVJUeVhU
	OOg8ccqWU1+KAk+uvNI0wjIxEDVL8SKkH5CzBxNsIv0/sASysoUWkdtDXCPZ2JJqXbgPZPlirkq
	fVyjsqtw/sfCd3BOlkUph7lTjJq1+HsanuMCnvmwfrgvFRBthObm1pNeiQA1vH50+gSXixQrrwP
	pPdBVWGy7mdGbiRmNqFTB8WicW2d9UfktlaS5cpoQTiT0Njy4cp5vOEOH90ARvtKrOb9XSi14L9
	5Jp4nmq5Fivz/vAsvGwFBXiZQV5fsaAhAJWPqsHfYPcE3Bjqmg6ACK9V1jhbXC/gOZuj/5JpCs4
	epoFnHF9dca7U4RqgFsoPTW19X7Ob1PzweSz3Y6m9TJCrSSt+ebMo8rLZ8YwzgLHG7r9B+LaXp0
	7PqHx5K7asPxqzJPGULaJvZP5bGVUw7ZdPAcQ8i2Y43blUXcm/wLAsPk5h7xm7BYiqQZs3XSg7/
	ssMvX34GybgONSknY6Vf/aZLw2E9tqWv+XZPXShYYF/Dfn+3ReW2MI/7CLOP+kffxXY18akFU/a
	J6cViUoLJ2xWcc9fyd3/rOKkC71GretZPCHjV9dazbZIBIvODHya
X-Received: by 2002:a05:6000:144e:b0:4ed:5c81:d933 with SMTP id ffacd0b85a97d-4f00e1d94ddmr4659881f8f.55.1797954776972;
        Tue, 22 Dec 2026 07:52:56 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20711777f8f.5.2026.12.22.07.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:52:56 -0800 (PST)
Date: Tue, 22 Dec 2026 16:52:54 +0100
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
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
Message-ID: <ayqc1uMoaM4q9TId@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
 <axtvtjQxUHF5bwpK@chrisdown.name>
 <ayFoZJioar4n1xwr@pathway.suse.cz>
 <aylCyfD39I62IK-J@chrisdown.name>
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
In-Reply-To: <aylCyfD39I62IK-J@chrisdown.name>

On Mon 2026-12-21 15:16:25, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >It should remove the need of adding saved_ignore_per_console_loglevel_forced.
> >
> >So, it should simplify the entire logic here and hopefully remove
> >most or even all the above mentioned problems.
> 
> Oh that's a good idea, I'll do that in v10 instead of keeping the saved
> state.
> 
> One thing I ran into in testing too is that systemd-shutdown reads the
> first field of kernel.printk, and writes a higher loglevel to it when
> that's too low for its own messages. So that probably needs some
> consideration.

Good to know! Hmm, I am not sure what systemd people would want to do
in this case. They might want to force the hight loglevel everywhere.
Or they might also want to keep the slow serial consoles limited.

I would let them decide. They will see the warning about that
kernel.printk is obsoleted by the new sysfs interface. I hope that
they will start using the new interface when available. They
could set ignore_per_console_loglevel during systemd-shutdown.
Or they might update per-console loglevels by some clever rules.

Best Regards,
Petr
