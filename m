Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312064;
	b=aBrPyy95bf4pQtLgE119eI71Mi5KfufgE6QCrmOVzvrw4cY2CFKAjncqGT9APckIjmPF
	 mpFJ6vJMi5ekOtE8oKrpql4hZGwYHzmfRpZlh9pnju3RbdoXozv7S9t7R7nXfLTlP59Jl
	 sFwHeuXwkkMYqHuAqcUJ7wD7bfIX0ZJ0kriUqQUhiALlQjzo4Skioz43T5jUin7v7mFZq
	 gB6mCMq62hymaaO9zSGlI0UfNSlZlN6PAnyhIA6cBuf4bJ/OAvvf/hYW7pED5fhZ/+EDH
	 MoKhFFF8vMSY8ZAzV1FjN/0KwZRTxTqtwkHWAlMzhMj03VQkTVPIXgATG+vqXYsIBSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
	b=quwJyelSQxBx4qoJScrcytMIRbVHBLWj1c62J154GNnATajOz9dIPpyzBpUOnpuXYwIr
	 RSAjm1wIhqjDhgoQUHzz2SVAY2zI/rGq84xdgT/cVrr+M7FZhlpEbY/OiXXYLQ06Vuyoq
	 0s2e1cCaEIDZHwg2O7uuofy2BZdHfu0SzO36Om+vSUFkZDyPijDJX788HHMjqAIKlCX4B
	 FXYiHcXjAz/LGTueG9qflt2Zclyz020AlWytwHD0l6n1MqVLbQvhS9GWtKjMPjCssFKnW
	 5aR+xsm1n615iAihH5HrIhN+H5csJoMSrVJfw2DOktdTVNYiCh2xi97Li5CpLgPxUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CnWL6fHj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42826606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42826606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CnWL6fHj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so86470755e9.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 07:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312062; x=1796916862; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=CnWL6fHjeUjGiOWFRpDLsUz4UbMY7PScVxUlRXd7NgGTbLCEhO2gURF3iZraU+sOcL
         MqQfibbwAqQL6DmzPdEe9GXVwtP9OHW62b7SP5hktaZK5TB/dhnaYEO/6oswPQwTyitj
         tD0d64yA6oF9X+kKa/EQJYWUOHOseQLTPnibg9vGH5mmbi+axTvJ0O1JjzuADD/xob5X
         DJqeUi13FIdOihbClnJqZEsIIiIP9LnUBcE826genAEgPfD78BwLBWBKZnsgKGqnWWbz
         a/1dOJBWvSeUv58imrJKvbyCCROfscFN8dHiSEdxYF0eOcFpaR0UbyKjqBX07tnuB5oV
         4MkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312062; x=1796916862;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=dJhJEvawOzuJsvkXxbLuauHteTEsJZnYW1pRoB8yQftYCfhAHx7qELxlRFxzBR+h0V
         FzQUzhYLBFnCvuLrGZUlYOx29u0Y9pZvAp2H8Ro6ngT5P/wi1mk99nrPinlIoh8TpWUk
         6XbJtS5wJiKnaFNUbyXAlKKZNJvpHRirWavw2oZoRy0SWYVheHTFQvg/BSCEpHwhm26g
         vbJb8+sdUwjHeYzFNNSD0G4RCFLW65uMtEkqItdJOm8h1oXzjiPfiln33YNBj5wBY/Eu
         Ifpg0KazGaaleR+LfHh8gzh83OZqvtYhzRDrHa7AACzy0+xz3vwFiIi4JmnbnR6mdSIM
         9WKQ==
X-Gm-Message-State: APuU4Z9Qrv4DOKyu4qlUVsKYrytYYbfPT5r520xeDu02NeJcFw3Ltyqi
	TxDFI5lsW6lDSmIPPkkqjeTqYhAgRiI7hibhYx5KWTp/dgJGPZ7vmQiLtQl+6HcOdD8=
X-Gm-Gg: AZFdTZcpKWCiHyrTdM6yzUVUkK7fy8jbzwumlrfpdTIVzHBQR8Z4jJGiUSZ+dS7VPff
	QOoVislg6/jc8QJhQ+gWXqI81jO8AJr07g+5mR+SZLoGHxqSUgZfv5ZozRAVQbLzZGYQPxfEk0p
	/M5c2gTMwXmSRqf6OnIS4H+HV3GAuYKLs/hVb8x+M7CXt0NgO7lmgHdkD4giYcBuRzwissWcB4Q
	J7Z71axe7rHhODfksV/5NlKl3KKD97lXczdSXrti7ZEFYoI44EPAe+9Gc9iUpvS5qCbhUrKy0Rd
	+TQPptcyYji/X6TPNAXp6/4uQvyazB3CIxrNHhVRBtsnnAlw9Ef4XMgtLx82AGeARH52yoKKFVK
	9w8n8r71BX49Ya+LWybJ0MCdcUtUVLijGWq5EU5xvmqqfJFDHI39GGWSyTCje24nXlkndtw+lZa
	+U2AnOKT0yViFk8ZLDlmyuWgob12wEVYHbrG6fQq75JIdfp0EDednuKcCknyn5y6pRm8dKr/RGU
	hm01g5Ssi+gokc9VKJ9HxzOYWx/XWYU2NfsCNKxcko84X80vS/CNJYB6JUsNQx2DfmguNDs8Zmx
	h3ZzrZkYezSt1ZDoZAq8pAbgSZp2lnMYlIzkH1gZQ6DWUor/
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr857013255e9.27.1796312061848;
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm315742045e9.2.2026.12.03.07.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-242919@kernel.org>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
Date: Thu, 03 Dec 2026 16:34:19 +0100
Message-Id: <179631205956.3767986.11907283935334249760.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1965; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=7y/yRgq+YKjUyrMRHfuRT81wLu3jMWYNlVyMDV3ihzc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3b+/ykRcfyi3cMUzjyxZm+Co269P3uVWucAYtvvNr
 giJ+WekOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRQHaGf1pbn0cL3XeN271h
 7WlPk9ebZjT93KT7h1P4+IZrQjP8tj5iZJhnbnFIpOLtjakMbvv8Tqb03Z7js1kmd6W5MX/VUrd
 nPVwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 09:10:14+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: divider: divider_ro_determine_rate() ignores
>   CLK_DIVIDER_ALLOW_ZERO
> --
> 
> commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
> returns 0 instead of parent_rate when the decoded divisor is zero, and
> makes divider_ro_determine_rate() return -EINVAL on a zero divisor.
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index f68216c65d3df..74ae203e5ff8a 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
> >  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  			clk_hw_get_name(hw));
> > @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
> >  	int div;
> >  
> >  	div = _get_div(table, val, flags, width);
> > +	if (!div)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Does returning -EINVAL here unconditionally break read-only dividers where
> a zero divisor is a valid divide-by-one bypass (such as those using
> CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
> in drivers/clk/sophgo/clk-sg2044.c)?

Looks like a pre-existing issue (that needs fixing).

It would have either ask the parent to round to zero is CLK_SET_PARENT_RATE is set
or divided by zero. Probably need to check for ALLOW_ZERO is _get_div()

-- 
Jerome

