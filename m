Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343920;
	b=H3PqlEY1fJda+WRA6g+sa4LywFWGVNJQ8vOUADYSU2AT3iMp0ZWycmrdShxFY9MH8pmv
	 05LrveSowIFac4/tCGYaKhv1WvNwtIJkkbdayCre1ADChJPBZPNgu2fR/+CNjBTHqwNGg
	 2aZSiiIQTqLqsXkQ3J53ACD96+rnWNJyyFaxRvjek55gnG5zZBsIyD2JXf1qcLuN8XK+d
	 P3eaEGkwhn8w5zEwoJgt9ZkalEk+ixZwxUtPpk3AF0OD+anJWD4QUdrMfp5jTw22WbuiK
	 oH7OJAVTUPfYFkgdpTiALv1cSjmdhk0FCyVj9WObrOmONb2rh46LxR/JBHlEK2jEIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LsA1jEnYRTE2Qx+ocTO1NzogQ/mmgSQPQoBPGpks9Ek=;
	b=p3yHTqCjj4B+q76WwnGkB/+9pQJqQHNqAL1OxNBHjXAjkppoBCBgcjuyeSxHgqt6RoL3
	 R09H+U3ihfJvXrL9xF1dNCdjzDGJtvLKwr5UodVgF+0yqclwiEe60UOklItMXg4EktpeU
	 1q/8Gh+6MwIuYrGZEl4NO4jfsPkFPiZzCdbtLc6ah6lzD0brX6Su9NUimr/d9AjYQg1+V
	 S1VN9/phL4vXSkp69zxhz17eIEHI6hljGGzAruTFCawOyNGVq2nGvKuKr3MJgB7x4p1pU
	 vQ8otTAbmbptXp2HxDlruwGtUgjwq+FgL9waZhJrgdnuWCA5+hi+Jao479wsEzT3ghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nsGqohaH;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A107E606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A107E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nsGqohaH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5516295e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343918; x=1797948718; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LsA1jEnYRTE2Qx+ocTO1NzogQ/mmgSQPQoBPGpks9Ek=;
        b=nsGqohaHmtri5P9Xbpm1mEmzCvjhhpDvLDhI0LMPx3Ul03SdRxabzozWJItBj9OS+z
         SQ4EiXRQugp3K3n9MsQcOfq45cHgkYsl4xlo4KcAr0ZVD6QtJAx4eMCDTRxHLAdGeMii
         A0Gcp9wXGMsXnGGCMqx7g0OfnaQ4ctc9CHUdTzdp+7kZduvUYXIPvky/7JEfNORNzUFp
         xjXrEJgc07WBVOApYAL2axDT8qVCzL2z+JoCk66r2nRPusXhzgBJWgdv6fbvgIy290Hi
         wWnc64cx2ax26aNN/XBX3a8bVik4H/ibYKqZGJXieabmu6AMNtLUVGxMP8FN9xXAWO0X
         Wh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343918; x=1797948718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LsA1jEnYRTE2Qx+ocTO1NzogQ/mmgSQPQoBPGpks9Ek=;
        b=Ac1iAo2lwFKif/OeAxX587d5Q02D87uwYzCdggckRyp4zpXtFMk9rFS/BvR6eW01/Z
         pYoFc+opvnk0vVBOAx6FHMn5xaez7vSZeE8j5w1ZPl3LuqkajxBXPRxzzeov7dyAbfIW
         Y9wBxWxBhAaeDsG3IezpE+rXDNboCzVV9DzRh4uJ8kAhH+yYDLj7mfqnU9Pd8DJFN9eq
         tVvSipSi9bgNZREzm/OSOeONg+qziQ8oza/hmpxiaRsxIegZb0GJcExXAU6nXp4OLAaj
         NEBMCS70UjJeHxPvJgrbI09oRktiPilTzbjFZCVKJbH1eScgvMC4NC+2lSIZa5uR/EHp
         SfNg==
