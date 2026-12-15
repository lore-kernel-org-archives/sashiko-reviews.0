Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356640;
	b=32YQ96KLXL6XygaVIpM3j6Iv5QgCEKQhnj9S1NhMpjXREcXdAIoDZglIl1uUqlkVzPRS
	 dX1fxzpqYUT7aNABjs86mYb2T4SZlnN1BlBDZxjg6FFsKr2YSrkAPcuGicxxCy7QjsSXm
	 DAseJA9qj5cAqf2xJxT0HXNlOA3MwPSivFBEloM+XkcORFqdwlXYOyu+AXmH9r9BAEWRZ
	 wm3DuhFzLJQkC8mCrewfVNF+k6i35e43jI0ULxvKI6I6TMTYtSRQkHb/Ei23plUgbFgDx
	 tw8/w4CdsWXDkN9Fpo7f8Y0Ga9eFklUEXvfhmbXRRY+f621Ni4w6bb0F0EhzROwcajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OYXiCRutA0+v27e2++8coK5TS1M561gT0bbJJ1ntQHE=;
	b=sZpPvQCPuuCgY9h6f8q1+3UiS2vNX5anHRDmCTMSFgjS+10p6qFvctJZDPW7+EUhb3JI
	 1rBPRRjIxVh0HbxjKLs7hbxVhlgAQx3vASow+KOkLhzg2udBOC0XKPxBaAI3wzx6tHrYC
	 tjFwtezh+t9DWFbuqCpYkE/d/R2LHwodpbaBNif7p+L35Osk3MjHzKAs6ysmdHy2OQKjs
	 QYWtb2jpbOcu0hiny7kocvPX1p3lxOOT2QXjKaOmMMbActO0X5hsURaOiK0V7ayF7G3Qk
	 LZppXjn17TYbAjam4TFYyG6kalhq9wfVtJ33kC9h2izziyJ0TSwCw2aXOm0HQV7SKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJKHjypf;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E57C606A680
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E57C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJKHjypf
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9769555e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356638; x=1797961438; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYXiCRutA0+v27e2++8coK5TS1M561gT0bbJJ1ntQHE=;
        b=MJKHjypfTQ0nbiGs0PMp5NCrEOEIOeQb551/Hj8lE4o0rwlp0MH03uyDx5Lu1zQb4y
         0TS0dbZ2PZksdHANEvOGeF9gn11u1xtSPheSdjc8AN/AeoN35395YgOH8hVkwxKt4ORz
         Cg9lTl3XIq6ickA8FtSd5tFcULm99UlfPY5s7v+JvsBRq8oD59zuSzaKTFyjB2n5Ce71
         zwNdSQx8NR2hsD4koX5xfFwXtdDGQu6leSYIoUaJQ29nnvuab3fr5rmgkQ2EKSffDYyW
         dJA5woBPyYcUolzmzzgaIwmnPSnDbp2dYDhKuiz+mPtyhor0v9v23P25xgmLizMf2B/I
         GqMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356638; x=1797961438;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYXiCRutA0+v27e2++8coK5TS1M561gT0bbJJ1ntQHE=;
        b=qUJ5GX+13T6ifylt6icBOImdp3fzXqa9W8F/LNAfjzlu5fpdExikuekrw219hpZKdb
         n7Xd0GfFuSgnAdDddnOETA/hWXBgCe2m0HREnx7jL2u1ja84f37Va8ry+cuTWREcAniI
         IPYdRgfSI6+SVzPqIrAWWf6ToeJgDYgvZQect5i423Xncx6GFEH33u/8XMo9ryXkgmPI
         p8wBvg0VZ4O8ugGewhEmDeu72OYnooMBcNkcQMQk6b9HZL8uxhxvxi9WS0kpO911LSi2
         YMhO9zFPrS1Eu50bTOVQRV/F9+nO8uZwZIvGX2YY3apySIFwe1lBdrLvB4lc0c7GD2U9
         0QVw==
X-Gm-Message-State: AB4q+uF03OSSGE5d6nS+SlMqHFrHJJbByULH6FOAv/45zNpe1mvv7b6M
	oESX8ApM0nA9hp342rtobtpvyTsNiGIQ6W30uGWcSyPmGg+dEcYFgYoLaeCqL52qu3U=
X-Gm-Gg: AZFdTZfMV+3IwaYRgb5ntDr8kSbU70pIxIdtp6b/SQtuLIQsK5hGQyizY6irGzckTeo
	0MoiB3eADtRBFPU8TPH+GbuTLa1UY5kV1kksCp2iKihN0OnMloRxqfLHiEhbArjkHtlGadm9WJD
	Cu9f29b6If5kLxPaO4tYjlgLl5NvMiHktbO4oprE3Rf3Q+HBMwuNG6eMTJsXqkB0Z+UMbrovvlO
	/tmxXniSUqHwypqLTxW32XeKXm8/hDTn+Cy/VpccR/BxFSO198pFKOs6d26k76obNc2w6SxqZIW
	jcaJwRzOEpNdNjNx3WnHvQIAVZozuy+PBlotQv+EcTVpICz9e8V3W58REJJ74BzNLVN99EqFgiJ
	fPAeND/c/06xJ8QC4K299/2xB3heZXAM1cdUsi/0uzU7RHiUz85BHrxcwmeIQKIjuWwGCMBsMta
	mtYzmGU3humpFqNMCCXa+DKPUFEBp19N9JpHGakCOUVWYQuIc7M7DJctMX/3b+oyrYfXcFIzrs5
	I4U1KNMDqbfL/hb+8JwofOS7tDeUuSx61FyNZUbUKrS6lwRmj7zJ75rmKivnw/0bKICkkJv51Ia
	OF5TvMaxFRWh+mibTGju+oRBY+ogDoCJ3GWVxhcR1S2yiUlGKrcdIffj6jnhYPnA7dXT1SWvqyP
	pXR/l4z7Qv8Qt
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr211904275e9.1.1797356637567;
        Tue, 15 Dec 2026 09:43:57 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm2263295e9.1.2026.12.15.09.43.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:43:56 -0800 (PST)
