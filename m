Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058498;
	b=rL9DwigTedtA4RyJnJADgM/6su/49wCGKlV492I9isk+g2g5Co/W9KoZJU9/zifKOj0N
	 8aykUSQVMdllaEDiBD7iea34h1IkulEXPe6b5SVjQJ+0SltgmhurTKSTyyW2dy0LJFKhz
	 PrDtchQRiaLlihwaerXoDxCKvSBoTdTiT2iglNStwPtAXo7awLV/aqjAx5a6Yx7LVO97v
	 Y1B4JCgHJJx+aEBotmJYtAJwxVktfj7JapKDIhf/MUCznAio7GPA0rPPybHyCgBUQr2Xr
	 VdRcIpmBXDM+q5DCiAmWp5ejwlQmkWeLE1eTUOYFlM8yo6vIDnFLy12dc5J409uKKpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
	b=QYdl9yxYimqqoyPjbJtPud0qqZS/ZYHkGrtpWAQ3Lgvldb3JX1uYQ1yL3WHoSHdMb8a1
	 PArmnxih1JIL1T8yeNEGOE/vxmQaRfMJJwSv7GRHXynpAtaMagY8Xrp6YCMpmgY+O44XQ
	 WTtkAuSJvGt7wFcIacFFdS9+qGXsS53zCTcQT+BfmIg8vKW9fEcBw+bhQFaaaye1DsvmJ
	 /oZOMy2dKYCQjmcxSl1dX8Ihw67zpc2COtPI6hPQtgQYfb3tbMUGGQ1G0SbhKM92hBDUn
	 VKfxOcBDWNEYPO/2/te7V2dRGVKYoQ0I2Q3bRnvXli7GgCfjso+j51NK/bFUombEbvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3f8Ob0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5E5606A338
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 20:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5E5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3f8Ob0u
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820c83584cso2054754d50.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 12:41:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798058497; cv=none;
        d=google.com; s=arc-20260327;
        b=MF1CZC7mAvvx2vB5ZYJFUQ1b4itdafnNwTHar0cx5TMAGJkQZ+ydvs/C0RPV0/u0Fm
         aKPwcJ753Ig5zftPWj39jdh71fc7rBpr+WtlcqbSUQTlCzf5HFeCSps5LlALTGTcBJTO
         VA/ie/EGoFV+IdBudawK7Y8Zh3nIPUYNon+pbwZ+em9NGx+FyYgaa1YcpNpDq+yIPIcP
         MV+81pEJ2NQxQrOjmkZdFNFf9NCYTOlSXiQgn2NeI3SsI3jfpf/z9vdNGj67jQcCFrzL
         SxjYo/zxUwKGQCpHqSMaGW0PxQ6fgoMagT8BMANG+KSAFEOvRCSxKxsWbvBrpaswo9FN
         J7GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=TBmKvZV4LFP1swyb6jcmXof3tRXLntEI20pAdrlv3cZGtuTUidlem0aCCbP0R6rzl/
         I9fJpKNFFo+p31gnURCnnR+ux+PB0ehEpwD8kA5edli7WMbnGXmrGeZovs97+iUpW//s
         i5G4R67IPTjZcFVAbkBda4jbpQuzLkFcfaXiTTJdjTPt7R8eI0x9NH2ajCPqH+vng0v8
         r1GeEs1kTGNtC8cEk/vqUlKaBsD2cnOalrLiYhH2L0/0TwqpZKozCwBQl1RRN1kFk4A1
         /BJk/m/AR56AwxdNUDf67qBtZXkZOx3PKDpQVcWhVdIzDC9aflWxuD3EAJgQvUNOf0Ns
         47WQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798058497; x=1798663297; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        b=A3f8Ob0uuzQ9S1hRbKsuHVR3V/oYZSst9gh6U0fVQ+EBS/APs4U/dcVdAR6tC/S0BB
         H/usUURAlWOd/pgf27cUD7j7/ofXkCvx5N80+ICLRB+lSkb+dOlIbBuIl2+D7gmruTrp
         Hla5gQ51vJNJ4t8DTzuX3TlbFcoCX+zyp/OrXqqaWZCrjvqtrjuYiGLLLJhhuk9OFpzi
         zBdIi0BIup5KN8akf3AsSSkFrqSbu+cGOVjgpuztyGuaTHwby+VEs0rbEs7jUbLyI+xo
         cxXFhmSWr1s9FgGy8N7KSMeT7+jT5Hb5k2BZodv8oZcYCeXEBZmLOhHKk59v1vFxMIkd
         taeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058497; x=1798663297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        b=XsH/E4P1ceD7TDevj4XEbgvaJSJ43jwFREOks1kKkpA5ewK2WOv0uQvfos2ph7qsar
         pYOxpYebDbfYIdvEvxHAvwEffE3xM5dup6g/+oP5NkgQBtHGGUPe6ozuvdk40cfuBI/C
         XkyI85CXEC7/Mm2wzsgS98N8xgowRTPCMeDLjN8G6gaIoOIg1Yg2vPSzgXiLkkmG8VBd
         OFvdZF65wLLiBnHEvej1YJr8rpt/x6fTVVLvMk+LmifrXTHvYtzf3JhiO1zo495AvoGN
         p/2xISesiAIKxMLnK52u6aXzLMmf3iMYo0APgPTU2TyQM1RS8BegOXVkmB7fHt4qeuhM
         YC6A==
