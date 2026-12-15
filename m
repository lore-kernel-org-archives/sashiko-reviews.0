Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334872;
	b=BxneVLjfN/4nyYAlhbbDoYwDHeVn/W7WyGkC+6hly4JRoZ+jihkCgAQX8ym9fB0jjqNC
	 Z2t+JVqmKE2/a80zqJ0Qr0JNjthzHiBcUD7aeqa6xMDJKoM45qDzDjFrl6YJwLpdzxVvr
	 OlRVk+2FkDwHKYjh7Cb8Hd3fB9lAMWW9COvfUMkpq1z9ohF+J6b15Gp9I+3fEJRZbjhIx
	 j2j9tZ64a5ug0Ff0wbFQ0Zx/+1WwlknCHJ9o95593RHHP1ETJ5byggIRVjh3vZRZ1yGcV
	 PnXFfFJRigNHfnXLG2urF3ByhfiYh2Fn6VXgsckZ8zGPKcNJQX/WXP2FxammZb5yO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bjONkYtqRakuo9DgMs4XDlM8VD43F+zxtG41wEDYj9M=;
	b=Sqvfo/lEiyG0EPNGkWrrtRjqLid6lZbuZNZ5f/nHU3wRNR+K7xehUW4FKQ9t/MwTL8jO
	 AQytPc0Y2QkVUV0BXVeplkEarn/1ldvv5DOnzM3p3hu0/BhbxujjJUsQs8YkCi8C45ANQ
	 8+pIqc0wuwijdWitG0ZFlSifm+aNkbcOLviWb0Rfo4Z5KQkQvXvI0hYwT+uOyp892QmYr
	 3u/0no4qoZDZIF9qh6SAOCslMsJ7cXcwLxaMOwNS9K6fZz7dV0N2pPZvh5Xn6eQUmGUWS
	 F5PCeH5rvSaIcccrPFNoposO+VF9J2epOHl3F92G1AJCNWjFFNIZlaRHiwuPDQ1NwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vt/P9ddU";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C51606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vt/P9ddU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd81927addso5985515e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334870; x=1797939670; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjONkYtqRakuo9DgMs4XDlM8VD43F+zxtG41wEDYj9M=;
        b=vt/P9ddU4HDsitXtqSVcdohwXDsPZ4d3oRF6WXyG+opldhKCcmyyCi5+APmaW2dwm9
         YDyJKjtd0lSU6ege3wSyZ9WNddpS9RCcqZNoOZ1RpXr35klwT4RbBg66LJxyx/8Oaj0b
         2oyqvbUk32RzVIs0zBEiI1Bn4dY/dv/9xeMCrfOFkLB1zWBNUiatCCJCcLP2hWCqLZUW
         z/2FhT5SxPo3DQua88/B/8Maj3dl9Iqq2cBEy+5decGVO+HuU2J7/+QjZykscmgj1hm7
         dT2AL+tPynRuy1qZzAd1aVLVKV4Y1rX5sQBoGtMfsI4FnAD0ncJYU6r/oGQHhy616kAN
         07Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334870; x=1797939670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjONkYtqRakuo9DgMs4XDlM8VD43F+zxtG41wEDYj9M=;
        b=1WRO7+nOheuuEdwlq6AMZyCh/nBYifQUH0d4XSuSVjCjY8E3Uqag4BNlEMlz9YKl0o
         ZOLDCF7MNXhHS9upQnvUTqr4gUiubps8SpZoDZfngfyp4CSKMmVe91JmcxZrVgaoMUhA
         fZdTHX4vK2CX39WJJYmfK/dqk2LY0n+ieFwqeBDzebwcZbk0Ll6Qn1dERJk08CkdVkHo
         VXJm2E72XwHKuDonacjeUI26IJ2GkKtF9SrtEuORxET14L+MEKG45YRjvxNdqZ976uCc
         wG9ziByzxJbxM1MpADJU9J1iccXUQHtD8+jGB5WBWcmH/BL1q8yJLRN0sVA/GliX2Ajb
         Pm8w==
X-Gm-Message-State: AB4q+uGx2sfOUMKx1L/bxjXf4/5OUcv342uhcy8kWKtAv7AJ+VenspxW
	OBLwli3xt+agTGS7WNXXHFIfaBZtUKZeIdlifFDEmI/5/anMkKzdqurNspoFspxL2J9mN9uH2en
	VRP1wlkzsww==
