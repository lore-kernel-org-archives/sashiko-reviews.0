Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334920;
	b=P6NQ1hQzQix0V9Jz/P7mhKhLPpX9c4fcd6Wu9tSOemHRX1mU982SJUYLMyGt5hoa1BM2
	 7ch23dQnaPTTwpi4nBwi/vyuCFYnhflg93dolRmJOIIkKQrF/AevNw8hLg6QJpOChCnrj
	 bWdTwyaSt3oytod8pewAKUc+8u3UdlqMcBvB5PMdEMWazmoSeBacXlUGgkbN/CpCYdIu8
	 DfVALzriTcTg85LH19FAwx0/pSGUXs/By9w1CD51douS14wPoLNAJaLWZ+KISTivb3OTd
	 y7iMefLI9gxB0J2eEK5PMi94e5Y9qre4WTEpKQH7gJl+PcmK5D2nH9HmBmMZWxxmPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zn2QkwsuNeS6YI80LtoF+wIjKIyoUZ20Vy+USzrVWFA=;
	b=tX3RmKeTaf+vMyV2f18em+AALsm2Uq47O1bQd0hpTAo/a0h5t54gHwEk9x7Age9B7VNW
	 uiqTy+TZVphTS1i/K2Oy3tZA8iqHK3Sv9xCH0F8FOMTvgHDt4gFVZDXTu7Yc3XpXrOwG4
	 ZoOSElXQmZe5FnxeHiisjwFLB0OnoSEKjFOpDe+DNyB+htVtgUMs9PXmxyQ06/5NJlg+L
	 Fwwbg+nmKiC2wYFvorDZreYVXKPu8bf5RYjNWXE1M93XmbKh23a6Q0XsfBIlybM0GJ+B6
	 1aA/8BK+nHUVTH7kbEcmwMamQ2ErHeFKZZbBwh93S0pvqX2kdGazWP1YKnl6b1IUdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rV8m7ZhJ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EDE606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rV8m7ZhJ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso689285f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334918; x=1797939718; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn2QkwsuNeS6YI80LtoF+wIjKIyoUZ20Vy+USzrVWFA=;
        b=rV8m7ZhJOdIe2hzKhNTAhVBDI/4z/ylZ4e/VvD92AhY1j+aaIh19aUd9nYEbsAAMpk
         czYCkC2NusJLtEvHyy1OakxEl7uErlLg0g7uNzpVh5QhVK65YEWcVlidTCcSqAwAjeWJ
         Xv2+HsQMEAXcQcINLfuTGp9HyqxiMVpxzTQTQ4QCYq5T2C7k5ygrfnqwcE8/3vIBnXYW
         3yh6bbwfcBS5lY9269neY3VDJAkKh136T5vr0aibzV+RLtRrJ9koOQHQTwmu/XJVihC8
         gLMGOqvUtoG2z6WRAVSexby3RaGGeDZMXsIFS7X+3YT8V1ugSVzpIAoDTzGtXpnFJXU2
         Y5xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334918; x=1797939718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn2QkwsuNeS6YI80LtoF+wIjKIyoUZ20Vy+USzrVWFA=;
        b=hh6FXp7FpfmDhyS0zK0WwIQofqZGeQ1eSsxCBTG9vrRID00Qx7EQSAwrMMvrdJCl4c
         C0xZfBKfzD1MRP+CjKGZFIEPdwt/ZB2JA3xm/UdQc94GAG8qeOCN3ew2hC/6nvx5Yv/j
         ZTaN+uHR4g3wIQhY/T77FCsz1aXQgdKvxwQ+ET2meuVnwoVTNdSVKAa/hWbYnZ0LRYjm
         scJj+od6tODunXzC7QZR66GsWEWl1XKJuRanIvYuKJlFPjvcBFunyR3S8h5R9WNQYF8z
         JcEd9uWS7uKYpN81TOJldzTLONYp6w1p+tElp+Y6My5zmgeK+17hrv7tfAwqLDp0WrLy
         V4Iw==
X-Gm-Message-State: AB4q+uF3AQHV7M7EmKWafGXor3oeLScyYKNcKGx5M/T2mo6sNovl5b7P
	kMN4CWXS5fs348TejRaRtoz/v8kkGZrotS3RY6ulob31pDh98JezLjwPrcerFuV8VzxpnDBTzy/
	i1ezNsamyCw==
