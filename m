Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988250;
	b=gNBDmwiwLzWJxiSbKFLqDZhREf4eL5G7LxH25mCD3DeYdgZFhipNQ519Dnuv1qci7Es0
	 ZUksN3k8jq+QaTlZAPu3G1yLZjcfYts1Iv8HZuqT9/aKasyHg8YunYqyaQgIbqlCjqpsI
	 qqtufcsPlJUwx4rt20A/1e0DRB9jZMOj6Tv3lgFifdLxAR9jiynPo5lQMN5orJKPAlWBo
	 zpvoS5KpQBErBO2+WHeK3dTu1ZweksChdsaNelj0ZL5vE0zukLmtyCbzg+zYrd/kkRuRc
	 cYr9bs7uWE+OnkYi/62cslLazpjqSYLC1z0fgu5ipi9bN2mTKlc9Cw9anC26CMxoY9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
	b=Q1Ax+CPtA1zG2mG3ZrRaQeEcURO374lgeHakas5pGjQ7UB66cvmx2Hv47XG/b+Puic7g
	 DAdvdpq+MSEl8HNZoh0HzZKNiDBDgd853/Elo8ymfuJGIvjPtVMNHeqFFb8czkoIh9GeB
	 wdS66XHRJPYcaA8TIsC0oSBA++uWNm97Rc/3JXfYy5330/RbgccyANBnr0BRE6p+42tUy
	 MypWa5vJjpcU3FpXgYGJCIY1dSdqWFAeWm8isVUbL49T6/nT+Cv7/cbgBW71tmEm5c5Ot
	 1EGhD6oiCzK/RXwk/X18um+9hma4UvUcNh/HrGdH9sjAXKISG56gNmlw1lmmpSt7Uig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=l9wfbnk0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89812606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89812606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=l9wfbnk0
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a192844so89036866b.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:24:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988249; cv=none;
        d=google.com; s=arc-20260327;
        b=bi3l3cVi+kcIa837nFCf/VcIMoiXCbJo4TZ+tkWZL9lxJHbAA/h7Pd88+nFYGJN5W9
         Rsn/RpigjI8PI2V062iWaN9bnRt/ApCJPOW8cUqZTK0EOnlsbH58fMwOwwDHfOGePkEh
         SxmEVc123osM9/Q1hv2DSIeUA320CU9lr8I+fKxxJtdKLhNHIWtprViiPVhwuiYePYur
         8SNo3Wrg4rHjOuPI3Y5/8/XC4ow/Ggit3fscEnWMlRJ3cjwWp+pWEjISa89U0COlPmQk
         22kkzpjgkDTKn1DnEDIq0rlTeXgDj61fymBMfX/RCHIlafbHJqRxtNlFm8oZWOadyQ8i
         Pgrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=XXME81Ddf66hrvAcmlZXBeJLTOp3zgI7BJE31zCwtCZmPQ7EoutR5U8LtHoVzIcjGc
         GjLNlRL0BAP4uEQlwfl/Fo/dWl+XwvAP/QwRVqIggSAE6n1PEdQQ48Em4hEV4OeJqhrw
         ao4bQG87kLCQMFlJxSkDrBcAOhGvtm9rrmBUfc7gzlv26zyUgg8pPgcnE4cMJXYzXTlF
         bAI4tp92XpLq15p4MyXIyyPx6/t8H+y8mLqXmO1qpsDJTH3sQsvBKvcqRbiWNBzxHwZ7
         gX8bndu9OyFBwNokCLKncLyXTgT0/y0rlH3E/OlONUuyW9luAkb4Dp0ZTgiNX1/dbQ+C
         PCNw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796988249; x=1797593049; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
        b=l9wfbnk0MqUGDsNNyUGvVZBDZ0XxdBOuw/9s+yePbb5MUC0nqk6NgrhuR1cpQZ4j86
         +lQo8FvO5GULouTJ9S+CqYLB+A5SeVjZXMskVrgJU55p4VMGCE5OjF+eWGPQbUfo9qn0
         JhcHf6+LYt5vPT0CTjFbC83RgxqBVdS0r1H72u7Df/9uewA3Dy+26d52MdStHv8260tx
         PuIUDswnp4lLf1E5fNRPAZZuc8PQZ0+Z0dYYFa6HkrF2jbxOEv4U5UuH1N/0JGS2cMS8
         +5XX7DkLpVxDXfRfxsyXsotD4Oynkpiamt7lmd/plKGpw7fVNCmWIQiq1y4xk1vhup9O
         fjfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988249; x=1797593049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
        b=JRJNtrd1xml+3CY+A4u1FmGVkdK+L6ZVB+/qAh0+zsg0jo2IEER65MXPT1XSnyFMSj
         Oiaj8NfcwVbkr7r29YNOwVY/aHo5bdL3CUNkAZfDdWaKdv6setnudm/QDnYMuaPbr67I
         WzyZ9k5Jyjwe1ZeriS9sT3IZ3mf/rKWqP0vtYu3vaCj28EK13nqyhZnCcX6p1l2p/x10
         fe+njOmGsktGQ/c7+xmUq9dEbpQgoZa12Vvet0bD0woSi/UixEvzQSnHAon+eH9QzPR+
         rKLJ5SP8trxYz96OAFdWjC0I3XXSNYzGJ3hgDwPaNH3ny76fAL2iNF8V6no02f7ip64M
         +3qw==
