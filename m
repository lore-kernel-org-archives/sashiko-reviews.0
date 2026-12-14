Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287036;
	b=f4EmgVuYXrySRYEbqzX1bf8aMk8yCUG1djcP0FWGoXfqgcXuWOjn8yyDcbhKg3Lyt9VC
	 NkSvA3MrsbN6RcMW8ZFjDZThl4K7J8a8itloqUyfKdvd55sxWgIlFQjL99W1U/SP55z7Q
	 O9g7qVHwAeJxEe1uju6NfefaJVBNLCwiDp1vLNggWNoZVi7euQe2r0+OT5omqkyRqUEW3
	 0vspd0IkW4DPnd9w/eygZspHwrVD0jn7sTAiD1CljyatDI7XBpbBbfXfd/yyExKcj/Ylj
	 xQJqsVES+UK+DtuamsaMA6CYe85kMlhM7JqGk4H1pMj+aFOpGppYRLWvtRnTpD35Ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287036;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nzQ0va6PGlW505eh5L6P2Omwl0trZTS3o0E6p7TTUkg=;
	b=2A5dyGkl//i5u0H8pGoSmlx7J1fPRX3ON6Qg+T2u9BTG+6CcXXpcdlbmRo1PtfY+YiOW
	 gsuWk0l3n2yi53dVRfw7CPS/TDHM3dFLNt4Grp3lD+3f1f8hJnVnk6LomoTrz4sOHt/fO
	 gH6iKUUaCaz97EwwUsZ3i4PV1nbun4atdHhc1ai4/Rfmc0/CeNNjQySbE20Il1p4xoNCo
	 2m+XkIkW0C9RID1nwkNHHGSoeTAXkXuQKcGltbKaU0eZYBNa/cvP1shX2YOXjhzRcClo2
	 p+bSA2zbmMHh9/fAp4r5UlKcd+boyKGvv3higQe1xxg9g2J9gtEexbh4FL6gEtEqvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ciRyHsSA;
	arc=none smtp.remote-ip=91.218.175.82
Received: from mta0.migadu.com (out-82.mta0.migadu.com [91.218.175.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDE2606A326
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 22:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDE2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ciRyHsSA
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=dBvzo1GLiuB4frEIwlpnfzjLv0E+EHrNb0gxf/AgnbU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797287032; v=1; x=1797891832;
 b=ciRyHsSAdt2By02SHMg+jpBadxBqG/e1d61q9l2HEYz6Yt4NzXUGTiJk/FpPg6iv72g45Ir6
 VTSzxiqRrQ8XnsonFFVyfZ3jPdaykhujQJYCfGgBjKYc3mCiQmdM0Ji5DE7XNtPw6CyhgLKdqfY
 uvL5JYUlC29vYIoSEZe4iJAA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ec7be5997df3ed8d;
	Mon, 14 Dec 2026 22:23:51 +0000
X-Mizu-Trace-ID: ec7be5997df3ed8d
X-Migadu-Flow: FLOW_OUT
Message-ID: <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
Date: Mon, 14 Dec 2026 14:23:49 -0800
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
Subject: Re: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all maps
 are created
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev>
 <sashiko-outbox-269497@kernel.org>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-269497@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 1:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: outer map auto-pinned before map-in-map slots are
>    populated
> --
>
> commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
> Author: Vineet Gupta <vineet.gupta@linux.dev>
>
> libbpf: Set map-in-map slots after all maps are created
>
> This commit moves init_map_in_map_slots() out of the main map-creation
> loop in bpf_object__create_maps() into a second pass so that outer maps
> can reference inner maps that appear later in .maps.
>
>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>> index 11768129e5dbf..c8739b8013280 100644
>> --- a/tools/lib/bpf/libbpf.c
>> +++ b/tools/lib/bpf/libbpf.c
>> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>>   					relocate_arena_ptrs(obj, map);
>>   				}
>>   			}
>> -			if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
>> -				err = init_map_in_map_slots(obj, map);
>> -				if (err < 0)
>> -					goto err_out;
>> -			}
>>   		}
>>   
>>   		if (map->pin_path && !map->pinned) {
>> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>>   		}
>>   	}
>>   
>> +	/*
>> +	 * An inner map can come after its outer map in .maps, so set the
>> +	 * slots only once every map has been created.
>> +	 */
>> +	for (i = 0; i < obj->nr_maps; i++) {
>> +		map = &obj->maps[i];
>> +		if (!map->autocreate || map->reused || !map->init_slots_sz ||
>> +		    map->def.type == BPF_MAP_TYPE_PROG_ARRAY)
>> +			continue;
>> +		err = init_map_in_map_slots(obj, map);
>> +		if (err < 0) {
>> +			i = obj->nr_maps;
>> +			goto err_out;
>> +		}
>> +	}
> [Severity: Medium]
> Can this publish an unpopulated outer map to bpffs before its inner-map
> slots are initialized?
>
> Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), so
> a pinned outer map was only visible in bpffs once its static slots were
> set.  Moving slot initialization to the second loop lets pass 1 pin the
> empty outer map while remaining maps are still being created.
>
> Loader 1                          Loader 2
> bpf_object__create_maps()
>    bpf_object__create_map()
>    bpf_map__pin()
>                                    bpf_object__create_maps()
>                                      bpf_object__reuse_map()
>                                        map->reused = true
>                                      /* skips pass 2: map->reused */
>                                      <-- uses empty outer map
>    init_map_in_map_slots()
>
> A concurrent loader that opens the pinned map marks map->reused = true
> and skips the second pass, running its programs against an empty outer
> map.  If the first loader then fails and unpins the path, the reused
> map stays permanently unpopulated for the concurrent loader.
>
> Deferring auto-pinning (and its retry/reuse path) for outer maps with
> pending init_slots until after init_map_in_map_slots() succeeds would
> preserve the previous ordering.

This is valid and it seems this was also posted as part of a different 
series. This can be dropped if need, although the improvements with 
BPF_GCC are worth including from here.

Thx,
-Vineet
