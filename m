Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344265;
	b=JTvzykHpGqfVDvsp5p6dX45ySleMAfrhr9XLz4bRR/y9cUBXQPpjDfvNBeldsZAgw5kE
	 jeKtNzMrHRrnsCL0mq77LcRt5ixHAXv8GsHrTDufAr7VFsVIBpOAy5XXH8Yg7+StFQbSQ
	 of05qYT8O5k+kqpbOfT3bDrl0q/5MR0VyU+r3v268DWtqlVPXxZK1om8WJO6PiIp5DXWg
	 8njwSR4xFlGdpIjTsuO1yAuBCrfJsIK8TjiBWbHtijEYzj3Q4dorg3cbJBnjbVJOscqJ3
	 yR1AV6/i2vGwKiSQviswyY16pYGkavgHKsoThD6x1ZrzznOIHtbwHsUj1V/TZQq0iHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qGfS+yTIguMRAtVpRo2+HEiZs4vIl/floht/lXV+Pbo=;
	b=Ovqg5RaTukBf91iP4yYZaokPX2h5joakw6zwh1dyTErLMxJNikYRbmIx2p176F9tFECE
	 fE/Z7cK2gp5RUvS5oru2cnftN3fnmNBjYS7FTNLc13f/131JgBkoHua3MIA3Q7AjudaLz
	 uv2CAqVc0YPjX1XjQn3ZV4hegLHbmMKFHV9QF77O7Bgg6UTp/TBc1tiot+E9QQKec2oJg
	 aro8ePYRjO3ewpoL8CVK9TSpUh26PxAM29TStgcegqtFkfC7j0wZCy7oxPCcYlZrNf2II
	 a+gEcwlXUcQV39UY80fxMUFiRFAeuj5DdD04ZB7fv6CDHgmwOQyabj1aqBcGct3RTiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qFwwjVwc;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE27A606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE27A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qFwwjVwc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso8134665e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344263; x=1797949063; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGfS+yTIguMRAtVpRo2+HEiZs4vIl/floht/lXV+Pbo=;
        b=qFwwjVwcAKJHEsSxiYFHm6HKP117qiqvsruHXO4SmB1aR8SC6r+JeODTuQADW1uYkE
         +iopokU3y5qPsGR+iM9u7PriP3QMej0CG/6HE9fd222vg51GkwLwjoSsqyoqvtzxi8WG
         xwaD06GnOH80YmODqDoddVvPHWSYVwR3KkCjxR6sJzp08rbU+Zv4KLBGbLDeoOP5AlIa
         NYV3Ufc2Vcu2y6dNgh01015auXZOB/nhp5eDMWRlg4Nwjf0kjOxjIpY7Rw/DXXU5e6GD
         K8ova3l3YzukEuyDQhg1MK9qSRO5vrjNttM3LXPfixvLTGgYqPgfoygUwoaMgqUlKM73
         i9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344263; x=1797949063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGfS+yTIguMRAtVpRo2+HEiZs4vIl/floht/lXV+Pbo=;
        b=fOp90KY3jY20kDR23ZNTSF6Zrr+/p3iUz06E4xrcyqRJQiC/bISZZl8FPa5sVzZjr0
         DWYLyjQFmFidhRF0jjGLlPza/k7f48tbueN/223X7zeEp1z/RxmtHMmdtQTE84YzUYoq
         QrK/VLItcrEDIIo1FmpKtb5B/OgRVUNID/h29JZHEMUMLZZPV7qA6c9Bq6VLdabS6JJ+
         qeiAtJXz8CyjnQom76a0SLRkeKGZxa/wUxQfMqb4jY+PXwOSnM33s6hSdEEGXrRrK5d7
         KRgCmAtnmwo9rvXpVx3Q+lpTTYhRV6iU5Se05gYx/Uex6vhBt/jdrApN0lUniynuF/ho
         ytzw==
X-Gm-Message-State: AB4q+uEvjaBCnbJ2QiSJ7PU5niWsadxj4h43Pv7/b+3Hn6hcUFxgi6Y6
	kn52NUgvdXoOotcKkPHDqJ+g/IxLbuVJKNDM5/bZidWBjYYbD/rGsDRUKT1bnX2r6WJtwV9ieFa
	tZFmzCL9dDQ==
X-Gm-Gg: AZFdTZe1jJXS0zRKkaf2v1kkNipRFGGUd9Rn83OJHa6HNzsjkX6D3zQWR5+mVvjJZyU
	T0xmMu8uBLp1mStyuoa+LxGcwCvOijB/irSi0/ZzCAJZKV55K+X6AjDC9+IgFqEkX2vrZk3dJ8R
	iQ/ze+zfN5zVHdXXg2cRz0FohMjsGjSPnNpAgC4h5uzu63t3KeniyiAjRKZp6HoZS3enn23ky9f
	gaTgtkG9eR+V3GKZbmC5X+34GRqCJsd8dZf5nbk9UUUG4TWbr9UJUyS4PMnF8lO/svvXr6u983S
	OLbUZ5GJmz+C90nBBXe3c3DQCoiu3hFSvq1vXQkgi4xii5FXkkSeED/4Slmlm4XlMoz9k9kyNVS
	qNReCFI1wCpPUqkg6YW7aef/JEjMd64aAmrWrjJEpuY0H4BQcaoC2mDZn4buVpfqKk6HitQlM0l
	YdGADD6x2bupSEj+ZzmElcg0Qtogx+GDdTaNkkwzeIfwHCULrh7xnuWGimNTOot1Vy/3r9M5LVe
	M8PD4l+YGO07sY1XmTm6T/wVWt9sa8pd+mko1AeK+QnHXREf3X0ob/B6vHUO881mraj0CnGY02n
	9tlyAJEyUV7A0XygxvRyRfrODPGbhHPE8Q==
