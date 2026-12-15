Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344287;
	b=gX0tZ3SyeVj9cR4Nx+C8a9EeB3eEeFM8XzAqDPI0BoLKh8VE83XN/uItabZAbbWKlpzt
	 lLC2eLimpomtU8OOh4PztlnnPv8NKGXUspa6U6cWYqF5fDU1WPy+dCeelqiDgcFijZO45
	 4wREfBl0Od9WIpXob0HBiiDFq1t7rbQR7bVKrAE5eqF1R2jH3d5xoXjRYfw9O/qqSb+ib
	 +OPpi918vaFGuZiENwEy0CF8PuSVs8qm+37mUoFIqNcN+FK60HWiO4VHyWxNTbCxjd3Rg
	 WAW91qtU2SoHc+mmi3MWTQQzXmP5UHoHfCkdTXJdisfOUb9tIuDfTnO7YmjqvY3nttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sCU0ri6r6s0CWZvRYXm72LR/1B5fepBxdAn9My02Zq4=;
	b=zr6kkqg6C0Qrpd60RKv+VdVxHqnLAP5DfQlhT8jzB0bMPjIqcaJnCzJl23NwINHLmcjf
	 OUCaBL5Ee5J74pNFPZQZG7MNkcJsjp9BrZdpC6gyuMP07eye5UZzKIARapWrOsIkOWbp1
	 2hxI2cAwW2GZ/TZKaewF7ZP4TTI+hb/77to8CRkbvAFqTBp63jun6DYHM4eotRYamCT81
	 f0mEn2/IajQ76HtNVaw0XYl3+7SyqX88ltODr1M0PA8wr42BZN4vXhRrgxFJGiqwRduh2
	 uvrnONba4D+cZVRI0m2NL8CndlpH38EdHu8ZZgL6qhoyY3U0YGRdqP7p6WgIPMV3GIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NENhWpse;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5FC606A322
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NENhWpse
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6163205e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344285; x=1797949085; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sCU0ri6r6s0CWZvRYXm72LR/1B5fepBxdAn9My02Zq4=;
        b=NENhWpseWA7JJze1WSsxdVAloUTNbwdXj5p2ovXB5J895fG8dGkrMzmWK6yE0dbbeA
         ckt3GN2NimfhLzjmGJ8gWBioGTuOsee2l5lEXTqASg6/jQcYf93IH1KVJVYpWie7Ic1n
         4NlHcDtXB4ehXcmQFftEh9S2aGr/foi8rFxy1TcX6jr245wCr9Vin+k9xjwpodQ5ftxc
         rzsKL8nznDO3e6N5exJTxGwKJRA60oV1dorpU7Yl0AagghWKtv3EoHsk/SD3IE++arIw
         32enjiSGCjoSz4E73D/dTJ8N/zUUqIXIm4gOhyFfH1e0362s+0fkcFSL1ol7WOxX6p4B
         ua4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344285; x=1797949085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sCU0ri6r6s0CWZvRYXm72LR/1B5fepBxdAn9My02Zq4=;
        b=wycbKlC0TFzf9+RsIixIvk2wztVjvpD/Cb4jRns0sMI9bxcMfWmjP3XLitj0l9i1Cv
         8yAYQ/k5N0SY6J49k7ym56xR+8XWRsSUMuFlhNZtogR1WFgzZykHuAsJssLS5eaFL98b
         of/jHpEtJ8MBfcsvePydXXlC3t19wXTVmdzGH29q9K7OmukZqmoSLCVZdoAXMwY0h9QS
         7ByrGqrLXHYYNG5Z/ESiHLfk007wH9jWA4RednqQo/bobS+8MvyJBj2Uj0aUgdBdhBht
         RNxhj/fIaCBqxknPFQT4hydjbAJ/bSMMFs75r+tf+2Zyg5+RhMSN380cvEp0uW+zAfJB
         cQ0Q==
X-Gm-Message-State: AB4q+uH4cfF0zTiTrmUjYRUOERF81Y1Ic9zFKgC8P1OsQ2/ZzPalt7bh
	KXpycD5F7+p1s/SXebJnBlUt5uWWNTFoAP9pRDOl1Nb9LJRpsBCzzYnJ2kKMrzP8B9fktg2xTyZ
	BQ5tGrhHWYw==
