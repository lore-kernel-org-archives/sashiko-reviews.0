Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577788;
	b=0Q6LpJtFdB3nS4z2JMMe0JOao+Z74oI310s6lGyCqs0CkbDv1PyVQPiMs7iwUeHhGCQp
	 BEtCoceX5xqvVUx7GDzrNst/oxZoTYUu24UlrfD4nnHUfg4HWN86JopLAj32plP+6QU0i
	 4hUHwLpmAii6MGLrqN0b/1RHTyrt49GpuMA874fG/EgJP8q9xaCOUF7ICV9flE6vGfur5
	 9VrmIUOCBi4rCzht+cIM6e9UOgi6PL2Q/lPnyx965Uqra5MQw/JiWjSvqXIBT8Rv9Cs52
	 8QWuC+3M0sPYCaGGuO1LDP07vB1JvragjgyB465k59/unxlqLQwAR4k6HWFmD2KCYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
	b=H7D2+tDVHaDs2T68Lovv/ajW5NCQ9sEAm2eA6OzhSTyR1JA+BbEcRMdC1Qw4pfin0CqS
	 iHqjAO4/pcuKI8x+g1UQrq3ZG29zQ3y0fuMsqKHsTl3QeniOAoDLyvE28DIOy9k3rQPI8
	 RDfWpEjpJXvvxJZTaP6yvROuia9/IJwaVHlzevtsgCNul0bfvACLaVdBWxckPSHDNsFY6
	 WqjzLWee2Sd+27ad4sZfAgemzjoQmacmnvAoBDHGx4BfJL1MQF4gzzRI2/3HEtkZY8NQT
	 yr8iEmd1dDyyUOnt9MA9dCDMGsZ8TiLJKJXd+DjI0MyJzDb6T738Z8fRa09Fx/iZM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="l/zDrUkk";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDFC606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l/zDrUkk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so9309415e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 23:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797577786; x=1798182586; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
        b=l/zDrUkkiqPeDAeeyRWE+dE5YaWW0MGpAGLlOAEadb4t6CrmjdzxZK9hRs4T4GY3BM
         jS5CvM/TwqUbXOl5bgxmsX+vp+aGOfHEM/uBBUKcKYv2G/tLrptf7iDkhXzPygrRsFrp
         c4Qx/bsvO/rd4z2LUz5z5ZqKFU9sFoUk/xsuxfAri43mlVdt2HUt9jj+INY7WjGYPmpZ
         tNgEiNUvzEg/EpkjYJlsxmuOpWnE5fwRL8wqQFi/h+l4afvAxE7sXMK7pSIN/eKUkzZ1
         Hc+L2gVCfRMJXjjc/HdWKyngMt21RqPSezGKNC73pKa8yPwt7Xv4uUDoyO8e5ZnAqhig
         nAlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577786; x=1798182586;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
        b=A5TwFWdYEzkHmdgMxDr6mJVGjfyfTvuzCfh6vNs4DWhpsM2RmoHIKICkiPjNA7l8Zp
         8TfzG9TKTq67nHSyJSwQtBrTF4vrq+M8x88t7nzAOwfVG5w/F6CjDeNFHxSLrkLC22Ar
         chd2dsHLD1/sU+h+euYQE08PpzFqrkHSzIkDqIVaSS+XWXTNC/bCNyP+Ea4lplbrnzqQ
         KwNXhH1yq0m7eRjcYpy0QvCC82xtdHzjiqoADIGKHJ+i+QzvqsmOQMox6fzFhxBQloHq
         rXm0UYx258/9lk8uGPoRqAMmSqX3YTlJWqMJMoa7FmPmLYR6QU074mf+FbnUubZr9Ukd
         iDKg==
X-Gm-Message-State: AB4q+uEGagz8GGGyfAEuUlwHA+XqTR+i/tWBEC8FMq3ztck/QQcbY1Eu
	J5Iqu9Ck+x/ehPYtfnGuj07/31kXrOgnE+6MkXXOiz46TTawoubAdrEBhD64kJInC/2nxr8s47S
	3oiTM5AFJvg==
X-Gm-Gg: AZFdTZdE67stgRVCTqnAlAk2+R7oqLczZRPRzr3ohnegagMIaMScbFt1uxlQ6rlEyzA
	hHqq6X1c0pV5iMWtoNVkywOTAnVcEdcR74MI7VVxAnJ2JdWIRTZz+Wz0ikjs5mSRwCAcb2bg1Gm
	4rwh8/72F7evWH5alWMCaUDkL7rqtRhfOUitxqB37KEc1Yf6RpY7xsZhZvSro5VyEsjzad0A6Qe
	Ac5vM162F9BysmXm6GNdGpfKV3/EyGPy0tGoENAJEHEoVkKjUNYJ2QLj2atN8qjZb3mk6+6xeMH
	1B5UE0rHk9oF9oq5mYmJo2M9OpcuX1WRSrxG/NPmlPaIekdGiLa94mMVCEvjrBspaJ8d4TN9Bha
	b1QqZSy+4wG9BvHUJpSwNU89hetrc/OB1CMnOJuui9QTKfc6OYmqvLE0Vm0qZryFGrMV2C7tGly
	75f09U0kFhPq23OGLzHMIhhZjAiQNfJRrbXR47ZfnoT62nOIPzXWWo5Tg03GVscyUWVzjM9CNWu
	t0INiXUNj7qDTNZ+KIzwhmXSLhw7MC2FvjpzkaLQl3iQGrg/efW1kUaygCe/ECpiIryYO/vCYYw
	hKijEHKTPRiLFEUEqH/crN0ZWQVI0dTzH9YxZ6Gk8XisM/mo1JJfKi/NYk/KI9J2C2jLsZoxkKK
	0FA==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd9e069893mr81677085e9.2.1797577786180;
        Thu, 17 Dec 2026 23:09:46 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm19741895e9.3.2026.12.17.23.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:09:45 -0800 (PST)
Message-ID: <70a8676cbfdb8a4a270340b518f1d20c7865128b.camel@linaro.org>
Subject: Re: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling
 frequency control
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Date: Fri, 18 Dec 2026 07:10:25 +0000
In-Reply-To: <sashiko-outbox-276335@kernel.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	 <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
	 <sashiko-outbox-276335@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

On Thu, 2026-12-17 at 22:42 +0000, sashiko-bot@kernel.org wrote:
>=20
> [Severity: Low]
> Can these two separate READ_ONCE() loads of st->int_rate and st->ext_rate
> produce a torn read of the effective external power sampling frequency?

This is a valid concern, but the torn snapshot only occurs on concurrent
writes to both rate domains during a read, if preempted across two separate
concurrent sysfs writes.

Anyway, I'll fix it if a v3 is necessary.

A.
