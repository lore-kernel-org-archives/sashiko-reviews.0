Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965705;
	b=4as+JCrS+lX1n/wHipieIbvPz1heX8cxvn12D6wAVOEHs1lU3BaJHNAX8mDVrj+wxOAc
	 72CIGZeMCyapiXUwfCr/M/QiNTUWgBYXskmkAgLfX/219Hk65J0nVeb7tbz+lBl8mx01r
	 /ueq76wV7qscbhSgkLSwoXO4ERp0FUJHuXh9aa0V388AirkZlVyXglWrBiGtnPvxKsFtm
	 APVAnFNY2x+vX5m3YRHbKKuxnMV77k7U0SlVkkAwE17CjNQS1kVucISxfllD0D+5XLt1P
	 TPFkqeYQJQYQ4u+ugLd02ldufQmKsDyTLv0HHjUYiuEuEFxQR/zYIm0GfgNCuTO310g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
	b=4NH8JwINoU3OMwJgmBRlpGqjC1a9L6hVN5C6t7vLHCxwHsq3RhkNDocv9ifgWWN6dO5w
	 wkMI6hUvm3T3QbVQgzP522Iz000qZdyTeZnAGrDtigXLmBAd09Set7+sDU5k6hVdoYwB5
	 FLs2Ay8muz/1vh9W5JwzoQG1X03oFtkYfuK/ZSYOt+96E4jqyGjSTCx+Mtl/8UGuctkcS
	 iTFBf9+QXgFJllGHpb5jcBtdRonnmP8evjHOTFiHKDdLMQeP7of5WwlGefqnLbsmPR8h9
	 9CjtDP6ylPFX75i1pNaVgMmC/4n9X8dIBLGq84HYlDRUaKgvpZ5q6tnuhOT6CJ5BSlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dmc5BHa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EA3606A330
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EA3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dmc5BHa
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0634667aaso1369425ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:08:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796965704; cv=none;
        d=google.com; s=arc-20260327;
        b=PJNMMetj16oXDh9iWFQhI73HkG/z1PY0GPs8DWN2mHcmR1Ep09C462viuRRLRgwgg4
         d/BgQO758d4t/USLL+h9/zTbn54zAKa5KSu9GpO23tz1jbjrzafpMmapj/AOgu3MbOnG
         R7koQWAC6sDNaJLtonUV4ZKIgHnX7aRJWZnCJt+P+ScNRh4Vg0ucmD2xuNHGgc8uVCyR
         SzgNy7y3qqddv+9lErx+MrlfdXSUo95UG9EeaUgY+Ixcitj20qCx1PQs9eWje0wAgCvQ
         VOU06ReHZvaUBc4WHiCc29Pubb1X9jOIix0g8CVvwFmxiQgwtIva8RbnJnYuFtabUGWv
         imgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=kti+iDnolWm+ZHrqFOKD9gqs3G6iqTj/So/f0yqDfETPOqfNYgbxzNfqSOGUQvtawQ
         yZQ3tJVn6M9/RpOljB2JjZ8DvGOXn+AIt1SRla0zOhw9zAooav5s8dJ1kv3cplvMyGH1
         xMJ5JP159/qkF9cUt9loyBj4kP+TYxvjTUwmN61Pl4ThFwKh3l8L65ijfqG8rX0bPt7W
         T+oeajgMfpQr5WFAWYy+9413y7MF2NzoYSio/oAlpWyh2Tm7HHPDLxNZgUi3t5H8OB8m
         4f4FdaosmXs5FUnQy2Y/AGS+G5cy9IchuWWFgiUcnK51bT26Lu4Cw5ADKiBjMnr+JdEj
         CkxQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965704; x=1797570504; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
        b=0dmc5BHae5eY6xjMLFiQFefvfxKLz/bRpSMCCvBQUTXheUAQ1M27yHS7UOMLRm78lD
         uj15cMmQOj9/3HkPMgO6Dz+3vzxFq6QLR5c4j+elPJgLnw0VJm26vP8bmATFuadXR0IB
         qK2/r/QkQ2BZEn0AHxLFkoYJe9Xu+3JYRfU316I1m5U21xGc5Wh0+ZHM1sMG8LQCxnTe
         aUDAS+tKxS+q9U4u0i4ggvrbLNNxszwcocLwtt+AOQTZlBmbY7y7Giqt9GGqVujXH2Tt
         2vXYOBnbPmfP9KSaDN3zGR/tkeFt/rnATFE+H99H1Vbv08qCB1dyprDiVjVcOWPRWb5d
         trng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965704; x=1797570504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
        b=pNnJtuhXn5+pceH5QiRSHYy4hqwQSjmj9jrH4Lkvd4GhuQTH/pLMieR0uWEadH58Cm
         +GOQ1UfQXEr7S+6/Xb/3AFqTAnrpga/kHr5MAN1nkfVoDIxwCo9kgTWFf1Pzm95yNUO4
         I6FP1j129/XLlzmq31VXMrLiO6ewR2EujMExgg9BkZ58OW09y3oJKj8MJswULb680RSr
         BZbveptK1bgEguCZoVSAZJTEr6ltVCpYaznLTJHlLUb/WdMviinBqe/dMbtXCscUKF72
         erHq5TSCcvYnfds00NN8QCDiW4PJWOo/ju0o0h8e3j98HtF8WjnjI8vjdpBT8+i3+wEM
         j6dQ==
