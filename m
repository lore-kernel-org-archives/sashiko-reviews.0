Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355109;
	b=eH8I4dirXUTtb42PHsFhvLWoEVt+jANogvgSnKOvFOTHGAg2nKRJipZ/k7bNFunSiGZL
	 Y9A5UmlOMPtF0wgqfJEo/sQs6DtSTJXxXZQXgCxQkS11OyllSCKnJzGPGhVR0KlfzVSH2
	 OjRUND8bu/+4Yi3QnfVGIVyRtfk73LUlLXtCb/5mFJkWCUsXajixYRTJ1SgUXxLMfWP0v
	 0F+BoD8HcBjRd8uE32V5an2KPMSYb4Wnpjtcr1Y5LPLwwpJpYCY6RaPD3402KOinRRxyZ
	 uChf4b8cGd/sZGEDij3iWoj+zouetEse1n8a2ZUZJYfRDTRq7woFeoaONuWPcTGIrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WvoBDGrlKEammA12OnBbvv+ypcT4cdOA/LHqKOsXeJE=;
	b=1DRH2G9LkCXmRAJM4m7H4yfPujBbf+A2rOW43grAxFqsuxEbtd78LfUILAW/yRFaqQrB
	 VFDuAQzyRTWJv2NyOzTqoCsOTvk1zV9ULW74gPpZrNUhBanOPJFEaC/hW5VfGNkZ+gttr
	 WwU96m+md++9TxmWHqqSKl2n0wOtqtraIK+N542Q/KO/z7+K03qUjJDS/pO789WRzruYz
	 OqmQvmLlFiZCU2JYmsG+FJHocFesj8LzBHcA749Wg6tS4biEpzU8axiVmMrcivgUJaNCp
	 MIyBSj6bciZvjudI1OCPvN2D89DTKD9B28RZwXuLeNPMHcVIvkx2T+k4foU4f55KDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ji5gap2T;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AC0606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ji5gap2T
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8575895e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355107; x=1797959907; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WvoBDGrlKEammA12OnBbvv+ypcT4cdOA/LHqKOsXeJE=;
        b=Ji5gap2T39zelwt128/edYbTvpiCk+PFdBC0VeyzNH2K7nU0f0y+tRBt+I+0OGwEe3
         FyFX1GjAg1kqrYUeECc5z8w8XscEzHdDM/7T4tEqXgwiTl0cjkboCpjTOfA3rlhVKiO7
         1/oDXAS4y+VIdz43/PDKh2gh3MPfyGM/gNZQVsL1ZyYXVOwtlqTn79rxZEyMiESxrmGF
         yklXKJBsZsT0eBz+F0Qwt1fmWyqy/OGr0KpFAcnrtJxOQYYgg0Yfj2JYQHHCQ+ci0Yf7
         ExleAyZL0TYfvoDIRACJb6T1tHyalCZHOiuUKgMHVdSOIIhMK6xEDNFpCdLYU45gUwLN
         DAJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355107; x=1797959907;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvoBDGrlKEammA12OnBbvv+ypcT4cdOA/LHqKOsXeJE=;
        b=SWlQi5O/Zf/XAwa6sm7vM4eNTeN7SkqWyeBt54ZJocXE6QWobf5DjENFJxCzO9e26t
         iL4JJhfYb40cb/Il7MjKlxyJMGBpug/O4UJSZjsCy33K4F2mdaqK0N3JylkgTbY5VOOM
         HKAx14UKjZ6XMug2LPeGcXyV3pXqRVqYiTkU42mHZo7wRKlGH2OtlzG/HRrf62oUPoQI
         NBpcRABQxuGUv2rEzoTVIsRJO4z9DUj5cSQne413jkNy28Zpp7VBzi1OSWk3gzctLbBK
         O2E9iSofayMnCRy5A+5RL1yvzwdVgwkONKfLmcaUCqk+Ik7RMun+0TchRZZw0YIeGJae
         NcBw==
X-Gm-Message-State: AB4q+uGgypVLUSkJz6n87IEofa3H4h6drXAAp9ZndIDeqrJu9Gs5iHty
	80Vgj1+0UhENo2CVYca4amQ0+B1GTN6gm35YcOlSLUJRiNAfo59w+ZARAdhyzIi62tM=
