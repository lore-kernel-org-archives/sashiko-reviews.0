Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344319;
	b=cmoeR8VMjVTvV6gSn3VnDU6TVNr/bFz9sLHwV01jgJLcqH1UktL22Yn8n2AyKmZ7XEfX
	 YfZUzxUXqN7RVdEgErhUx2W2g7XWol/53EnnrXVxqyW+fu8QpqY94nq7U3GCu9dJiL+CB
	 7VSqvGAziELUHjZJD65VvM9pPrCrsPCbA/jAL9aaMcqLbSVpGZKHHI3eGgBL6faUABEQF
	 gHUlKrw18AR+17Lp9rba1UqbqcfKp3GUgGt1LvI/15SNF3C5NAJ8hicvcW7PrXFlD1pzc
	 Q7My7u0oZrQ4ourQwy7z73h2KoFrOV/z3fm0KBEuC2lp73D0jre8jjKe3ertm+NC+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KZzWXQ6BOd8YWqPyV57nwfuGYJ72L+NOsKAePIFgoAA=;
	b=BKk0vE4Hx2NKMo/EJn3hZxY+ysmZYisyR5oK8RYkSKBzg99IASUNB07FoybRj/HvsFAk
	 f7VlmBpaUidA5/Da1SMs9gZR7zjJPIZ72H2nJT5KLy4amJNTu8cuQGoPiBTzLtR7sASgw
	 dMjieAhMnChrOGeDcbaYdB/fWIh2/+A5z/0G6KHk6SDTtHYX686t9hgAorVYvvKe8as8R
	 zxLWdcfo3YA9DCfQ78pggSu5xiTyPf8jUUYcuZAvBOZEe5XR7tNNYE4M4pnIJQIox0Yq5
	 fCtqncQGhMTLr9T9eBfQvosPTJfiPAjy6+UgLmzRJSA1a0CLqmVdtEVz1Z0uc9cZP4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="p949kff/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E03B606A680
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E03B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p949kff/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7671415e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344318; x=1797949118; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZzWXQ6BOd8YWqPyV57nwfuGYJ72L+NOsKAePIFgoAA=;
        b=p949kff/Q/MUGN/484h6+vbmTZ6QPuWi+Dii1y5xuNWQJLmLU8/sspg/n5TtzEo0XC
         b9+Z2PI1OKBlpKOXmic9JLvWhx821f4bOk25BzFAYuR6XqSHiI+rGRcMHbnY0XqL1IQU
         7xpWAwsMZ/mgHFuxd2rEOcpdjsRD5B2rhuSz17BXI93BsWj0la1At/L9V5fAiKTE+MML
         lafl9TlqQYuG6VDLZ42OrzkKiIl822Ls0uz01he4cX6TW1KV6llT2phwWHCe+fH2MWfQ
         fsIhBJo2WKnDdJGs6E4N30jeRE54/L7Vk29L5a8x+JGf3KMAqynvkta6TCdCxe28UEe+
         TpIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344318; x=1797949118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZzWXQ6BOd8YWqPyV57nwfuGYJ72L+NOsKAePIFgoAA=;
        b=G2FUxHYKGzzHFPQj30n9F5Gdofy8Q77MmpY2VfYt89kXY3QYHpurXlkPLnoqaqsED7
         MyYGTNJgQ+YqT2o2NnAF0VxaQKXvvt6dDas5hhqXAzu0KIarFCxe9ewK8qushYEjrd48
         wNaijx5zlko7CF5d/D9Ot8lmwLD2mykMzrFwAfixMMJe8BQstOkkHNMJiarJ3dROeok5
         B2jzmJ3MTkGTqfZjLblzckYmDUBcFpCW2wKVptepK3er1j0MhDUeEo/dJNsbc65Q3+4H
         QHpkhZ8YnCAw3dypSS6mwmnqb5uh6THAqc/K3XVKoirHB3Kt//keVwigDaKTpUcJMnoE
         Me+g==
X-Gm-Message-State: AB4q+uE4iTr9aH3IKaoKAufQiN3BEkxESAdFoUXbtjTn+XcBKRPQvhCu
	rYQTrzQcErcv2W0cFoI8zEfr7QGqCFBDo86cul/mJEgdarBK85tm3r4Kl4gZiuA23/IMBheTMQL
	m/6i20zBfCg==
