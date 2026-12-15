Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344374;
	b=GORRFoSEjvljm4H/gHTZTkzkrxvOLMrezcRFqmOY/xiRfX3PCJ23Utvfc1cIn9mk980z
	 Vg+PCM8y4YkvquUhjr4okmx2KjhyrSaR7cSFs33bnIXbS/E6dzCaM5bUtva9yNazFUxOY
	 p8+EoRhuG1P3krp1UmRj3Pcav3/Hx5jCxS6/818eFkFRUNPjJawZeEAbY78bxe3z23LcD
	 E6ijLV6C4x3Nx3UnI0gT2+LLpKMCKTVyAv/UaERbLSQY5+7LlGaG0iPOsN3amW+abziwe
	 Qsqb3A4rRm2BM0/gzq6kO/uQ2CQWCD+T9QhoO/T5xeh+x4bkHcSDOUdqzPG+UmBVcRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bYIALdZRtg4n/dHttvW+OAjwo7gz9vEHmaaIZARSJY8=;
	b=AZEtNkPhZaHU6iqwfuLXkifrBLbC91oyFWGdxNOvNXzGbBnVsdsMrtn+RwKxcW4+ftWx
	 w8wU+7C05EU5Tb8t2Up1+88YZf5s2PsK7dmgUVEH63rFoB+9OdBSrwAG+jOzowWml5AMm
	 no0waTjSbEIGVsqL/9ueMtb54ip2pu+8d19/rZVoMf8HvhgqF1HdPLXlWgSsdYBd1MSLO
	 Ojch9QNZaAo8smil/nXpGbKExG7vcue4BxnMHFEaEeH0ETvBliFG6uCvl3InXqWOLW6Xq
	 nbCurBLpRjrENOOyZwEpj5Mog4WuZ69ysn0Kl4Z/leaD+jJHb3r4LVxcijrSf4FUjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S0TNTBx0;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB046606A324
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB046606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S0TNTBx0
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso468719f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344372; x=1797949172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bYIALdZRtg4n/dHttvW+OAjwo7gz9vEHmaaIZARSJY8=;
        b=S0TNTBx0CiEA/ZXxPc6v7aX/eIvVVF+Y8v4hRYIe93xyvwz3o/Bw8LRd6IeoDHV4rA
         39jpNzGJT6JaDeii37NTO7HDc96C57yrjYqiKWYZOGJuyFuAxK4Abp4cxl9ed41zSEXf
         pZh3QX9suR9O2RS4YapGvYieF2dfsUcdsEu2of6Sipj4wm8EwJPAtNfmzrDddq+ChXoB
         ENZ9ZEY+1oxZlHpItF6uHVTIhMKwV7Q657DiiKYBT49sxuJZFemJ6gvy6Nh/nfGMdj8F
         OlMyIFSR0TPQ76gLgAw/KXyZyMvu3gxhFkPkDtGMzjzHGoOYJ5qz+VHoYgzZAf2Gmg1K
         waHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344372; x=1797949172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYIALdZRtg4n/dHttvW+OAjwo7gz9vEHmaaIZARSJY8=;
        b=YpUYaGUdcz1STkNbn0qyHGaG/7vtitXxhRAsI84090Pwaw72Gh2XhqFS1CJkbMfZwc
         sq/qItGgCPv7iFxC8OyAsrCyMrxab/sFzLboCfPKszRHGacS40BpCkHO9GMgjgQAn9MO
         vgzqMgFoi4/e0t1HVK0DWsAYBlwONHnD0H2yq708smKnTVUObsjUDjPmXSimUXYgmQ4e
         FlDZKsUke/dRXY/J5xM0MFqQ8UuZVs7kU1I3yvuo2aE847o603NRxZIiwDftv8YS4Rdd
         ENT2inWDsLiafoqtuFOTM3MJqtCI4h048fXvE8t2w5I3OHItv/btfbOqHn8bsqd0Sl6N
         mPZg==
X-Gm-Message-State: AB4q+uHjW5+tbppCkKeM1UmeRKB5jzfF3lSZqvzLa1KGGlqmpa7fkjY5
	XpKZm+1z3ATFYNYBQwKUdrk3E+L4vEYwlaLpZGqfZn9FlOzFCMB6ZsJ7BGNaXn259silOQ93G68
	ody7yXQjHwQ==
