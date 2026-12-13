Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121038;
	b=u7bt4fiVSZiXW7cAD5OyvsUIaPPfQOgCllIc5t9IHgSsgdagGIgB9Hy9IAIOCyF/2/PT
	 sAlrmmfTwrisQgpW2cXGVB/TXeoOmvxm5rl2r0IvaS2J8a1RUWCPv2Kt7cT98n8lBFj7I
	 t0w2/d/WymmOuVzuQ1xraQ8IYMl/yEXjlxJGsaLYW+Yfb/4ENBuHVkas0Vm15AgLJm3w5
	 sDUgUmDX2tzHNZNfyhRJ3UCsBC9tfGi6y7LVTAjqf3opt2wFCMtNrdyhdLHWA3L2E2X+f
	 IC+TaZty1wl60iO/MGfId6zWdMQhtquuZydfrn+n1e3opPRI21GT/r09/HhSq9+gzHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
	b=FmPxFEmkF0hItRgER2iOp54HVs+87xbkmu3vcpqrkeYy1OtrmddxdCM4pXyKeLX89UBC
	 jOEuxq4vRb1lI7wXsVtMFzp6J7QSzbKW7cKzzo2wawhyYSDolt626UwoZ7O/4tEzppxT8
	 WtAaVDmS0zaD2XgbuUxalt83VLM2+ucqlAM/DOMvpbfg/sP7k8RMR/evk6UIbk3Xx/GjS
	 j1OTf1AC4Tc4vzloHH5/3gr5Qgk+IGshlhngn1XWLg30hxp+aKuhOxABsUopccgdqxgmg
	 Neq/TSfav9Zri/TCU9RMjDg7bThG0QpyrYlaNBC+6+TLuphk04cWqjAIKy8cs/12CuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXDipdnE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35279606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 00:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35279606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXDipdnE
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d26094beso16409267b3.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:17:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121037; cv=none;
        d=google.com; s=arc-20260327;
        b=V2RGMq2XA0TfroEti0Pgvm3PSBb2pTRsrkWQSpXYV+PAOJCmXvWngYS0JgPH2LpB71
         4BFJVaFDOh8powPAB35S4HjNOpD/GQ6WGFYY8OrRJalVQpplblITd/3gQYcpTYGC7H5E
         Teiaw5D3ySnCUhqtnePLyXj0KuVnAyxhY1Q6ltwpB2O9h7bX5X5dIQkrvqQKQYFtL6Mb
         OMK+R33MW0OXecm6Oug72lezpIWrZ2/3o6lCpWVkOZcxTzAHkSEUuQWnmgucRRLwYEDQ
         OBDd+OgzQpWRLzfmAIyh43UQ9kZbvKDxlGKQer9IDn2s5XOYyWwgihUS+57YzlEmFrMM
         +yfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=Ii3PI6IO9CRB+buMqKhREZBIfYq9Q6N/NZewI2FCkj/ShYZdcBrYHP/b9c8GoSN/3g
         cokDk8F9t9h6fnFCiOuvA10XZV9aOsvUKMqMihxTAGOeCFLDEP1BUNdB9o4RxPieyyc6
         Ys5LnnMr7FAHsZrGhMF90oUY8NDsJfsuG5tip6+JjwKzcQPHLYk2ipB7ocIY066WwuTW
         NGFX2t0tJbt/Uz1P2RKSFdNL4lPoM4fJpUIDVtHq+o96nGKH9BIcUH9wz7ZCcen0AOdH
         O9A8CA6WVV4xCBrPO/2yEqTKoe+Wpz5lW0refY8L2sdNxvpG88a8mZDlUQONJzygg0Iw
         QnVw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121037; x=1797725837; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        b=DXDipdnErynBewcp+uYiFo3tiErqlwJa/+I1WROmgAugvCtG+/tPOM3wMKP8nnPeVM
         JFObPaH8iGf0bKohWy8EjBfCtCrBwzSO9DF4qM0El6fx8WJJJna0rWt98DaOYGumfp5R
         mtLZBvRl6vw4wR/WzIJOm5GPl24IFyvrVlHPotjb826sCb7pO5OCgKudTpKG8KCBLyg0
         Za8U7Y5UrP7/Q29F4w2GGEKMxS1r/AjJaJ2tzfajcYKVN5cXGeigzIy8ZIP5lxPb/ZCC
         FkBQMEx7rorZ/q3ukOCAUCVoWNhb/2Wy2CQAeTNVciHna+OGr9dFE1QcP90a+SBncfwN
         8P0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121037; x=1797725837;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        b=p7TRE4FEVHntkxyhFJBNBZKyLvwpWtjZH8HPQpZ3T0Uh/iQqFqzup0p/7Cbvy1r8Fv
         XjCwEtVe7OtieO0DADeA9NV7Qti/+Q7AlQFmrXxb+F7boYamAt4hWwZKbbtxtYus8pfZ
         LJupoZad4a38hTScuDUuWhqIvOeV9KoJ1lfain8hxSfZKUcCXl0XWgcVwsBNsKjfaktt
         /lsBP2VhmU9wacg8h98rr8it/wLF1gWUO5M2ZmcnkCXe2KwvTSVK6USVMQpL1gwE3uHZ
         rUgAl7zNSM9Wg9by6zlicIM89Y3ltGLlYOVWEqKzPa98f8gaFIjLlgCvkonF8lnOrpaG
         IZ5w==
