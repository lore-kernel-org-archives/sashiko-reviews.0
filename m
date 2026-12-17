Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520515;
	b=3M9FJ7+YizmFxGIEbx0f2aLKEtLhoNw4w+hnUZR1Yydptcu3+cNTSuSl/6LRr7JaHa7Y
	 zXXyOw6Mq6tS34N/+v0Ujuh65liIOuMeYKnWU0YHTPyMDy2Fubn9RZ1i1b1X2jE9uKPi6
	 6M6TAwM6dpJmfkKbPBLGse6gVXRey5Ey4Mg3KhvxdOREnXzwh5eZW/w8TVZHce/VxhC0d
	 m3NvnPT0YI9HDr+GFBqZKqfVsVgBDhChaWnG84oVwE5sjqTFX1EW5S3mCnLbLuMZngo+q
	 elbFw4tnkbr5z2jPtgl6BKD09DKNhutYYl6dYoPkMvO7Uqo85qBT6uEInj9OsyeW5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0puQzez49Zl5Nc5fKEHgGIbCnqbA2z0k4YxmfW228H8=;
	b=JVTku/FaWPBq4axPZuawCSr69IVHBItKGK0sH9oKnbKFIw0OwrcjvhHclQ+4/yo0hQDm
	 pFriue60PZb5CkTL+rApnEQJojzCNmoJ9nxkaUGYzru0wyTsWaH46zSPOaLMN73/CaJ+V
	 CS6z8FDtZKokhYjp67kpeVqC4y5057o5EhNqAlV3hwnn9jLTYSeszp7LFbMe/o4EpWqEx
	 S1/yZDmyKQEkMtqFCM0zV5Kc/eFRvqkewLNWAdiGWAaKVRh6IrJGLgP037jBMPx0pTeB8
	 mixy6LqcMwxE2vssvgrP9nngByQEbcldwU7UQXwFRdKumnQz2sI6qnmG94DT5+9qimw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEOA9+1a;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9346606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9346606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEOA9+1a
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5578d07096so193371666b.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520513; x=1798125313; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0puQzez49Zl5Nc5fKEHgGIbCnqbA2z0k4YxmfW228H8=;
        b=xEOA9+1aTlOqiBuWMW+cpjYiQgL9chbdUOgsGWve0nlrEu1OflYZRvqqz2RZR8gWcy
         1a/SrEXRjpe9jRY0jhjKNNiVO1YjuROKV9DVYHpFVrT26lg8f+bJqGiXsTNKH+bhI3df
         O9rTeI0qEamdhy4wNKI5iCjEIJS6OihpUmueVkdzKSRN7HN+tbJM23vXKbwCl2824pb1
         COm4pucsqUXy6UazrKirBrhdXbyFUr0EbSTX8Vw55EPG++NoIgwz2K8hUWAGZ6PJaOnq
         hkUvlaDWX52zSUjiL2o5omI5UOUPMsXfWoqCQaOUem35IqettK5CvEEO6Ey95Wbt/Wx5
         +iqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520513; x=1798125313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0puQzez49Zl5Nc5fKEHgGIbCnqbA2z0k4YxmfW228H8=;
        b=wOB5VNPTfh2ojfULZR/jQuj6vqfU3iS+sJwOhPh88iWvgRMajyqyjEtj2tS7ZXLvP5
         0SgLivQ96t6JIy55DNg7KItp3Fe1eLNuFfsfznGjZpdBtpvhRvFHd74imCW9QoH5wYrr
         1fsuIYD78XmRYw27ztaYNALRqt0NKtYNjYp2AHZa5z5kLrwaZ7I9InK55oghtXWe2fDe
         x6wqYrkNZkRZ2N8GtA8Ygh7QaZZFrjJ4D5cSxeE8LlMO+/Li+vrkOjjtAP6ev25V5SVx
         DSx6V4BSBYNKOid8BrbNgGupFmbh1i5xp2EufcyMhfZWXTGOAjdlG3yHvWI/KW0miGlx
         CC6A==
X-Gm-Message-State: AB4q+uEN+9DeRZ/AQwq7N1AXPGXWNp4Dlf6InvDUVzE5RZSZShA72FWo
	sbVcH6wVku3LRVCnY73q6Gy2D75CETUgj3a4JKPWslToBUeyetkEgkcoGue/RFI4KCM=
