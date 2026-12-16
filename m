Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460195;
	b=mEUDiY/X/kkTpHHJrVMg3wdt1vuHwabMy7wp2HROuSSnAXFsu/v7JYmUut3tbtbUfq+U
	 FNt1WRifhrWAwyXeKmq51ULKpN32eaDtGWzw5MzTCcFf7NsDZV87y1Btphl/vUbY7B7DT
	 wFLqRK5YJYYYTli1o0fMcdl4Rw7OCiTWf6xdE9smRCZXRsnjOUhtVzWJ6+RvamoOUMTF6
	 Ssku47kyAokVmGMgDfynUZ2erCzsqPtJYVeXkz7WYl0e6U85ndLBDF1aOacedwHqrKGyS
	 chGBH5Rjm+KvF5SsL0cwr4ARr7VIsBC6uSC9yscRl7hSHHzU5Xj/HY8vRdUyUbrG4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6xx06sKExy307UDqjJu0+CHE+e73QX3XNrcN0TXXzcU=;
	b=NnY1GvDlbGNm1hvWLA+t+9hCIcANuYKvmz5O6Rmv1Q5o8LKly8w/5gNDj44gcScbOLW/
	 LIEv2SZhzwkiEO1c3ZpQPZYRRpzhYUGSILhH3EmPVBb+OtzJP2iZBxGCr65I0VNm6ywnO
	 DHpEg+fhrp8tberO+4DiEZqJJ9a3kUaudLimrLEC8kb5Tt0ICdmJYHk9FCpCwKMdXYgOM
	 GNOp5nYpC77QXF79kXOAsqeESrhhTFxqWMhaqQKLBoNnmVBhZyDuA8Gn3AR4gomLVwLqz
	 Wf61aqZ8Od3gYSlYHyRIaFBorM4SkjCR4R/GCm1qjsqzndRqkBqaQI6T6nZ8MxQpj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bUjgQRYd;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B46E606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 22:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B46E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bUjgQRYd
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=hlLLaZY32RK+ylujKYDf0rvr3fGWhU4AQtmq37GltOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460191; v=1; x=1798064991;
 b=bUjgQRYdkfpToxGgGsdkrigW4AMceqjhTu+Fp15v0PntOwZsxfvKIGF6AxG7F4WcZhnck6o5
 9l97yZ266uWMhEbEz3f7Uj968N52usrPQx2WoMdqWSgoG1Lv3yUseIRMZhV+KUzrNiNHBbmJHx5
 BvCRueWVH3JzYvBETr5XZvHc=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id cc1f8c4b992033ba;
	Wed, 16 Dec 2026 22:29:51 +0000
X-Mizu-Trace-ID: cc1f8c4b992033ba
X-Migadu-Flow: FLOW_OUT
Message-ID: <d260b233-aae9-4fb2-b13f-4f9f8f142496@linux.dev>
Date: Wed, 16 Dec 2026 14:29:49 -0800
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
To: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Cc: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev>
 <sashiko-outbox-269497@kernel.org>
 <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
 <CAOu3gNii6Q3ccLLO7RdJcR3NZ6mA5kkZczTPf+ZdTFr4CVBvQQ@mail.gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <CAOu3gNii6Q3ccLLO7RdJcR3NZ6mA5kkZczTPf+ZdTFr4CVBvQQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Andrey,

On 12/15/26 7:41 AM, Andrey Grodzovsky wrote:
> On Mon, Dec 14, 2026 at 5:24 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> On 12/14/26 1:38 PM, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Medium] libbpf: outer map auto-pinned before map-in-map slots are
>>>     populated
>>> --
>>>
>>> commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
>>> Author: Vineet Gupta <vineet.gupta@linux.dev>
>>>
>>> libbpf: Set map-in-map slots after all maps are created
>>>
>>> This commit moves init_map_in_map_slots() out of the main map-creation
>>> loop in bpf_object__create_maps() into a second pass so that outer maps
>>> can reference inner maps that appear later in .maps.
>>>
>>>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>>>> index 11768129e5dbf..c8739b8013280 100644
>>>> --- a/tools/lib/bpf/libbpf.c
>>>> +++ b/tools/lib/bpf/libbpf.c
>>>> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>>>>                                       relocate_arena_ptrs(obj, map);
>>>>                               }
>>>>                       }
>>>> -                    if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
>>>> -                            err = init_map_in_map_slots(obj, map);
>>>> -                            if (err < 0)
>>>> -                                    goto err_out;
>>>> -                    }
>>>>               }
>>>>
>>>>               if (map->pin_path && !map->pinned) {
>>>> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>>>>               }
>>>>       }
>>>>
>>>> +    /*
>>>> +     * An inner map can come after its outer map in .maps, so set the
>>>> +     * slots only once every map has been created.
>>>> +     */
>>>> +    for (i = 0; i < obj->nr_maps; i++) {
>>>> +            map = &obj->maps[i];
>>>> +            if (!map->autocreate || map->reused || !map->init_slots_sz ||
>>>> +                map->def.type == BPF_MAP_TYPE_PROG_ARRAY)
>>>> +                    continue;
>>>> +            err = init_map_in_map_slots(obj, map);
>>>> +            if (err < 0) {
>>>> +                    i = obj->nr_maps;
>>>> +                    goto err_out;
>>>> +            }
>>>> +    }
>>> [Severity: Medium]
>>> Can this publish an unpopulated outer map to bpffs before its inner-map
>>> slots are initialized?
>>>
>>> Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), so
>>> a pinned outer map was only visible in bpffs once its static slots were
>>> set.  Moving slot initialization to the second loop lets pass 1 pin the
>>> empty outer map while remaining maps are still being created.
>>>
>>> Loader 1                          Loader 2
>>> bpf_object__create_maps()
>>>     bpf_object__create_map()
>>>     bpf_map__pin()
>>>                                     bpf_object__create_maps()
>>>                                       bpf_object__reuse_map()
>>>                                         map->reused = true
>>>                                       /* skips pass 2: map->reused */
>>>                                       <-- uses empty outer map
>>>     init_map_in_map_slots()
>>>
>>> A concurrent loader that opens the pinned map marks map->reused = true
>>> and skips the second pass, running its programs against an empty outer
>>> map.  If the first loader then fails and unpins the path, the reused
>>> map stays permanently unpopulated for the concurrent loader.
>>>
>>> Deferring auto-pinning (and its retry/reuse path) for outer maps with
>>> pending init_slots until after init_map_in_map_slots() succeeds would
>>> preserve the previous ordering.
>> This is valid and it seems this was also posted as part of a different
>> series. This can be dropped if need, although the improvements with
>> BPF_GCC are worth including from here.
> Hi Vineet,
>
> Yes, I've already posted a very similar fix as part of my manual maps
> loading work [1].

Sorry I missed those.

> Since I'm going on vacation for  3 weeks in a few
> days, there's no point in waiting on my series. It makes sense for you
> to proceed with reviews on your version, and I will rebase my work on
> top and drop my patch once yours is accepted.

Thanks for the feedback. I'll address them in v2 and post.
Enjoy the vacation.

Thx,
-Vineet