X-Gm-Message-State: AB4q+uG7fTR8lEjYKW7YDIw5d08o6ZAPIRensL147FD9uYJuLbP+a8Qg
	Co6pyMN+ZLxWYjJYs42VRE5uY35p8vucAKytaqkU55+fMGemc563CNaX8LCkYb4LHP1W4HTktvd
	/aiFGk981ot6AfQRYILhmzzhzYM8eXHx0XBWOg3iscQ==
X-Gm-Gg: AZFdTZd/K4isO7Pl5wOeHItSQyfBEuoXBDysWwy1bW93WIYka/tH8BbROshqVCZ9jGO
	2A3igHQxdVPLPZ5HWqAbjyjJSdM9cJfx78QDORjJ0we09L9CzQqQ2o/jI0TZY4Jb8MZm8oJV61O
	EcpFny5xPi4cA4PX2++EjNFH8WAxk0YGf1uT3P6XyLVXQ3AlbTO4q8rS9ga0go20gpVRHDe6EPe
	w1n+cMjRPZocMSRbc97lqGL34+WaIdUZXoewQ7+d97Xu6u6umHrQvn1I24hBs4o1vHqcizfbgGQ
	X8rDPJLjtWuLSBAQNdR5vn3u0f4X3gQtb64VoOiqfbEaBVGq565Qc7ZvuRxypeRVCXEEQ2N/eaU
	3nX3ZmQvNJgPk4GrmS/jptAmdqnNzgtpt7gqSl8SuY2cBUnor/8tzNlS37b2tVQbKThG8Y8FgMp
	o7JuVRlv/BPYyk8YSDZ4f/jERLc5wfXsS2ty02dABUdAskRbSi4KStDbFRUjSWKde2ZVctVwKjG
	d0=
X-Received: by 2002:a05:690e:4814:b0:680:98f4:7a75 with SMTP id
 956f58d0204a3-6820eb1d9c0mr1451380d50.26.1798058496857; Wed, 23 Dec 2026
 12:41:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223203117.1652562-1-robimarko@gmail.com> <20261223203117.1652562-4-robimarko@gmail.com>
 <sashiko-outbox-286579@kernel.org>
In-Reply-To: <sashiko-outbox-286579@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 23 Dec 2026 21:41:25 +0100
X-Gm-Features: Aa3M54qzVELXSaTfVKzFUynW1Ry_XWXTPzdlqhCECR57rnohPBMctZlaLslBlMg
Message-ID: <CAOX2RU4pWfkH=fY_GTSa=kjEbYtS-E76xy5TwMqYG_QAO+Nnwg@mail.gmail.com>
Subject: Re: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 at 21:40, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] cpufreq: qcom: mandatory cpr pd_names breaks IPQ8074
>   qcom_cpufreq_probe()
> --
>
> commit 600ff3ac17433ddfc179a8276b693d2f77876f03
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
>
> This commit adds the "cpr" power domain name to match_data_ipq8074 so
> qcom_cpufreq_probe() attaches the CPR power domain when setting up
> IPQ8074 CPU OPPs.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 3f933a4345262..74abb3f47081a 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_d=
ata_ipq8064 =3D {
> >
> >  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
> >       .get_version =3D qcom_cpufreq_ipq8074_name_version,
> > +     .pd_names =3D (const char *[]) { "cpr" },
> > +     .num_pd_names =3D 1,
> >  };
> >
> >  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv,=
 unsigned int cpu)
>
> [Severity: Medium]
> Does setting pd_names unconditionally break qcom_cpufreq_probe() on
> existing IPQ8074 DTBs that do not declare a "cpr" power domain?

No upstream IPQ8074 tree has CPUFreq support of any kind, so there is
no regression.

Regards,
Robert

>
> IPQ8074 support in 0b9cd949136f ("cpufreq: qcom-nvmem: add support for
> IPQ8074") did not require power domains.  With pd_names set,
> qcom_cpufreq_probe() calls dev_pm_domain_attach_list(), which returns
> -ENODEV when genpd_dev_pm_attach_by_name() finds no "cpr" entry.
>
> Probe then aborts without registering cpufreq-dt.  Because qcom,ipq8074
> is in cpufreq-dt-platdev's blocklist[], there is no fallback and CPU
> frequency scaling stops working.
>
> Checking whether the CPU DT node declares the "cpr" power domain before
> attaching it (while still propagating errors such as -EPROBE_DEFER when
> it is present) would keep older DTBs working.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.16=
52562-1-robimarko@gmail.com?part=3D3
