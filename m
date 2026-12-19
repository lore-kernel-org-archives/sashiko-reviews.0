Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676095;
	b=nHvYJbUX+il5xh7ImhT/qGKSnJ4WOkJVMTcsOy9ybFJARC8c90iHcvIhDFqH3TsiN2sX
	 ZskQx8WbXf2jll44C2qlYuFrZR8olQZomsQnAm9dPuXCcYIZjhouKoY8DoiZrxdiG0DOu
	 wi/eoqLwG2cb175U9MPRdHdPfKNqllbbZrfuYQ68LW2o2qf/UC2WnkgcIhXXnlZiPbWRg
	 jM9aGuFtHvSxiPCfwf8pUhcWVhQjIp77YGyEbz5ReM/FDYEtOnM9jDfMpIUISEbUyB61e
	 LHbYGEz/RIWblvStNNnIp6RLwwogRmHptutrarcnq9bkDRVBTwEX6IeP7TMN8fkesXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
	b=ewddmox770RsHKxks7DVOyHfCTq24wXnzpuYzlTHwd9S9+yd6p8WsDAO+MRdDmAd5aPN
	 mwPG5X2gqkgI9tV/tJ72hAW7W96brorAHGJr05JBVSacywtR4l7cwlBNU3YRUQ1X49q2m
	 IYxr6ApnWIP89c5BhrI3Y/wONHp3BncS63ZHcbg5Wo3eQBsyaM9EcbVjOPnJ5HEoFG1J8
	 nlx45OIljSI3DL+Sw+buEa8THYB6zKcl511yYq/eF4gzkJxh2ExsZ96N1ekD+eZTdTrcA
	 iqsvKL2yBp4QwudzkUL020hTEg461PJfe5yar+nWa49hJ8RVRUq8/v8PkVzTKugy5EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQ60i0Cg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BE3606A332
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BE3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQ60i0Cg
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c567956a12fso500792766b.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 02:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676093; cv=none;
        d=google.com; s=arc-20260327;
        b=ld1h1yNel7qrFp3wZtx3NovY43bmvCp3Ls20fjaI18wYBsJhC69+TAf/7PsCC9TfHG
         b2j1ucEGfefe8DtjfIygdobp1Lf6BZibChETjEyqrK2KTXKOP+S5zRwE74Cy6xyCr9sn
         NbAkYDxEItBkoxeOjmAnZ9KTJWcvzWShN1i/f/mg/XW7AzEhJ8zzr64m/1KxbFRRns9N
         GpSr5mHoGMRR28aq4QuAdPdXbRWJ5mYLS2czd+tooN/9e7NyY8RzJWVytxJ4F/yAixMr
         UBNEiIicAlFOvRgkTMa2Q2F2YSWKMeNWS8Uo2ZeZlVOdVAT5FwfzG54nPgeVug6Im20G
         488Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        fh=PC73ScoTiSaT7os+LQvtGkl2tgKoj6RiJxiwJ3UXa30=;
        b=qpkdJrOrbbmab0Ak2VbxHxNY7oJvhTYH7G5gSzAB8Pf2RUSY8YIAMAPv4xEfe0kjEW
         pteBuegWITx0xQ9CAJOKWlsUDt2DCAW1qpriqx1sZ6qQyMh1+b+ddK8ejUKRDM7CUATg
         4mQmwogc6yRnmi/ub+ygknDA2XD44y0SC2KFT+ofwMcNSzxqqPwp8UNbusOQNdpqehu/
         WkzpzNPOsNgERcfePiN2VDDDHcBxjaMDFfeaT1FKe/db4hGD23fXljKQDvnqROquaWeh
         Pi/0AFuDez8TId3T63M9ogRNK+TtpXq50EHwcHUTbMWXSAp5O4tVDcrhDObIG8bGQuXv
         4zGg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676093; x=1798280893; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        b=cQ60i0Cgsgab1NGEAC3PRPnK2rUiYrvQBcZOQdt9vA3m14Hqd0IC1+5KtdC+ti0xpb
         zlqe22G1edWpqQXoaDP+1GjPr2Js9RveR1R5Y6LbOrr0kqBt0V/9oWaMzUXgjsbykh9s
         xHLtW3aG9mGhRdeGAofz5T7+gSFmv+hOm8TWzrnGp2gDbbHn3yQOsVZW0Myx3V+sqC1f
         53g4cEZdfEVEErXEurYOsvoE10VW1pRVCDxawMbGsDUYupXdG9P/84Vn/AwjmdAurX2e
         AbHxDgi8vdVM++ApFvaPb6PnhluMmOrw/soFIYCuVW8af8p7oM5SpKmltd2vq9DQZtxR
         z2eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676093; x=1798280893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        b=buls6yADZjjCifPPYI/Bw7LPUYTUFf1+TrysK+UWXRmaICHFdf+Cc1VcJUpl2IXAUA
         8BlXXYSoA6UbWwf/yPTPM49de8nnmfWM+jBH+h81lt0yFSqpZZ0WCQBMRBIgpQDz1NGe
         WRqNkoDODyPDdoQFpWxUAdcJBiaKNsQsPvAKN19D0CnDHWpQy+75u5FZf21L3LlsISE7
         O0V8vLqZN007fUm7sku1k+vE0qjaTlGVlRZehxtxqgbH6txVPNMfmXM1MxiXiFraQpsC
         u6gKjbtTvrtwEoW/48ybFtUWtgab61vKc2BFJAc6E1/e2QdVWfSCvvC3U9yJfV6JrjY7
         vjbg==
