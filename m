Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335011;
	b=ZQ556YLX3eDP7HDoSk0Aj7aI8NAii2N8dbT4qZs2QHUBQnQMvpmdRjZY3o7qel+0z25Q
	 jlO170XSU/B0WbHkP6yv4LQaY+3yNMPK9NMi24csWNufeJtnajtUzMxzMREgdQSc2KxbM
	 4LLRyd89q3R90A3ytO1pLfZJ30aEjlbVpp8crDWEhkR6y+WcX2EUVLfFXgEdk04d8MMEj
	 TtoiMHFwh0vsybDrjRE6BOSdKobNTCiXlS/11X/vFLuESavrsNqNdsuvjM5uvPdOvxgX9
	 Uc1W2RvA7NhlDb2POWSBRlU0o0GZQy/3Hcur3vxI5WFdNOGilFUtEhaFpGKQS/Q9RCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FHPK1QV6db9hIFe+8WnirTlw602hFY7nw2XrzzvL8Vs=;
	b=DgEEy2t1w+0ucn4S6Sidxb0ZGkJCEvJK6vGLkeru7MKaYi9OpTO4j/c5WVvZjyhdD/hs
	 7Y6xX/TU9NLyfuwgbahfUiqcV3qZT1b3TGmDRhNoymASiTKuCSZ1haE9YFbAM4kieliv3
	 BQMSMNJZjEFWgB4yn8MWpxNsK3LCHF/JYQym4u4PxOcP6/p0/OQnUC56AL0/fsnO05Jvf
	 hdGSPqfl1nPItwi4mmkXXXvLCsG2frxDB6Xkj8563oKCstv2Cj50HUdfSeEySZzINYZmz
	 YzAthPAyZ7WViqBaCFKMqXfzt9R6I7LxznQ2HfWOQzNINl78L01UU/GwwFfLJOcmTQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rsKH1WYs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4084B606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4084B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rsKH1WYs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so4272555e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797335010; x=1797939810; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHPK1QV6db9hIFe+8WnirTlw602hFY7nw2XrzzvL8Vs=;
        b=rsKH1WYser1duT4KWm1r5VwdH/6cBaMKCN294EXARdEyqky0Wqzm+K9G2Pck382r5k
         Wc/CqW6ZG1oXHXg2Oqe1irH2hddkbEj0bQtQGeK3uwfMcPOz21VkZesZ4QEgy1SbDb9Z
         YD/uKX5OPc9/m29vUSGjzPvExbjvU4LOPNkfmkg0C965WVpcEioX6l0XxpbZ+TPFH5uZ
         55UPXXYlC01bJ9y/mSYbhq3S0CtXX7KKpa6b3ddIeYZkHmi4EmPcXfL0GDOn+CAXZWev
         zIgNrhpbbofQIPoJLwYCd7BLKDkvFnGRmFf/0/j121G0bZSi2Wap3NQ6d1VPeFGMfcOT
         OTAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335010; x=1797939810;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHPK1QV6db9hIFe+8WnirTlw602hFY7nw2XrzzvL8Vs=;
        b=Fqy3mfJ5urqyn2V8p7AmjH/+PA48iFmxLSkSVK/pEOS9Kci0ErEBM5WgQm6LjwRt+w
         gbyJJEYbEwzvEWTdwxJouBD771WivTVAPr9cFqtXkbEL5ivYjuHo3Z9dus9NU0wmcyKa
         Cvl8LBSQ98/eflZtPsqgZ/ggyO80VZWG8IUlZqaNrQbziXmgAG66ZZwV0466cOWzeF2E
         1XeWjNep5AOWN3LaXySwJ1zZcXLDfMRvGi4aoMxFdfn9uxoQan/98gH49Kl3Ur/0Aps5
         w8hNF+hL2Cdfg2DVbTjMFvBLXcoz5ogu2DMcNYiks8g2qCeI6Kp4tP4yAZTDvk9OXjPz
         zqZg==
X-Gm-Message-State: AB4q+uFw406mpsqbZ95mJ9cImGlfwLJTOfkgGqHhZpk1Wc79M9DTbvUU
	c1K45a/8+GgUTU+0Tq1C3kUG4tHwY+Nxw9bwJzKhTUUBV1SdiOfVtf6F56unkmgl2sP6klAREF1
	emhSAVtqohw==