X-Gm-Gg: AZFdTZdnFXn8CbDygjJ6GRPMDqvYQWyCvgwjQjTf8VJrSocFP5EynFXwqo1yISbUhht
	FyyvOx1rOeDj66rm0CdjxPoAHsL16lZnTHRrm2FNH7odvgY7k7G4vjwb8Ej8Ruk+bo77iz+jqmt
	WzZnyu2JCTDHzT4vnhPnvl/h+luhoy4jCSIGVbPMtMp2pmIjdMR9ilslrrzc9BylNDT1GtQ6mBU
	kPbMVmdy6v6XctEu8JK3LtmwE7G7ntjmqIJqfjElRmXJBEAr3JFLHgAfrOwX1CkjiSACH6amEP7
	PTBw7FHZYc6iu7nYt9OcEnSl+BLRi57HIgAUJ31UtIoDjFdrx0b3wkxnYcZPsHIOaZMrFJhGLCX
	Nge2RsaFfZghfSKQAvNgSQpZ1AvBW6jJYtrRFQrU0WfKxPGDKIOQ+4R8aMZREMUGQj5Nl+bNjmH
	QucR4r3q9spA26FM5QtWODzVYhGXxOLcDrRUDSe08mH6JmzX/6ZGr6bmKPXpaCzjKqIkww71AAT
	4/tXaBaotlN5evSKAzT14z69aWzZsc0qNdoGe8flWXrwcMOC01bQHqu0VbjerqcLCGTGQqzcOTA
	1g1Mg98uTt1igNS/NZnuxnBlqtn4N9Fq2BEjnRU7KyahKWknkAx5hCbMt6ZbL2NkJfoAbmtshrK
	W7wNZMW856jHNarrVznI534Rx+4S28mQ9HJNmCSgUOwDitH2DdViSMXc=
X-Received: by 2002:a17:907:3cd2:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c5690fbff8fmr272250666b.3.1797520512684;
        Thu, 17 Dec 2026 07:15:12 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm186746966b.14.2026.12.17.07.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:15:12 -0800 (PST)
Message-ID: <47494ee8-e5b7-45d6-b2d5-2226e9477843@gmail.com>
Date: Thu, 17 Dec 2026 15:15:11 +0000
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
Subject: Re: [PATCH bpf-next v3 2/3] libbpf: Find fd_array_cnt and per-CPU
 data with a narrow BPF token
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
 <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
 <sashiko-outbox-275101@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-275101@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 11:08 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] libbpf: false positive FEAT_FD_ARRAY_CNT on security_bpf()
>   -EPERM
> - [Low] libbpf: probe_percpu_datasec() fails on narrow token without
>   BTF_LOAD
> --
> 
> commit 3765bcffcdfc61c50e54479e43edf01cbcad1265
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Find fd_array_cnt and per-CPU data with a narrow BPF token
> 
> This commit updates the fd_array_cnt and per-CPU data feature probes in
> libbpf to handle -EPERM from bpf_prog_load() when using a BPF token that
> does not allow BPF_PROG_TYPE_SOCKET_FILTER.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index 0367fe520a74a..f94a493c01c76 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
>> @@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
>>  	prog_opts.fd_array = &map;
>>  	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
>>  	close(map);
>> +	/* the kernel rejects an unknown attribute before it checks the token */
>> +	if (token_fd && ret == -EPERM)
>> +		return 1;
>>  	return probe_fd(ret);
>>  }
> 
> [Severity: Medium]
> Can security_bpf() return -EPERM here before CHECK_ATTR(BPF_PROG_LOAD)
> runs?

This requires a custom LSM BPF program that chooses to returns -EPERM.
I suggest to keep as is for simplicity.

> 
> On kernels before commit 4d3ae294f900 ("bpf: Add fd_array_cnt attribute
> for prog_load"), fd_array_cnt sits in union bpf_attr's tail padding, so
> bpf_check_uarg_tail_zero() passes.  __sys_bpf() then calls security_bpf()
> before bpf_prog_load() runs CHECK_ATTR(BPF_PROG_LOAD).
> 
> If an LSM hook denies BPF_PROG_TYPE_SOCKET_FILTER with -EPERM while
> allowing the object's actual program type, FEAT_FD_ARRAY_CNT is falsely
> cached as supported.  bpf_object__bind_arena() then sets a non-zero
> fd_array_cnt on allowed program loads, causing them to fail with -EINVAL.
> 
> [ ... ]
> 
>> @@ -696,6 +699,32 @@ static int probe_bpf_syscall_common_attrs(int token_fd)
>>  	return probe_sys_bpf_ext();
>>  }
>>  
>> +/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with per-CPU data */
>> +static int probe_percpu_datasec(int token_fd)
>> +{
>> +	static const char strs[] = "\0.percpu";
>> +	__u32 types[] = {
>> +		/* .percpu DATASEC with no variables */
>> +		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
>> +	};
>> +	LIBBPF_OPTS(bpf_map_create_opts, opts,
>> +		.token_fd = token_fd,
>> +		.map_flags = token_fd ? BPF_F_TOKEN_FD : 0,
>> +		.btf_value_type_id = 1,
>> +	);
>> +	int btf_fd, map;
>> +
>> +	btf_fd = libbpf__load_raw_btf((char *)types, sizeof(types),
>> +				      strs, sizeof(strs), token_fd);
>> +	if (btf_fd < 0)
>> +		return 0;
> 
> [Severity: Low]
> What happens if the narrow BPF token does not delegate BPF_BTF_LOAD?
> 

BTF is hard dependency here, for the sake of simplicity, let's
keep this.

> libbpf__load_raw_btf() fails with -EPERM in bpf_btf_load(), causing
> probe_percpu_datasec() to return 0 and cache FEAT_PERCPU_DATA as missing.
> bpf_object__create_maps() then disables autocreate on .percpu maps, even
> though neither libbpf nor the kernel requires BTF for them.
> 

