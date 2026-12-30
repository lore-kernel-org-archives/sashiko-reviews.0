Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629542;
	b=Nivx+gvWfM6us678McWJgX1PrLY1iJZGVVc+EViAofXiPDXuVSvcP++oqkStQO91u4r1
	 KrTHE0vbZoddOzKLkB6yYweoMAv7ERsOP6GfeZjqicNG7eUZStRAJDgxX3hea0Pp2mftP
	 JV4JISgJCVlnQp5shPnXgBRZ9lIvnfnt+Pk2Q9tZ93ezMbIWhqTkl75vhUVd2IWjQMr8Z
	 sc0fMdfaI2ziuarPaBh05GA3fR+KeRTmLAJ3HINSgzLpEJySU/EtsDxG/6hjP9u6+0Itg
	 iZpHR1GqP2b5HSl4GNyWUIb8C8Ov255ot2g9eg+tC8q1qVkTNEZjyAAfk6aZt4aHUPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
	b=ssUYOoXSXSWmxkCvGReaaDbo8Z8qoWLC5vxrEkM+Jo65gA++IHJCNxGbqEx5ZzgsW8y/
	 onvaaC31Z5h2DFe/SHHceOWK4N7TYCFA/gV7QLVm6OXtDj9P53g/eidf8Z+QsNwmIIYWS
	 clYP3qSXf0GQXcNvljpWYIO6wUZu/PVJ4Z3umMnmL4v/bHSxqw+q2PR6Rr/MjZIilpbCf
	 VHSeYDFoy9BIvHeIJVS1Dr4t26Cy1hoU+klJQ++W0HWDoW7Gw2uZUaQyy3xIDZJ1PpsCT
	 0NZi+LB/z7e2YwPEb1W8J4GZTZUDYZVJrlGSU2lByy6rHOQtEfYbyIWIFUvbLeJBaKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuZp7Ezy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90222606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90222606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuZp7Ezy
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f776e574d7so69279895ad.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 03:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798629541; cv=none;
        d=google.com; s=arc-20260327;
        b=cMuzHmxQ82ukgX1xNeeC3XPbtHBYbFoAF2Z9k6K8z2Xiay3PxVchjxDX+pmdSaVl4u
         eTzRFfn2P724LnJwHYYmVAqgBVry6IaTI1Jtho3m84N7Pn81AiKzOORMYinar7hq7KSL
         BH9YSSFVbErV/q90GxBWEROfzrzkZRzIBtprfG/cCwQa6oMx2V2kmjJ+DVeW6mBYwzPi
         nTAWnj37F4KryhUwI6ct6QwvvofeAbnDsr+q7NGijFTGaTcITZGtoljOIzNkei2aeyg2
         Fq53lHYGra1AxeEcIMwUMU7gT+2Rt8y+xsZ9NoZb5T/EPerj7e2llbK0Z1b5PNESIbT/
         +Vrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        fh=ImBAtSFJx4p7+1tGaFN+HDOFTxeG4nuwV38qmIH1trc=;
        b=JHHjb9lEOrZ+uMW+fhqJvkIY19+FemyRSLFbJYvlRcYb6zTBph3E80/gLv6zUnMUew
         PaydW/JgzYtQuNOCF27EKd1PdRFiEd3Hk07iGl8ulNkmjg3/2l7MEe5TzUiGjRDZ1c0e
         JD67MaNOfZ6J9366TL/qqtxO1dgFWMWvUbS9JImiuMTuJeXhS+4zzgvhVq8+ETwY3461
         k5fCNp5a9TAJOdDko+o2LWIyg/Cj4LwRTrdFfat33XJQtGlBbfnJsGEHrxqFRCeWkuNj
         tU4vEEATA9+DrNxqjncnA5yDBX9TNLT/dXvP1lOfoMgZQxLwiIlnPgxIv8Qy+HStqnna
         3pDQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629541; x=1799234341; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        b=VuZp7EzyaPUE2cDWsh7O2JkWN7kGBH1BsT8h1rfEWLvcWIaoWnfMW8wJ8ohv0fGrnq
         Ess0pLgPs/vOsFljJXfLGRzvPCg3PBws2lrDfqZ3U+T9gU28QtandXbYcjezdfX2qt6H
         G9ef8CSCGTRbiSBl2rm8Hnv5RLkMJY3XCCAHqMgxATdRUNeaSe3oBVDHp7W0qTtJaENj
         hMrerbrXq9UG3YWG30Prd+gKR2o+DewufwZ9pLvMIdlbrQBAgS0Q+XYNA/tvQpJQn5O3
         cZb0Gnfgc+bkx0vaIIZBXcnDW9p9+On4Xx2JqnZplqrduBDuhAu3mn5mvMGvOeUbLTZo
         FWMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629541; x=1799234341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        b=ttc34rnDPePTO+PfR8W5quJ7ZS0cDltpbvg62LrBJ5bF982k15QKpZ0Sm/oh9odrfN
         ulabkCXZz9+EV/+TBJ1BfoEWQ7h/FwQSN8wlNAH9Xt3l5NVjZ80xFTBETEkejXY4kAPC
         vq6XjiLwCeaaiA+2zXxcfx9vkcpfqfZr1q3SAFUIpdUbJ/l3g260R9mJEjzvtHhJnL29
         Bd1FINclzZpZa21+72ZU/E6dCcFr5edjli8cMDmsmhuSPOXxTUhRhtwCGVsWyEkqeifm
         KYUVtn2xRRt7sb5dFO+xncyTbI7469+Ntt1wzITST3RjuQ9oB1Xkg45D4H3SJaLF4yZx
         Zk4w==