X-Gm-Gg: AZFdTZcFkQV9Qs2eCsF/uIahm7g6eEOVlvVapaljMoU6leVVgpl/xMi4ETu6sJ1DWYh
	7zfToGCLfFbZo3ZvtcMaEopX351yUbW5B5zOVPSqzdENqSTF39/nqiOmniQmQBFLSmKzNSkivbL
	U1OoCWPPSQKw2zV8vmM/DULz7EG1XhRyeOhyg+iyBe/1HytUpA/XPQUKPAIcm9ergXUE784nbgU
	N5gdR/FfzBrbzlwaGAGcj+aKpy3WHd65CVekf5wjzvsaXhj3WVRfOKZeVR/ihsv8Y9ldCK+ewKk
	dAetblRWZjh0eUOaJJvNtxR2TMUw0UapdMAxMhngi6Mjcn5NMxxYLzfzhIZv43KXEgcPfW1sOHq
	84kb1KjI6loERQ66V+UyH4NtHA5RCZcmdV2Hkm6zdsAf4sB8SgXTLlgdia81hGV0wn765ovX3K+
	zhpxi4VeWZJRoNP/mccNERydQt2aKhKP9VS42dVCgG9iT6+Ht5EqMQiwSrJNEIA5DAOjrHAENTt
	mU+7t5vEGjg33TW7uduiXZwVNjSz4JzBu3rM/L2q1EI5PjOm3fd21XeDWwd/Bs3IuQT7Rgyzc2e
	uYr6cYU5Qy20+Fo7u9PW/Zv6CBpYfxvrUA==
X-Received: by 2002:a05:600c:a04:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd8c507b4emr41844395e9.33.1797344285504;
        Tue, 15 Dec 2026 06:18:05 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm83854235e9.11.2026.12.15.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:18:05 -0800 (PST)
Message-ID: <beb1fbd4-959a-49d2-bf5c-940da1f90089@linaro.org>
Date: Tue, 15 Dec 2026 14:18:04 +0000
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
Subject: Re: [PATCH v3 35/36] perf test cs-etm: Add an HHVM JIT call stack
 test
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-35-ded477841da5@linaro.org>
 <sashiko-outbox-268903@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268903@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf test: hhvm-jit.sh missing libelf and libopencsd feature
>    skip checks
> --
> 
> commit f4c9e44ff1ca814d8cae8072e5af0dca27059c9b
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Add an HHVM JIT call stack test
> 
> This commit adds a CoreSight shell test that records a Hack workload
> under HHVM with jitdump enabled, injects the JIT symbols, and checks
> that the decoded call stack matches the expected execution order.
> 
>> diff --git a/tools/perf/tests/shell/coresight/hhvm-jit.sh b/tools/perf/tests/shell/coresight/hhvm-jit.sh
>> new file mode 100755
>> index 0000000000000..a16453c8c618e
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/hhvm-jit.sh
>> @@ -0,0 +1,99 @@
>> +#!/bin/bash
>> +# CoreSight HHVM JIT call stacks
>> +# SPDX-License-Identifier: GPL-2.0
>> +
>> +set -e
>> +set -o pipefail
>> +
>> +perf list pmu | grep cs_etm > /dev/null || exit 2
>> +# Require TRBE so that the trace always has virtual timestamps.
>> +if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
>> +	echo "No TRBE sinks, skipping"
>> +	exit 2
>> +fi
>> +command -v hhvm > /dev/null || { echo "SKIP: missing hhvm"; exit 2; }
> 
> [Severity: Medium]
> Should the prerequisite checks also verify that perf was built with
> libopencsd and libelf support?
> 
> CORESIGHT=1 (libopencsd) is opt-in and off in default perf builds, while
> perf list pmu still reports cs_etm from sysfs.  On a default build, trace
> decoding fails in cs_etm__process_auxtrace_info_full() under set -e
> instead of skipping, leaving tmpdir behind.
> 
> Similarly, perf built with NO_LIBELF=1 omits jitdump support, causing
> perf inject --jit to fail instead of skipping.  Adding perf check
> feature -q libopencsd and perf check feature -q libelf guards (exiting
> with 2) before creating tmpdir would handle both configurations.
> 


Not consistent with the other tests.