X-Received: by 2002:a05:600c:4f15:b0:4bd:9195:981b with SMTP id 5b1f17b1804b1-4bd91959e6fmr4038595e9.33.1797344263090;
        Tue, 15 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm3988429f8f.12.2026.12.15.06.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <7ee90291-006b-49a3-aec7-0156676ad0b9@linaro.org>
Date: Tue, 15 Dec 2026 14:17:42 +0000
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
Subject: Re: [PATCH v3 34/36] perf test cs-etm: Test decoding of kernel
 modules
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-34-ded477841da5@linaro.org>
 <sashiko-outbox-268899@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268899@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] perf test: kernel_module.sh fails without libopencsd instead
>    of skipping
> - [Low] perf test: kernel_module.sh perf probe gate causes spurious
>    skips
> - [Low] perf test: kernel_module.sh [ -r /proc/kcore ] misses
>    CAP_SYS_RAWIO/lockdown
> --
> 
> commit ae39aa3eef554c872310c6706c9b09161e45ba1d
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Test decoding of kernel modules
> 
> This commit adds a shell test that records a kernel CoreSight ETM trace
> with --kcore and verifies that etm4_enable and etm4_disable symbols are
> decoded.
> 
>> diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/perf/tests/shell/coresight/kernel_module.sh
>> new file mode 100755
>> index 0000000000000..e1de96a06e7ae
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/kernel_module.sh
>> @@ -0,0 +1,59 @@
>> +#!/bin/bash -e
>> +# CoreSight kernel module decode (exclusive)
>> +
>> +# SPDX-License-Identifier: GPL-2.0
>> +
>> +# If CoreSight is not available, skip the test
>> +perf list pmu | grep -q cs_etm || exit 2
> 
> [Severity: Medium]
> Should this also skip when perf is built without libopencsd?
> 
> OpenCSD decoding is opt-in via CORESIGHT=1, while cs_etm recording is
> built unconditionally on arm64.  Without libopencsd, perf record succeeds
> but perf script hits the stub cs_etm__process_auxtrace_info_full() and
> exits non-zero under bash -e, failing silently instead of skipping.
> 
> Checking "perf check feature -q libopencsd || exit 2" (as in
> tools/perf/tests/shell/lib/coresight_exception.sh) would skip cleanly.
> 
> [ ... ]
> 
>> +if [ ! -r /proc/kcore ]; then
>> +	echo "[Skip] /proc/kcore is not available"
>> +	exit 2
>> +fi
> 
> [Severity: Low]
> Can [ ! -r /proc/kcore ] pass even when /proc/kcore cannot be opened?
> 
> The -r check only tests DAC permissions, which pass for uid 0 without
> calling open().  open_kcore() enforces CAP_SYS_RAWIO and LOCKDOWN_KCORE
> at open() time, so perf record --kcore will fail instead of skipping in
> a container without CAP_SYS_RAWIO or under kernel lockdown.
> 
> Opening /proc/kcore directly (matching record__kcore_readable()) would
> skip cleanly when open() is denied.
> 
>> +
>> +if ! perf probe --dry-run --module coresight_etm4x \
>> +	--add etm4_enable > /dev/null 2>&1 &&
>> +   ! perf probe --dry-run --add etm4_enable > /dev/null 2>&1; then
>> +	echo "[Skip] Kernel debug symbols for Coresight aren't available"
>> +	exit 2
>> +fi
> 
> [Severity: Low]
> Does gating on perf probe --dry-run --add cause spurious skips when
> symbols are already available in /proc/kallsyms?
> 
> Even with --dry-run, perf_add_probe_events() calls
> apply_perf_probe_events() -> open_trace_file(), which opens
> <tracefs>/kprobe_events and fails if CONFIG_KPROBE_EVENTS is disabled or
> tracefs is not mounted.
> 
> Without -f, get_new_event_name() also fails with -EEXIST if
> probe:etm4_enable already exists.
> 
> When coresight_etm4x is a module with stripped or absent .ko files,
> dso__load() skips dso__load_kernel_sym() for kernel modules, so
> perf probe --module cannot fall back to /proc/kallsyms even though
> perf record --kcore and perf script can decode those symbols.
> 
> Checking /proc/kallsyms or perf kallsyms directly would avoid these
> spurious skips.
> 

More edge cases to ignore.

