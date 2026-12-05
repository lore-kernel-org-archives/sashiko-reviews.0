Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508133;
	b=0GOjDhQg7tiS7l86N7HWmdHnkuJhRIjpPdnFYgM+vuDp8imbt8JN6rLhCgrS6fhBD9AU
	 RFtD0ccOzm8VnBgP/P1KMrnN+Lylr0mPQ3ty2Iyp5lj7xXm8/1c97TIMJZ/4jvhTxdeZ+
	 GKXQOP9qFf2CUmVOyNEOz8pklXEDz5sT9Jfh6kycFOLv7gI4hHb9G2wdyA4QE0pwnh36K
	 kRlup6jTobbYb1AGePVKEYarwFrbDuS4/IEcekrNEQc0G+DhG/rlo0pLD9EIDa5nuRKLj
	 cfMfxRrAo3H9Fs9YH/Ok3uf/HeYl/mMMDoIUPNuaQGASeZNdVYKHjAp4qqktiPCYSCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
	b=U6p/ZEfn/qAUQWpAPbjp1qd/tv+nNugu9Z1M2pC+l4JMfGYpWcx7iMBG/0dFsyGcWJE/
	 gTVjruwnJEvJ+IroKBLe/8U70oxXvCPgrnQ/FPS4KUbhXNBX8Q1L/0AulTdRcr0GaNT2v
	 CKSNk0Q0a5DBqGN9Ek/0JZRHDPItRWo8KMWon4M2AraTH47NxeTCg+wDwDtjknHsQ+l5Z
	 3yrIOE6UR4CsCBq86JPafbu/3Ln4NhgAHZWeu9q3aYOknyjO5gVl0H4hjQAaVdo/+Bc4d
	 EiipxrSWOOCKOC6XQCmKhigKlhqy1/EbWOQsQpt/tjPcLIc4s85ngF8yXA+qKPNBJnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEZaatq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5A4606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 22:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEZaatq2
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so3176911a12.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 14:02:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508132; cv=none;
        d=google.com; s=arc-20260327;
        b=SZ06ohhhK7ePBX0DC0l+/Rt40ikgeYqf3ZxQr4Xq7IDVTGtGw+3zOvvF80ggl2LPPj
         txVHFFEAtK89cKRwEUpPqPQ7o3UqwTYyodUfUXA48jc3tM2LaN9yNHlTsXuY9K9v+LEv
         Qy2t2R747DXXi/StbMpvTxEgKcCsEZ6yV17vTzPr4x/vZJmYguwQkIWhYBnEMYLQmAcv
         UkMmK+GVf1lHEe9tfczr9l67kjkZlhBjXtFUvqij2WXfBA24+hox8nUVLJ85Ds96XKhh
         bbVkPA/PVIC/98kPdYITwrsSayys0kAR08JZbeqrlwDBpEsVjnf2URaiewATb8w0GtjI
         gZnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
        fh=+Z/CI/t26DIATtL1czIKpok0bk8guh9qiYHSR13tqpM=;
        b=VFO50DTtK/S9qc48TtYn5m2wdkd2bEchrzLU4y+YfpCbDEyR5hqoviUGLW8dllIjeP
         B1dkaZxBS0a78M4F4gWQTI5WqcKSjkGXb0V6gHqGrMkHb2v2eTzoS1vGfiAsHPPIvnWH
         dMh8VOk7g8Lrub8tgp9jOL/mhMSUDjK6iyRknpV1YO24/Rcfvuj4S4FlH8E3nRef3RSS
         IMU1fsqQzDzkq9kU+E77qkJhBHeHdlBP8rRW6OeTHenj6nfZ7WTZT5bYJiK34bWULnZA
         oUVeVA9hj1812hypaCnai+i80Vq6qGRJFxi8zk5NuCy0Be90PToLttdBXK/iOUr/vQL1
         tXlg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508132; x=1797112932; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
        b=DEZaatq27oob9XEljbpS9h3ECJ8EYlA/fXnYCU5jhk5NwuZ17JiloPpLIOA0CKvjXh
         KVo0fmvBoCC+hmqKDJyiFTBtX0KxkBg5EYPYh3Kt8NYE53Fr7Utd5edFnOo8fxLL1wfs
         51lyJibOP5bKPZQgKJenxS5PTnP3l7QN6xLXeYDtmobuTdIxJFheGOVElxpzxL8jVhlv
         YQ0VwhSf1ZX6ULfT1Cm9ijuoIgAmx4GMMVp/2F9T8A2jRIMQCPpUhL9kZwB3V25gSq1T
         f61Av79Zjp/90EhQoaDtleF4ZKENHeLxeSEVHsEKJsbQyg5UFbaSIhmkTzZmyLatUIWS
         3GeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508132; x=1797112932;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
        b=qHWjQHU1+5W5SLroKVhdjdREzzjNpEX7xuXbSwV6CKOfJsnHmkbXsQIpyPcwh0MvyM
         757h83lL+znx/Sk5AODQxAbnPah30CEnHomtokq11itYxbbGMHUHoR3P4xS9Enf6nheZ
         sB1OsbIG9/G2NO2XbP8XYsMgkNErAPmxXkQ3Sm2ddt4egjtT7OXRrgk3sqv7cmyGj48j
         UEBqUC+c38y0SNUdbE5iPAGAAjkh8T9zHMEPMwZZnl4d+/OlCX5N8M0iFCGMSA4wnzvC
         mh/k3au4A/S19yhsYIGm4Ew/BujMP4YkRU6Fzs9XE6Ea1/aBbmX8FrBLNpHWphWsDdqQ
         Gnzg==
