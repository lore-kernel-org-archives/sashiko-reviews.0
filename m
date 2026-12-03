Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284230;
	b=opuQmj6FCS/PL9UqkC2tbYa2kZqYe4Omm5IceWWMdSU3m4AjQfvbHBXIiQRH2VALfjfI
	 t8+hKFjMXqT5ZS3YuigjvhgT+oDvNFTJP8eG9nMOfUzmHAPsWWtUKJYfZv01no88c5mkJ
	 givz9onzG8gXaY81urXmtDtswF0nbJVgZ2EQEe7m8zyzc7p+fUwIMPBz3h8C91L0qEm2g
	 zb3xnJpQ7MeiLqQ+c8uww2CprXPGGzMmaQTOy31CsVIGpo6KCmsMPCgwixdI2dRNU32uj
	 KutBN+MjTtwkf3nYPacuQFKO4LqbHLZsBEqkVLJfqy4ELvOOKBrtzaqV3QUY47PZ4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=F7zoB5zKHl0G1+fXb19VqJf2rt81z70aQwf0p4PYUdY=;
	b=D+/rqcc+zdGmXHnbeE/CItcqvWqKsvNnp24c6Ioi9EDTNotdS54wPm+yRE2DuoCE9uHV
	 8HqPnGJN/JYwn56A8UZ8to2OhrBWd8qxKdkuEKWQF2+WogmN7MeXckTACd3ijQqHwRnVt
	 e910dEXbhStkmcW8CiIo024ivv7X9DqkBOVvth7VcAGPvpMIBSYJoDRsh03doz8i+vfJE
	 cwbl2BHB3dC8XJJE+MrYz+BWAe2RII1R7rB+nwiRcrOqzMzvNgfWF34JLMNFQGdIF4LuT
	 xl3Nh8TzWxSsQ+HAGxaPE0KkEzUkqXDizavFWJWnsZCz1tazDpbRXghWr+N+CVOzPYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=FNTDOH8c;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BA3606A33F
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 07:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BA3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=FNTDOH8c
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6488567f8f.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 23:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796284227; x=1796889027; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7zoB5zKHl0G1+fXb19VqJf2rt81z70aQwf0p4PYUdY=;
        b=FNTDOH8cMxAmEoktTR8Jw96PQS0SoLL6MF8FIVcCJZF9L+PcGYgvS4VwRNpSLYeAoa
         uCsFPjjuvrInSxgmBs4BTTXvdBuOXrhFxnlkC19Y6J3sFCHqkaYi1FBhtwN0Ss+/AI+c
         uqWDYU+a5GYoK9VVx+HlUrNP0VY7FPO8l7VP3g7PuEzzI/EecT/UwsdPj8pUSyg4vFHV
         Ds2Vn66MnbVMStmVy3fJyCl37d6SjK67P/vAO8g128UTaGsuZyJ9i3XUj8qiDEHgRyJE
         DY0P07v3JUwgBgM/xaoMmzEAg28ZO0r/BCZjhIo31kBWiGSSRuFsacPhppyifXTzOGqU
         qyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284227; x=1796889027;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7zoB5zKHl0G1+fXb19VqJf2rt81z70aQwf0p4PYUdY=;
        b=vYS3O2IORIB6qUHEHWnzFtODg7uPaEa11ZaDRrSFDQQlb5Asa+88rSx1K9B9mX9hVV
         H9I6FG01Jn8ImiRLGeSn6cBteHN4JIhuFzrE04vEd/vi7DLyTG6AgfWz65Y2QH7L/OwO
         sdtOsbbEYSKNpiJYB6n0sbzJJVUmyV9/oD6Ka+ukUlAY7MJ5AzIyGs2NP1cGoQOZwb7M
         fcSiKu+DCQ7fS38+ohbYWDd8SbdGakdL2brP87g9U062oufWkSzQVFISXTe32tC0A43t
         LgOhIpOKm6aPpO8NmBerEcagap6wvQPkzk27b4/JCY66qCZe5PkDpUQFV27YUlhGtQf6
         RWGg==
