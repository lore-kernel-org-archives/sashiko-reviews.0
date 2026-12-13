Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141525;
	b=Xce9s0JGaiQysWpS/1yg983ayk0OGts7OHonqHV1kQ8Lj09qCescsc1pAaom87kZ8jO2
	 +pbSOwqR0Xft1akCshZLaRl4A8ZNro2W4HmzzsO3FxieI+Hpdei36wMwrImGAE+wdjSL0
	 aqXGTdK0hfgudUm+AYBfSkW739+snAC6HoHN353g9sj8pLjHYHZwB//lRXRf2fvKvwoX8
	 uBS4HYu3686Bf06P/jSTiLU/WmBrCD/01pDAnEZJNqEgm9mUQCezB9ahmzwMhIo5J6J/0
	 wNpm26dAntIHO9lLgrXg6gNFz1r2raFfoIVNKmtqOXXgMmE1hcH5vkcyEODAoqnfJSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
	b=TQ4pLTBjiyRmiKS1ZggjCQZOwGydWfDrna5JXBgdUKVOfBHWamAQPuVk8QdDqQ38maIU
	 mDN0Fw3UnCtCAC8kMSVKmx1C2mHk/Byro+GIwUmx9lpFJ7iiFWZoYZ6ann04V1+D6TUxN
	 aE/9fHq35B9Qlk6zI/pZnGLztCsD4jCATNdeoE0Y7GrehDuEHDaAcu6op91jQB/bhd58A
	 qtCkmi1LHuGgWirls32vAJJ4wWAigHz4KaGIsIdD8ZqKfZtzie5Jo4ibD/zG8SFsboFMr
	 vUT/VAKJDE4iqnfWFyp8JrFgSXYACcu+H/gHByu7lwJvzScKXNSCA42Ez0P8lAgODCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtXssDxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E71606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 05:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtXssDxs
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2207226a12.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 21:58:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797141523; cv=none;
        d=google.com; s=arc-20260327;
        b=iDBq3PuIaei5iAN4wbw7U1sY++8tlTF5WZHuwuPG74fqSsR5yIUSj5yhPuVd9ok/RQ
         q3td2bX3eSGd+L18yFhfkCc1NBkZCVHWHmxZkKM2wXog3Q99mY4TLibOw2v6krgLEYXR
         GZklc4s3u55f07z4ympW6Ob4UiVxI5rTSiVNqPop4CUEvDv8M8NQmKmcxc1BB+lUd44z
         GPBrL00Ry3gH/3unTIY7A/oxf6IrHvR2q019BFZ7poa9pLEmmuig01oDxczu/S5t1t90
         xZ75ESCcWmNEES0ogpDK07569/Mx/J/4MNKCBHbvM+wsUvt/ISNeeSKQEORp+zPvwkbB
         b26A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
        fh=WEDxEI5lRczomoYTW1k15JZ7l1gEK2ne42mWkzyUa+A=;
        b=g9cBMFQMWQelavOipHw/mwisSIrEXuVjhbohrf4FUzfvThc6ospLuvLdD3MddhinYc
         EsOd0emFnrPuyJpJFEm/g9s5LGCEFktg7VBke0c2dMzIcn2BEd9ElE0SVxel8Lb3yonW
         UR5PbgkKOZXxZJSRXxQwHRNmnw+Ha8W8+78Razcjn/GCJ5W7CD3Ob+Bg5lciskehfZLL
         VgrQSwRaBJxX1BAbb6sBVUiK8aOJAWIwvj5slwZJOWElMOMUABUBq15+iUsiqppYy7uO
         0RPf/6OYlBo7YDgaPY0v0lNOjBoIhTCBgdGD5ClT33cEBFYl2GmD2AUHCgtc+jh7uYDZ
         i1Lw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141523; x=1797746323; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
        b=QtXssDxsii4Z3h/LfibpPRlmHSs1E7oJaFRqZuKV2j3nE5L4NQ+cEwTR615QD5fRLQ
         ikTlYVBasTIlBq30wEzP+W4kgJmPwAQ2nP4d1sToCnTd4/NzTHyJGR4Kc0anulNh4pg8
         X0oTs7O48IEU7jQDQ2WIwBygYkIQ5SUS1ZKde+Ux9UkeXVJgSn5KEAH7g8y19Rsf4JxZ
         g58/MAof+4+NrW/HBO6y83Q6vENC8bZiD77T82DzUqSjM91mtKoqZRD+vyXMgq1kDYM3
         i/tF/ZtH12dnXbhEByXuTm5maetFy6wn/g+QhtJxkvN8Aq4zOgDLr27eZbQLn+pl0MPa
         Oi0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141523; x=1797746323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
        b=2I5g8QQi/fMUdN0g1z0FVualjGOIzfV9pSUQcJi0BLDDpsFQ8QuukRmMS/65apvIlv
         taX9WKs3ADQVYGbXKOaVPwZ7m0P0wjH/qJ3Qz/N3auuZYH8SavQEK7pc5/74SzzZp029
         mIUfalKVZQul6OQbFrSsubLc882G+er2v/mPUV+4taTMzs/Lrt3wIgGr7hASEs9kamh7
         C2WZQg1/Z6K/ssMHzPyKMG0psf/RMfVlOhVqfzco/PyChGjuVGYATuwoyavaWCsoAPWT
         tFSJspAJtl2BB7R+jm8HdtE3mgFwJorejqtVFiSo01GO/Ow8pFoJEdrM4THzKYklgttT
         7pmQ==
