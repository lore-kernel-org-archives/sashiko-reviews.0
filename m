Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344215;
	b=4DbmzQVx1K9CLZuEVFZrkpLoGeTcmuHDbrvOkiJJsMzQe4ccn5ygmImZ0h4sYJfkCN4l
	 Dpp/j74IeLTX4NUjlm0AzaDxaNXsJEMl1XJHa+y5kIfOhwqcnfuR2j9+UarpZrzOiqzSo
	 z9DGN/h3B/XcGnxAGbT/fFz8dg/BWr0ksAfXZd9/6tRU4pWQdY7JUDh9DZNGLOPhNwYw+
	 uHt5J+u8JVUcuBhi4OCBgGPKQLTsQ5p2ObSxewnZHuUxdVQeJeU259LVChcTIwl5gO0Rd
	 xH0Yp/maJaTOSbFZep6BS0Y9kg8phZsA+XURGK8ucMdkFYDjYuXV1b+atPq6KBX+LBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=37L/iFLaRTfD80t03Y5gKZTGaz/TryhUhDA6UzfD544=;
	b=NpzjcOwB1deHIHb3ivxpBHp9BRGKXKCjv+QgSzH0Q8dixssBd3Z5Pq6yho7gkrhdhjM4
	 YDqt0uBRB+7p6byUaoKiqv3wUAkm2PbTKkap2Y1ZZb9wz4nl9/U4wcitfmwy1Z1wfcTeJ
	 v17BAxNouy5Rjb0HQ9Srrj/L4NM6MDFJ1y7Eiq6ea+UwU4tSgXV05xXm7zPHawEVJk6X/
	 /gIH1HELnAKp3lQNx7BzsErbOuB4f5EyL23CuAWWUZyMOv2SC89I5m3HULcGpInZ6p3gv
	 9aVDyUa5Yky3V9tibGvZy+82BhTBcZ7camUViYcLvAPgYTkPyWfvD2OJokgZx3LKy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WC1AirQB;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3796606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3796606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WC1AirQB
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so7811795e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344213; x=1797949013; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37L/iFLaRTfD80t03Y5gKZTGaz/TryhUhDA6UzfD544=;
        b=WC1AirQBANk71ogpg2nQDXlo8nJdZ7lH5KImBa/sosMhNcbyRMhvubEh2YPe8VpKjl
         nund+an20Eje8jMgcb1Xn0SnoPBdkMj5etMS0cYnNYFmCdhpWLbwvJYpo7SvvVs3e1O/
         WRo7n9pcYRlVubGfOu9E3EKI13u0PH/OfsoxcDN+AtwMQA3XS0p6gmn/nZLuXditvoIz
         m8s8J042vjQ31MA5aWpKEMdXCG/VRfokh2WBNHw4BS+U+Tks3I5hpaBlaSRYEoDz2efB
         xWA2Xdrx2shPeCpWP7drj0ABAJ2KXlHJ9gSQNpRVwBzd9v8o4gthxzekn1NsdRr9S3XB
         or3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344213; x=1797949013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37L/iFLaRTfD80t03Y5gKZTGaz/TryhUhDA6UzfD544=;
        b=E7VF20l8QhTXHtDolm/cdIoRv9AiBStJsXv0CJ9V27bTwR7hpUwTWeONRwuRCMsx0S
         yqm1GPP7HWpJes6AK/0dNcFrOuP/6WboSprCJz0a8qcXXXEhq7mjC+0WwkBxHt8qSxTY
         Ks25qeSguuR+HLIKt31v/xfjNzmCuu0oBBHmJ+sQVGwunoDR/65cmtoSFdo+Ca/6UQwS
         OB/0SSqgkraJxyzQjq3kjxqrymNEEW8bVPkZhFbgw9KoAE4Vn9dMwd+gB/VhPO1cLs2+
         qM3lJH2pcWT2v9IdldujPOLPnTXxZ+Zd8cj6tBwYRr9l3fHS1u1ZoAsog0a57CbRUzhU
         reEQ==