X-Gm-Gg: AZFdTZej7j2aTvdgzDeufQp0Z6wc0WV1AqPXJEkAsLjKxWUXuWsd8LHHbE7R73XgdGU
	lmKtBs9hjtoxxSDqGA7rlWpfI+/24t+2tT/i70pS4cmhkUEqxSIKicua/CKTYzNR8ZrHQCOTrL1
	YG5W/Bhu4tWyQ7rT3jdluyLoTpVzVAJLVL5yzcL4GeUEUxPl1f4OXADt01lI3YA5oFHLxy5+upm
	1NZoThKsgRR3NGM9hsWYlEXUng7/IMoEP4uO1M9UpvwouPsof/4huGgW5lqrkS5+4gbR1TMTQnJ
	pGwaxCuqttKC+DDHJy+olACHFmlyIRodLdVguKMZDcXST/ivZcA84S/WIwLvyHaAuQOYLyEXSsN
	hsUoDshr4BsadHnuKkJW8ulbBjLdFh8wpoC9N28nYp1ORbfaJOpwyIP9efDwqM7V5U9TVHFpqQ7
	trghdXbb1CjWW2Df1l2YgC/fERk1TNh0xKRGhaia3Hh00VpTse9M5MbTXdpHtMhcWuUaRYNOEf8
	vAyU+Xvmn/h4tkhGzX5dHBRv8uUmITiFZgcdbbT/KgY1kd/v8p5khpWn6YhNq0ShdJYB4CYR9mY
	9XreVhRHEjyTpcj3cVTPlCEzbUGQqkXiKRSTnyzGwHJMSBhHXDjzwE631r/mg1Wr6Sk=
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr190742275e9.18.1797355106583;
        Tue, 15 Dec 2026 09:18:26 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm127661105e9.15.2026.12.15.09.18.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:18:26 -0800 (PST)
Message-ID: <0342db30-e6a9-4012-ac97-8587a04bb768@gmail.com>
Date: Tue, 15 Dec 2026 17:18:21 +0000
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
Subject: Re: [PATCH bpf-next 1/4] bpf: Add per-CPU data, fd_array and arena
 features to enum bpf_features
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-1-be792d64622b@meta.com>
 <sashiko-outbox-271112@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271112@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/15/26 4:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: BPF_FEAT_PERCPU_DATA unconditionally advertised in enum
>   bpf_features
> --
> 
> commit e99b95a94230c2dcf898f499c5d8b4ed2d27fc99
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: Add per-CPU data, fd_array and arena features to enum bpf_features
> 
> This commit adds four entries to enum bpf_features in kernel/bpf/verifier.c
> so that libbpf can detect per-CPU global data, fd_array_cnt, exclusive map
> checks in fd_array, and full-range arena offsets via kernel BTF instead of
> probing with a SOCKET_FILTER program.
> 
>> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
>> index 7ed3721194b23..8dad1c45e80ec 100644
>> --- a/kernel/bpf/verifier.c
>> +++ b/kernel/bpf/verifier.c
>> @@ -56,8 +56,12 @@ static const struct bpf_verifier_ops * const bpf_verifier_ops[] = {
>>  };
>>  
>>  enum bpf_features {
>> -	BPF_FEAT_RDONLY_CAST_TO_VOID = 0,
>> -	BPF_FEAT_STREAMS	     = 1,
>> +	BPF_FEAT_RDONLY_CAST_TO_VOID	= 0,
>> +	BPF_FEAT_STREAMS		= 1,
>> +	BPF_FEAT_PERCPU_DATA		= 2,
> 
> [Severity: Medium]
> Should BPF_FEAT_PERCPU_DATA be advertised unconditionally in
> enum bpf_features?
> 
> bpf_check() emits enum bpf_features into vmlinux BTF unconditionally, so
> BPF_FEAT_PERCPU_DATA is advertised even when per-CPU global data is not
> supported.  percpu_array_map_direct_value_addr() returns -EOPNOTSUPP on
> architectures without per-CPU JIT support or when CONFIG_BPF_JIT=n.
> 
> Even on supported architectures, bpf_do_misc_fixups() sets
> prog->jit_required = true, so bpf_fixup_call_args() rejects the program
> with -EINVAL when CONFIG_BPF_JIT_ALWAYS_ON=n and net.core.bpf_jit_enable=0
> at runtime, which a static BTF enum value cannot reflect.
> 
> As a result, libbpf (in bpf_object__create_maps()) and BPF CO-RE programs
> checking BPF_FEAT_PERCPU_DATA will falsely treat per-CPU global data as
> supported, autocreating .percpu maps and failing on load with -EOPNOTSUPP
> or -EINVAL instead of falling back cleanly.
> 

Good point, but I think it's fine to advertise unconditionally,
otherwise we are bringing to much complexity into libbpf to
probe this feature reliably.

