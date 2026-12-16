Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413920;
	b=YO0TPLstDWOCzytQhf1npDptrycifawRnJl+PJB36A27JVqBBmJEXNwPw1MiCtGr1W7Z
	 JHpLATA3fJjRrmCossxspyXnsPhGrk4KIm8tHQplNUekXDw4POeAjhsznG0XhFZ379T9D
	 zLC2uQi/7UdPd84pT8eoNCVbS5chgCky7oA7XTG5aBOquNzw6nd1c8FsTABrRNd5Uv4sn
	 5zSxPZiM8KFwTFObnakcLOxSpmWAIrKWKeL5xhXHB07pGB5u6SZ1J67m8qh6Vyxs85nk/
	 uDSUkmkLkdMBDkxPMYzZKzPPPkU8c/2D2B7A/B7dIGtxqCv+A+YRiMR90EMwVqqacbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
	b=vB1/poeAN5LQNduPllNKrs2JcR8BI4UblYtWNrkoUAWWN/onmfxYJvsd/71TBLud76qU
	 UuP37awbnx9DHh2CT4n3CUqbqtiktyXoMpJj9nEAmBL5/9UUHJy0iV2ErqJA+DCyaKcvK
	 CuZ5NtFhmfK06FAZKRpOk7HyzznuZaXVpCGLjLPh3XI3KEWtSWT79ZbnIrgVPaNVt29IE
	 E6MDDsPD8ZdQ5uF6EtcpgOQQIoJJewtaLesSOIBjGfNmSrgXKpvCS+WclOJG6mcPWvfC+
	 +2rHMfnYnnNuuNCGkE/TIu6iiboD79a3NPS+Mw7L01Wj8O7IYs+7IP9KK0VsZDQCogA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Turo+G00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8948E606A327
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8948E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Turo+G00
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f146d5607aso49965ad.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:38:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413920; cv=none;
        d=google.com; s=arc-20260327;
        b=LMg/Khl3KZtbp0Qv3+Q6hZlVnGS30fOxxGitoNYJb5ZOL+leEvl1pAF6w2Qofoq91i
         CuCheQXjH0U87TWm05w7Q7ohT12IjUX+Xvn4qctaI8Pj2svD6qinh4tbUg3JHbLVVk6m
         JTw6+3tOtD3lg3j8Nh/onGYm+iT1fFLAFctT1rNZ/ZOqzfwU6dzEC4wD2o61TRynIyw0
         GNu2U2yWfJirQJUfGnkAK/SwCImiQi0XG+ngXdsRCeJTzNJaHJaB8tMdMo9wWm36Xiax
         YwwER2IDNoecc13kfV5A2t5C7jgp1eFUGePHP+P1hsNnkFvhREDEX1wonzVOSjfK8QnQ
         RLng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
        fh=Ut8PbJpHzCycCc6i/3l829KxmPIN5jzD4LJpTN5Thxk=;
        b=Tx4K8MpwO/F20UbdJqg4OXEF8n1E0mYXTZqecCckcPwtdeasR2KmGG+KXMJYsRKb5X
         7MJqzqRnwdD/0M1rnHj4zijfeSC1qWn95hyTkQdwpjMv2GPTWibxykFHs2+tnJefU2X1
         cmrn84HinjUQ/o9cU+6I4e+fLbOQ3dYo7pjBKVywq3BZTqzG9UbIPjJaLfJ2vO9cy21Z
         0njY8URJD8+3W/N4ihMjHhPQkPtfNOyWMQo5NxVAaDX86uLL1cScb2KojQQDYaBQe2tm
         Rdag1AH47KWebQfVFglm4+mRckS4dCr9wQ+ontoxTvqBGaoBAPLqxGjIRH/U1mIulcpp
         48lg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797413920; x=1798018720; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
        b=Turo+G0059aASZ5AE+j4ixLPwt6cLOBbaOGhadAGFxBz2F4cqMjtdnmUKb/A3NlfyL
         Q/rTtCWiu+BZAG8PGWtUJU6gMxYXUb0Lw3k7I3j5m3+DUSWgH+STlCg4mIBiKDM/Fvw4
         R0FHgoC9EiD3Qs0Xk90Chm9Aa0+8lHcZvWRd7gD4FlK6Hc3U8nPNeZa5tnFHcI0ADc4s
         8M2/x30e95X4YIDU1BACBhsc7Stg8j0jSe8W96rdAQ/I5jaXiB80+IZEXkq/Kjm8q1qr
         DffcA8+P0nvsu4pl5gVTZMDvT/SVnwtzEoWMV2HtduaZIz88rwcOr8+TbI+p2FXmxzze
         NHKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413920; x=1798018720;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
        b=2YwfouK0uzVkrh+uz8YJ+fcql90TkZIhMwZ3dbfBdN8mDx20LNNx4+aOFD/CnrPdWt
         xM2M9u70wzIfP++JTpxlfG1bslfGwe+PRKBCDTQ409ArukLL90AVv7X/fK7mU9ZuQtU6
         KTGpVwnOrny3rO40TJ4k+yTb2KdxKXZva028OMF78eIsZOn+XhWbh5C29G/sZyvaXEsd
         ezwsWF1XItNTVH2evAA6SCwzuKok7QpRzFoIn290zt7fhWrf0yutel43tlsOzlXgxHbp
         ziyrlU3f+a/wYIIbXc2OLVnaP6xsbrQH406tiqquYOhUy8OP3Wlht/nTXEsw9dgsAq/G
         rkYw==