X-Gm-Message-State: AB4q+uEiyYRUCPl7MZFY74ceFQTmN5xKRRpFRmj+gysITvagQvweY/4v
	+FilLV0Z1JUmRo4SqPFntMjsbWnpn2hnxHxsHRfz4C2iynoN+F3U5pCS2XAyGVOFdKGrvmwuiXl
	bCdTuQY9XYJhk+q0mplrioB92FmzlbrDjvdoE
X-Gm-Gg: AZFdTZcWW8zvWY5jytbmZkAmv8yxPs2NVZhyE+HskyZLdifq+MRp2mN6qjE6YqGlZlt
	vOkP4FHKeAfspexvEgs1Yma8qSXpIq0SJGCQ5Pdtffru9AV3KjnniIdUuWea46Hm/Q+rOZx7PIA
	p1cSy4AJvoysSizu0y06DQ/tnzg1I3MtO6XSOW96J3JSJ/zj7Fqndo5TQsUK90tsLbF+lm5U0Y3
	J/quBO9Rw81zK2bw0jo9Lmxi2Pgz/ttMvPznUAD8Ri1C3BXrqu55J+tslfrzzWSgeI8Og1gX+Mg
	sZSG2Mi6uE0K5Yb5p9A3S6wyR/1lZtBe+16KWT91X+Xkl/gXz9Bruiek69buq4Y7Av8L0jmMKQK
	E3jFHFUpcA6q2pRaEgpOKs4a6Ox5nJPu26PK5pWINFJXrbTMWXPEq0uQ0fItb/wcR2vhxzP3zKp
	8UwRiQgTTxFEqxt2m/wUht+fJIlA86l5/b6LhSQhcgLadLyCN63Q1H3ZC01L/F+vgqNC2DGm+C2
	4phUuvGUzJKxELex3gAZuROW+JR9T7Bu8UPyrTAD9wWVeII+E/8Qw0YhI3xE+M=
X-Received: by 2002:a05:690c:7001:b0:8b7:1e3d:ae7e with SMTP id
 00721157ae682-8b77277c948mr11121877b3.67.1797121037301; Sat, 12 Dec 2026
 16:17:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 16:17:16 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:33 -0500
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
 Sat, 12 Dec 2026 19:16:32 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266086@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-2-9c7c415f278f@gmail.com> <sashiko-outbox-266086@kernel.org>
Date: Sat, 12 Dec 2026 16:17:16 -0800
X-Gm-Features: Aa3M54rQ7JzNTme3gV1jmxW7INwfoYVajfP1rtV7D_lKf3YYraHNoh0EzI9bS4A
Message-ID: <CAKb52UT72svuAKvpVZYeGXcpm6o+3DxA+xsirOAcGBy47jauWg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 2/5] net: ethernet: mtk_eth_soc: let
 unregister_netdev() stop MACs on removal
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can sequential unregister_netdev() calls in mtk_unreg_dev() deadlock removal
> on multi-MAC SoCs when more than one MAC is up?

The ordering is wrong. The first ndo_uninit can mask the shared
interrupts while a second MAC still holds the DMA reference. In v5
I queue all registered MACs under RTNL and unregister them together,
including on partial probe failure. The last close can then release
the rings before any ndo_uninit runs.

> Does calling mtk_wed_exit() after mtk_free_dev(eth) introduce a use-after-free
> regression on eth->netdev[]?

Yes. I moved WED teardown ahead of freeing the MACs. An attach can
also drop its RCU read lock before looking up the hardware, so I
serialize the lookup and removal with hw_lock in a separate patch.
WED is published only after the MACs have registered. This addresses
the lookup race. The lifetime of already attached WLAN clients is
a separate issue.

I tested unbind and rebind with the conduit up and down on MT7620A.
It has one MAC and no WED, so I could not reproduce the multi-MAC
hang or the WED race on hardware.

Thanks,
Gleb
