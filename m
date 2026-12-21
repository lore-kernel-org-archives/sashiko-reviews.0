Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824126;
	b=EqYwODNB5ToigR7v970qL6LyChaLazx0Km8qvFbRq/+692OB/jSo2+f3lI9rNbqz3qY1
	 WOfUouJVHOjXFY3gu6cA+AaMP9Glh3sqI6yXq/TGxmiF9jWYkQZvUAqzEoQoq8ACdQZsQ
	 xOFf/4Ya7oyMRcb4z+qB4xTownm7Tb9KJps9FEEa5emNo8gCbKgJ3c7vwI7U4yxEy4L55
	 PiXopmTGkf+WnUVIpa4F1bk5UJdw8hpf+Dc0PPJadULLrDulxVtusk+c4UDpIHhKUDRDs
	 NEe0Qebz095jFVhlXHxXkj5e79dRwMlxwMOSYAyY8Yu9OtCld+mZwbpnlRcXj1rmogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824126;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=/fQm4YlJV4aMjNpQFpoqzv6lfg263XmJe9iabWgnmF0=;
	b=ZjX3PzWW4GrronR0bLVNpvJ5zzf/i06m57cUnCLAaAYtJkc6KqBUQ+BhuR03XetJ9lIl
	 B45UafRg5HJOteK2B9P1wGc+vtP2oNrpoWhmYC7Vom3tg5JFKEAxSJmNOPmlQhsmOCik9
	 bV8BRJfcjceVRThN27ySqW4vb5ZR07DsiTZr1T0pGoLQbnqbh+hUbg0OXRlLk1vRIpPO4
	 7CM1VE8a/yTgii7aGmFfnq22NFEL74QBjtw6OlWsiimg0mhHaI63sNNJpnZZi+H5EE0GO
	 bG75HFtqRqVJHkNcQcUqY6IhgGKL7dumkVT4FSnwJn4EwSVB/omLLFcxlCghYIO4bZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=USPpHpTl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395F0606A338
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395F0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=USPpHpTl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797824123;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/fQm4YlJV4aMjNpQFpoqzv6lfg263XmJe9iabWgnmF0=;
	b=USPpHpTlodkRNbAx/eDXXNlpqyzEat6hyoHJ8nm7Zr77qhb6qKZRyg2nNx9mQrsWsaZgth
	iJ8BsxjR6vp0RMJ6Hmth0NR9Y2jjpZa3FDx/phOZrJkvOc6kc4F+UvFnv1Ve/rY+Y9Q08X
	o1swhF0EkqPjF3SN/IfV2BvfpCGqMU4=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-154-SwAAwu6SPYSvCr-7tXT27Q-1; Mon, 21 Dec 2026 03:35:20 +0000
X-MC-Unique: SwAAwu6SPYSvCr-7tXT27Q-1
X-Mimecast-MFC-AGG-ID: SwAAwu6SPYSvCr-7tXT27Q_1797824120
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3605051a91.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 19:35:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824119; x=1798428919;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fQm4YlJV4aMjNpQFpoqzv6lfg263XmJe9iabWgnmF0=;
        b=KEHBrwaKuTl+mTIZWd97uywvwotJ9tyPD4L5S8t/T1AVnpD2oG/j1Lf6u5QlJPHDZZ
         AXmSw5Dj+DoeCpMcZIBJCR+sGfy0ozV4sPKV2BhGuD7FxGjFTepOd461qBCJCRregv/j
         KVORd+D/0aJPm4hOOCNjTRd97o3KI6obHQkDcSM/pRz2LyKBj4kjlS/v+x74vbFphZk8
         KLEc05QgM6Z5aCs2i9F8sy9Y8P2DaRKGFwadE0sFEAsO0I3Ls30Nejb+l2wLS8l+EHho
         107psyalB6SHIiOuw55J0GyoY2v3kUM+smcKXZ4D20FQ6BNcIIH94FhAnxnB0sR6MSs4
         Z5Pg==
X-Gm-Message-State: AB4q+uGBeekbQ/aqdj+HjRJhrjW8P8uxdrnBLSSxtfJdK8xNSNe0PJA8
	H/IcxuTiRZ/2SgxvH7mpKTReb0tn8CSi5d7ofwZ4ve6N9cXRWaao7dDUVQ76JG9EWAT6fhhq6a3
	mh20FhOJgfAnyJ0UxvMnRv2ghpHZyrsEX6dND19+EI9AXdd0xsXJLrxGvV0lqSvONjG+r+BWS7S
	fskQ3ACnthzrDBeCteBprsQ+ip7vXcgCR6zMwa1PCxdD0o6XPeOw==