X-Gm-Gg: AZFdTZdySddemXqyvXIF0F1O4LVAM5gVvyTqGNwJ2G6QVtGf87lhy0rh1VUsGughdI4
	oK92lC9eQXOf8ukkkvv8S0AxRrgTjdSNBybjzsfTZviGHj2nIVKOul1pi/7b+BAMAy1kgxaivGn
	xtSrLnqcieNlkkWYrFuQwoBiyKPWitmUS5dRAp6PGdyuQ9CN9tJDkII187Z1DEsPHbOeIvtQuvk
	opUfpRb17OUpko6KCH7iUaDCL8qBgFXV1mw5d5TcYg6S72QWGwF3f+D7bV1zPFJXUM/RvcHBGdG
	3dZTQzYY2VLVdF0DBmXwa4zT50hcy76blzlFuQYnllOiYKtcFt8IuAdiyQFerlXvpdxMOWYnYz5
	Q9/AxLMM+sQPoVskvSDqpjnj3l1PKV9SSTggNoKEMl5hzXayAXUcHqBwJCPwTuGodJ5CX7MA5S1
	lwN395LoNH1JAeKnT805p+pBdmVzltyevZgyjvN7znqYYUF6fV+Fy084c50zaBdXwIs8JrNznf5
	tVNfW138JjbvRnjkVF6bdvL641a5EmnyNjNKooADHmGHpGh9FRgmtn3Fb74Gk1zcRsQolw7E04M
	5ykheP6sX/kYDVRqLpuIuEkn7dAbDP+1HQ==
X-Received: by 2002:a05:600c:c172:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bd8c1d5bd7mr31079605e9.11.1797334869938;
        Tue, 15 Dec 2026 03:41:09 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3209157f8f.2.2026.12.15.03.41.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:41:09 -0800 (PST)
Message-ID: <7e660f64-b76c-42f4-9465-7ac45801d15d@linaro.org>
Date: Tue, 15 Dec 2026 11:41:08 +0000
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
Subject: Re: [PATCH v3 07/36] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on
 arm64
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-7-ded477841da5@linaro.org>
 <sashiko-outbox-268838@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268838@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:16, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf test: unconditional arm64 arch timestamps in jitdump
>    workload
> - [Low] perf test: get_timestamp() duplicates arm64 rdtsc() helper
> --
> 
> commit 5954a3e7da09d5c357c6a9a865ce6092d7b80cd2
> Author: James Clark <james.clark@linaro.org>
> 
> perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on arm64
> 
> This commit adds arm64 CNTVCT_EL0 timestamp support to the JVMTI agent
> and the jitdump test workload.
> 
>> diff --git a/tools/perf/tests/workloads/jitdump.c b/tools/perf/tests/workloads/jitdump.c
>> index 01cbbbd564e8d..8422b66ee600e 100644
>> --- a/tools/perf/tests/workloads/jitdump.c
>> +++ b/tools/perf/tests/workloads/jitdump.c
>> @@ -34,6 +34,11 @@ static inline uint64_t get_timestamp(void)
>>   	asm volatile("rdtsc" : "=a"(low), "=d"(high));
>>   
>>   	return low | ((uint64_t)high) << 32;
>> +#elif defined(__aarch64__)
>> +	uint64_t val;
>> +
>> +	asm volatile("mrs %0, cntvct_el0" : "=r" (val));
>> +	return val;
>>   #else
>>   	struct timespec ts;
>>   	int ret;
> 
> [Severity: Low]
> Could get_timestamp() reuse rdtsc() from util/tsc.h instead of
> duplicating the inline assembly?
> 
> Unlike libperf-jvmti.so, jitdump.c is linked into the perf binary, where
> tools/perf/arch/arm64/util/tsc.c already implements rdtsc() with the
> same cntvct_el0 read (alongside x86 and a weak fallback in util/tsc.c).
> 

Doesn't improve anything and wouldn't be consistent with the existing code.

>> @@ -55,7 +60,7 @@ static FILE *open_jitdump(void)
>>   		.pid = getpid(),
>>   		.timestamp = get_timestamp(),
>>   		.flags =
>> -#if defined(__x86_64__) || defined(__i386__)
>> +#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
>>   			JITDUMP_FLAGS_ARCH_TIMESTAMP,
>>   #else
>>   			0,
> 
> [Severity: Medium]
> Should the jitdump test workload gate arm64 arch timestamps on
> getenv("JITDUMP_USE_ARCH_TIMESTAMP") instead of enabling them
> unconditionally?
> 
> With JITDUMP_FLAGS_ARCH_TIMESTAMP always set, perf inject --jit fails in
> jit_open() when PERF_RECORD_TIME_CONV is absent, such as on systems with
> arch-timer errata workarounds where arch_perf_update_userpage() leaves
> cap_user_time_zero unset.
> 

Unnecessary edge case handling for a test workload.

> Even when PERF_RECORD_TIME_CONV is present, arch_perf_update_userpage()
> exports sched_clock conversion parameters, so recording with perf record
> -k 1 (CLOCK_MONOTONIC) puts injected MMAP2 records in a different clock
> domain from the samples whenever the two clocks diverge.
> 
> This unconditional change also contradicts the commit message, which
> states CNTVCT_EL0 is used when JITDUMP_USE_ARCH_TIMESTAMP is set and
> does not mention changing the jitdump workload.
> 

The commit message is talking about the agent, not the test workload.

