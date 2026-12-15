Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329688;
	b=EeVvAgrWGwXSQh9g+DOpJum7pXxht7FwphAeSzSwwC/n7XYtE/urG7bNLTNMZp/ByY6y
	 JPduLs9M7zHByuy6+UNYnZiCiVnoqQUsjOy0CJH697viO2pGx7QyR3YHXBUs1Mjp8izIL
	 1VY8O+Ql6dcGkePXXjXTpyKMqy/dXgAYDr1+w4mPGe0PaE0i4xBFiqfMkC/v1DbeTZ+MD
	 P3pZnzYtqbKDifoR2h7T/JqpSmkDdRgNclUSneBKihl3/ctWR5EKdc8HCsyPnefTPPWa0
	 6u6UYgW2Ib08rsbcZcjz3kVIFEh9UX5G7qPS0HGz5ZFrvTZm5UTa+zmTp/eSYhe6xjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
	b=lxL7nv9ULhdJxT/x/6nrCZEkefXSiUOI3oLoStbgMf7vATTCGkOVKtyYJhukVfJ08xxw
	 cx3SqdK4GCjHouAfS88LqLbbWS5fa5yLMUppxpyfLYHwewDriGuInK6IdNbFkzisswbyO
	 Ng+bZg9y0FeBI5rhuzdSdJMHk0Q0cJS9zIyvplZArDLWjtakK12L9IR6M5ffUMdVJuF10
	 q+7HWTxvjUcz/MvmnqTrnDuE4lK3WeyzrI5aOfeGkYEbdPGNgf5cjCLFR13zTR2OSAYg9
	 InkVd+Muh7/Dcd45WYjmDIA0rHFpEdVHrJcdc30X980/ssJNLhXmezHDpjWvBJsV2IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqZAsskj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DA0606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqZAsskj
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso542569d50.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329687; cv=none;
        d=google.com; s=arc-20260327;
        b=J4/GhHjZtFTGFw4tnXOz+8SBnWI+172G13PP/LrgJ42HfkUfzlqmIMvsShtuiOb3q6
         8RA9dd0RtnF2P7ccgxvXmxmjQuKleFF6HS7ImJ2TRHGgpCRSwYRRs9tI3yEs7xLuHyAj
         sYsGLfIlyNn5S4fm1Ok5POxH4hdNz2eyvVE/50W+jEfLbmGdaIgS19VEwDehvDpAfXUd
         FPjJ2cX6de0rr8qkXLYdrimrBxKZeFPbx3pe+JKXjSQqUlXX+tgbPbJ489StGgvOt1ow
         ldMXeJpW9apAOcF0lwU7mqOsyBKSsNk/YhEleocEZXeP3WsXsiExwGdJzCqIgqvVVreU
         kvyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=fAiWyfBA8mLpj1y7CmgZXwmHcm/JdMHxvly2xYplplK1dvYmQ1rXySnknKpJaPbdxF
         RMw/mkUv1HdpN7hoTdE6o+aIE55Kb29zi2eSjksqT1ML4eyfX3U4HGxGmzHnFhBhStsv
         cY88Mi2cLoO1sKdzgiv+dizSQ3048JnBS0mtKWp4b7kkcb3LIAmj5EaGYqV3MD12l3vm
         twWBOtcbrAUvXHnPSt8X4UmOCboP2Ei/TkFWnkqWxO9/8EDnxDdb09st2nV6zp5JK5+h
         PZjj3xQXih2e0R7elMK9oR1Kc6rRtFK0ZsUxYQVbsQkTwvYgxcLkjH3M/8Vhc6EQMEh7
         vx3Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329687; x=1797934487; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        b=KqZAsskjIF9qZcXSn6sR4swPvYXZxbWZY00mX1xHIkG7Wk6iBZ2VuewIhGm/g+Qf+v
         toAbIWvnZRa7DarJIEiFd57UAWP84+nTapeRHLJ9mcBDoQ1f95DVpRaBovsbNcuAKpT0
         aH542GTOv0mI44GUTDgmcjGd6ycrj9Y/6DdBNhj7VmjMmAAC5faPsRQ6aQbQ/74mFrRI
         TNVRqmSrS7xqbFm7W7cMtNVw5E/TubU0nZ3O8b4fSEA6KLrqdM2zrngxpQloA4A5WsAE
         22FfWGC1H83bzVogHcuHFn5tbqGJRSDT0YoDMH0YBS07lqRZgYZzScNStBtJng8agwW5
         i26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329687; x=1797934487;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        b=zWbM8dvMszBDMNYbV4TfCp08lpEYt1pZ87Ul/sz4N6mKt3O6WJ1/SDBbCAI98z02Cj
         f40DhQLapeCD0XABRFl04D02BB+Pz7yj9ja/o05Xq8pQ+T8mG5+lUdjJTxycXei8nqVo
         3mcdmK80H4cyUTEUYpHIxi6w89WYhjRIpcQ825OCB2VGJzk8TMMSVzdxzlrIF94iwyqu
         HPoYbsVWeCy+7FEpkjCrOMinA6UfbLnBO2mkrqyAqvgSjUbjqIdPGugntLUOH7gttcKh
         WyngXLPg9vG41yhSEABXsz4Tr4pQj3jViB2T4LpP1YW11bSP+mt6yR1zBnUL1FgFJWyQ
         8cqA==
