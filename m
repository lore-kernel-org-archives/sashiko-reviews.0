Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355412;
	b=DEq9jSPWxqZq5gcm+oRdPTkf+9oqNgMR8whQfeBO2/ri9HqBB9rZQVD4nYxs0O6xIM1Q
	 56sZmhVUeX8N7LkVSxZKHOAONHyvkbqyP8tjAv6fLunAWDFJJntEOTInpPxENDHUF2yud
	 jgfOIaFExlH+2Ne1TNYgJa5nLrPs4RSJnbG4+32YfOJ9qHBqQLsjj+t2P9rGG+edZOd4K
	 MPu4Fa6XxORjHFJcFaGkpO53AVTydf1Ug9kqna7FkNyO34ez+FZgomeab4ifs9vxtUFeh
	 Kk626KpMGoVXCACQ0lyq1Ay1gESDS6V9bno33rIYmI2U+tzEw8K0VyOdFpBUhWCjFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KsGpXHE5F4jhEC6w3hbA56XCR2y6e7YHfuuJAJmhAAQ=;
	b=Dv1dJWQY2EvctknaS01+FdvfjD9/oVnx4y1HUA4STjGQSw/dIr/fNNF5pqQVmEjKja4f
	 ONIvscYyg32Y1Ht3nYdnPtnq6mFT4l0ZqmAGvyRwp4lr18kxjUjFNjBno4L6AjLtJUV4H
	 KjT1h+HBg8QrdrzapLVZLIW24JvV6Jmlk7hRMIMkE8luEqxpwEmf9IUpI17l5GzqoHsIX
	 +mFO3H1jpTbQIx2AkWM7wNzW+cf4ubhrf5AroQ/hsoDeSK76sWjomcKVwhVH8bZ8FkLy5
	 cUrmlw8rEBZBZvM2K2EGrzHvIH7Yi23i3iWrsXQKLL5KZ6+BCVAxiuQ2pGPqmElxMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3kVWuIS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D05606A338
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D05606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3kVWuIS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso660272f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355410; x=1797960210; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KsGpXHE5F4jhEC6w3hbA56XCR2y6e7YHfuuJAJmhAAQ=;
        b=g3kVWuIS18u4tGjfFRYSXGQvZNRvexMDSDcxp0j3UWZpUlsiYP07sSq61TvpULYdaP
         t3+z4dd512x2gRH+MQbhcUb3/JYXbDO+eYc55DsPoetAE0Py886Lu+Y4WMxy5GVZIQjt
         O58KytXfmgtKOkNAvKNP5WdNlnaNCNGiltZ9xmbwmqj/mGG5AWpUrHNxGHrBhaP4S2da
         OQslsFuu2uejJSY6iurBaudj+Qs9wruEHVODyoqysXuAfxriH4MAwE0Te34ux19DGGX4
         wQjHNkx7P2g/AvkhGdKFGN+ca8yZFbmQ3M1HrsWhn4HkQMxt8hqRP1y7f3h1xGpLhGY4
         mpoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355410; x=1797960210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KsGpXHE5F4jhEC6w3hbA56XCR2y6e7YHfuuJAJmhAAQ=;
        b=oyVG/dEDv5w4/XECCsx3uewH1YQE0vCkxf6qxGdYcdQm5x5BM5DDZYEXCRdtLa6qxv
         NWN6+GH9VI66N21t2HPof/O51q33dQrbsedYvd95wDOpMT6sJbC1rUAwVdEjnOHGVbDe
         aYQIs0kNWa0Tdz7HaZEvfdPAzdcpm8g63OPMuyoFeCyjDHA8McXQL6vKTrkxWowdxMoC
         Bh6HR9/CqC4ITWgg15Z81e0e/uq0phP9pYi9aV5mP4whCKNs+P2q6JES5AMZltY3Q9Li
         s/pgcud4zqxTVF3RSn9wjcZvGOtggyn3E9Nv3u8V7Cmott1P84C13g2+6PQcDOu898Li
         EFbg==
X-Gm-Message-State: AB4q+uFDIESDIthLnFWBiMMkCAYAnF2fQP2cXaM514GNYTvRRm1ex/Tp
	JoP5wnTxEYhGWWUeJIRfdcI4GHQpV/Csv3qgl/2Og8IgEB36+K5WB69dOw3gokR5exg=
X-Gm-Gg: AZFdTZchhRL2I1LT5x6SLZaaPwAyyygN2M5KX45vXxt3VgOtTB69j2T77if2ZSlgsWb
	gyXwDPipA/FaJQMYA7QFaeGX/oFEYk3nd/WEomp+J1cknBHMGyNzGDeT2yXO39WnihkVvj8F5lm
	MZ2b+i3hs486pjjmuIDb8QsZG5m9xl0YWaCxMOYeFetPmhT5QkBt+GkmDeBt4w5lr5q1ORRb4rR
	sKTmOIKoNqGlyWyhs7JlwKTk9tYVobtZvGi4pybNbXvWQsIR/Auoga7ahUUVfg2oMCWLXD11ygM
	SEVZowGjEWYO7+gFb7mK5NYfhJZ8lzDs/vtZWt2eVXlbEi0GD+KfD7fG+M05k1D4Q6EXQU2Fpwz
	a5enjsQd5Cx6UV2wqHzV3lUzYoXUatD7q2EZi0bmm8NZNzq024YiI8ICvrgknRY3dvfrTm55bAi
	u8pwp4CD6IfjXov5tIe2z7iuHfP5DCNxCYMmJt+KVb59Nk6yZMnDEAZgLCJ/oLVOg1EWCtPweL3
	X18tzzb7714/Y9LEfPH1gjuoaUx2fH8Xs39dWUHaHsi6IBJVQIydlnZmigbPkfGo1b5pnlTWyCW
	jti0gmXnT3saHKLvTQpWupYl893mU87GvE0wEZaq/ZPjSvXh0quF5Gi3KwvNhiO+d0k=
