Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282640;
	b=c8/48t5Uc9FjDYug9CL+zbX9l5R8ImWweanPl5eEvhm/CQVmOLZxMT24NTPWzaOKALMK
	 7RZewx+D6TUVXpt7MYgSG4Lv4qGGQCwu0zeF7dYaHrWHGiuNLzjJTvtBStXUd/6R7CEUT
	 YlFOAPB66ZXiDuzQt+5aSF8VNQG6Bcp6d31LuMOs38UKd+veD9awJDG6krfk+dRpZ+/4F
	 lakqlaCvssgaYqme87oABX4GpLxZ6jS1OM79QajRt1Gs0ATqNSsPRK4aGxrJiPSG3exve
	 Pu3zSenNhCB6qxE/rmXLeflhvCNhxcpqA68LI/Eq12WfYwb/N7gPUPjdUNmAlWRX6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282640;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GrjBkGZbwM4ItY9XR4zuMu/st056IAnr8SsFmps0UuE=;
	b=sINyPTCnHiUTgM8bQufHhQvPDHRM/g/LBg4PdA1AOSyAwGKBOFIck0+eDv5QUeD0/Ml0
	 GdW9Y/canrRucZRuVzycJ2bnJ6X7JxEVh7jGlwMbPDKIoGE5TIu23z1qoUhX73QS+ReSc
	 HpBGKDLKBGDCl3VRiZuL+7i7ZHKfCH8g1o+AmOTwgQMkvVppbvVlZSInAjZ4cxYGoQZeM
	 mrWjWIJKJTaX4JfBcV3cYWwyw7f6CdHO2Lo6DnQSGFzIVd8/wQNYyok57ZK8LxNQD6j9T
	 COZz+/pie4FTKWexEOPzLI8cAfvsjhryLxXJJFb7c5s+LyJh9vGRJ3QdF8159CTWmJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F508606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 07:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F508606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jg5hV02Y9z1xpy
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:23:38 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.75])
	by mail.maildlp.com (Postfix) with ESMTP id 9907D40573
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:23:55 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP2 (Coremail) with UTF8SMTPA id Syh0CgCnd+0LGRFrz52_Gg--.18022S2;
	Thu, 03 Dec 2026 15:23:55 +0800 (CST)
Message-ID: <414dc995-27c4-4d34-b733-5592208e1431@huaweicloud.com>
Date: Thu, 3 Dec 2026 15:23:55 +0800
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
Subject: Re: [PATCH bpf-next 3/3] bpf: Move branch predictor flush out of
 pack_mutex
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796223449.git.xukuohai@huawei.com>
 <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
 <sashiko-outbox-246166@kernel.org>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <sashiko-outbox-246166@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:Syh0CgCnd+0LGRFrz52_Gg--.18022S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuryDuF1UAFyrCrWUXr17GFg_yoWrXFWxpF
	sxG3yjkw40qFnIkr13Xw4UWrWIgan7XF4kWF45ta4xu3Zxury0g34UKFWFvF1Y9345Cw40
	gr1UGrnFvayUGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUgqb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07UNvtZUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/2/2026 11:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: stale dirty_map read in bpf_prog_pack_alloc() on clean
>    packs
> --
> 
> commit 34ea7e29e7698a27be8a5df803db4e9f53918487
> Author: Xu Kuohai <xukuohai@huawei.com>
> 
> bpf: Move branch predictor flush out of pack_mutex
> 
> This commit moves branch predictor flushing out of pack_mutex by replacing
> pack->arch_flush_needed with pack_dirty_seq and pack_flush_seq generation
> counters, serializing flushes under pack_flush_mutex.
> 
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index 920c8cdaf2679..1ecf39885bfb0 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
> [ ... ]
>> @@ -1380,20 +1433,18 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>   found_free_area:
>>   	/* Flush only for cBPF as it may contain a crafted gadget */
>>   	if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
>> -	    pack->arch_flush_needed &&
>>   	    bpf_pack_chunks_are_dirty(pack, pos, nbits) &&
>>   	    was_classic) {
>> -		struct bpf_prog_pack *p;
>> -
>> -		static_call_cond(bpf_arch_pred_flush)();
>> -		list_for_each_entry(p, &pack_list, list)
>> -			p->arch_flush_needed = false;
>> +		flush = true;
>> +		count = pack->dirty_seq;
>>   	}
>>   	bitmap_set(pack->bitmap, pos, nbits);
>>   	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
>>   
>>   out:
>>   	mutex_unlock(&pack_mutex);
>> +	if (flush)
>> +		bpf_prog_pack_flush(count);
>>   	return ptr;
>>   }
>>   
>> @@ -1435,12 +1486,12 @@ void bpf_prog_pack_free(void *ptr, u32 size)
>>   	bitmap_clear(pack->bitmap, pos, nbits);
>>   
>>   	if (static_branch_unlikely(&bpf_pred_flush_enabled)) {
>> -		if (!pack->arch_flush_needed) {
>> +		if (!bpf_prog_pack_is_dirty(pack)) {
>>   			/* Clean the stale dirty_map if the pack is clean */
>>   			bitmap_zero(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
>> -			pack->arch_flush_needed = true;
>>   		}
>>   		bitmap_set(pack->dirty_map, pos, nbits);
>> +		pack->dirty_seq = atomic64_inc_return(&pack_dirty_seq);
>>   	}
> 
> [Severity: Medium]
> Does bpf_prog_pack_alloc() read stale bits from pack->dirty_map when a pack
> has already been flushed?
> 
> bpf_prog_pack_flush() advances pack_flush_seq without clearing
> pack->dirty_map, and stale bits are only zeroed lazily in
> bpf_prog_pack_free() when a program is later freed from that pack while
> !bpf_prog_pack_is_dirty(pack).  Until then, the pack search loop in
> bpf_prog_pack_alloc() inspects pack->dirty_map without checking
> bpf_prog_pack_is_dirty(pack):
> 
> kernel/bpf/core.c:bpf_prog_pack_alloc() {
>      ...
> 		dirty_pos = find_next_bit(pack->dirty_map, pos + nbits, pos);
> 		if (was_classic ^ (dirty_pos < pos + nbits))
> 			goto found_free_area;
> 
> 		if (!fallback_pack) {
> 			fallback_pack = pack;
> 			fallback_pos = pos;
> 		}
> 
> 		/* Find clean chunks for cBPF or dirty chunks for eBPF */
> 		pos = bpf_pack_find_area(pack, dirty_pos, nbits, was_classic);
> 		if (pos < BPF_PROG_CHUNK_COUNT)
> 			goto found_free_area;
>      ...
> }
> 
> For example, alloc_new_pack() sets all bits in pack->dirty_map to 1.  Once
> the first cBPF allocation from a new pack triggers a flush, that pack is
> clean (!bpf_prog_pack_is_dirty(pack)), yet its dirty_map remains all 1s
> until a program in that pack is freed.  If an older pack earlier in
> pack_list has a chunk freed in the meantime (making it genuinely dirty), a
> subsequent cBPF allocation records the dirty older pack as fallback_pack,
> scans all 32,768 stale bits of the clean pack's dirty_map without finding a
> 0 bit, falls back to the dirty pack, and triggers an unnecessary broadcast
> IBPB flush.  Similarly, eBPF allocations mistake stale dirty_map bits in
> clean packs for dirty chunks and place eBPF programs into clean packs.
>

This is the same issue as reported in patch 2, will fix it in v2.