X-Gm-Gg: AZFdTZeaxMIoxNi3RxEVPv4FjPL4aX23K7hHcI1N+jqcdYaKzxBl4ijktsajOsxLPpU
	IicqubUSHybv4Mm9jZyWxLtWcVIC6EN09VJgZsZx8+x3OT2b2uDYSHtSTNZ1bJttExrQwqpAh0/
	B+MQxexmm8U2/bvVKO+r+SzUHAXuELj0kLvvJgZX1wk0TMdgfKZCMx5UAhk8LzMO1TDUAZ0s9d8
	ty4GwkxrDvUjb5RSAqMCrAcSarEMWVMHZWwye2CNqp1rAHYgHVL1lwwPfxYNwjBFSjkldJlbn2o
	xvU0F+i0nDoI+u9F65mFSXm3slPoVuZKprkS9bHcBbRDuAWeLtt/7xlBLpQWhcKTXjebFu7YcWC
	a0aRaO4WYu/aLlDo43idnAppCaCDrMjtslQTfMr6bxBdcSK7ROL96P10L3lG78IkfMuL6tDkI4R
	wllALi3IXCFPujVUCFK2nO4Rv4/k+bSncZOj5IFeSryRgYtX9BOhcJpNxH/ddz4NFF776RhZYp3
	wEFp3EwfzQPdnF31YkK3S9iv/mxWK9McmvQmUxtiq1EKEkgdqIRhsHHS4aTQ1Q6HKRKQjxx/CRT
	Mw9c9kHvVAsMq+5z/LciUWwdzNnRwtEXHg==
X-Received: by 2002:a05:6000:481a:b0:4e9:2177:955a with SMTP id ffacd0b85a97d-4e9217796b7mr3967052f8f.11.1797334918185;
        Tue, 15 Dec 2026 03:41:58 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2159639f8f.20.2026.12.15.03.41.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:41:57 -0800 (PST)
Message-ID: <42061847-813c-47de-bccb-b79c5de086e1@linaro.org>
Date: Tue, 15 Dec 2026 11:41:57 +0000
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
Subject: Re: [PATCH v3 09/36] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-9-ded477841da5@linaro.org>
 <sashiko-outbox-268839@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268839@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf: forced JITDUMP_USE_ARCH_TIMESTAMP breaks 32-bit compat ARM
>    jvmti
> --
> 
> commit 55e187ac9f2f3e27e8a3a3e7cb9e08173fbdcf7f
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: arm-spe: Use arch timestamp in HW tracers
> 
> This commit sets JITDUMP_USE_ARCH_TIMESTAMP=1 during CoreSight ETM (on
> arm64) and Arm SPE recording initialization so that JIT dump records use
> architectural timestamps matching the hardware trace.
> 
>> diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
>> index 84a5d7392a5fa..d061173e581c3 100644
>> --- a/tools/perf/arch/arm/util/cs-etm.c
>> +++ b/tools/perf/arch/arm/util/cs-etm.c
>> @@ -909,6 +909,14 @@ struct auxtrace_record *cs_etm_record_init(int *err)
>>   		goto out;
>>   	}
>>   
>> +#if defined(__aarch64__)
>> +	/* The JVMTI agent only supports arch timestamps on arm64 */
>> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
>> +		*err = -errno;
>> +		return NULL;
>> +	}
>> +#endif
>> +
>>   	ptr = zalloc(sizeof(struct cs_etm_recording));
>>   	if (!ptr) {
>>   		*err = -ENOMEM;
>> diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
>> index 8d6a2bde28922..186e0d3c7f7bc 100644
>> --- a/tools/perf/arch/arm64/util/arm-spe.c
>> +++ b/tools/perf/arch/arm64/util/arm-spe.c
> 
> [ ... ]
> 
>> @@ -521,6 +522,11 @@ struct auxtrace_record *arm_spe_recording_init(int *err,
>>   		return NULL;
>>   	}
>>   
>> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
>> +		*err = -errno;
>> +		return NULL;
>> +	}
>> +
>>   	sper = zalloc(sizeof(struct arm_spe_recording));
>>   	if (!sper) {
>>   		*err = -ENOMEM;
> 
> [Severity: Low]
> Can unconditionally forcing JITDUMP_USE_ARCH_TIMESTAMP=1 in
> cs_etm_record_init() and arm_spe_recording_init() break 32-bit compat
> Arm workloads using libperf-jvmti.so?

Extremely unlikely to be used.

> 
> When a 64-bit arm64 perf binary records a 32-bit compat Arm child, the
> child inherits JITDUMP_USE_ARCH_TIMESTAMP=1 and overwrite=1 prevents
> overriding it to 0.  In tools/perf/jvmti/jvmti_agent.c,
> get_arch_timestamp() only handles __aarch64__ and returns 0 on __arm__.
> 
> jvmti_open() warns when perf_get_timestamp() returns 0, but still sets
> JITDUMP_FLAGS_ARCH_TIMESTAMP and writes zero timestamps for every JIT
> record.
> 
> When perf inject -j later passes 0 to tsc_to_perf_time() on arm64
> (where cap_user_time_short is set), (0 - tc->time_cycles) & tc->time_mask
> wraps around and silently injects bogus future PERF_RECORD_MMAP2
> timestamps.
> 