Message-ID: <c7d021f7-e450-4fcf-b313-8c639cb17639@gmail.com>
Date: Tue, 15 Dec 2026 17:43:54 +0000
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
Subject: Re: [PATCH bpf-next 3/4] libbpf: Check enum bpf_features when a
 feature probe fails with -EPERM
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-3-be792d64622b@meta.com>
 <sashiko-outbox-271124@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271124@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 4:54 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] libbpf: probe_kern_percpu_data() warns on EPERM and re-probes
>   PERCPU_ARRAY
> - [Low] libbpf: concurrent feat_in_kern_enum() calls can clobber cached
>   features
> --
> 
> commit 9e61d6a92ba62afaf0d0a8df1c56c1a3a4e2c0d8
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Check enum bpf_features when a feature probe fails with -EPERM
> 
> This patch falls back to checking enum bpf_features in vmlinux BTF when
> post-token feature probes fail with -EPERM under a BPF token, caching the
> BTF lookup results in a process-wide array.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index 639c2c2ef79da..a0a36dd3847e1 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
> 
> [ ... ]
> 
>> @@ -829,15 +842,71 @@ static struct kern_feature_desc {
>>  	},
>>  	[FEAT_PERCPU_DATA] = {
>>  		"kernel supports percpu data", probe_kern_percpu_data,
>> +		.kern_enum = "BPF_FEAT_PERCPU_DATA", .map_type = BPF_MAP_TYPE_PERCPU_ARRAY,
>>  	},
> 
> [Severity: Low]
> Does probe_kern_percpu_data() still warn on -EPERM and cause
> feat_probe_token() to re-probe BPF_MAP_TYPE_PERCPU_ARRAY?
> 
> Unlike probe_kern_fd_array_cnt() and probe_ldimm64_full_range_off(),
> probe_kern_percpu_data() does not guard pr_warn() against -EPERM when map
> creation fails:
> 
> tools/lib/bpf/features.c:probe_kern_percpu_data() {
> 	...
> 	if (map < 0) {
> 		pr_warn("Error in %s(): %s. Couldn't create simple percpu_array map.\n",
> 			__func__, errstr(map));
> 		return map;
> 	}
> 	...
> }
> 
> Because it returns -EPERM for both map creation and bpf_prog_load(),
> feat_probe_token() cannot tell which one the token denied.  When
> PERCPU_ARRAY is denied, it still loads vmlinux BTF and calls
> probe_token_map(), repeating the syscall and causing extra warnings.
> 
> Conversely, when PERCPU_ARRAY is allowed and only SOCKET_FILTER is
> denied, probe_token_map() creates and closes a second PERCPU_ARRAY map
> even though probe_kern_percpu_data() already verified it.
> 
> [ ... ]
> 
>> +/* Check if the kernel lists a feature in enum bpf_features of its BTF */
>> +static bool feat_in_kern_enum(enum kern_feature_id feat_id)
>> +{
>> +	static enum kern_feature_result res[__FEAT_CNT];
>> +	const struct btf_type *t;
>> +	struct btf *btf;
>> +	bool found;
>> +	int i;
>> +
>> +	if (READ_ONCE(res[feat_id]) != FEAT_UNKNOWN)
>> +		return READ_ONCE(res[feat_id]) == FEAT_SUPPORTED;
>> +
>> +	btf = btf__load_vmlinux_btf();
>> +	t = btf_find_feat_enum(btf);
>> +	for (i = 0; i < __FEAT_CNT; i++) {
>> +		found = btf_enum_has(btf, t, feature_probes[i].kern_enum);
>> +		WRITE_ONCE(res[i], found ? FEAT_SUPPORTED : FEAT_MISSING);
>> +	}
>> +	btf__free(btf);
>> +	return READ_ONCE(res[feat_id]) == FEAT_SUPPORTED;
>> +}
> 
> [Severity: Low]
> Can concurrent callers of feat_in_kern_enum() clobber the cached results
> in res[]?
> 
> Each bpf_object has its own obj->feat_cache without a global lock, so two
> threads loading separate objects with BPF tokens can enter
> feat_in_kern_enum() together before res[] is populated:
> 
> Thread 1                            Thread 2
> feat_in_kern_enum()                 feat_in_kern_enum()
>   READ_ONCE(res[id]) == FEAT_UNKNOWN
>                                       READ_ONCE(res[id]) == FEAT_UNKNOWN
>   btf = btf__load_vmlinux_btf()
>   WRITE_ONCE(res[i], FEAT_SUPPORTED)
>                                       btf = btf__load_vmlinux_btf() -> NULL
>                                       WRITE_ONCE(res[i], FEAT_MISSING)
>                                         <-- clobbers cached results
>   READ_ONCE(res[id]) -> FEAT_MISSING
> 
> Because feat_in_kern_enum() does not bail out when btf__load_vmlinux_btf()
> fails (for example on transient ENOMEM or EMFILE), Thread 2 unconditionally
> overwrites every entry with FEAT_MISSING, permanently breaking later
> feature checks in the process.
> 
> Concurrent first-time callers can also load vmlinux BTF more than once and
> create a data race on res[] with non-atomic READ_ONCE()/WRITE_ONCE()
> accesses.  Serializing the one-time initialization and avoiding caching on
> a NULL BTF load would prevent both issues.

Going to fix these in v2 as well.

> 

