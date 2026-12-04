Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355251;
	b=JRT0Btp9WBrOdEUBDdW4sJeQk0RuDTdD7qAT1kKoO1GcZxdrOnei+DkxTJggrM05H2b2
	 HRfI12dwa0XD8AiLlHdCDELLCmxgkW8gn8lWD4Fq5BHgX9yDz5HYv3ojgpfrsEoA9WVn9
	 0nToUsMvj5S6TWIYrJ0cv/F9cfSJhfP5X5C77TuUWXHgDsz/k6ddAm5Q37z2M2KkyeHLB
	 cAT64Yzzqeq1Lxfp3CYorYV0rQV9xfYbRhwsNU2os3bPY4uIttooZ/ddGEM1YA9FOPic1
	 0o2IFLUwfqSuxe2j6ylnd0iEX9wP3+faRbLuugLkW85DS9LgamoxoSmxsfyI0+QBxKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
	b=eQZ2oOH2CrUBv7lfpA2+N+wb3pdzELApmnp/h5T5BvR6rShHOyGMnJVk5KzK66Vd0GDx
	 fyN+3IzlpWDO3Z9Job2daaG1KshMgD/Zyvwi49eU3Olf2XmBZqJjAl59DxQj4h78VwrU1
	 2PEdPh8wNDjq32xBrbLugQA4xk3OO4Patk41DLzVZaRFwY+5F92pTLrTQrNptgU06xWKz
	 FmgFDPDwI2iySU4K4mibKJ+b9GDXfxT5OMSE99YPVBfjIR2rF4jHKU4CB+TuHRVTDn0WZ
	 NdBpq9GImQ2pIDPPh5hcF51O7ADcYGa6eYzSvyC101Kews0JOTMTLBlMfBH36rIVg5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6XDp2N2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA627606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 03:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA627606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6XDp2N2
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so282976b3a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 19:34:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355250; cv=none;
        d=google.com; s=arc-20260327;
        b=Mu6HrgqCLm5RMrEO4y60ZiMOpyJbwALgiXAdOeZXFUjxOAcA0xNNrdWccczIXEOHx/
         woUJWkWocVmiPwNuPtMzDa3SoW7zK9GTE8voyi3RXhoYqaBxxumlqgfooqKFwnQLscdU
         bshoDyfoth7TxQKRZaRUdggw078lTsHLTIUcIGMHVVsqZ2KGnYCH+jIoQoEqteX2I5f5
         G9K60zcgoWMkkDUhDBUtUXaxAu5/GA0zcSj5M4pdkZuQGVeEz6Oh7fYq1PYPe5r/vxRC
         OXSZ+2/AVBtZyiDTT9bXDxcWuOqkxH08R+vDs/svQzidcs2DWvkK/lRF0wMERxFGmR+O
         VHWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=MrGwY/eis0VrF3vf38eNo/GXevRlBTlZCJ7vOPTEVhTcFrdctjFcnxb9plZVjUsUuh
         IZR9yL33Tjs+ThMNwHSWSCVYwy/LgRGpkkuLW4Zkmcs0XKCGv1olrYMqxWjThi1y+Ofh
         1pxQWRcGniFfUazYXljTXvBBc3M5RisgM8FD0d/6f6kqiAGI1PmblhBMbdYpFNgJwe1i
         gR3wGmrdp1tcCsWPvO7xjU8IpqasphATtWNBW+oT7T27rCnnd/Jv2TN1H2FAcyhyhAoR
         LDYQdrEDuDGQ/jt4mfK8SG2PABkQ1hImbG8yYGyjiPIrBv2+lOe2Pn8yCjJ0g+WslsLd
         v8gA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355250; x=1796960050; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
        b=c6XDp2N2ssdHiwuLgYce9GW1S8Go91DYKVlbOEVv+pS8CQmQtBHBRU4SMR8GjoMwyw
         V2q7HT6ZcNQQxcmNcDKwXM4wX2kEezL589T9NpaEZrHcqieLiQ7UqrZ4Mm3BA9z9C6OO
         W+stWOB6eaxCD9Yd7ULwo9dGgKVpaKQhyJ4XsHHTilqWClYwdDS0Z0ykFVZQIkt8uRew
         08Iy1UFMm+SoXyTD2Eh1D7uFs9aMl7pGpM8sMSCKz/lBuDO4WoRRJXbdM/m6S+eMiGsq
         Qu5voheqKnxprc34fY3B9Nqw7tc7OynNE8gk9r71hVpFzvDMzfD0RuZdZwh4AJ3Vq12H
         y5PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355250; x=1796960050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
        b=q3Z1FCyyJ9+trQT4/XmiDj3iV9yUx4h3qUOO5vn2MyLdYuWuf1FIuLQUdKdT/gpa6H
         t6w0LZWqXQSeDJkXQbJ2uxGlVWZYuHv2rfaLvkYEe+O3mBrYv4vKn+LqQKQ8YNDMs8Wg
         yVO7qYjiwPprbLsiUloFfWHa4Oj5kLVqcNwYYqs0BzRows0QY81PMY3f/P0AbZ70unOr
         q4G9uTeJYdlf0kQtn0GKZVlkLARTs4fWPk1jyG/8cJeaSM3P2RuHrW2DcsADCuZxBSCr
         3mGLssYrRz48SIWoOt7UXOi4ffDgyq8POSc1vktul8+aYIX1xuaiL/1+apxPc6/PSJ0Y
         VhPQ==