X-Gm-Message-State: AB4q+uFx1PzE5evuvBrDZBI4ZBmWT0GvDqfYUN6PvS5z5m6zIMwwbmBB
	a30GK0YI2Kg901LPWospKhrBo8cRPKQid8HwqOUiZf3eSYXFwuS5HY+iJJCpHpVaCPT7AWdv6RH
	F92OaAQUuIw==
X-Gm-Gg: AZFdTZe/nciqjES0EB9OC4h+9OGujd2dH4EcI8mkdlx+t6ySsGC1WfTUfm4OKw9quVB
	zd/KWHC3sm4BAyu7Dp1/D/7sTZfh1xzx/atKRStqu6bXOBkbX8JvMngObV5rz307zREf5WKRIoE
	RfjZPBPeQGxRKH4u1TFW/vOmLnguaTor1JZp/L4GQd1cZGIaTaS3EjczVAOMmtZpUjC38cuOhES
	BGFh/RdOHcVB5DLj/Y/3ZYniFMrCZsheoo97zCez5R/tr5yAKorpXt3+Tl/aZRUuE8KXvHJUtbq
	q6QwZEvwQLpNJgt+J9jbZiKroEStCMMrpxUvjX7lSKQnzIn6Ath03VKOZaqBXSQej+J8D4uhT94
	eItBLm2zTbhT+YZrUDCBFbkq+Jgkbbj14wXY3niRshG50epmI2AnGTMAtLWglh/tv0CQXqg3//X
	g6AU7Igu4nujXXHApoDoLXHvirkymrMf0M4VBibNTlamFP4Oms/QAtcu4kbv+7ayVujYaq9ds7y
	roXRcWjzgVsY6et7DjGBEYgWmh/SnrwvtefBVRirGBPUdLJ7WAn0odUylwdIOcDvEeSxv3KeK2W
	mPuGXQo0CkRpXN18QwUw0PMY2pntLwb5A0n4JzrLowHqYwR2d113S34=
X-Received: by 2002:a05:600d:15:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd8d6045f8mr27012375e9.10.1797344213291;
        Tue, 15 Dec 2026 06:16:53 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm58389055e9.13.2026.12.15.06.16.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:16:52 -0800 (PST)
Message-ID: <fa8e709d-e2ba-4fb9-a2c6-a6808059d087@linaro.org>
Date: Tue, 15 Dec 2026 14:16:52 +0000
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
Subject: Re: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line
 test
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
 <sashiko-outbox-268907@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268907@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] perf test cs-etm: missing libopencsd feature check in
>    java-jit.sh
> - [Low] perf test cs-etm: missing JDK 11+ version check in java-jit.sh
> - [Low] perf test cs-etm: incomplete TRBE and ts_source checks in
>    java-jit.sh
> - [Low] perf test: unsynchronized JVMTI callback race in PerfJit.phase()
> - [Low] perf test: java-jit.sh manually exports
>    JITDUMP_USE_ARCH_TIMESTAMP
> --
> 
> commit d837adcc0b150f473eec37473d06f4a352aeb543
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Add a Java JIT source-line test
> 
> This commit adds a CoreSight shell test and Java workload that record a
> JIT-compiled workload with the JVMTI agent, alternate fresh class loaders
> to encourage code-cache address reuse, and verify the decoded source lines.
> 
>> diff --git a/tools/perf/tests/shell/coresight/java-jit.sh b/tools/perf/tests/shell/coresight/java-jit.sh
>> new file mode 100755
>> index 0000000000000..dde0986af077c
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/java-jit.sh
> 
> [ ... ]
> 
>> +# perf inject needs libdw to add source lines to the JIT ELF files.
>> +perf check feature -q dwarf || exit 2
>> +perf list pmu | grep cs_etm > /dev/null || exit 2
> 
> [Severity: Medium]
> Should this also check perf check feature -q libopencsd || exit 2?
> 
> On arm64 builds without CORESIGHT=1, cs-etm recording is still built in,
> so perf list pmu reports cs_etm and perf record succeeds.  perf inject or
> perf script then hits the cs_etm__process_auxtrace_info_full() stub and
> fails with exit 1 instead of skipping, unlike coresight_exception.sh.
> 

