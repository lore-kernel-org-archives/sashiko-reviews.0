Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150241;
	b=W+j1z4dNPJr0FRHarZArrvtdJgDQ+SvVj+8zdzXH4IWJN7tA1D0kGl1m6V50XD1uJJ6I
	 jNCz5WJUlkwOxhqSLcBzFlRtYNA0UJ/ZEd7Y83LyWExt+r1Q3f25s5LBoy47rEU/0+CRv
	 THRo0R/NmL9Y1cBxXdH+SaooEJUitoXVMn2r1GS3Ry7IXV8p13OVUCMu9hekrshu6b7t7
	 1Ll2GSFMVVhmYaqmKgktlkGJnwdva7KpgUlRBCEo3iciGuqPT6WDiCHvQH6+WF6HERKgb
	 2MTK+acpS9eFNbk5t1OcfXcK7KJeV1J6WHJaDznO8gUmGvKhwKb58eWelgcme6UjOng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
	b=FBhjLnV9S4Z38SwkunsGNXyx348Z9dWo+eOT2HeEDb6aG7Pn2jVNxuSWkqAMLt9MgtVL
	 KYrDhOwbIlr6iUJS53EYLZDW82vtSQoE3ZSRFuOqlKQ0EoQpxT6/X11FXgsv8ghwSUyKc
	 XZoGcr+qdmQc/zKS4+yWzFLi4vcy0awolRpKVxus6RWFHeI7ohrsLNoKNlELi897vfv2+
	 ROO0kC0/79MaO2QCI+MvpX95w+l2bIbtUTLVMrgY62dGuAvYbHrwTM/W3j5LqcD9arjF9
	 FgYiHJvQJC4CA+lbC7mERPlo6zUr44guH3jD62lnm12yDqdnei4cQbd09BYt1uYWHHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=FrXEl1qm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0296C606A339
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 18:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0296C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=FrXEl1qm
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6919488eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 10:37:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150240; cv=none;
        d=google.com; s=arc-20260327;
        b=TtJkMCWlJbx8VqKnpFTlvd94Q+pyAQaew3rueFTQ2mqZmjQUljsHBvD1A4gNr9v5g/
         xEQWckFMJhWa5THHAOU+yV/CTf1NZE7BR8iBdvIspNasHlISnlrEE4+evo5E9SvnwSl3
         YIgzxuER+o94VTS0UBDCde6Cy/YEjocLzjyzxwgWDLYsGQhbo+mdNIS1W8lqmYJNdG41
         MUsxqIGXPLChD53TRnvHQOYa1TdpQYI9hrHhU+pKFl10ri0paopmkUA630ZJxBuicBCF
         JhZ86nUYaO8TY8V9gsE3eocUvs2nEP456Vw8vGrdy6OFmZG8Eg4YttdqXZnSP9W3Gwmk
         8lWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
        fh=m74ElSqHazzSng+Mltoi5J3j8qED2+GBqGz/HsIcJkA=;
        b=h5r5180nfCji50pA9BUidIvs0p1KQj+y+KNBgVwquSAdgcPtlfn6woYEqC/QSl/MAQ
         vDKI2Tn4bGrOfOiy3s8wLWFARktWrgv/28Hzn7gwawLDDid66Wz1X2yJBUBD4SgsiBKU
         wh8/ogHKo4z/xRIU7B4ZCFGDAXlZkoF3BBkwpkpn22SROD6C5YIGacQ5FQdgS1JbeCvu
         Ez5j2VEpMj4kZS448264IjTeL4hYgUmc542D8U1r46Tq1xi4Rhydd8CP+i1dC/CU1V5q
         lVvWQ6jaP1hVL8Yy6m4hapW+J37BaV7mXSGNrSWkzPrrIumi8IIe+XofqXFmiIedxbVz
         HP+A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796150240; x=1796755040; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
        b=FrXEl1qmzffP0u9PUKoshO7Q4oknKj3ncW4ML58x0gs2pPwKzBrn5LhDXOQ33HRBr+
         SciIiFJm4Vw1yVVhIefDBMQQgYRe4/QGe461Q77AP6WNDgqw33jHfVtXB4LL/xYZWWop
         +5T/OG2D/oEsG3knlZLgzF+AOshjbxb2gkBW1V2FWpR6P7t0chMFJODYxuNtjXEte6te
         SsB/u5Lt1U/+qwIDMQrP5LWEJ6Z5NMPGynPSdWWVf9Hm/0mAxmqXLpc614F2SdygjeiZ
         Za/2DZzL7r+s9jtdySN32GrJk3r44xcbjwjNbs4p1LpE7bM+rudNU74ZN3wv0Devqbv2
         MKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150240; x=1796755040;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
        b=NCc9Y+rkr48iOrYt8MX/3OSaN/GCmpbmYUKdwyEeTEz5ofKNfKeLHXKuEwbUdRe7yp
         e1JvRhjkKWBHmS0ufth4GP9v45YQxAM895+9UZg48RGwArSCru4IvrYFLGxmxhTVm53w
         OtOUmXWNwu8YZB6bk8v+xnrCxPSiVOXPJOsbBIUq72qvQ1NJmGnkkKfUw/gLByouW0ss
         h6PLKFiIpDX2pf07oNuBWF3cL/l27qeZ7sWJ/MX3XpwGL+XYqpmqn3vJmZDR4kCo3zbx
         tlATq0wFr+trJkB0eTsoMqRt3If555tOaLsGpFjKCMvBRKAeFY3hNhtimyFJWndlPGuY
         5Hlw==