X-Gm-Message-State: APuU4Z+1aq1e3Ya1Q+medyDviyOFN1fqFaSUSE+Br+/Bxe/j1H46WRFy
	ppxhu8is3yJKu8rDS6yF/UvbU44fWyeS4gGrfnrUH5Ew21VzPiN0KOrkxBXh+vwug9jg6RN+PlQ
	v2vjoy+zC4V+NxPeR4pQX/LH8ivFcI1QriAY/
X-Gm-Gg: AZFdTZed6NrkHAjJQk6zWPPfo/TxqGlPrdZ5NaWIrxKEBFrOZCIzSI+DZEdvrBPYUJr
	Jv3c3hSgwlgMkasIgpxeIGlG8C15POpppUDeozbrwLk3oOTDWv/YYs6MhJvYGKr16hofUZ6EPB7
	ScJYIdS2eB4tu450hnKUqW+p9uzm6LAcsy2quupDSp62xSulfSPnzqpBbsRdDZD0G7XmKHWQ6e6
	LPf1sOEV8CRoHoh2ik0SX1T/UJIC7LZO1a7Rk3cPF/igo9Yk2MdazM8HLwLe6v+2rZYS8kQ/asd
	SdsIDfAzqGIIOsTUjotObHDu1fXTi476m1eTGqqPguQtoaq346aR6kOJth+5HLdypEcJkS1A/qy
	P9lDg4GnG8ftreXYDwInlzcc/GoCYtrYq6cxBViJ0a3DnDdSAzOdp6CfSIlh5O/ar3ROc9E0bUN
	NtjK3b9fhpqQZF9IpntZD7zpwWUeCd94fKcD8c3JYGQrJ+DPTf
X-Received: by 2002:a05:6a00:3d12:b0:898:e7e7:c0df with SMTP id
 d2e1a72fcca58-8de2e6c8fadmr715122b3a.45.1796355249945; Thu, 03 Dec 2026
 19:34:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203094558.26423-1-phucduc.bui@gmail.com> <20261203094558.26423-2-phucduc.bui@gmail.com>
 <sashiko-outbox-247519@kernel.org>
In-Reply-To: <sashiko-outbox-247519@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 4 Dec 2026 10:33:58 +0700
X-Gm-Features: Aa3M54oRArhpqakDQSNfD0JDSk6ntGqTgqXqnWkT0dV7eGFigsl-BcjNKlmt2aU
Message-ID: <CAABR9nG=tg-bFozjAaDPnZZbt_4Dss8P9Q20ZQWeqZbZeCJogA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ASoC: amd: ps: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: amd: ps: runtime PM suspended before component
>   unregistration

Thanks for the review, you're right.

In v2 I will move the runtime PM setup and devm_pm_runtime_enable()
before devm_snd_soc_register_component() in both acp63_pdm_audio_probe()
and acp63_sdw_platform_probe(), so the component is unregistered before
runtime PM is disabled.

No interrupt restore is needed in probe here: acp63_pdm_suspend() only
clears the PDM mask in ACP_EXTERNAL_INTR_CNTL, which acp63_pdm_dma_open()
sets again.
