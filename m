Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797129482;
	b=N/Z8QrEshircILJy2cxChai4x0aRoL6lmr2dOVOaWGOxnarlEbjQkaWUP2Kdmm5DEA/f
	 RURiGpAOXChwaE19IzbRhlluxTJ3U6w9l2F5vNuYkfA7DpElsFMUKbgr7KQLbuJ0RirJK
	 mp/udkvIJFRwGOlaUPSj9q4hDv1OelROKjPO/4+NDPUEwbLOjb7x8Tu4TPJ9UGbiEDI8+
	 Lgsv44vazGhrRLd+CMj9GCWpnSXNxs5K6C4LDRTVOLgrAnebH3ArxQmUcGNiyFR28W22O
	 Dc9KTSS98vhL9yKWxrcE9WrZnYPb4DcyG3Dk3mvjCy9mCv4qATr1RoPUHbIdBuyAx3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
	b=OpTpHtm249jNJWxCBhPXrSTYxLxO4UehhriLfbtFdSDQQYffaES7FdpwuJghmHuuIgYG
	 FiRGrLeg7vmgFtVCWei9h1odUa947hbrWzfGtobwMH6sJloT2lqqvDzSrIiulHZnrc3r+
	 c69CMC7FTI2PekQoy0pOJK7avFW25sLa5btvxhljI9XYwzkxvw6aEE8niItkrt0PTBfm5
	 KZrxlHe6tlRgNcKMfQIbEHAQBC++FdD0sDc4qJYnNFIc26lbTX/QIUM2HM4u3J/Ehtz4Z
	 25xr7BWWYvr8L/t8tUI/H63w5KGIUS/WDWPOaCjufS7Jmmw/sy0pg4JaGMuwr4zoQ9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJvEfhnT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CD4606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 02:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJvEfhnT
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2330662a12.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 18:38:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797129480; cv=none;
        d=google.com; s=arc-20260327;
        b=eSCPzKhF/0q1PnDg2cyxvdUBcQr3TVEsssIARTfEDBFjET1VyB3eh5CUj6TFFG4U4y
         ce/bzqnA6CoICQXO0LHqEmmuugMI6l3UkVp0DpFNTGztB8jW4ThXj3nev9tXq3XmBTsG
         UsCsOYjrn02iJhRP0Hg/QfJyYBNLGQc+iHdBD+3foHHgwGuo6fjednIroqAEPTMVIjbw
         f0c2phr++N7lHIvt/Om0yCckYPSl0iEd4QmRIS4I8JSA//2w3IBIgtUn5dJnLDDU8tPJ
         wNUpah957KiT8eS1w/p7lMwV89SknvXq4l7xkU8qtSEffDuK7iKUCeRVMVKouPswWRQX
         UCsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
        fh=WEDxEI5lRczomoYTW1k15JZ7l1gEK2ne42mWkzyUa+A=;
        b=mkBrOsgRP0FV/E9CfGdhH1r2LAgDLgdV16egFo+3ne0K2AhmoYrDcso5JALTK0mhKV
         2iyVTz3thJI+5lUyrIO+/G1Lv0f6GJNWoKhHa5fnd09NjHGkvchDeCffkXd30IamIoMC
         157r6ymip2sjTNLhX/shcqOH/WK8sJi/B6G+weqb9ZDqn6ki5KXKW2d28r30CMablvng
         PSEFjDJ+GACv4cT7QtxZnKO1spdxclrzlITO8fOs7n5oRxJkG3DZ+eStFJ9MVhYQXY0e
         9xy2Urh7Ex5jMVdPpnRLmRK9wVXhuWThaZYAxfhF0W2nVz+59chZ/FytBwa3PK0alJ49
         6xlA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129480; x=1797734280; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
        b=dJvEfhnTY4O06yKZsfSbGzP9ia5t2vta9jFzdqU75rEq2FEArGXXnT13VHXk2eb1PJ
         sl5MyB4d1+LrXmd+63ryJwgPluW9taBkINY1myJtw8QZIXzePMkTBQMwlgrW8+FNuY1J
         D9mFGy3bp2teYeBj4bjyofXqvGiS0tBwLeZR5s93axCfZRu3rM6BcYIab+FqkH9cpGlu
         lyYfTrnVrYqF4CuQzNL3WfAlEw5GQK2GiZtP3h0mpil25o3o6F9EkPW4DnSK6Ych5IIw
         0EtScXFe9ykdD6qTs2mFA28P4VmH6AxxhxPrOJVMenMEevB9FaM82E+Onbic7c8hF6NY
         J3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129480; x=1797734280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
        b=R64QFhy/Rn8/H/jB/hYgZXIv5ld5SfWLM2u5XZT6CQVVY7128FJYrpSG6FUeaOBxiV
         kT4EHS6GQDDBRNlhXrQneOdOMpigmLSQr4vqZKMFFXoCYYpnYiLj8Di3l2r6XU0sx3Nd
         V+/7M1g2Oz8BKlBEwZW9L11S238DpJqf2hNNACjPtyc4rF6F7/w33nTR0FPYqub1lPRn
         eZbjVg0XM0r10MmhsNrXO8+7KiDhSY8SV6Gz/u3ZI+342BE9Rh0oIFYXtLJ3Nx7jlJxs
         SezFdIz6u5tT1ks5S00M67AJQ/hy6AfL53kOoFpblMbgeFwYY+J2RrGSHOco+4Xvq3M6
         yiiQ==