X-Gm-Gg: AZFdTZfiLDwvD33acapHOIbgMakHeCLqwEC1f2rZunrGhQPZ6YVrigH7DcywCsR5g2c
	OeNzopW8xYGYV9t7oMMByNp2ycatjkdrxKrz3Z7aR+sY48gCMkgkn9LMapnzP7m8BRkluli3qQl
	BWdd2zLofsuqDhjKXtrlP25oyzYutAtsJ0zdFrG5X0Ob4tBqFVDwEJ12Em5EJy93DimXcusHQxu
	gKsaMs6rXn3bxBIx2F5h+e/LrjLGMi9CuOe46zMyk7N8bqXiUEAQ4VvwdyJaEglh53KILRWaS6V
	UXQ1HHTeqMskdVE/4lApJutg5uCkeUq3BUw3mzfC/sQqCX/jJhEtcDT92tkunxoGXKT2HvJ+6Rj
	NtLsXGRWTncy+4lwKBqNNDcStzJrWf4KDE5W9rT/1sUiiYjn5IdxSkdoeKeCVyVXHeKXt1BMVqC
	Xjrm5KjOUZoGdUyZ6Rmkd/QhJE7/tqbKKWWG5347XDrGFoJqyLbBVSpZjegErScQruE0v3r1ErY
	RYncrQMvivTtLU9Rhyhk+u/k87TLiaLYIssaCsU6rq5a95v+eWGL10Gzry5AHBts//pwiw371Am
	LpykZ2K1g6J20Oaarm+bRisZZ1ue6hEQew==
X-Received: by 2002:a05:600c:3f08:b0:4bd:83a7:2fec with SMTP id 5b1f17b1804b1-4bd8c4ec3bemr38904425e9.25.1797344317839;
        Tue, 15 Dec 2026 06:18:37 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm56700585e9.11.2026.12.15.06.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:18:37 -0800 (PST)
Message-ID: <b7fb3273-b33f-41cf-a1d5-0b924fa5d3bf@linaro.org>
Date: Tue, 15 Dec 2026 14:18:36 +0000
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
Subject: Re: [PATCH v3 36/36] perf test cs-etm: Test decoding with a CPU
 filter
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-36-ded477841da5@linaro.org>
 <sashiko-outbox-268892@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268892@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] perf test: cpu_filter.sh hardcodes CPUs 0 and 1 without topology
>    check
> - [Low] perf test: cpu_filter.sh missing libopencsd feature skip check
> --
> 
> commit 885a27d045ab13e413208695ea61e6b90bf183b3
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Test decoding with a CPU filter
> 
> This commit adds a CoreSight shell test that records cs_etm trace on CPU 0
> and verifies that perf script with -C 1 produces no samples while -C 0
> produces samples only on CPU 0.
> 
>> diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/tests/shell/coresight/cpu_filter.sh
>> new file mode 100755
>> index 0000000000000..2758b917acb5f
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
>> @@ -0,0 +1,48 @@
>> +#!/bin/bash -e
>> +# CoreSight CPU filter (exclusive)
>> +
>> +# SPDX-License-Identifier: GPL-2.0
>> +
>> +# If CoreSight is not available, skip the test
>> +perf list pmu | grep -q cs_etm || exit 2
> 
> [Severity: Low]
> Should this also check that perf was built with libopencsd support?
> 
> In a default perf build without CORESIGHT=1, perf list pmu and perf record
> succeed on CoreSight hardware, but perf script fails in the
> cs_etm__process_auxtrace_info_full() stub and aborts the test under bash -e
> instead of skipping.
> 
> Adding "perf check feature -q libopencsd || exit 2" (as in
> tools/perf/tests/shell/lib/coresight_exception.sh) would skip when OpenCSD
> decoding is unavailable.
> 
> [ ... ]
> 

Not consistent with the other tests.

>> +echo "Recording..."
>> +taskset --cpu-list 0 perf record -o "$tmpdir/data" -C 0 -e cs_etm//u -- \
>> +	true > /dev/null 2>&1
>> +
>> +# Only CPU 0 has trace, so -C 1 filters out every buffer
>> +echo "Decoding CPU 1..."
>> +perf script -i "$tmpdir/data" -C 1 -F cpu > "$tmpdir/cpu1"
> 
> [Severity: Low]
> Can hardcoding CPUs 0 and 1 cause false failures on single-CPU or sparse
> topologies?
> 

Doesn't exist in practice.

> On a single-CPU system, perf_session__cpu_bitmap() rejects -C 1 because
> nr_cpus_avail is 1, so perf script fails and aborts the test under bash -e
> instead of skipping with exit 2.  Pinning and recording on CPU 0 also fails
> if CPU 0 is offline, excluded from the current cpuset, or has no ETM.
> 
> Enumerating available CoreSight CPUs (for example via
> /sys/bus/event_source/devices/cs_etm/cpu*, as in test_arm_coresight.sh) and
> skipping if fewer than two are available would avoid this.
> 