X-Gm-Message-State: AB4q+uG9vwsgRfxMkrT4WI+zbk6VPkv1/nxPd42LXivcUOQJOKuOKmqv
	bV08U3NYm3qoQmo6OczAJ0uQ2a9q4Z08C6zLXup3v/s4iqPLKVys8qyf9Cg8zmLlGWwV8bf+Ngd
	NOrjdk2NgTMfwwVJ5/kQBLbDwnlcio4Fr2elf
X-Gm-Gg: AZFdTZcxr98KF9th6HIKtO7wf3rLm/GkEPuHiRMZJ5F5lPa25iODlwL+jHYFL85dERO
	Ck2VKm2FtOAx3aYmn6y08sce5c+q9l4lqNEJEtrD7dL1SIkeTxPQ7qXzX2Mk+rpDVSO2vQRGwWj
	LV9hC6xWVRx5Kh62ocXXzN2S8uyvZ5udXLjB2yq4wMnBWAaRG0mQLrRzX+L4TnldliIRQe3qubd
	YfvIoQolNmb5x0NJzIHH4en5rsNBfKLusNh/lyEXt/2lZOzwkMcbSTMbY/GNF0xvk4AZabllBJS
	SdHWStUNlbjpV4ntJb9XIEk993/0VVlHPrEe5G0I88GTh1w9jM8kqbjHRrHCDkBlu+V1BnctVrI
	6tBTTwWiP3AyifKrPMsOEJ27/+KMl99vD4D/+Mi/Tp3tFGF0fY0Jed2e4iQMwOshvjZgp2jGxUR
	aDTSYk5joAwupJUIfo12qKJBBMA2o/ANFCNPZHCd+xitbMnkomAZu+Pso0VVacxcwSTy3afPyu2
	J4A62vCo7pagrRwzOU=
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id
 d9443c01a7336-2f772127770mr234956035ad.27.1798629540841; Wed, 30 Dec 2026
 03:19:00 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-3-phucduc.bui@gmail.com> <sashiko-outbox-292666@kernel.org>
In-Reply-To: <sashiko-outbox-292666@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 30 Dec 2026 18:18:48 +0700
X-Gm-Features: Aa3M54riKWZYkvBnu8OQXfjm-nQQCYnJzlollvISkVzcncZvPpE-jPY7Y7ZioxA
Message-ID: <CAABR9nEgetFz3zSRcQriwisoR9TpG3O+7R=fX-N+d4tkFEL+Pg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Should the Fixes tag cite ae884ae78a23 ("ASoC: es8328: Let device auto detect
> ratios in slave mode") instead of 45749c918129 ("ASoC: es8328: Support more
> sample rates")?


The Fixes tag is wrong, I will correct it to ae884ae78a23 in v2.


>
> [Severity: Medium]
> Can es8328_set_sysclk() check es8328->provider before es8328_set_dai_fmt()
> has set it?
>
> es8328->provider starts as false in es8328_probe().  During card init,
> snd_soc_card_init_pcm_runtime() runs snd_soc_link_init() before
> snd_soc_runtime_set_dai_fmt(), so simple_init_dai() calls
> es8328_set_sysclk() while es8328->provider is still false.
>
> An unsupported provider-mode sysclk then succeeds instead of returning
> -EINVAL, clears sysclk_constraints, and only fails later in
> es8328_hw_params() with "No MCLK configured".  Switching from provider to
> consumer mode also fails if set_sysclk() runs before set_dai_fmt().
>
> Storing the requested frequency and validating or updating the constraints in
> both es8328_set_sysclk() and es8328_set_dai_fmt() would avoid depending on
> callback order.

About the ordering, the sequence is:

1. Card bind: set_sysclk() may run before set_dai_fmt(), while
   provider is still false. For an unsupported rate, the new code only
   sets two pointers in the driver data to NULL, which they already
   are after probe. It writes no register. The only difference is the
   return value.

2. Still during bind, set_dai_fmt() sets provider to its final value.

3. On each playback or capture, when mclk-fs is set, set_sysclk() is
   called again with the rate for that stream. provider is valid at
   this point, so an unsupported rate returns -EINVAL in provider
   mode.

4. es8328_hw_params() then writes MCLKDIV2 and the ratio to the
   registers.

If mclk-fs is not set, step 3 does not happen. This is the case you
describe: hw_params() finds no constraints in provider mode, prints
"No MCLK configured" and returns -EINVAL before it writes any
register.

So for an unsupported rate in provider mode, the error is now reported
when the stream is configured instead of at card bind, but the codec
is never programmed with a wrong ratio.

At bind time the clock role is not known yet, so returning an error
there would also reject valid consumer mode setups. I would therefore
keep the code as it is.
