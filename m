Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344367;
	b=dILQIPGM9lT3MC83KMRBMllfIMdvHo9o1X6nCWn4K7tun3k1JuO4qEhNW6ENcaDy7EP6
	 bw+BlZluUpOcs4VnsiRYrEemxh7E3qxzkDXbSBq/yN1esHI4EcHCo5SlNUv6tIa/0uBKb
	 wLtItZ8dDDhamV42N2EFRIHAK2shUYZdRLZzZf3Vg/3sVXa8to2N4dOxgCC9KaM7UylmV
	 YTRF3I7t0DOnIqo7G8TO1a9nFBtDHoh1GlTW+7deCgt2fPZciuSVK63HxK+modRcxb++/
	 FMeWB0cwQVq2xNaSrVk8N8NDSMw8970V6UGE2ndUaxjYUPnJTANpb+wXEdJHjiEFECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LkuK7yKdm6pmfLbbZpOnghu/pn2oX+psfI2qgmjv7+8=;
	b=IJzi8wwtV/j6VFGUJPAvflXo1RCBFx5iJUcOylBazgwzVCU+LuTodseWQRcpHSjKrvGt
	 Qb/lH0p7L7wKbPCp+H1OuwZxCYlsy2OOEY72n02wFQM3vej16bXYhQP3mbE0VHKer0WqP
	 2oPpCb9FVf0xhr8PJNINDPg5xYFX2vf/R2ly/hkRxSs81JgrbXGQ2W0dlgwCPVEV4vU0B
	 2u4gXWoedOaIqvM4ATwVzkvrwl3U4CoXeasVS4Oy7tEcNWPabA+VyWXE/0zOw5KA1FpCV
	 rWTkVOY4pTt3d3bs9YKw+XBniF/84c+TUYC0U7diEKXl7VdIZ2Nei6g8jWRbtKHsSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATcAKwi+;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88168606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88168606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATcAKwi+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so536634f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344365; x=1797949165; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkuK7yKdm6pmfLbbZpOnghu/pn2oX+psfI2qgmjv7+8=;
        b=ATcAKwi+rj2bfkY9rIZf4yITUaigFwv0TVLFf90pUH6WFeOyJJnZMVmXUBbbGwJE9O
         KX+h6UaHvSOCPezyHyD0qlVgHIjVOAaLJuVVCnHSMJEpQJpyFSLOhshPU+Xe7R9os6aC
         dVxhEX3yVXpNSqeNETugWNk9MLlZ4PBla64W1CoUrzXfzVHnNmBBXXqhKtcRcnKnw4ch
         g4QupUyoxE/HnKCieB+JiZtK3eAMTiZUPem+d9KEGw6V7vI9wfzKlFemNiSLNl7EFJlC
         3M38ZewGwLvkWhi3j1eAkNG8Fo7NxO9Y8HolhmgZ6jL2sc/ZKXDQO3FcKskWXWQPRvnN
         t9gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344365; x=1797949165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkuK7yKdm6pmfLbbZpOnghu/pn2oX+psfI2qgmjv7+8=;
        b=BOj+w852YE5E8SJsznterjXNosdPpGk5/vjaKFJiUXM9L0qyrHr81QrPi3EHqSy/zR
         NI7+IeozdqrNPxkrRWAPoxorrLvmoQNFiNlCCqY5mA44RAzuB8+Al2Maxhtr3OfW1W+5
         ad9+ZsThhOegrXWeGo9zgEvrhQV9ncjen2J+JQgYBJQinZjh+S/TDmQnEs5wpS0HUH/b
         pbYiDJYBoq8zcNxsQKFEH3etxCmouj1IYHvtO+XIdCwfLCZnljmPFPa2GF9wczpbOKgZ
         NUfNzOmm6EBO/EHhOIKcE8x5+AXyJCAphfC5Tfrmn+saNFQDlHM19iQ7CjjLBwgNS/kt
         PkVQ==
X-Gm-Message-State: AB4q+uFh29z/H2Y5wvUOj/XXSXWjpdFQXGfsTArN2iuQaPPAvEF9AQKZ
	wcLCWP0dB6i6+nhwMP3dZvShVFMQblMFnkmJ2atyqWfosRy45WvrXIcKCrVg/3sBr7HkoJr9/VH
	dTgVjz+30Kw==