This wouldn't be consistent with the existing tests.

>> +
>> +# Require TRBE so that the trace always has virtual timestamps.
>> +if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
>> +	echo "No TRBE sinks, skipping"
>> +	exit 2
>> +fi
> 
> [Severity: Low]
> Does checking for any trbe* device guarantee virtual timestamps and TRBE
> support on every online CPU?
> 
> On TRBE kernels older than 5.19 without the ts_source sysfs file,
> cs_etm_save_ete_header() records CS_ETE_TS_SOURCE as -1, causing
> cs_etm__has_virtual_ts() to return false and breaking JIT address-reuse
> correlation during decode instead of skipping.
> 
> Also, on heterogeneous or errata-affected systems where
> arm_trbe_probe_cpu() disables TRBE on a subset of CPUs, per-CPU perf
> record opens events on every online CPU and can fail AUX setup in
> etm_setup_aux() or fall back to a shared sink.
> 
>> +command -v java > /dev/null || exit 2
>> +command -v javac > /dev/null || exit 2
> 
> [Severity: Low]
> Should this also verify that javac and java support Java 11 or newer?
> 
> The script invokes javac -g --release 11 and PerfJit.java uses Java 9+
> InputStream methods, while tools/perf/Makefile.config still supports
> building libperf-jvmti.so with OpenJDK 8.  On a pre-JDK 11 host, javac
> fails under set -e after trap_cleanup is armed, exiting 1 instead of 2.
> 
> [ ... ]
> 
>> +export JITDUMPDIR="$tmpdir" JITDUMP_USE_ARCH_TIMESTAMP=1
> 
> [Severity: Low]
> Does manually exporting JITDUMP_USE_ARCH_TIMESTAMP=1 mask regressions in
> perf record's automatic setup?
> 
> cs_etm_record_init() already sets JITDUMP_USE_ARCH_TIMESTAMP=1 on
> __aarch64__ before cmd_record() spawns the workload, so exporting it here
> leaves that automatic propagation untested.
> 
> On 32-bit ARM compat userspace running on an arm64 TRBE kernel, forcing it
> in the environment also bypasses the __aarch64__ guard in
> cs_etm_record_init(), causing get_arch_timestamp() in jvmti_agent.c to
> return 0 for every jitdump record.
> 
>> diff --git a/tools/perf/tests/shell/coresight/lib/PerfJit.java b/tools/perf/tests/shell/coresight/lib/PerfJit.java
>> new file mode 100644
>> index 0000000000000..30b22e952bd4c
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/lib/PerfJit.java
> 
> [ ... ]
> 
>> +        for (int i = 0; i < 20000; i++)
>> +            work.run();
>> +        command("enable");
>> +        for (int i = 0; i < repeats; i++)
>> +            work.run();
>> +        command("disable");
> 
> [Severity: Low]
> Can PerfJit.phase() race with HotSpot's asynchronous JVMTI
> CompiledMethodLoad callback?
> 
> In HotSpot, -Xbatch only blocks the calling thread until C2 installs the
> nmethod; CompiledMethodLoad is still dispatched asynchronously on a
> separate JVM thread, and jvmti_write_code() captures perf_get_timestamp()
> when that callback runs rather than at compile time:
> 
> Main thread                       HotSpot JVMTI thread
> work.run() warmup (C2 compiles)
>    enqueue CompiledMethodLoad
> command("enable")
> work.run()  (TRBE trace at T1)
> command("disable")
>                                    compiled_method_load_cb()
>                                      jvmti_write_code()  <-- T2 > T1
> 
> jit_repipe_code_load() copies that timestamp into the synthesized
> PERF_RECORD_MMAP2 event, and cs_etm__process_event() decodes trace up to
> sample->time before installing the new JIT map.
> 
> If scheduling delays the JVMTI thread (likely when java-jit.sh runs
> without an exclusive tag alongside other tests), the MMAP2 lands after the
> trace and diff -u fails on unresolved PCs or stale DWARF lines.
> 

The rest are extreme edge cases and not helpful for the test, ignore.