X-Gm-Message-State: AB4q+uHxbjSH1LXX3QDv+wTYfcjcI1rTK0CZnxAWtOoemauToDsg1e+A
	hpbmblNfHWEa4vNgKAtD9+FB/gVdsYKen53X/Rdsi/uQtwWIFrIvah3cvzyeFDk2tlNzejWDsuv
	1HPnpHtKvLrtuCVPXLymcdnDBgY5rBWu0aP7gyLc=
X-Gm-Gg: AZFdTZfx/Pavzjkv2P6dZuuS08AtPlQm0hOtRTGcMzKHe9HBWCA6vKGU4KL/UBIYMBo
	Da/w1/2A3qWeW+fr9jyPTBRSuSYWYq2tCHfVI7MFqf5c2T970fQyJ1zlhIONtpeCIBVWsQl/yJw
	9q2tQLJ8Qy0yQnCinC+hTs7I9YuSg3RaOJScjVsX3+BB84kDed5EWsaDn6Tpdq6becpMh+3wCuC
	Zwnk26VoNnF5yD5O5gNKb+xy9g6+CySnYrOjOJTkMsy6hQ89gKyD6p/4JHgxrtBh57FuU06qM4i
	74UqqVlC+IS7mrqMZHDO8FSD9Wp/wk8e306fMbQaM07AW4VKB+RLlv2u8OZj5r4ANxxDDTHlJeY
	WeMm3y/utPzQVNdx4Nwlyuye+FRYJkR/0PPrE60M51c+2zlotud3174q0Xseh2DoJx2kDI25ogY
	0YT5Is6p81ApyH+gP3DW4=
X-Received: by 2002:a05:6402:1941:b0:6bb:1f5f:fe2b with SMTP id
 4fb4d7f45d1cf-6bc997f11e0mr5660362a12.2.1796508131587; Sat, 05 Dec 2026
 14:02:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205213840.62481-1-suzu1dev@gmail.com> <20261205213840.62481-2-suzu1dev@gmail.com>
 <sashiko-outbox-251930@kernel.org>
In-Reply-To: <sashiko-outbox-251930@kernel.org>
From: Hsinyi Chien <suzu1dev@gmail.com>
Date: Sun, 6 Dec 2026 06:01:34 +0800
X-Gm-Features: Aa3M54o5tu55ZfA6AOI6KshEGavVXfRRuShp0FWZTJV7b-jSn52sBez7iGczcnU
Message-ID: <CAOK8ZzC6JtaoZ1uaH+29Ypb4TUzgYZn51aqTA88ip2tbdoHdDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"

> This fixes an omission from the commit that introduced spec->no_shutup_pins
> and guarded the other shutup callbacks, leaving the headphone pin control
> writes in alc225_shutup() unguarded. Should this include:
>
>   Fixes: c0ca5eced222 ("ALSA: hda/realtek - Reduce click noise on Dell Precision 5820 headphone")

I checked, and the history is as described. c0ca5eced222 added
no_shutup_pins and guarded the write in alc282_shutup(),
alc283_shutup(), alc256_shutup() and alc_default_shutup().
alc225_shutup() already had both headphone pin control writes at
that point, and that commit only changed its final call to
alc_shutup_pins().

Before that commit, alc_fixup_no_shutup() replaced the whole shutup
callback with an empty one. Machines with this fixup and a codec
that uses alc225_shutup() did not clear the headphone pin control at
all then. Patch 1 brings that part back.

I left the tag out of v2 because I had not checked the history.

Takashi, do you want the Fixes tag on patch 1? It would send the
change to stable for machines I could not test. I can add it in a
v3, or you can add it when applying, whichever you prefer.

Hsinyi Chien