X-Gm-Message-State: AB4q+uHG2BWQJfW+GNFB0B+qlAm6IR0xfkXUjg630eKsMuBUNWkvNbXx
	mClMAxvcTdI4VN3WEnIvYpcwhxGfQCrjvuVwowjodmrBT+ODSr9uS+jUbENyl4HdS5V0L90BTgG
	3pv/LF2i5ow==
X-Gm-Gg: AZFdTZdp4Ft4di+jvOERuEXGhSbWO3xVCVSl4LWmLTGwH4txuaFq3mlRsuH0vHVEUoM
	puQIN6qahO1rgN7gShyqhNyWAB4q6bJav49dLV41mjxvhBPKmc9yPji5M86GNHwBLhbTvI8bZfr
	m03OiNk0Eh8ii63D6wJWxQJLsSTbs5G6bs8f3U/Wx+FO+poOyYCd4/WqVJs62YJU01E39SlBpdt
	Aecc+3YVfya9502Y2ytzxbHKsB5vg1BzAg7EemKlzqiJuF8y9zw3oj8e7W/Ljlm5hH++X6l+klk
	d8xCTHBLwMblTAGnCVpuG/U9tpgmRPHiIpYFHF/75ZtqKuSEKNvAHIzcU6WBuVld4Usv2X0rG8X
	Y2kiSR9Y9iRDuOs25bUYSJCFjkck4QGykdMGE1hxfjYldDFHHrfsETNJL1gw4HjafoS0bRGvqnL
	6+xRHhDj9+KAdHBl7W2cdAsjmwuz0PEgczxMRvHOL2n6QR6VKP5aAGdLMSbP2703TDzNvme0wLw
	U82rC1oSfGfvU7/rIl20RaYHtklary+iu1Os9b2/IVLGSv3DxD+g9pyDMIwc8zUYH2stxPp4Hgg
	snkhUouNouJl5arYgtvtqOdR3BUpQuE8pGk=
X-Received: by 2002:a05:600c:3b04:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc368957ffmr174930735e9.24.1797343917932;
        Tue, 15 Dec 2026 06:11:57 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm394628035e9.1.2026.12.15.06.11.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:11:57 -0800 (PST)
Message-ID: <61ac52f7-dec7-4920-bfe4-28fe7df81af1@linaro.org>
Date: Tue, 15 Dec 2026 14:11:56 +0000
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
Subject: Re: [PATCH v3 31/36] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-31-ded477841da5@linaro.org>
 <sashiko-outbox-268889@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf test: per-thread-multi.sh trbe* check allows shared-sink
>    fallback
> --
> 
> commit 45f811219ea824fb1631ecc2401d528bb7027f77
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Remove exclusive tag from per-thread-multi test
> 
> This commit removes the exclusive tag from the CoreSight per-thread-multi
> shell test so it can run concurrently with other tests, and runs sleep 1 as
> the perf record workload instead of sleeping outside perf.
> 
>> diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
>> index bace76cb6a510..0040c59fa0a62 100755
>> --- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
>> +++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
>> @@ -1,5 +1,5 @@
>>   #!/bin/bash -e
>> -# CoreSight per-thread multiple threads (exclusive)
>> +# CoreSight per-thread multiple threads
>>   
>>   # SPDX-License-Identifier: GPL-2.0
> 
> [Severity: Low]
> Can removing the exclusive tag expose shared-sink contention when only some
> CPUs have TRBE?
> 

Doesn't exist in practice.

> The test only checks ls /sys/bus/coresight/devices/trbe*, which passes if
> any single CPU has TRBE.  If CPU 0 lacks TRBE (for example, disabled in
> arm_trbe_probe_cpu() due to an erratum), etm_setup_aux() falls back to a
> shared TMC ETR/ETF in coresight_find_default_sink() and latches it.
> 
> Running concurrently with other non-exclusive CoreSight tests can then fail
> with -EBUSY in tmc_enable_etr_sink_perf(), and multiple --per-thread events
> within this test can collide on the shared ETR in tmc_update_etr_buffer()
> and hit WARN_ON(drvdata->perf_buf != etr_buf) or drop trace.
> 
> Checking that every ETM CPU has a corresponding trbe<cpu> device would avoid
> falling back to a shared sink.
> 