X-Gm-Message-State: APuU4Z+7doWp9suW1Aa6H20eD3miBBk36V52LV13V/L98ny7y40W/b55
	8XwrkbcUX2T/VnJEgfgEbRCMNsEhRPk4b7ECo/T6A+dJ2Ljj8EJCHZScHrBHl32fQBVoA7Dca3L
	nWgzC9Xeb3JHQHtB3oDJGWQHePcsDZnARDWpYr0a7DmQvv658stYF
X-Gm-Gg: AZFdTZfZadJpRI2mV0eV3r940HIU+ePuuEjJUAp6m4J/QC7BAtGhRwEygEK4Jb5jnVS
	nyoElaaOLfnfbY/2abc+mgshviZz2qKqGSGYp/Mu/fcjBZ6Yh9VzQDnfcqmBjr4QjYev+4Ksygu
	+7LwoEzYpIHfuhJic7Zb2Llqy6Y3a2v3QygmrweBSnKH3zXjXIUXXwQ4LrVYj1wRotXeU/VV7C3
	9pqoMaWX76Ia9wfTkW3CYCgPg3n/res/4XukhQsRzCEGJmWqlBwSn3i1RsDBmJFTuD3KQnDu9Gv
	aTYdTxiW/g6/hb+Dfj9j+l5t6VuMieH2O1aQPbvVwMO0tyUyCFvahVVIQ8Xm0jn3tEVQxLXTWsB
	hAmtD/tWNsf1GqWdMXnQe2dv9WEp4aZsVJR1V+Qoqhk/+cy7AnXzK6H9FRD5RfwbDnU8ppn1dCs
	m6A2H/PX7xmyH7bDw4UXFEPNgKXZ0wEjRcRgDU
X-Received: by 2002:a17:907:8e88:b0:c55:cda4:af2f with SMTP id
 a640c23a62f3a-c55d1544355mr138895866b.47.1796988248876; Fri, 11 Dec 2026
 03:24:08 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net> <sashiko-outbox-263186@kernel.org>
In-Reply-To: <sashiko-outbox-263186@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 15:24:01 +0400
X-Gm-Features: Aa3M54pIpVzFf-mxXVrx97n047MEY-4D91792S8VC1IPAKaYc8kRXNAXaavR1rY
Message-ID: <CAKTNdwFADo_3y9rxNFYMKZdccyAxcWTOQ3JkeNV7capxMscmKg@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] gpio: pca953x: active level wakeup lines missed outside
>   mid-loop defer path

Deliberate limitation, disregard.

> - [Medium] gpio: pca953x: pca953x_irq_suspend() races and wipes
>   irq_level_active

Valid, will fix in v4.

> - [Medium] gpio: pca953x: irq_wake_thread() races with
>   pca953x_save_context() suspend

Duplicate of the finding on patch 4, will fix there.

> - [Medium] gpio: pca953x: stale irq_level_active in
>   pca953x_irq_handler()

To be fixed in v4 by the same rearrangement as for the one two lines up.

> - [Low] gpio: pca953x: pca953x_pm_ops omits poweroff_noirq and
>   freeze_noirq callbacks

Yes, perhaps. Will switch to NOIRQ_SYSTEM_SLEEP_PM_OPS. I don't think
I can test the hibernation path on my device though, as it runs from
flash backed storage with no swap partition to use for the hibernation
image.

Best regards,
Alexey
