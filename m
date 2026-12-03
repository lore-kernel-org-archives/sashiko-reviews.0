Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295298;
	b=XIoxYWXTezFEPEOeyderJAOi+N1RMUgZ9niHeB8whnuDiIpibqTCbSM1WaTft3FLORR0
	 XOTDangI1Wg0UL5PyukwLqT5ViNzdUa3Be65/o5cbST4gz2ulvM5iBA9q8TGX8hV3slxs
	 uVGAl28/qUP9zUTbZUSS+zx7OlXmKbYfU3XXVAT8QRmw0fTyFrrxMDqZrpSjneXqYVMpj
	 llborys9WCRDN1RNzCcXqCSUWZ++P6dhQkjqLksXAlhTn9N4+VN4EchgQQv/A8FNwIoi2
	 y6bw9fRCLT48ZRJA/XrMoQeboicL9P8IXy5oSQCQ+sT7dJsNZZmN+Zyen/JY+/AAYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295298;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=lZ5jzW7rvrIRE1dWpdnMdcfZG5wrOBlzrPSMrhaIQMc=;
	b=21aYkYVIy7yVWREyjy2AAy009lrdmSr6peb6eNB/qFgiOw9w2L4gNnRDp0mRqzZc4ZUt
	 QBtrTD0NRAgEm/IiBMidTwo7LpbKUBK+WIxpMb1pCjSCu0iyOKPR79Y2h0v9GcxtrFzpK
	 XgWph0Gv4SxJkOYzmQhTE+2vBHvjG4dnU86C6TDgM5E5JZNpYIyHrAvr1kQbA+86rl1/0
	 u3LECBk3AMsmUUtXq2cCkIIHFdznA2Ckf2TTvZYkgRbMsYkr1w6PFEIMxzFssugjcqCGJ
	 jrjKHkGT6i24RsdPjS7keWpsuTtu4sJB1wAdeelwQKFAXFgM5NSqcIH4GpngbSnqgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z+eSNLKd;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9016606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 10:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9016606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z+eSNLKd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 445221A18FE;
	Thu,  3 Dec 2026 10:54:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E2E4604ED;
	Thu,  3 Dec 2026 10:54:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DAB2211EA14F7;
	Thu, 03 Dec 2026 11:54:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796295294; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=lZ5jzW7rvrIRE1dWpdnMdcfZG5wrOBlzrPSMrhaIQMc=;
	b=Z+eSNLKdkmwk255TmwEWGJCPPy2zSbmY0It8vm9CO/536yPMxLUHkput6IgI4IqZklrcwR
	oBgX3ppy7jKelwOQqO9EY+rplzCkBBeVb/bEEmjO/cDahBlVpJgRj4hMam1wjO+YA+iqqY
	kzRW/kX6uplRXIAsXARca/tGx1d/SzldpDfVMRv90RUrPhQrZowN+6syyXL05l9XIxXpYB
	kZNMblmsZioaWcy4KLuZQ46H04LMDTvC9SboL122XgvtuFnnLX9Xw3Eym/CxNy6A/DtvoA
	1r1+hsA6h328ajhJbX1oVsX+DOGvGKJlf+QNevVYFONyKgS3tLtBHm2FkZCosw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Usyskin, Alexander" <alexander.usyskin@intel.com>
Cc: Richard Weinberger <richard@sigma-star.at>,  "Richard Weinberger (sigma
 star gmbh)" <rw@kernel.org>,  "linux-mtd@lists.infradead.org"
 <linux-mtd@lists.infradead.org>,  "NG, TZE YEE (Altera Corp)"
 <tze.yee.ng@altera.com>,  "horms@kernel.org" <horms@kernel.org>,
  "pabeni@redhat.com" <pabeni@redhat.com>,  "kuba@kernel.org"
 <kuba@kernel.org>,  "edumazet@google.com" <edumazet@google.com>,
  "davem@davemloft.net" <davem@davemloft.net>,  "miklos@szeredi.hu"
 <miklos@szeredi.hu>,  "vigneshr@ti.com" <vigneshr@ti.com>,
  "david.oberhollenzer@sigma-star.at" <david.oberhollenzer@sigma-star.at>,
  "upstream+linux@sigma-star.at" <upstream+linux@sigma-star.at>,  Richard
 Weinberger <richard@nod.at>,  "sashiko-reviews@lists.linux.dev"
 <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
In-Reply-To: <DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
	(Alexander Usyskin's message of "Thu, 3 Dec 2026 07:57:20 +0000")
References: <20261130082634.2750846-1-rw@kernel.org>
	<20261130082634.2750846-10-rw@kernel.org>
	<sashiko-outbox-240772@kernel.org>
	<JYKaXV3rQCOjCwABKp40ow@sigma-star.at>
	<DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 11:54:49 +0100
Message-ID: <87wlpqiqh2.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 03/12/2026 at 07:57:20 GMT, "Usyskin, Alexander" <alexander.usyskin@inte=
l.com> wrote:

>> Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
>>=20
>> [Adding Miquel and Alexander]
>>=20
>> On Montag, 30. November 2026 10:14 sashiko-bot via upstream wrote:
>> > [Severity: Medium]
>> > Can module unload race with muse_mtd_put_device() when the last MTD
>> user
>> > exits after /dev/muse has already been closed?
>> >
>> > When /dev/muse is closed while mc->mtd_users > 0, muse_ctrl_release()
>> sets
>> > mc->want_exit =3D true without queuing mtd_exit_work, and __fput() dro=
ps
>> the
>> > file's reference on THIS_MODULE.  When the last MTD user later closes =
the
>> > MTD device, __put_mtd_device() drops the final module reference before
>> > calling master->_put_device():
>> >
>> > drivers/mtd/mtdcore.c:__put_mtd_device() {
>> >     ...
>> > 	module_put(master->owner);
>> >
>> > 	/* must be the last as master can be freed in the _put_device */
>> > 	if (master->_put_device)
>> > 		master->_put_device(master);
>> > }
>> >
>> > That allows a concurrent module unload to destroy muse_wq and unmap
>> the
>> > module before muse_mtd_put_device() queues mtd_exit_work:
>> >
>> > CPU0                              CPU1
>> > __put_mtd_device()
>> >   module_put(master->owner)
>> >                                   delete_module()
>> >                                     muse_exit()
>> >                                       destroy_workqueue(muse_wq)
>> >                                       rcu_barrier()
>> >   muse_mtd_put_device()
>> >     muse_remove_mtd_async(mc)
>> >       queue_work(muse_wq, ...)  <-- use-after-free
>>=20
>> I wondered why this can happen, then I found that mtdcore calls
>> module_put()
>> before ->_put_device().
>> This was introduced by commit 79c4a5625021 ("mtd: call external _get and
>> _put in right order").
>>=20
>> How can this be correct?
>>=20
>
> I suppose that was oversight in my patch - I've missed that
> module_put().

Same.

> There is a patch from Tze Yee Ng that fixes this:
> "[PATCH v3 1/2] mtd: core: drop the module reference after ->_put_device(=
)"
> https://lore.kernel.org/all/20261022035352.52129-2-tze.yee.ng@altera.com/

I will take it through mtd/next (not fixes, I haven't sent the PR yet,
because I'm late, and introducing this kind of change at the last minute
is too risky).

Cheers,
Miqu=C3=A8l