X-Received: by 2002:a05:6000:4914:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4e923bf86bamr5676609f8f.23.1797355410343;
        Tue, 15 Dec 2026 09:23:30 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm4524350f8f.46.2026.12.15.09.23.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:23:29 -0800 (PST)
Message-ID: <a03636a2-ee3e-45dd-8542-6dfb14c84cc5@gmail.com>
Date: Tue, 15 Dec 2026 17:23:29 +0000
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
Subject: Re: [PATCH bpf-next 2/4] libbpf: Do not probe features that are older
 than BPF tokens
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-2-be792d64622b@meta.com>
 <sashiko-outbox-271125@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271125@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 4:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] libbpf: FEAT_PROG_BIND_MAP skips ARRAY map check and binds
>   placeholder fd
> - [Low] libbpf: bpf_map_create() and bpf_prog_load() check token_fd
>   instead of flag
> --
> 
> commit fd41b8c50f1fc21663f40963984ffaac0f9d55ea
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Do not probe features that are older than BPF tokens
> 
> This commit skips probing kernel features older than BPF tokens when a
> token is present, checking map type support when needed, and allows
> bpf_map_create() and bpf_prog_load() to pass names when using a token.
> 
>> diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
>> index 363e997b327a5..0091514e608ae 100644
>> --- a/tools/lib/bpf/bpf.c
>> +++ b/tools/lib/bpf/bpf.c
>> @@ -277,7 +277,7 @@ int bpf_map_create(enum bpf_map_type map_type,
>>  		return libbpf_err(-EINVAL);
>>  
>>  	attr.map_type = map_type;
>> -	if (map_name && feat_supported(NULL, FEAT_PROG_NAME))
>> +	if (map_name && (OPTS_GET(opts, token_fd, 0) || feat_supported(NULL, FEAT_PROG_NAME)))
>>  		libbpf_strlcpy(attr.map_name, map_name, sizeof(attr.map_name));
>>  	attr.key_size = key_size;
>>  	attr.value_size = value_size;
>> @@ -365,7 +365,7 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
>>  	attr.kern_version = OPTS_GET(opts, kern_version, 0);
>>  	attr.prog_token_fd = OPTS_GET(opts, token_fd, 0);
>>  
>> -	if (prog_name && feat_supported(NULL, FEAT_PROG_NAME))
>> +	if (prog_name && (attr.prog_token_fd || feat_supported(NULL, FEAT_PROG_NAME)))
>>  		libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
>>  	attr.license = ptr_to_u64(license);
> 
> [Severity: Low]
> Should these checks test BPF_F_TOKEN_FD in map_flags and prog_flags instead
> of a non-zero token_fd?
> 
> The kernel checks BPF_F_TOKEN_FD in map_create() and bpf_prog_alloc_attr()
> so that fd 0 is a valid token descriptor.  If an unprivileged caller passes
> a token on fd 0, this falls back to the tokenless global FEAT_PROG_NAME
> probe, caches FEAT_PROG_NAME as missing, and silently drops the name.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index adb5d2e7fdfa2..639c2c2ef79da 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
> 
> [ ... ]
> 
>> @@ -760,12 +766,15 @@ static struct kern_feature_desc {
>>  	[FEAT_EXP_ATTACH_TYPE] = {
>>  		"BPF_PROG_LOAD expected_attach_type attribute",
>>  		probe_kern_exp_attach_type,
>> +		.pre_token = true,
>>  	},
>>  	[FEAT_PROBE_READ_KERN] = {
>>  		"bpf_probe_read_kernel() helper", probe_kern_probe_read_kernel,
>> +		.pre_token = true,
>>  	},
>>  	[FEAT_PROG_BIND_MAP] = {
>>  		"BPF_PROG_BIND_MAP support", probe_prog_bind_map,
>> +		.pre_token = true,
>>  	},
> 
> [Severity: Low]
> Does FEAT_PROG_BIND_MAP also need .map_type = BPF_MAP_TYPE_ARRAY?
> 
> When loading an object with a .rodata section under a token that denies
> BPF_MAP_TYPE_ARRAY, bpf_object__create_maps() skips creating the .rodata
> map because FEAT_GLOBAL_DATA fails, leaving map->fd as a placeholder memfd
> while obj->has_rodata stays true.
> 
> Previously, probe_prog_bind_map() also failed under that token.  Now
> kernel_supports(obj, FEAT_PROG_BIND_MAP) returns true, so
> bpf_object__bind_rodata() calls bpf_prog_bind_map() on the placeholder
> memfd for every loaded program, failing with -EINVAL and logging warnings.
> 
> Setting .map_type = BPF_MAP_TYPE_ARRAY here (and skipping !map->autocreate
> maps in bpf_object__bind_rodata()) would avoid binding uncreated maps.
> 

Sounds good, I'll address in the next version.
