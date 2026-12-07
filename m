Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673270;
	b=dK45lfrxyblDt/blDFQV64jCWYsb0q9Jxf4BJx2L0jKgsn+lwuVx5IOcLP6A3xZRq7W8
	 fATBC8f5JNcejwq1lxLF81KmdBrE8+Usdpfxmjg14XNtZflZefgxmL8O8jl6SXrj67pIV
	 Da9f4cD0KVJqWHrWfP7JA30bJVDT9Gsqq6G8Ge2JzjHwcHW1opzNzhzcTajwaSSs4H+o7
	 peRqiPdIFErAdzHPExppHTY23nGTceCUkxkiSfFlBl0MP83X+rnQgA6KsG4RtZxkrmPYE
	 KVWia89aLnET4m3tLyapn0HnY5px7lvr1m+y8KdcR+MfCR5LFPL24fnAa96MM7Een5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=9Af50O94hcLt+z39U89199PVicZMI/V+34enYBQPQH4=;
	b=E4islbQyMM+DIb9huLnVbJv60+NMfZSFlWuQUKwYQmzF98YwJvj3zwpK/9rfLWhx1TGJ
	 JWrKDhPbzkOc6OPNk55pEAef19C5aFpxcGaQpMPBvsi88NeJPKE+xAV5cDA5RrnBti7dB
	 8b2maxPKIUsnPTWwf5Ov7b/OKKpjfAfdE+Aehh1EwYvPnnfN0a+nBazXaiJEsytpT6cJ7
	 dHgAtwKh0Zxg+RPPtf96fPH1Q/XJFmJKEU+4gXx7KvPICvGtKxl0dFWQEuY/iVt27hc8G
	 KGiR0A3bFRl2DhKDdOQJM3EJsS8nw8bop0wuYzBIVuX+qTtyuQtpLKw/4hJ/lmFeN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=uM+FnJ52;
	arc=none smtp.remote-ip=83.166.143.170
Received: from smtp-8faa.mail.infomaniak.ch (smtp-8faa.mail.infomaniak.ch [83.166.143.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C01606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=uM+FnJ52
Received: from smtp-3-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjt8r3FpFzc5m;
	Mon,  7 Dec 2026 20:54:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796673260;
	bh=9Af50O94hcLt+z39U89199PVicZMI/V+34enYBQPQH4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=uM+FnJ52JJ9rP9RadU9jGd9ajTvafbqmQPNKThMq2ilmuyiNK1UXfM/HVp+fhsKbI
	 xud36e88WnjKNev4yQtxc1z3yUYwTpO40TRJe7r7R9NAYwfjXfYzs62shY8H+nyaE6
	 z+iF1hhN4iRZTWNMGRAgk0oeyS1wHKhmIgcp5DS8=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjt8q3mYDzmJJ;
	Mon,  7 Dec 2026 20:54:19 +0100 (CET)
Date: Mon, 7 Dec 2026 20:54:09 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>
Subject: Re: [PATCH v2 1/2] landlock: Document delegation through io_uring
 personalities
Message-ID: <20261207.ohtai1Chu9oo@digikod.net>
References: <20261207171850.2666336-1-mic@digikod.net>
 <20261207171850.2666336-2-mic@digikod.net>
 <sashiko-outbox-254727@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-254727@kernel.org>
X-Infomaniak-Routing: alpha

On Mon, Dec 07, 2026 at 06:27:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] landlock: io_uring doc omits SQPOLL sq_creds and shared-ring
>   caveats
> --
> 
> commit 809909983541b78e47853430ffe034d9a042c122
> Author: Mickaël Salaün <mic@digikod.net>
> 
> landlock: Document delegation through io_uring personalities
> 
> This commit adds a "Delegating io_uring requests" subsection to the
> Landlock userspace documentation explaining how a thread can register an
> io_uring personality so another thread can open files under the saved
> Landlock domain.
> 
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> 
> > diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> > index 7cc5fde482623..5a1b99e89e31c 100644
> > --- a/Documentation/userspace-api/landlock.rst
> > +++ b/Documentation/userspace-api/landlock.rst
> 
> [ ... ]
> 
> > @@ -688,6 +688,21 @@ both before and after the enforcement.  It is also possible to pass such file
> >  descriptors between processes, keeping their Landlock properties, even when some
> >  of the involved processes do not have an enforced Landlock ruleset.
> >  
> > +Delegating io_uring requests
> > +----------------------------
> > +
> > +A sandboxed thread can register an :manpage:`io_uring(7)` personality
> > +with ``IORING_REGISTER_PERSONALITY`` to let another thread open a file
> > +on its behalf.  The submitting thread selects the personality in the
> > +submission queue entry.  Any applicable Landlock checks on the open
> > +use the domain saved at registration.  Sharing the ring FD does not
> > +select a personality or change the submitting thread's domain.
> > +
> > +Register the personality after enforcing the intended policy.  A
> > +personality registered earlier retains its original credentials;
> > +selecting it does not apply Landlock restrictions added since
> > +registration.
> 
> [Severity: Medium]
> Should the statement about sharing the ring fd be qualified for
> IORING_SETUP_SQPOLL rings and rings with less-restricted personalities?
> 
> io_sq_offload_create() saves ctx->sq_creds at setup time, and
> __io_sq_thread() runs requests under ctx->sq_creds.  Since Landlock
> does not implement the uring_sqpoll LSM hook, a sandboxed thread with
> a shared or pre-sandbox SQPOLL ring can run requests under that domain.
> 
> Landlock also does not implement the uring_override_creds LSM hook
> checked in io_init_req().  A sandboxed thread holding a shared ring fd
> can therefore explicitly select any less-restricted personality
> registered on that ring.

Well, I didn't want to be too specific wrt the current io_uring
features, but the doc indeed needs to be clearer to avoid such report.
I'll send a v3 soon.

> 
> Without these caveats, sandbox authors may share an IORING_SETUP_SQPOLL
> ring or a ring carrying less-restricted personalities across trust
> boundaries, or set up an IORING_SETUP_SQPOLL ring before sandboxing.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207171850.2666336-1-mic@digikod.net?part=1
> 
