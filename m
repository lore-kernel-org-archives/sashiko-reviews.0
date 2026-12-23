Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024921;
	b=HDn+SzWcgFU4GVDZLJnI85dln7f7lFkbec2gA2Na1tRqmbkt4VQY+A/i7OWFTqhkfSar
	 GVtoDHJYwEcdWbo/T3JqCWDx2GitczC7G+YTbFvra+SdUikDS5N5kIO8fsHhzmLfP9c5g
	 qu4Z0E32u6Kyfu1822QGg4FWJ+qK32Gbn2MY1Pz8v6qcKtFawI5XFFFJTyyWYCiS+GxsT
	 6C0z6g/aGMAapDD619EWExf3zxPL5tOMl4BC77xTxT2/KReO8YbW2lkUHWTo4XiePSFgH
	 Op+1sZ/+0mLc7WoZhcCAJDzZuJ+o/6I8EbOpblOGXfVbb+yD0QrQzynhpdZ5MyhAbkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
	b=mMk9y2IDx/gBdvmS6oxaDkXiXCPL/mZOld4Oz/PwWdyFgjDzJQIY+rF/qMAjfCQ/Lj5c
	 Bb50lD3L1Vy0NZ8cl6ohcrimqbHogo4SkOPirbwp6tWNspBysm5xUvsjF/ctP/pDi1juC
	 BfF1LfaRPiM84NW9kRQyuc+Vm774I4Bx7kbmeYgvsVglMZO5D7S/rEokiZvcPr9ntpijE
	 5Zm8RJNSuZJxDjK0NLqbCMIaZbfrZ6Og78nbat96BtQ1s57A78aBizu02tqifLME80bRi
	 CW8xxTSkzK8Dq9Mlt+MKVk14zN0RYnw1hlsAvBnkRuuXTmWwNE+m2sHzLXuTLeBTZmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBu8rnin;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798B0606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 11:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBu8rnin
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so521735ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 03:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024921; cv=none;
        d=google.com; s=arc-20260327;
        b=KEeT6uX48GxB6Sg7PR9h9rJrnJWmEmVVNTlsq9p2sTagEaiVHmx0444+f3jaHCzSrf
         gdG5cbc8e56T/fsGgOayUXLcZJZ3L5ArmYzQ8ma8wQf6N04B2R6B1zQtGj7IcrT0nXf2
         dZQUb3kJh73I6M+eY2Kid1B9pf/P0fiucfrxtp1Z/BFarT6wuHxF/gVorQae9Bl4LYCy
         tlVEwv5Sazk4lhK7YZSuVgCRVUvlnkfzWnsSzFolTsp31edgzxMzBSd13BFAAf++MeAL
         nITYJ6DW72279eaoBEE/6SyWWW7By0x/pNcZwTY+2IkRPnq2c6sTz5NV74lLS+ZWDJ6g
         eEaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=WjEikSyoI2jC8cSNPK76urZ/cS5/ydKExu4WMq8qm8fndmOhD7MGOLc3OJXabrDRaQ
         cQXWQtoOK3Q1pgDIPRsOuZdqE7SNNTZtSp9ELHe5Ajt3EzdFPF5vhLA0dMm5NobBtCEI
         YeEO/VSdbtdb0nQvnOOihm7tnSQaHmlHXSoT/jxQN29Ti+UuYu3ijxAvCseRMC2uE2qi
         rLeyn5YArlS1D35sEkVzLyK/XucqmO6gPHdi/58MoggIN1cG6fIHIL42JMDDUAc1LQ5y
         Ik7HjfwjIuZQZE1W019ENpcNxo62o0d1sBDxCIGpl+2uF979wekvbywO38RYJrrTaWBP
         BltQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024921; x=1798629721; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
        b=lBu8rnin2wnMlMcw8+LaenRL96jFQVNVCanNYo4PJ+DqLZHP4IMgRgGbbtBAG21S9K
         EE/7MWbQNTjDfpeid3lyF9sYKFsdgwsVYBGDYkqdqBCeqhxzXmyqsX/rm2zE5TZk15vf
         G1R6w+zmBuezi3XOhh7wXby/utyqtn1udEAtTd1Ovt6G9hgd/mYsRSNo6/FaeQm4P52n
         tQuq7Zvjouqjrt2RS0EgpGc0bEba8YzDYscjSinWy+bw9ILDeL5RmMBo3zu4IZWLStcH
         5lT7G9GVspAdOu+VnBk+ndxlX6U4IIYMocq1ykaHekJm32nKPqIuj96ZVmhohQYCFtqB
         DyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024921; x=1798629721;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
        b=l6r7NqwVDkOdkYi2gZARhAc86cXMctnVsJ0C9Xi5MH5RAnRtzUWWGQuQ5ufnH/Dky5
         VoSrMkeJz/MCNnVbDaMQ48xjCE+K/HGYKNe1pqSqRKxI1wfM3fESdl5aDkMll/cpSzpd
         SUyRDhmA7akPNFTW0hgd3xF72OspCGwcHs2FjD3fLPa1NrLPXc3BaPfzvU8tinqkxrWa
         I5nbKejE/xfbdp836sKkJUzDHJhoOuo34BT7aQcdb8+X6c1ibMdwvTAB108Ko+/CCzeN
         2kCUs7fLPTwvPfzPtOmvcme50nqOQE2fMplM51/gVYEl3gJopsGvoqa/UsEaBHWs0yB5
         T80w==