X-Gm-Message-State: AB4q+uH6dQOrDtTN0O730eTnl4SJgcEYsVWoBAzUcW0IEedLw4O5FTga
	a6GSorjTOpqYYs2yqTx3kTvR1ENwzIxi5UeROtwIn7MYUQZ6d20nApsNA+p7k+TZ6VBzOddW0wo
	WjjFAJFrCllWjdGf08NUNz6kuf7BU2c8Enimgr571KgR5
X-Gm-Gg: AZFdTZdX86oPBUKGvNC+tzanRVNSEKPG+io7PV81ruVtST3OOtY7ag5a5vSWsFnrnxe
	w1XDSoDzaf07QN3HCvboVyx5I225ouXqfTaTIDMtp2hrsDP4MiUJCJRF8TNpz39eNyw0X5GI4cq
	WDN0er2FVu+X6DMlejMPv95X5jdMVWWmT6/zQZbuEQKSXav+lxlken6CYByf+mWEdLMIrOAMbVB
	ZdyPmfjioWF6D/9FLWeGwVgVZFfNGg5Cx6AOH91iyu9EjjTq1o8z/3qFVIIUxWJekYPgADd0v1S
	qozXOWdbthRikF+Q0vPVkV3lx10jKtAZj8+s555fRbTplPgP42Chp9Wz6WX4ruw+xnN4oH4ZlRH
	aBy109QPzS4g0sgjNF8//FlX3h61ihKrq/xFh53yRr5h5XCdNFIc0Wa9SHuj7uppDZN9lHWxIMy
	QATIn7pPaQ2J0y/VE3BA==
X-Received: by 2002:a17:906:c142:b0:c58:7560:6909 with SMTP id
 a640c23a62f3a-c599c20aee5mr64844466b.2.1797676093289; Sat, 19 Dec 2026
 02:28:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-2-jerrysteve1101@gmail.com> <sashiko-outbox-279325@kernel.org>
In-Reply-To: <sashiko-outbox-279325@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:28:01 +0800
X-Gm-Features: Aa3M54pnsknyRtBhOXTMDkUrfnpSskcAMGIBaTXt42_2MnRcGLl6V8wfmscmxm4
Message-ID: <CADOC9A_ZT3+s31xwVq019qj9cjSR7CDGr1UB6KQfJCe_o1jqsg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: leds: issi,is31fl32xx: convert the
 binding to yaml
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8819=E6=97=A5=E5=91=
=A8=E5=85=AD 18:07=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: leds: redundant word binding in commit subject
> --
>
> commit 90fd2141c2b71b101a5acfa4fc1f4666476fb42f
> Author: Jun Yan <jerrysteve1101@gmail.com>
>
> dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
>
> This commit converts the IS31FL32xx and Si-En SN32xx LED controller
> binding from text to DT schema YAML format, adding per-chip LED channel
> maximums and updating the datasheet links and example.
>
> > dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
>
> [Severity: Low]
> The dt-bindings: prefix already indicates this patch touches a binding,
> so repeating "binding" in the subject is redundant.  Could this be
> shortened to "dt-bindings: leds: issi,is31fl32xx: convert to DT schema"
> or "dt-bindings: leds: issi,is31fl32xx: convert to yaml"?
>

OK, I'll fix this in v2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095622.11=
2833-1-jerrysteve1101@gmail.com?part=3D1