X-Gm-Gg: AZFdTZdt0G7FJfmZuaYa8l42m6jusiAjlv5+Z37PEtDcAkrwsaeJC5EPZBcSmqpSKav
	R2btUiAtlIM88CiSpO4tNN//yfvoKmKLYC/Ds8bvnUA65ntA4YhECwVgvOnCzREfzqEvHgGkOn6
	SgLmlp+K9QMRIcYohlWpVq9D1bMhsNfqMlBu6wwLHlr7S/zLble5wiZplZWOfds4xuuX400ts62
	F3gy0cefI0k6RNmy8oyF/NZHcyWQjsRkXSdwZAoqxp6BcYhbXflG39hTnb+iyKC8xLvbFc5qfhS
	dxJAdquUnYM3pKA1D4bKAay99l8yTuOHZQQJAJqi4swpaBqtqRbvz4Pm0c5mx7OhA2qzXiVehYK
	CPNNBGdOlwVM5YzrXC6gqTL5FsH3m6vsSxeQShku+HhDPzx6FOyafnkUSIaHjEvsXB9H1FF4PHe
	jJoPYddJ5LvQ8hNyCG6zwDWSCQcaOn8hmUdz3CyywLYrYIBNKTQIHd1E2qgtoncPlTX47NpYdDe
	1rehFMLJG0wCqYRrJfern8nHEZ1+0t4e3lRu1ZOJ7GqkwsXFkRo5+efbVOQL+MafcafQU3LHPSL
	m9sDl36bSniWI6kJw+8K7bcce8XxV8NATz+dbKDWW3iqBtFT10K4V1Y=
X-Received: by 2002:a05:6000:430b:b0:4e4:c9e4:a45d with SMTP id ffacd0b85a97d-4e92496ebe4mr3750105f8f.30.1797344364921;
        Tue, 15 Dec 2026 06:19:24 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm3614639f8f.11.2026.12.15.06.19.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:24 -0800 (PST)
Message-ID: <e0e6ac7e-9e11-4ae9-8d33-16643907d35b@linaro.org>
Date: Tue, 15 Dec 2026 14:19:23 +0000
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
Subject: Re: [PATCH v3 04/36] perf cs-etm: Disassemble from the same kcore
 that Perf decoded with
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-4-ded477841da5@linaro.org>
 <sashiko-outbox-268845@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268845@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf: get_dso_file_path() trusts raw dso_name without checking
>    kernel DSO
> --
> 
> commit e2192759585613f9956c78404706695c0cf91f4d
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Disassemble from the same kcore that Perf decoded with
> 
> This commit updates arm-cs-trace-disasm.py to reuse the kernel DSO path that
> Perf loaded for decoding, such as a recorded kcore, and drops the redundant
> -k option from the disassembly test and usage text.
> 
>> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
>> index c74f42837eb8d..edc375b97c98c 100755
>> --- a/tools/perf/python/arm-cs-trace-disasm.py
>> +++ b/tools/perf/python/arm-cs-trace-disasm.py
> 
> [ ... ]
> 
>> @@ -105,6 +106,10 @@ def get_dso_file_path(dso_name: str, dso_build_id: str, vmlinux: Optional[str])
>>               or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcore")):
>>           if vmlinux:
>>               return vmlinux
>> +        # Use the same file that Perf loaded for decoding, e.g. the recorded
>> +        # kcore. The name is only a path once Perf has loaded a file for it.
>> +        if os.path.isfile(dso_name) and os.access(dso_name, os.R_OK):
>> +            return dso_name
> 
> [Severity: Low]
> Can this bypass the build-id cache for a userspace binary whose path ends in
> /kcore or /vmlinux?
> 
> TraceDisasm.process_event() passes sample.dso_long_name as dso_name and
> discards sample.dso, so get_dso_file_path() cannot distinguish kernel DSOs.
> For userspace DSOs, dso__new_id() sets dso->long_name to the mmap path, so a
> modified binary is disassembled from disk instead of the build-id cache.
> 
> When dso__load_kernel_sym() falls back to kallsyms and sets dso->long_name to
> [kernel.kallsyms], a readable regular file with that name in the current
> working directory would also take precedence over the build-id cache and
> find_vmlinux().
> 
> Keeping sample.dso alongside sample.dso_long_name and only trusting dso_name
> ahead of the build-id cache when sample.dso identifies a kernel DSO and
> dso_name != sample.dso would avoid both cases.
> 

Will fix.

