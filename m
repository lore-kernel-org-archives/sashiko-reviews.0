Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149374;
	b=NAvg6uCxBjEklPOJbU1cBgedJg8gIn8bEIX/5q+Rg0AUR5uotSwb1ImwgaMUzZERKy7d
	 6WRYWAYQ2sNMkoHsNRih6CINJ2wpeYoOenCxfWhtXowtQQZPS6uInrMOGPmqdMdlIfNuf
	 QAC/O4x07Y1/+/Xg4HK1x84GNQ4dlSdlmOSKdVbLRg/oOjNba6zLEOM9N21gPhQlqx+AO
	 cbeOEaRTgj0W1xl/Uigf1G2+1BUpLKZg5EL9Q12nAVxmqwHU8HH2YS+DNYVMHVVqRhFAK
	 sWq4nvumlnMC84UVtrOuvFtzIO8SLrOLxhX1Ld54RsyUD2G+LvldgWA3+2Jw0rABHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
	b=kK5/UX6QEqYIF5axGBpahnYpvDZzdkNAba5irgxnZ9L/Bj6tZl3MH/+1D6hag+UnMQEj
	 8hjcxrcMf4swGSH3qmJ/xdR9EswF+YCsCodIMXatGGfdvJFngJzvUEjTYODWxWi53gIWo
	 Km+nf5G9Z4TSrfylr9LrDKXPeX+MhtfPRaRE3KAN+AsqCo7oa0W2QI+DMMYlBiV9XifLP
	 8NTM8V8Q+hLNF2KdoIs0EIXeRLPHKeFSS+fge9DL/WVvjmg61cGvQ7PCG7YeqP6ikNPSJ
	 BlVgqx73DZbJeCab1iUXtXz93s9HAqM59WDqdx+6dnArRaXfBRpBhiyfH3qH28TIWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=P0wmQfac;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211B9606A686
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211B9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=P0wmQfac
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-53dbe9b8d6eso8523498b6e.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 10:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796149373; x=1796754173; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
        b=P0wmQfac3bOkeOLYEnLkodTwZsUa6G6DSbFxLUzwQuvjqZRC8p6uHe5k96CQ9rFOk9
         oYmSJpFBCm/3UpVXJaA7HbwUdfEd17W3SScyyGTnw0M+jvxR2g++dUnDMgufbzQOZacL
         n1pR1bwVkEcuDxpZOsTn36aytYKPy7YOhJVHtFiackV7f3vqgOkHdEq5euhxTgsyTml3
         Mqy+BuqvIuJ1zpRPhou0aTrkygXSUyxRp0x+9ceMhAYStjPJmF1Mo5hQkh+L5+xZg/Jv
         BkfYo3/gTEK45n7eHjVXUA+oqXyXTMCAQH5j9PlmBadEdLjK41BXBM5AaJb2g62KaSN6
         LTLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149373; x=1796754173;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
        b=oDdFq5bJRpwA22+Hxws3o89Ydh8zjlkfzFGYAmLosIO/3xsUb6puPitSHwLhSQitkd
         VL5zEXxmRjR5A9sUtx9Wh+/kqsRrVjMkBXjjW7sP8+Ifat18AczaGr8Ql9nup8AnMKE+
         wCI5UlYdkDQttUudJ9+uBDIt93WuvJv1F74FICw+44P/xXfMrlKgDqhPECS4/7P0HMor
         qJZhhjypgs/4BXJY4TLtr6uZUvakBnnNyh6WNkL9I9VF8pJKKqwlpXrzQ5caGMmkNj+B
         oR91lym0S412H+L0NR5yp86qqdOlVdoAHqEknBUl8j9BtKCjTQbpS6DqLn/ebjNrS9P0
         xctg==
X-Gm-Message-State: APuU4Z+IqTC6D5kG6BCwjzCqmpl7d3Sh/GzTXD85NHJGLfygzDZ59OZO
	MZmDFizxX8pdIVXiz9KtM3sWbfzGqKa9V24yjmiwF+rwY0WsfKF2PCrX2L0JhiyQ/GBRp6ab53g
	PvSj1MsWrbA==