X-Gm-Message-State: AB4q+uHgRLWcZYczHe0WF1tZ2spSNvZ4hDA9wVes5oPS6kCu/hwtsKUP
	6X8k6g/awlmQA4alaYTd0mkxl+jbl2RQ3WRPe3E/92LfLNtOHCjG3DglZD6u39JlzS7Jbpt5JTn
	Rh+VHHfeEueu0dEChLxJGhc22+OYRzCynNw==
X-Gm-Gg: AZFdTZdmfuRNLRhDCgPFAsHhHWko2Fp4RWRHUllPDr+3woQPboa7wY744V+Qh89pp9f
	dQb4BaVoS+AjlAk2BE59D2LKgA0Krg0CcPNluABOnIy3/rp7dbv5TGf3+MFMGnDGKyQL3+NNGoQ
	asNWvlFLP/cQMg+TVz2r/kkveZNy7BpV51ub6t37qWRXvu34UWpj1E46dEJPQ1E3RNabS76d1yM
	KgT43G1zTPJUL4KewDX4Zl8O0fis6phDDuOuHpsxTy3BwbT5NTiUIV/+MszfRl2Bct3y1160wzl
	nAlSCAH7wcXVpknvIyp68czf+cKcQzqnZl5YNAxGzTIlTkuxQsAyy4Pqn2xUn2QugZalzJvnflX
	5U59yzvVR/UvwlnPk45f7+IWH1HGwAwurmDKi+8AJ4mJh4qu5Hphsy7ndMf9zPjr2Nl8+b2K/SO
	+RM2FEFQRZAzD/LGXtWDJBHSkzfT9a+a5yDkGeK/Qn8bycdfLIQA==
X-Received: by 2002:a17:902:e848:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f486bcc5d4mr1798845ad.42.1796965704285; Thu, 10 Dec 2026
 21:08:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209133851.1244-1-phucduc.bui@gmail.com> <20261209133851.1244-4-phucduc.bui@gmail.com>
 <sashiko-outbox-258856@kernel.org>
In-Reply-To: <sashiko-outbox-258856@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 12:08:12 +0700
X-Gm-Features: Aa3M54oflC4Ki2KvfKET5O40H8xpw8Kji-mL4UA3hcWBvZ7bC7trztud_-EJN5k
Message-ID: <CAABR9nFQt6KfoQuPS24_xm+v5yvFQrrvLriuw4byaoPmEraA8g@mail.gmail.com>
Subject: Re: [PATCH v3 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> [Severity: Medium]
> Can calling fsl_micfil_runtime_suspend() here double disable micfil->mclk
> and gate clocks while the ASoC component and shared IRQs are still active?
>
>
> Commit "ASoC: fsl_micfil: Use devm_pm_runtime_enable()" later fixes the
> component and PCM teardown order, though this patch still breaks
> bisection and standalone backports.
>

This issue is already addressed by patch 5 "ASoC: fsl_micfil: Use
devm_pm_runtime_enable()",
so I will fold this fix into patch 5.
