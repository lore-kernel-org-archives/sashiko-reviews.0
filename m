Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215202;
	b=cnX7Og2RnGxI1VIY0w6r0E03yFi2jgkm435d21pP+B+5Y5amvZXegjHhVjm3PdvYeVjl
	 BJ3sD+RRRWkfqrkgdpkw3uGzmdhUPIOrgj5ENMbvAKoVs5a+NlhQx0YdBRqkjIjHwxj1l
	 rqzareQwnPsGgaU+6TXFsletid3yqYIgeuADZuUjMemLICxtvOExLHaMBKc4EWPwB4Pvc
	 f4vRvVhg1qc3wsKAXEIS267Tfi7ECCo1PhFoc+/Y3PFhE/7P/+0wb9HbU1dpY1KIs7Chc
	 srmCYwRtWYNA9viyu65G1VyXWvY1gUg+EWc2eoRVjEyWWW9gllTr4MjufqQn4yCM8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
	b=3Vz/kSp8suQvri2xqMmxebvazH/rv3DrWlHOy/1C4jEw3uk/dASrYLPwd++XKQ6C/Q2c
	 Ax9vWc+N4KdQVtZrrvoHcULBdOal1fRGn2CXfWvooT38/KOv7oAJgJ7B5t6xdbClt4Qjh
	 aDgFKIQkVrjkhSVwulJg83I0QrYLHGAvb6r8YsPbeVKKeFTmTHCYkeNs9KNy1yFLnjP3s
	 B8hWk/FjXm1LI5S7L5I6ytUpQO0qLBYLyhkuAh9cHJ80HZy2OVU1Lp+raLMPgKf0EVA7U
	 7HrkVOAw2Q6h9KNFnDkRXh30Zvrah0DWwo1yas2xMLCCzxoGqczlPUEU68o8jrtN6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKJhQ7Ec;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76CE606A329
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 12:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKJhQ7Ec
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso4862895a91.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 04:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215201; x=1796820001; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=gKJhQ7EcpfEFyJaTDwTEjImV6VfbXLvS46mLHDrYzByFcHchYGlSeqF1T5eOn6fTSY
         DXbm18xXP1nqcK6p0NY55dRZKP8/o6Gd6e+CiTyvsFCFycxtwagwFuiMbapkwJzsSC/T
         NvdBReu+fP7eFNMcph1nk9VfcygXGdxyEc9KiUKQFRuIK5mT0LNlHpnCwLOPskrA/jSi
         JEofI4DiWW/UOfxkHHqVAkv6xdQz9cC2o57Sel8O+WUNOwNOhh7vao6indcsnUwZGPDo
         rwjhhymOoyMVdcApFLMn+Ez9gaQxv1At+FtztOwCDfT0fPHGuFfCEUm88C2DyH5jv1h6
         QTrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215201; x=1796820001;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=uFaFCpzR3te2asVl76k4TtgunsYfq7MepGhUW9H9ezFJDZwtFhVXX49IMh5n3s4PWa
         Aw6H+zdNqrIp+x5qU2pUzSfRqynjU9gEQhou/oteKkQb4E3DxAUrTJ6iqcUWecMAhnz4
         lg8y0pvDzbimxqOvJ9i7pV81tUlOznWBU6Y1v1f7tb+huSFCHyipyBHRYBd1zGpLh3qj
         J97jr75ZGbJF1CjUw8nh7HjjVnbFA/YewMjGYy04jiTDpN+eyqmHmi9lRYRLsahMqxDm
         GM8+YnSmAw+1v8v9Ug3F/S1YZe35O8SGcvjkP9IPCct8Y3/E5iZfVxtgiHTWtzEeTwaZ
         RPNQ==
X-Forwarded-Encrypted: i=1; AL+hErGZpIbPpJdSG2S4s/WvuuIlSXGFJvbGuML+3ehoMejtsSW7KjpUGF5HYn36T6s4Rl6HmuW0R4T4ouBU/dczqjo=@lists.linux.dev
X-Gm-Message-State: APuU4Z8rNZfg+fTONBrnlKIw24fAi2FJedjGhT/cAmBF7uvzcppyCtz9
	6xjv2OmVabDX1H/M2PdcZUt9GYtBjd5YozbAA+d5FcKP/zsVFFD+2Pej
X-Gm-Gg: AZFdTZdEzxhvHNzS2s45iPR/ogDkTljYrKBwVaHcp0MZtcpWtphIewGr2+vt20YyI1g
	Cg6/l7fSm05neB8Ak0WcR8x8zJ+cU/OSATAhNVrHRAAkki2BU4PnOujcuRIYVQf041ewlTBAQeA
	CEcxz8GHcsK4g3X/kVT7WtrBNsDtNRuO6wyyYEEEfc35gwhd0j8UfcXE6uCx+1Z9oI2z7b3EvU0
	DRt83bRbebyVtiGqe8fyd2mycfZo0Pho6GrABDeAQajbxc8FTgEskycVuV4V7MY7wJGqiFhDgSX
	8SAm4e72TX9sSNZrMxd+xCWn4QrfRhvpXkpUqfK5/lWKYCZ7kgtEYd1eWnGunUV3HbFN7AgMvjf
	LhMqJvVIzzDHlKMERK8I8/9pzAl4362wVVbEsOKuVc48OPO2nlCxKokh742+Ee1fN7xTvQMGJ9u
	/tcdLCVyyjgj+aywJF/2H+3c2RYWwuWJ+pKYj99J/DFRoJSTcc71m0zLEXhsdzGgFmRGmTBkheU
	vysuLE7PVzfggo5boj3BG8ONKC2Smc73bwky+1hpt+YGR/mTkQCw0UmHJdhXCgMkTC3gM/UBrIy
	g3wP63cSTsLPLIBV8q3I93TkNG5BVqoKwtk=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr43192692a91.59.1796215201165;
        Wed, 02 Dec 2026 04:40:01 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65548156a91.15.2026.12.02.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:40:00 -0800 (PST)
Date: Wed, 02 Dec 2026 20:39:56 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, sashiko-reviews@lists.linux.dev,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Thomas,

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	ret = drm_mode_config_create_initial_state(drm);
[...]
> > +	ret = drm_vblank_init(drm, drm->mode_config.num_crtc);

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

[...]

In v2 you suggested calling drm_vblank_init() after the mode config
reset [1], and v4 still has that order.

Although the race Sashiko describes won't happen, I checked the code
and this order does skip drm_crtc_vblank_reset(): the reset runs only
if drm_dev_has_vblank(), which is false until drm_vblank_init() is
called.

So before the first modeset, a vblank wait reaches the driver's
enable_vblank(), and only a check in the driver rejects it. With
drm_vblank_init() first, the core rejects it.

I tend to agree with Sashiko and swap the two calls in v5. What do you
think?

[1] https://lore.kernel.org/dri-devel/f0b2beb9-d0ad-4870-812a-fef530a964c3@suse.de/

Cody