X-Gm-Message-State: APuU4Z+XFdZXiMFmcHNBnzNkFkKosZ0Dejkt5cO1e1A0grj//ntL4gvh
	iIqn/hprW02J0B6J66iOgtt/mvp+Pu8m8t+INprOra0QjpTOFENQ8KtPVwK5dh410Wgi1epXq+s
	mKGsRadUaFfb3HkIshd962Y8jS/nHKiBhW5gFiZha7HHaYaZSiXg1v8anVB00
X-Gm-Gg: AZFdTZdczMOLCc2hZ88lhv5zGllkPu5vSR0JX6glwCi0GMA6h1MLOAfB2ZOhFlcYfyD
	Tk1Gd3dQgt9uJX24y7SVt77EC3zPA+rZU0hyD1MFdyeZLFnWYr4v1txwj5ZAvEBxnFeoVK6r5Qh
	8kszHasg5q+J8X+yydpw7PqVAvZ8MfOPZVKWeF5IY0ldOnhovbk7v75kh2MjLbegDM5B37cQHrm
	/3e/u4atwXmPUkDvNPtp3OLvkOcj7rb6aL3+pkDH4NjRDNQMBQPdrnreGECah7FrovCySJpHDot
	ggesQ1YsrhqLlFhNgXEOczWLYt2mCiqSz13IpyYrc8Zen7+HMVKHArhDjU6vN/6fcMKJ5xrA3c7
	UvJ8tk4b0NBqZwxZRLzZFljbbgjF8NCBVWqBybHQ=
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-386a0c0757fmr35278245eec.20.1796150239826; Tue, 01 Dec 2026
 10:37:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com> <20261201174324.5991-3-amit@modal.com>
 <sashiko-outbox-243923@kernel.org>
In-Reply-To: <sashiko-outbox-243923@kernel.org>
From: Amit Prasad <amit@modal.com>
Date: Tue, 1 Dec 2026 13:37:08 -0500
X-Gm-Features: Aa3M54qex7WZP1wjFO2kxWMuF5A3L57O3V6ysYLd-Kuirtugjs5avCnqUAV5IJg
Message-ID: <CAOZ=hg5DFhiVPL7PUoq0rPWG3XaHO7WdZJoaFLfGATybgza7ig@mail.gmail.com>
Subject: Re: [PATCH 2/2] fsdax: iterate over short dax_direct_access() ranges
To: sashiko-reviews@lists.linux.dev
Cc: nvdimm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: Critical]
> This problem wasn't introduced by this patch, but can [1] clamping
> len to min(smap->length, dmap->length) instead of the remaining bytes in
> each extent cause memcmp() to read past the end of the extent?

My understanding is that pos1/2 never starts partway into an extent
as every iomap_iter() call asks the filesystem for a new mapping at the
current position, the offset is block-aligned, and XFS (the only caller)
trims mappings to start at the block that holds pos. In other words,
smap->offset =3D=3D pos1 and dmap->offset =3D=3D pos2 on every call.

This is probably best addressed in a separate patch.

Amit