X-Gm-Message-State: AB4q+uFVTokpxXafIbQfDo8qZU0MfLb0XxoWlGbVMxe7180N/BfxzVMi
	YPI014CXgkr9oyTs9IrP0GG7g+FnuxFYY+RhDFKVXkpNoXf+W0Z98tzJB+TIptxEXm/y5BrZAv9
	ZG/Yt88bV92AguRqTODzh0hddMxUNA0a6Nw==
X-Gm-Gg: AZFdTZeQQg5crmH+xE8uHopPPWNyz6kqzZ59WkbdDL5tfwmTsXheiyDQ5cG9wtHPMKc
	82TIujzK2gPWveGbCmrVpZQrs3yOzJbqmt1Rig64DYrF32qugW7MJPaKaW01DMo+i8fvkCilJQo
	/aukHKenRDI+oKttOslV2K9rVMoupHsFp88XwA7F4migFiM57RD+of+dt4CFtvkNE0dGGZAttT9
	TPT4vew4GTiHpFbj0Ts0oPZUS+7+Thnhltbrd8Q6ozGoEJAfidtqUsQt6THQLhtjgF+FlvD7Gem
	aJnQp7xl9BNPDroJabuYK9aUZmsooKEDMJIxb1lAwtCUfOa2jwZ6Db2fv7h39cpozRUOXiGMm6+
	zyRElhODZsN7ZvC2BBoKPRULU8qorIiNKP8Ph1d41O5OEvXNXMCAX5OWAc4p0rli+aZVyW4Qf9E
	7JA0OltDdDQnyZXJxq+AjETEM3jsQIXAJlqeYjz2SvbKv0SX2+XcHeKOewvNliqywqh1F4qlEUU
	BQ=
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id
 d9443c01a7336-2f76588b4a2mr44800095ad.11.1798024920621; Wed, 23 Dec 2026
 03:22:00 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
 <20261223053905.184995-4-phucduc.bui@gmail.com> <sashiko-outbox-285594@kernel.org>
In-Reply-To: <sashiko-outbox-285594@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 23 Dec 2026 18:21:48 +0700
X-Gm-Features: Aa3M54odxvX_DGOjr1JokbvyISQdn8tIZBq0YF2fuKZEoXTr_BgB7ry7JPo1RUw
Message-ID: <CAABR9nHx6Nx3ts2Tcs9FMEi9u__WLMJvRtkzK4=ScxmHyFoX4w@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Reading /sys/kernel/debug/regmap/<dev>/registers before the first runtime
> PM cycle calls regmap_read_debugfs() -> regmap_read() without a runtime PM
> reference, falling through to MMIO reads on volatile or uncached registers.
> An MMIO read with hclk off can hang the bus or trigger an external abort.
>

This is possible in theory, but hard to hit in practice. As far as I can
tell, the driver itself does not access the registers until the first
runtime resume, so it would need root to read the regmap debugfs file
while the sound card has never been bound. Once the card binds,
set_fmt() normally resumes the device, and the following runtime suspend
puts the regmap in cache-only mode.

> Calling regcache_cache_only(i2s->regmap, true) right after
> devm_regmap_init_mmio() would keep the regmap state aligned with hclk
> until i2s_runtime_resume() enables it.
>

Still, it is easy to avoid, so I will set cache-only mode in probe() in
v2.