X-Gm-Gg: AZFdTZcz1i3mvuqStwro+2RQIkeQgmmvPSQVz+i56bsnIv72Wp9cQ5/AOn5zmcXhYtO
	nXiKffCnalhyuZR01zevw+AZ2ck6lGkOe/bGjzul6bIh5gM9sE/ogeT1uScNmC12w82kSqz/B8n
	c1iYiXTTpW1uX9HraklEH6P81rd5kcjR5mxtI1MWmtpU6NRwdAqu9CKvpX/AWK+RXhysSo0ODDI
	6PwEg83fNCa/LyKwX5ZC8+d7hDTNGTnf5iEOqP24blL3lEOaC4Nim6eSQnk7DXxp8cvWf0Syko4
	OYSolnaTLJ5yB/+YvZDdpQOIyufaPXBj28fhvBw7GdBIlXDpKpmSRN/eDNQWnOuJAASGO6T5Wvk
	gN4kKxUUsGgxfFMW3lPDdH6UmHyPwNMd77f6FAj5MkR728/IyTYnaDSbWKuXfrz1TsuywCYbvhJ
	MEmJ3+LRtafp8YDA6CS24o7U4mxA==
X-Received: by 2002:a17:90b:2804:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b9b6914279mr4257636a91.31.1797824119416;
        Sun, 20 Dec 2026 19:35:19 -0800 (PST)
X-Received: by 2002:a17:90b:2804:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b9b6914279mr4257596a91.31.1797824118542;
        Sun, 20 Dec 2026 19:35:18 -0800 (PST)