X-Gm-Gg: AZFdTZcwfJB/XsHSvH2AfklOHhPKaAFhwCg7TDNQdvQFA0seq3ZIzn+SWmQ7zOYGOzf
	QQrK2ywaagQ3C15SUo48W/wZ+jHY5h3X8YNM8ZkyyOj+v9YRbNqScZ2lppfHZeMCwPFsUVxV4aJ
	y4+f2aY7X0w3AUBzxIbwQTaNqMuM2iAxKRLOX+7IcHzWoCHJ2HKnugUoLgVkEglVl9lQBjF8AcH
	mXQIxIz41FlFtCg3XsIvmKk1fZVCfhBDkAqJ+1gG9PgwnI4Z6qEFIjCkS84zgjqeTUMKl+XiD4s
	injr6TJ48yFvCHET5h1PSuuXnFtfbXzrCjDuBMkDMv1NVvhw2pqYZezi/FuGNuYUJuyXUlooNrU
	qh/uQodChQOdSgFIqxjw24B+4w7IXq4dz116RzYXw9QzsN2AUlnBa1aMzu8O+Up4cCBRu8M2BHh
	WV6Hh+3IoA9Ggd/O8VuiEQlQ//DDm8b6wD1AYXYfeRIDnhSOEycdIIjWZggCKP/gsmlrDgx1523
	eag7A8ZszkcMjj7fPpOZ+OMRQIZ8YKfrcLrQ4dGTrXWZ9mMloRouo2RCOOzS4mBFDLYsF3Qsb+6
	MoldHC3A6SJfa/HpqLt+ZVphHRHulxvxWg==
X-Received: by 2002:a05:6000:22c4:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4e923632fa3mr3654116f8f.10.1797344371527;
        Tue, 15 Dec 2026 06:19:31 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59aasm4029788f8f.30.2026.12.15.06.19.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:31 -0800 (PST)
Message-ID: <28c42cc3-574f-4227-a1e5-dde903b34fab@linaro.org>
Date: Tue, 15 Dec 2026 14:19:30 +0000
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
Subject: Re: [PATCH v3 03/36] perf cs-etm: Fix kcore argument in disassembly
 script
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-3-ded477841da5@linaro.org>
 <sashiko-outbox-268816@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: TraceDisasm.run() fails to block
>    PERF_SYMBOL_VMLINUX for kcore
> --
> 
> commit 39684f243770ed4a3ee6dfa0b63001dbe147bd36
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Fix kcore argument in disassembly script
> 
> This commit stops TraceDisasm.run() from passing -k/--vmlinux to
> perf.session() when the path points to a kcore file, so perf decodes
> using the recording's kcore_dir instead.
> 
>> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
>> index 7cf0af5d27805..c74f42837eb8d 100755
>> --- a/tools/perf/python/arm-cs-trace-disasm.py
>> +++ b/tools/perf/python/arm-cs-trace-disasm.py
>> @@ -381,7 +381,10 @@ class TraceDisasm:
>>                   "sample": self.process_event,
>>                   "itrace": self.options.itrace,
>>               }
>> -            if self.options.vmlinux:
>> +            # Perf can't load kcore as a vmlinux, and it already decodes
>> +            # --kcore recordings with the recorded kcore, so only objdump
>> +            # needs it.
>> +            if self.options.vmlinux and path.basename(self.options.vmlinux) != "kcore":
>>                   session_kwargs["vmlinux"] = self.options.vmlinux
>>               try:
>>                   self.session = perf.session(perf.data(input_file), **session_kwargs)
> 
> [Severity: Low]
> Does omitting the "vmlinux" keyword argument still let pyrf_session__new()
> pick up PERF_SYMBOL_VMLINUX from the environment?
> 
> When invoked via perf script -k perf.data/kcore_dir/kcore, cmd_script()
> exports the path into PERF_SYMBOL_VMLINUX before executing the script,
> and pyrf_session__new() falls back to it when vmlinux is omitted:
> 
> tools/perf/util/python.c:pyrf_session__new() {
> 	...
> 	if (!vmlinux_str)
> 		vmlinux_str = getenv("PERF_SYMBOL_VMLINUX");
> 	if (vmlinux_str && vmlinux_str[0]) {
> 		psession->vmlinux_name = strdup(vmlinux_str);
> 	...
> }
> 
> That still sets symbol_conf.vmlinux_name to kcore, which prevents
> __perf_session__new() from loading the recording's kcore_dir and fails
> kernel trace decoding.  Passing session_kwargs["vmlinux"] = "" for kcore
> would skip the getenv() fallback while leaving psession->vmlinux_name
> NULL.
> 

Will fix.