X-Gm-Message-State: AB4q+uGCMBn0uLJPOSklgejFg+qEwuYTpJ7toAq9lorGjdtRU9OaJFo/
	Px3syoQUq+Y8bz3T67qQRCO+1orTtVd6aQonXwTVAMT9Orwf9kayhscikyDHda29WJzz6Ji7eKu
	zcJAZotOSWxwGtTNhw1pn+h92EHmy5FxFO9mJ
X-Gm-Gg: AZFdTZcGwac0xtWA2yRRI5Oognmd1fIfOQC4uR2RaJQ5CyK6uJoJJMhzHDaZCtRrtX/
	LvY5JOmUevDtUYMEGbZdz+h7JbfmM0iogS9fImjQamwavOBslM0zayuqAUs2QZvyKtPbgzJHsfk
	z6gRkmwfG5L7lCl6ZT5Uld4XvNPq4I0sMjAeVjr0i2EosF428bvXYNtGB5U6xh0PXTmANZTVGPa
	lULQnV1Lgj5gBcT4y/L8/3KfzTEEakKMRBdppmuKjaQzzGfgv++p3NxOP1SWJmwY4NvHhbbB5xg
	UlYFBpmtFRud0V+TbjjFMUPqoGpqTl5IeO+DZrZsW0AtRyDnRyhqHlhDdAPtraPp9Ou2qnOlBpv
	jrCtCCSt7Vy9tpQLN3FHAC9bed+5Tt39502C8X5zkBuUFJdRP+niA6yLG4VmoWt7lwkJxWDiP1y
	u+Dpbk3JiraJq1Bo+c3yaCH5Ph8NccJVeRIjU9u5eXXdAP/fGCrkKP6rvvClJGMGxF7l5lkfVvr
	oMt9WasMYvpb6kbh8/gQxNfXiK4Drc+3mUGv+d7ug==
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr1864421d50.122.1797329687343; Tue, 15 Dec 2026
 02:14:47 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:46 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:19 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:18 -0800
In-Reply-To: <sashiko-outbox-269632@kernel.org>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com> <sashiko-outbox-269632@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 04:14:46 -0600
X-Gm-Features: Aa3M54roR7N-lxrl0PmfnwsIXla7J99uB6dc426gEl_HlcVfbJUOUgIhjALp0SU
Message-ID: <CAKb52USUEJeEVrz-H9sQuii7ZYrnXbwLUBfLfjoj7t03MPB1ow@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can this hijack RX frames for non-OOB DSA switches bound to an MT7620
> conduit?

Thanks. ETH_P_XDSA alone does not identify the tagger. The integrated
switch uses a fixed tagger, so I have not reproduced this with a
different protocol on MT7620.

In the next revision the MAC tracks attached MTK_OOB user ports on
NETDEV_CHANGEUPPER under RTNL. Both RX and TX check the active port
mask. NAPI does not dereference DSA ports during detach.

> Could netif_keep_dst() be called under RTNL only when an OOB DSA switch
> binds in dsa_conduit_setup() instead?

I moved netif_keep_dst() to the OOB attach path. A standalone MAC
keeps its default until the first OOB attachment. The request stays
in effect after detach because other users may also need the dst.
The extra reference in skb_dst_force() depends on skb_dst_is_noref().
I have no standalone TX performance measurements.

On a WE826-T2 I unbound the switch, brought up the conduit and a
VLAN upper, then rebound the switch. Both connected user ports
passed traffic afterwards.

Thanks,
Gleb