Received: from [192.168.68.52] (n175-34-8-244.mrk21.qld.optusnet.com.au. [175.34.8.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm6216773a91.10.2026.12.20.19.35.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:35:17 -0800 (PST)
Message-ID: <afaa042a-6319-421f-9f1d-d15bfa6b22dc@redhat.com>
Date: Mon, 21 Dec 2026 13:35:06 +1000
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
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
From: Gavin Shan <gshan@redhat.com>
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, akpm@linux-foundation.org, kasong@tencent.com,
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, peterx@redhat.com,
 fdeutsch@redhat.com, shan.gavin@gmail.com
References: <20261221010121.157247-1-gshan@redhat.com>
 <sashiko-outbox-280807@kernel.org>
 <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com>
In-Reply-To: <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wLAHQmd-GF2MKAHRWkgtY6yi03vphFBeejaAS5lOvnQ_1797824120
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/21/26 12:15 PM, Gavin Shan wrote:
> On 12/21/26 11:24 AM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] mm/mglru: incomplete revert leaves stale refs check in
>>    lru_gen_set_refs()
>> - [Low] mm/mglru: lru_gen_folio_seq() diagram contradicts active
>>    generation logic
>> -- 
>>
>> commit 91d595c8548423171ded5e3601eb7332cf7216e3
>> Author: Gavin Shan <gshan@redhat.com>
>>
>> mm/mglru: Remove protection on prefaulted folios
>>
>> This commit stops calling folio_mark_accessed() on newly faulted
>> non-workingset folios in folio_add_lru() and stops treating PG_referenced
>> like PG_workingset in lru_gen_folio_seq(), placing prefaulted folios into
>> the oldest generation.
>>
>>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>>> index 71fa0596ff6f7..fd10b03a19e15 100644
>>> --- a/include/linux/mm_inline.h
>>> +++ b/include/linux/mm_inline.h
>>> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>>>        * +-----------------------------------+-----------------------------------+
>>>        * | PG_active (set while isolated)    |                                   |
>>>        * +-----------------+-----------------+-----------------+-----------------+
>>> -     * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
>>> +     * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
>>>        * +-----------------------------------+-----------------------------------+
>>>        * |<---------- MIN_NR_GENS ---------->|                                   |
>>>        * |<---------------------------- MAX_NR_GENS ---------------------------->|
>>
>> [Severity: Low]
>> Does this diagram change contradict the active-generation logic right below
>> it?
>>
>> For PG_active folios, lru_gen_folio_seq() still computes
>> gen = MIN_NR_GENS - folio_test_workingset(folio), so only workingset folios
>> land in the youngest generation while non-workingset ones land in the
>> second-youngest column.  Removing the divider and PG_referenced label merges
>> both active generations under PG_workingset.
>>
>> [ ... ]
>>
> 
> The point is PG_referenced isn't used to sort out the generation for PG_active
> folios. After PG_referenced is removed from the diagram (for PG_active case)
> by this patch, the diagram is consistent to the existing code on how the
> generation is calculated for PG_active folios.
> 
>>> diff --git a/mm/folio.c b/mm/folio.c
>>> index 7a3394e7c5dca..7d37ddaa32c27 100644
>>> --- a/mm/folio.c
>>> +++ b/mm/folio.c
>>> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>>>       VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
>>>       /*
>>> -     * For refaulted workingset folios, set PG_active so they
>>> -     * can be added to active generations.
>>> -     * For prefaulted file folios, folio_mark_accessed() sets
>>> -     * PG_referenced so lru_gen_folio_seq() places them into
>>> -     * the second oldest generation.
>>> +     * For refaulted workingset folios, set PG_active so they will be
>>> +     * added to the most active generation. For prefaulted folios, they
>>> +     * will be added to the most inactive generation, waiting to be
>>> +     * promoted if they're really active enough.
>>>        */
>>>       if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
>>> -        lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
>>> -        if (folio_test_workingset(folio))
>>> -            folio_set_active(folio);
>>> -        else if (!folio_test_referenced(folio))
>>> -            folio_mark_accessed(folio);
>>> -    }
>>> +        lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
>>> +        folio_test_workingset(folio))
>>> +        folio_set_active(folio);
>>>       folio_batch_add_and_move(folio, lru_add);
>>>   }
>>
>> [Severity: Medium]
>> Does removing folio_mark_accessed() here also require reverting the
>> folio_lru_refs(folio) > 1 guard in lru_gen_set_refs()?
>>
>> Commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
>> folio_set_active") added that check because folio_add_lru() pre-set
>> PG_referenced:
>>
>> mm/vmscan.c:lru_gen_set_refs() {
>>      ...
>>     /* Promote on second access */
>>     if (folio_lru_refs(folio) > 1) {
>>         folio_set_workingset(folio);
>>         folio_set_lru_refs(folio, 0);
>>     } else {
>>         folio_mark_accessed(folio);
>>     }
>>      ...
>> }
>>
>> With newly faulted folios starting at refs == 0 again, a second access
>> reaching folio_check_references() -> lru_gen_set_refs() sees refs == 1 and
>> calls folio_mark_accessed() instead of setting PG_workingset.  evict_folios()
>> then resets lru_refs to 0 before move_folios_to_lru(), so these folios land
>> in MIN_NR_GENS with PG_workingset and PG_referenced both clear and lose
>> workingset protection under memory pressure.
>>
>> In walk_update_folio() when walk is NULL, the same guard delays PG_workingset
>> promotion until a third access and leaves stale refs == 2 on the activated
>> folio.  Already-workingset folios with refs == 0 also take the else branch
>> and spuriously call folio_mark_accessed().
>>
>> Restoring lru_gen_set_refs() to unconditionally call folio_set_workingset()
>> and folio_set_lru_refs(folio, 0) once the initial unreferenced check passes
>> would match folio_update_gen() again.
>>
> 
> Well, I knew you're going to raise this question when I posted the patch. Here
> is the answer I had in my mind: The logic of promoting the folio on the second
> access in lru_gen_set_refs(), added by commit 6cbdd9726fb5, gives a bias to
> accesses through page-table with more weight in the promotion path. This is
> consistent to MGLRU design and this is intentionally kept.
> 

Ok, I overlooked your comments. As Baoquan raised the same concern in another reply.
I think you're correct that we need revert this back to the original code prior to
commit 6cbdd9726fb5, as below.

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -953,13 +953,8 @@ static bool lru_gen_set_refs(struct folio *folio, const vma_flags_t *vma_flags)
                 return false;
         }
  
-       /* Promote on second access */
-       if (folio_lru_refs(folio) > 1) {
-               folio_set_workingset(folio);
-               folio_set_lru_refs(folio, 0);
-       } else {
-               folio_mark_accessed(folio);
-       }
+       set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));
+

Thanks,
Gavin