X-Forwarded-Encrypted: i=1; AL+hErHW1mt8LPnmOWQPQjsXr2WJuobdXOOcJuBYAlC7K2moWaURXDOzy71DlmfFBqN0KLzxvpqKG5/SayTy6GEyp0s=@lists.linux.dev
X-Gm-Message-State: APuU4Z8KwTBggpN+yKamxXZiO4ao3lg0NZqPg3kD9J6MujbdtvFiIdjs
	fVDTQm/T59h7l4esg62oFE6Oq9xMnsLEMyf+r8HCsq0vBQWWXs6Fi2pyZePlVbX33fY=
X-Gm-Gg: AZFdTZfJW93VrOA/Z55Rdu1BbrKaVlkvpF+mzefU+Onq4C7uYqi332Xe2SLxEkAlubR
	DIe8kSvlknjKwQcWpijRbWDnW5B82C8vwp3UcTHfaQ3efmJKWiG+VxWFK1dV0n2tKGdIi3xreo1
	mbZom5AfM2UkMXw/2H4GUL+TXvxvV2AOU8Nd/1MYY8kKFKDeSPOW82h0ZWbORlb/YHFDoN1xbh6
	X41mz6f1XVDfs4x82f3Zms5D3Ol9ksoHK42I+5SPjeQPQSYVnIZaWpGZI5uvxOnUUwD3/Wnkx7+
	VJJCgery4Go7MX8aHRybntdleavCigj0onv9pfVne5gVm9Xhs+vvfw1H6AcT8syoLej/R7UH7k0
	yhchAWtDL6ozuj7Ed3HM8lzfKu+Zcp9fJvmFb3ud7oCaDu3rC5av8qUzEu5TTFrmpWwUxBNHkol
	KLhVD75A4b2Uv0nqVifap/gGbdkJ9ZkmwGhdyon0z5k4rSz9VHip8HoC6x/z0PTUFV+Qju6JCy8
	juMtGjZfV2HJRAvWvyjxWw9ae3AI36wtIRVNlTXA1Nj7zpIcGGJW8Ril86uqo0Lq8ylXMdlNwiS
	5Wol8V8DGzFj8mvEEeFCE/WTk8zIJA==
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr69563441f8f.55.1796284227388;
        Wed, 02 Dec 2026 23:50:27 -0800 (PST)
Received: from somecomputer ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm82465081f8f.28.2026.12.02.23.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:50:27 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com,
 alexander.usyskin@intel.com
Cc: horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, edumazet@google.com,
 davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com,
 david.oberhollenzer@sigma-star.at, upstream+linux@sigma-star.at,
 Richard Weinberger <richard@nod.at>, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
Date: Thu, 03 Dec 2026 08:50:25 +0100
Message-ID: <JYKaXV3rQCOjCwABKp40ow@sigma-star.at>
In-Reply-To: <sashiko-outbox-240772@kernel.org>
References:
 <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-10-rw@kernel.org> <sashiko-outbox-240772@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

[Adding Miquel and Alexander]

On Montag, 30. November 2026 10:14 sashiko-bot via upstream wrote:
> [Severity: Medium]
> Can module unload race with muse_mtd_put_device() when the last MTD user
> exits after /dev/muse has already been closed?
>=20
> When /dev/muse is closed while mc->mtd_users > 0, muse_ctrl_release() sets
> mc->want_exit =3D true without queuing mtd_exit_work, and __fput() drops =
the
> file's reference on THIS_MODULE.  When the last MTD user later closes the
> MTD device, __put_mtd_device() drops the final module reference before
> calling master->_put_device():
>=20
> drivers/mtd/mtdcore.c:__put_mtd_device() {
>     ...
> 	module_put(master->owner);
>=20
> 	/* must be the last as master can be freed in the _put_device */
> 	if (master->_put_device)
> 		master->_put_device(master);
> }
>=20
> That allows a concurrent module unload to destroy muse_wq and unmap the
> module before muse_mtd_put_device() queues mtd_exit_work:
>=20
> CPU0                              CPU1
> __put_mtd_device()
>   module_put(master->owner)
>                                   delete_module()
>                                     muse_exit()
>                                       destroy_workqueue(muse_wq)
>                                       rcu_barrier()
>   muse_mtd_put_device()
>     muse_remove_mtd_async(mc)
>       queue_work(muse_wq, ...)  <-- use-after-free

I wondered why this can happen, then I found that mtdcore calls module_put()
before ->_put_device().
This was introduced by commit 79c4a5625021 ("mtd: call external _get and _p=
ut in right order").

How can this be correct?

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