X-Gm-Gg: AZFdTZfJDS4YevDsHRldFBcgzJkEMj9ABY6mJyQsxgeb8gn5XSg2NeLqY8emDN12wnJ
	6vWtayduuXnsOSnalpnYlxsPuhmeGRMOYJDxYz86dw013hHbQLQ7Q7uIyKQoobUQoZwIAbay2Ss
	ZRxuIyGitQnwdCLxG5JettdB6BZj0j76tWayass4OYPpa6rKyFlYEiQeG16JTFpmGO2JA2rimpD
	HMB6jrYgC+VgZsHezxAyH/3eYu2UQ/2261Ous0qbjIYrscFc4OlMnryNCLjYXWUzL/rUP3vHfDU
	AIOfvruIb3U2+fGOExUF0TUCbg9bCOK4I6dTJ0c2AykyJZk5lkeZ2EbRLxOnpvcUWQWy+bANNPG
	/JPCI8vhIxRTL7OXDUbLHOx8kzDdR76I271oL2gbN8qNpgXbAJPatybUl1gDt1SVmJt/tgsKGR9
	Wv/AbG4/JT4obNkQeqVcMMynLOvAYawYDcvkmcwBVEyECV+RbOlDYxPje8ekoCN62sxtFJxACoS
	Wtgw+38aUUfinXw19FPKI8hU8Zi5L+Kb3IJkId9HD17QijoQzGo05CeOOULQrjlClsR5lD6sv2D
	tNpQfeIsdjKQREQjGH2PzfZfLEml1XU=
X-Received: by 2002:a05:6808:4f68:b0:4d6:9133:cff6 with SMTP id 5614622812f47-57a0bb5403dmr31597741b6e.29.1796149373147;
        Tue, 01 Dec 2026 10:22:53 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm28434673b6e.13.2026.12.01.10.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:52 -0800 (PST)
Message-ID: <93ecbd72-7cde-4399-ada3-e13b1455a6c3@riscstar.com>
Date: Tue, 1 Dec 2026 12:22:52 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <sashiko-outbox-243665@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-243665@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:16 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] reset: tc9564: missing select AUXILIARY_BUS in Kconfig causes
>    link failure

Yes, I will fix this in v5 (which I will send in the next day
or so unless I get substantial feedback before then).

> --
> 
> commit ddbbc3eed2e024c35658a17b6bfba3123a686580
> Author: Alex Elder <elder@kernel.org>
> 
> reset: toshiba: introduce a TC9564 reset driver
> 
> This commit introduces an auxiliary device driver for the Toshiba TC9564
> reset controller and adds its Kconfig and Makefile entries.
> 
>> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
>> index 673bca1e594e0..fe46877ea1cda 100644
>> --- a/drivers/reset/Kconfig
>> +++ b/drivers/reset/Kconfig
>> @@ -369,6 +369,13 @@ config RESET_SUNXI
>>   	help
>>   	  This enables the reset driver for Allwinner SoCs.
>>   
>> +config RESET_TC9564
>> +	tristate "Toshiba TC9564 reset controller driver"
>> +	help
>> +	  This enables support for the reset controller embedded in the
>> +	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
>> +	  controller driver as an auxiliary device.
>> +
> 
> [Severity: Medium]
> Should RESET_TC9564 select AUXILIARY_BUS?
> 
> reset-tc9564.c uses module_auxiliary_driver(), so enabling RESET_TC9564
> without another symbol selecting AUXILIARY_BUS fails to link with
> undefined references to __auxiliary_driver_register() and
> auxiliary_driver_unregister().

Yes, RESET_TC9564 needs to select AUXILIARY_BUS for exactly
the reason stated.  My cross-compile builds using "defconfig"
did not catch this, because AUXILIARY_BUS is already enabled
for arm64, arm, riscv, loongarch, and mips.

					-Alex