X-Gm-Message-State: AB4q+uF4S43lW/6ZYfEnlWpNJreK6pSYiaC3t/sCVoFCAGurDH0tSanj
	5dxkcy2Takl4meICMU1lDV4zlpWuFs26M48xhx1Q9SZn1D5AMZxKEHHZ9azzTavTPQgcsC2wBxj
	AJCRsUfOx0BA25tTLUF9Q46IKgXWbeeK8ibBB/3Z0Tg==
X-Gm-Gg: AZFdTZdG1Vx1xRePGdViA74WRyhdxNl/3KvIQPlrPJ557xcGe2vGIN3fsPqAnsmlaPr
	urMCChmomeR5ZskcYsXjInT+M2sAjl3z+p/1QJ7pw1oh9OA+9aTnuoamWorYkDI8pT7azClFWAV
	zFvdViUNV/vSzcLfySci1+63W8JVI63f3ZnhEjeVOUvnzmQg+2dewauplRnH5KWygqSrJAQ4FyA
	kzCqrB36j5G/IY6N0yMQRqFsI+6+QCPmqFd/yL+IgZKu5+OioEQT+igiO20c5Ge+NbEJOEoA7fj
	fAoWq1LemEos7DqglhAlcX/mJvu7AgzMRbqkXMvbM4RrZw6E/5bG/UgxmVzk5tKsEnSqTFnpwfF
	sFH5cG8dEqkP8IPMwC1wZT9JUq5ApTJJE+P/7zA==
X-Received: by 2002:a05:6402:370d:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6c36ce32f78mr1420806a12.34.1797141523220; Sat, 12 Dec 2026
 21:58:43 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213-kbug-l2324-v2-1-242c2468865b@gmail.com> <sashiko-outbox-266237@kernel.org>
In-Reply-To: <sashiko-outbox-266237@kernel.org>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Sun, 13 Dec 2026 12:58:32 +0700
X-Gm-Features: Aa3M54pF4ngP1Qe5pt-ys79cj1znrlsDcKE5-MLOD1VdWMiNGF2yAClX4Erz550
Message-ID: <CABjBT5VxmO5167hPFR=cQ1ZB4tiHe2WJskkgxosS3WwuwgRBcA@mail.gmail.com>
Subject: Re: [PATCH v2] dm cache: fix discard limits on large origins
To: sashiko-reviews@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Joe Thornber <ejt@redhat.com>, 
	dm-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 02:45:09 +0000, sashiko-bot@kernel.org wrote:

> Can this cap break discards for non-power-of-two cache block sizes
> when no_discard_passdown is set?

No, they do not work today either. With 96KiB cache blocks and a 40TiB
origin the unpatched kernel also has a 3GiB discard granularity, and a
whole-device blkdiscard marks no discard blocks. Above 48TiB, discard
is off. v2 changes nothing for tables where discard worked.

The cause is in bio_discard_limit(). Since e3cc28ea28b5 ("block:
refactor discard bio size limiting"), it uses round_up() and
round_down(), which need a power of two. Every granularity that is not
a power of two is affected, at any size: with 96KiB cache blocks and a
20TiB origin about half the discard blocks are marked, with or without
this patch. That is better fixed in blk-lib.c. A 3GiB discard block
fits in a bio once the rounding is right.

> Capping discard_block_size at SZ_2G >> SECTOR_SHIFT avoids this range.

It also doubles the number of discard blocks for these cache block
sizes. The largest table accepted today would then need 2^24 + 1024
discard blocks and the limit in v2 would reject it. I would rather
leave the cap as it is.

> Can allowing up to 2^24 discard blocks stall suspend and resume or
> exhaust metadata space on origins over 32 TiB?

This came up on v1 too. I measured it on v2 and answered here:
https://lore.kernel.org/all/CABjBT5X-53R+E-Ceao_xAX+mhiiMy+UCdSqiGnruPv57jd3U-g@mail.gmail.com/

In short: on v6.18 with PREEMPT_NONE and watchdog_thresh=1, a table
with 2^24 discard blocks suspends in about 1.2s and loads in about
0.6s, with no soft lockup or RCU stall report. A 1PiB origin uses 16
more metadata blocks than before.

Anh