X-Gm-Message-State: AB4q+uH3cJEEkqOWstO7x9lP48zy9ArhEGCeno6XxpqAbBSdluvArY4U
	LtQc16nY4r4cg7MOKYnGB0l1ODHjM0Muhw8nDuxJzrVHfWBHSLyOZD7SBH1R+S2+zrxARZFhE8P
	igmnDkthIRaVNdBUvw2SG0YyOVh9o/WZWjKwhMrX6wnEjDH36Bj0hvmKLQRSSvg==
X-Gm-Gg: AZFdTZewajESukIWupf5lHtHuEA0qsZfcCdFbh8qVko+T0PI+YM8/lkRiU35nBn/QjJ
	8TszWARnp6t+9MHU6RH2UsiLUtgc2SYYFIrC0pTdGwXKdmMhOHTItHWo+EXp2+or3SEqOkaYc0C
	fggVyrbvCCi0HuUwX1BryPjOitlDjrznnydJRq5rAOsXHwPSnp7F5OUwZCVJxivq4S5R4nwlfh7
	ZZfQDeDema0rMRdbq7V+yd7PkuU3lhFv6YbKIvtm8fE3d29y9ZiY9zIgPzefdTFQUJc56XvQNvj
	wbd3O7mrFpF54QKdHLo06L1gp68CpnpokdTtv+NbU143NTKnZ1z0TmAuLEAB8C+hXq9Hs2YG2EH
	3kFH51/Zsd37Py6By3I5kH0YMrXN61B04qB+0M3zOR/6p4TWH6Gygh8l4z9mVHlGyCXEursuCYZ
	gfK8bblSnqLbNuHvYxM4S6YBMK8AOy1LUO/xWM9w==
X-Received: by 2002:a17:903:fa5:b0:2e9:5a0b:9f3 with SMTP id
 d9443c01a7336-2f51ec7cafdmr2434105ad.7.1797413919423; Wed, 16 Dec 2026
 01:38:39 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-5-stani@google.com>
 <sashiko-outbox-221482@kernel.org>
In-Reply-To: <sashiko-outbox-221482@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:38:28 -0500
X-Gm-Features: Aa3M54pljM4CLHwfYgSUsTlzkgvRpg9cJ_eC2-6tHUUqS5SD5trl8krgH8lvp6w
Message-ID: <CAMGmCKfYkaC=FVDHAiZ-pkvwPB6rP3Vu5T9kOPu66XVvuEMmCg@mail.gmail.com>
Subject: Re: [PATCH iwl-next 04/15] idpf: psp: add psp offload initialization
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Once idpf_psp_register() is wired up, can calling idpf_psp_free() at this
> point in idpf_remove() cause a use-after-free on adapter->netdevs[0]?

Not in the complete series: the patch that registers the PSP device
(part 2, not posted yet) also unregisters it in idpf_remove(),
idpf_shutdown(), on a hard reset and in idpf_decfg_netdev(), always
before the netdev is freed, so idpf_psp_free() never
finds it registered. v2 drops the idpf_psp_unregister() call from
idpf_psp_free() anyway, and only adds idpf_psp_free() with the PSP work
it releases.

Stan