X-Gm-Message-State: AB4q+uH0sDhXtGQUara7GKJyh4n+4FuBTSZzb4gOcjR5JwluuH7aGpvj
	QnPBHfpOY4lM1O/U+Ph8a8fzXcVQ0TL3LU2975BatkWCiuug2IJR7R5uBaHDQ5oLiS5E952hU4S
	xVfdTVnffXouVFVdQULXPSzTYdvmG+vnKhmdJ2/c=
X-Gm-Gg: AZFdTZc3CDGKl4WHoiPgv1YjP0TAQXS8kZpDgM3sDu4ldSzHGybWo2tqq/0KEqZkpoj
	YnGEDAmHvRqGj106ScngrN+Ro16ziuygThFLLINuoHlZKMRKRcCEBCVJSFQSBDdIlTj6KryUsry
	yP3VoL341W3Rg6Z1cgaQd/HLkVO40R3bOrRcxihQ6qf6H5atNshKV2pGUe0z6kZi/v6NwQXjIPc
	sy13zzMzZt+OG5AQb5WIwXeftMNIZED4LGphk46Orbpe6tMB46vUXfvGH8gPNNzThNGVCbL9HA6
	6M4zUm5JSIfA3YsbLhlUh8TleGcoeQvTjsEvAD9W/buk1rRPldojjiFwWQe822KQOzPaN4ht76X
	s7nWsnWL4GjEEBjSIqDXec9851k+mLX8T1+e3hBU=
X-Received: by 2002:a05:6402:13cb:b0:6c5:fa3:fa39 with SMTP id
 4fb4d7f45d1cf-6c50fa479ddmr43779a12.35.1797129479613; Sat, 12 Dec 2026
 18:37:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-kbug-l2324-v1-1-1ee8f0815474@gmail.com> <sashiko-outbox-265370@kernel.org>
In-Reply-To: <sashiko-outbox-265370@kernel.org>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Sun, 13 Dec 2026 09:37:47 +0700
X-Gm-Features: Aa3M54otYmj8Q7urJ0TaADu_Fv-Yv4YMdTGOk8LdWXPIcs6ftPwH_cosDKQsVI0
Message-ID: <CABjBT5X-53R+E-Ceao_xAX+mhiiMy+UCdSqiGnruPv57jd3U-g@mail.gmail.com>
Subject: Re: [PATCH] dm cache: fix discard limits on large origins
To: sashiko-reviews@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Joe Thornber <ejt@redhat.com>, 
	dm-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 10:13:34 +0000, sashiko-bot@kernel.org wrote:

> Can allowing up to INT_MAX discard blocks exhaust metadata space on
> suspend and stall cache_postsuspend()?

Right, INT_MAX was far too high. v2 refuses a table that needs more
than 2^24 discard blocks. With that limit the discard bitset is at most
2 MiB in memory and about the same on disk. Every table accepted before
the patch needs at most 2^23 + 512 discard blocks, so none of them is
refused.

Suspend still writes the bitset bit by bit. Measured in a KVM guest, it
takes about 0.75s per suspend at the limit (a 32PiB origin) and 0.04s
with a 1PiB origin. The v2 commit message states this cost.

v2 still does not check at table load that the metadata device has room
for the bitset (about 2 MiB at most with this limit). In my tests, the
largest table accepted before the patch now needs a 4MiB metadata
device where it needed 2MiB before.

> Does raising discard_nr_blocks to INT_MAX expose soft lockups in the
> discard bitset loops on CONFIG_PREEMPT_NONE and
> CONFIG_PREEMPT_VOLUNTARY kernels?

Yes, for v1. I reproduced it with 2^28 discard blocks on v6.18 built
with PREEMPT_NONE, which gave soft lockup and RCU stall reports and
suspends of 12s to 27s.

v2 keeps the count bounded at 2^24 and adds no cond_resched(). On the
same kernel with watchdog_thresh=1, a table at the limit suspends in
about 1.3s with no soft lockup or RCU stall report.

v2 is here:
https://lore.kernel.org/all/20261213-kbug-l2324-v2-1-242c2468865b@gmail.com/

Anh