X-Gm-Gg: AZFdTZe9yyH5f6JCHiVhumYMPJkL3uRn20Yey01aE3SwcvSzKI0t0Za23Sh47H6XthR
	xl87auMDzHKdORKBXV+XYnPvZeWOazhyQimZFcT05F95Vo/D4W1nZbJOgc2BkzKXMggjHGbxqJJ
	BV8+cg2F69fIp6nTXadTmsWDR4svIVq+pQiJ1lQk0Sg8tJWWs8BOhfazwnmNS2GVmJywDgM6nJ0
	skEM2sCYp4BWeT9pR5lnX231xC5W93ulHsVGXG9aSmvbLf/tQg0Tdy9ckWB2FXXaxB8jAP/cV3f
	unrGBe3X1tFtx9a6WXbjdkN1Q+0PI3kdkRSbRi1ftDYrf6Pq5tnaCvqEELKhQREgCJX7PY92fNE
	gugZOdcC3ZJHjqgLsiXNR9JEAvuQopHWt3K4G/dnbrmrPJkWikuzGcFzXYWU1CXOsAAQ+cgyWdH
	2ISaAJ43kw6Kar1GLD/xRiE1eEUb3Ynj9yH4A94h7X5GTFeZgc8SUv772Tx89YJrVxy7YIgEo6e
	7Li78lAWOC+vTal65WYtIuW+Rjnyk/kiXySC4dQgrQY5+p3TKaW496CMZ3ii16ntKzkZYtlYRdx
	3mA+h3J9S1SVc/uCWsYDb2YWH0b26szU7w==
X-Received: by 2002:a05:600c:3e0f:b0:4bd:8846:fc42 with SMTP id 5b1f17b1804b1-4bd8c4ec53emr35254895e9.20.1797335009752;
        Tue, 15 Dec 2026 03:43:29 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3254380f8f.42.2026.12.15.03.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:43:29 -0800 (PST)
Message-ID: <9118f139-715e-4a96-b797-2ad3216054c8@linaro.org>
Date: Tue, 15 Dec 2026 11:43:28 +0000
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
Subject: Re: [PATCH v3 17/36] perf cs-etm: Use time from Perf samples
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-17-ded477841da5@linaro.org>
 <sashiko-outbox-268862@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268862@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: cs_etm__synth_events() unconditionally sets
>    PERF_SAMPLE_TIME
> --
> 
> commit f9a68ac805c2ba22aabe976158ee183f299479fd
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Use time from Perf samples
> 
> This commit uses the timestamp from AUX records for synthesized samples
> when virtual trace timestamps are unavailable, replacing
> latest_kernel_timestamp.  It also replaces timeless_decoding with
> has_timestamps and initializes both timestamp flags together while
> respecting --itrace=Z.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 374375b7c55a1..80fcdda324a5b 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -1905,10 +1925,7 @@ static int cs_etm__synth_events(struct cs_etm_auxtrace *etm,
>>   	attr.sample_type = evsel->core.attr.sample_type & PERF_SAMPLE_MASK;
>>   	attr.sample_type |= PERF_SAMPLE_IP | PERF_SAMPLE_TID |
>>   			    PERF_SAMPLE_PERIOD;
>> -	if (etm->timeless_decoding)
>> -		attr.sample_type &= ~(u64)PERF_SAMPLE_TIME;
>> -	else
>> -		attr.sample_type |= PERF_SAMPLE_TIME;
>> +	attr.sample_type |= PERF_SAMPLE_TIME;
>>   
>>   	attr.exclude_user = evsel->core.attr.exclude_user;
>>   	attr.exclude_kernel = evsel->core.attr.exclude_kernel;
> 
> [Severity: Low]
> Should PERF_SAMPLE_TIME only be forced when etm->has_virtual_ts is set?
> 
> For older per-thread perf.data files recorded without -T (before commit
> "perf cs-etm: Always enable Perf event timestamps") and without virtual
> trace timestamps, cs_etm__resolve_sample_time() maps the missing AUX
> time to 0 and perf script prints 0.000000 instead of omitting the time.

Edge case with no harmful effects anyway.

> 
> Since attr.sample_type already copies evsel->core.attr.sample_type &
> PERF_SAMPLE_MASK, setting PERF_SAMPLE_TIME only when etm->has_virtual_ts
> is true would keep timestamps whenever either source is present.
> 
> At this commit (before commit "perf cs-etm: Decode in order of Perf
> samples"), cs_etm__flush_events() also still walks !etm->has_timestamps
> queues sequentially via cs_etm__process_timeless_queues(), so enabling
> PERF_SAMPLE_TIME here emits non-monotonic timestamps across CPU queues.
> 

