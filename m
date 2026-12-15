Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374410;
	b=PncshwOrJqo7JS3kxLi+P9ZvH3XH7OvmQa/YN4rgbQoNgCqw5P2Y07MDr1hxknTynkMu
	 KOPgbNQS4l1fq7BE1F65I+/EP82jHblZYZeM490A6qqSLHQrTNDq1XJkaxg4+AnF6VFE0
	 KrHmHSzbO5T/Xx/PcPaU4nx0/X3Rst3Htr4ThLu0+TtSJc2fTvsDLgwSpSB2MF+JsK0JN
	 5mMe88Bh4ijasQwGYeTgXBaJq3wZ39UAizlBC9DCAGFvwKEht8f0vOvSdZM/X+hh64lyk
	 C/GlmDluXzJXqol74pBg1CJ1k+VWVPGRD3J8MutC22mc04XI+GyV1WtACwVd5GPKWhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=X/G/47hvsxjfr8/WJjnMME2w5/bnSm+knXsxe8bajUE=;
	b=4gtjfPZ1JDPkUM3/bHO9hpbRizB5YQZdXjGlT7b0zGw45CSP81hdjS7yijBHJr22KcLy
	 QdsDW0WUGlJQmGT+r06GQaZk9VsIqjVwYD0R3voRhltzS8YKBUIgdcu4teCe2L3coe8Hi
	 t8kVK3xqrVZ57f1YX/pBG1rgW4nrKfCIlJu4VnuMkiKNzUWuEHDOIv9IvDQ3ST0tJ4VM9
	 6D8XH3G3vqVfYn4rOMQtWWZsijCkITJ3O1gO3gSbm1vjSoByJuNj4yhH4kc+zkfEYoZSi
	 BdhsmLfObAjKVvAE35CeBeuok9vcAD493V+zH1jHwWlk5ACd9ya7CR+5dKZTqgUHh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BH6mGf0F;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93991606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93991606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BH6mGf0F
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8277115e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374409; x=1797979209; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X/G/47hvsxjfr8/WJjnMME2w5/bnSm+knXsxe8bajUE=;
        b=BH6mGf0FosdQmBcerkzJrk6UP6fk7jtj14CHgRA65A8Ya+FyXYiXuHOdhOpROvNXNA
         YxTi1yL8HzDHMRUm3E2qsoqY7Gx4evEBlB3OQ1sEMAxSj6YEUXm3GweQn8pBmnfhrHIW
         D5/woXWMQJ0DvBv0kh6MJSiI0uy86E22C97oiVGw60gFLdcQCbMzNLOklLPxJW0zZ6Oh
         HskUxqeOBacXhLOWyc39+4f7a3EAXEpBRoUPsXA2zKG0ubIe1Oe3zCRzJ5yn11zEmhy3
         0WeJ591Ewreb4z9GfKCtTr6koR80b8xV77TPSCkOUTDMAHtRxJccTzBNuy6t+IHAOraC
         oFbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374409; x=1797979209;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/G/47hvsxjfr8/WJjnMME2w5/bnSm+knXsxe8bajUE=;
        b=cTRq71lnTMiZR/+6s+9W49x7Zp4e2cqJQJaT5bMoyRqYxNEv3LZ0Ybi/OgDiQ2WFr6
         dfXXwuxtIJ73xDNm2OmJg28E29vFLqwxdbXaCScQ+HsQzLY08MdL/S+wj8F57w4qSNJG
         iS45Ze7ExC9bTZyyuTnk7J6D1eoqsxhYJm+m+a/UPX00Yb3QFf5VY/79krG4GxSrF1uf
         rs9+RIBbXuc/s8jmeg1q0zapBeGF8SFrAJKLjYO3pJgMBAAO/DMJBpOxNYZEpV1rrLFy
         RRqVnTJvv7nWJFKRzvfPOSUmZ+RLrAd9kEHE8p7SqldP0/zhLmucjquyZ0VrZl7hYWbN
         h1ig==
X-Gm-Message-State: AB4q+uFKxaoj49A20r5OxYqiqpAttVNyyBuuQnj5nw4DCcA5y1Aatu9A
	IFDrDBoAPplm1+FHAVLHM7Yf2NcawZJrxlvzN+bu0m5WysvmA+Y2EDX3Fg5LHiwp
X-Gm-Gg: AZFdTZdE3JF8qjKCz5+vV6GN/0YcIskXSCQOKkptCNGck63Rq5GqNTN3Dnt80lz8eox
	DXoNxQAejsiVsGVjrrn/WIAoI2feo0ehzF+gew+eb5PQ0v2xTIitUcuVccQrmC/s1kE656Af6+r
	TAmfZ28PGboxSKKV1tpP4yI+WDesw8bj+8PmJQR3kw03m/drhIH0soAlGeFWC7yOV1AtWFvc6YW
	5zDyqwnPXrGeSAYPaZo4UEbCfunS7tILVedH8FUCN8EsRlRmytsf8YskZQrmSqwXSJmxW0uQJnv
	jdyhkkPKRdyjrT5ejzjNHy6j+r8mtJDFMZFmxeO9soySBXaYxS8pkXxWRKcJC6HSX6jPCDQDwo0
	a2unnBFj8U2jDfnpvcdLNf9zCLFWMXuzoLB/YrUxT4RHSeTk2XCd872Hh7m3XtFntgVOtdcrefm
	IepeO4hm4BjZp0w50HAMPg+x7SF/tdmkcfhCOPGwakKkQuPpW0uEqM0U1WnMSycojJ49K+X+WWP
	1K73H7gE+9sgWxwXVBImYpDSOql+sPQ3B8gJhbIIkbCN4UJKzc32EHsb3cfrgX+mpcHYLuX6K3a
	QxFcOVo3Fw87MnZYZRt11EjTPQ==
X-Received: by 2002:a05:600c:4e8a:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd92e49a1fmr13148535e9.31.1797374409029;
        Tue, 15 Dec 2026 14:40:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm12229765e9.1.2026.12.15.14.40.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:40:08 +0100
Message-ID: <20261215224008.182294-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266731@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-14-wafgo01@gmail.com> <sashiko-outbox-266731@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- struct bcma_host_soc_data and bcma_host_soc_bcm47622_wlan are under
  CONFIG_OF now.

Wadim
