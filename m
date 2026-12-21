Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819352;
	b=zG0PAKuPXszi5pbKuX3F6XvMgsa4xjumuRM+2fHNEJJ9i8Amvti6/jQ60yugTlwMbREo
	 LMaUZz/PLtuFkbc4fGQm/hiLy4kGQp0oB80cQcFukEkAzf6v3UXFl2D3tmtuzlku1EEnA
	 8hgLEAH4pLjLcHYOkx+BTns5ZqAhmkZef/FHtiD8X/yCdN4VHzaSl/T6znIHhiyzAGWK1
	 1XhnZoQtIQzi/yCTNyOYHdSpI39BMyhDHWF7Z6IDaUt/Zndfr2cZBTjsQaKeCn4Cvvxag
	 V2PRt8DBk/beFl+rN+0Sm3BXFXo/d2WU4bff8i4MldZ3sgXFstK8G8qGCMJcniEruJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819352;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=YTAzF+swqSiWFtOrkzBqZx9LbmeXhMxpLJ2CbQg43wc=;
	b=AuHuOel0MqS2I6ix8Lh/ElIiCjn/NUiNE90pjVwipk3Tn3Qmn0LQ/znWe06Gdhsgqlx2
	 EFwdl6+wwqaoCel6VoVNl/YSKXVYaEmm6eDIygFgtyy8xGRx0D58mJeZYCsZ0vNOnGtjr
	 sj2l44bkxiU97KB4igQvx3wr9v5Kjjf4MmtBjcd4A0HpQ4OS6T+RpVgfSzBUyykMnkNqc
	 akoJEdo4JUGHN/cH/yUMwPbWUOyacCo0qzfTpaGmC52A0nFodTPtsByRhs30DnxAywqBB
	 esljYsJr6ih8E5YnBmhurahK/m9IqsubCbcE6GPnoM1Tpp7g7nC+PoiDLYw412KLAWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjI77Xam;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFE2606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 02:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjI77Xam
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797819351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YTAzF+swqSiWFtOrkzBqZx9LbmeXhMxpLJ2CbQg43wc=;
	b=ZjI77XamhomrNOLKKuxjxDOkH5c5AWVDbxqIYyZnWOeMy57aAMYS4cJDvyk3Z7KcXNhYpB
	hjl7Czxkrq3mVnfn6BIUN4lCdF63ZJ/CwzS/iqVu7QnHfkMARyZ91FQQlIf/FYMrvniDQo
	FW4SrS6AVdNn+ptbA+Q0zgMAPDgBAZI=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-bvCkBu1tMJqUAfMkqL3v9Q-1; Mon, 21 Dec 2026 02:15:49 +0000
X-MC-Unique: bvCkBu1tMJqUAfMkqL3v9Q-1
X-Mimecast-MFC-AGG-ID: bvCkBu1tMJqUAfMkqL3v9Q_1797819348
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ab915dc72so889020eec.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 18:15:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797819348; x=1798424148;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTAzF+swqSiWFtOrkzBqZx9LbmeXhMxpLJ2CbQg43wc=;
        b=HPnWSY4pXO9hdIR+BUYau/x2GtZ35x7/DdGdDdEMF4f6kFH1Ezf+y71NmgwEJDLcbT
         G5+wZ6K3MMsspz1AznHFaM2GK8bwsrOkYkPeW9EWMCh4Mq3G0RDIoGRafCRZygQfbVRc
         xa7324v2ipDlfooT4qpvkXr402t6jRao0IWpRqJvsdvuILwOogL4NLnbaqFyGh9pWbST
         AthNLJCRWF9a8264bSzk4BUGkud+g3WSNdYdnR9qRp0yTIZvrTtkQ4kerUpU//VLjADN
         7DkMoBbM8hhAuHcjLSdw532ChGvr5A3ZTmB0+v3equXAZN31Q/juWdTwzLs+4dN4Qolr
         A+CQ==
X-Gm-Message-State: AB4q+uFMFLT/BnHiBff7bv3ii7CmoHfEYKhMTXz3SFPj+rhQEcTW5TpY
	CSszpBSvMmY4Ueiddjv4Mj3dLhOPfHFIpj7cyTh1zzl1gUF/RjcnjN7kPPD0SB6m6A4JaIFeV+R
	dm19apoyaCigCfbOJIdL8suWOAoMtMsb1qXt1OtfXL0nC+JwtwXGKjeQPhQeK3e0Fu+uvGIDTS7
	3tecpO8tG/NdLEj0DgBknqbDtQjZTwMlA9BJSM93e7xIg6Jkyc9A==
X-Gm-Gg: AZFdTZcwJ+oW0HzRqyyP+qGCaO+4nkh7CROvNzs4G/xYC4P5Bn26IyYs43RmJy70lix
	E4cGqOd6WymjOkLbwu5qmMSzDCzm5zd63SgLvkL9iAPsFaLPw956Cuf0YcUOZs5LU9f93WSEEPl
	OEozS7Z0V323taBk9QgUL0GZXY5JL0ppBs1JqPN8F0UBb3dpsyRSrDsh772Nimquizk8+oT3qlP
	Pg5Ojw3QmlYFLYQkEzBFpc3en03xuLdPySZBK+P2GzmG9JqjXeqc2coQqpz5wYcFtnb0yC30gTY
	JfO+8yLNzJ+rpBckEAM3Xf0AaH+TEbzhWbObZImCjqYrxqF8439JYXc1oCWf6Bi42+Xa0TPQ4lE
	U3BhjNAjVY6aZ94bVSLB1/x+4kCNzZ2pa4heZJYU8xJYS9oDPS43fAyxz495Zz9mi1bZN8hRe4k
	ooBpNE9A8Xeyx4f30IClGBp0zkRw==
X-Received: by 2002:a05:7301:418a:b0:38a:ba87:7158 with SMTP id 5a478bee46e88-38aba877227mr2400078eec.22.1797819348022;
        Sun, 20 Dec 2026 18:15:48 -0800 (PST)
X-Received: by 2002:a05:7301:418a:b0:38a:ba87:7158 with SMTP id 5a478bee46e88-38aba877227mr2400030eec.22.1797819347366;
        Sun, 20 Dec 2026 18:15:47 -0800 (PST)
Received: from [192.168.68.52] (n175-34-8-244.mrk21.qld.optusnet.com.au. [175.34.8.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm19136449eec.0.2026.12.20.18.15.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:15:46 -0800 (PST)
Message-ID: <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com>
Date: Mon, 21 Dec 2026 12:15:34 +1000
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
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, akpm@linux-foundation.org, kasong@tencent.com,
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, peterx@redhat.com,
 fdeutsch@redhat.com, shan.gavin@gmail.com
References: <20261221010121.157247-1-gshan@redhat.com>
 <sashiko-outbox-280807@kernel.org>
From: Gavin Shan <gshan@redhat.com>
In-Reply-To: <sashiko-outbox-280807@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Fj7qfyAv8AdntKf65WJZOvrC7_pEa78A-Gt2HtzEEXk_1797819348
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 11:24 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/mglru: incomplete revert leaves stale refs check in
>    lru_gen_set_refs()
> - [Low] mm/mglru: lru_gen_folio_seq() diagram contradicts active
>    generation logic
> --
> 
> commit 91d595c8548423171ded5e3601eb7332cf7216e3
> Author: Gavin Shan <gshan@redhat.com>
> 
> mm/mglru: Remove protection on prefaulted folios
> 
> This commit stops calling folio_mark_accessed() on newly faulted
> non-workingset folios in folio_add_lru() and stops treating PG_referenced
> like PG_workingset in lru_gen_folio_seq(), placing prefaulted folios into
> the oldest generation.
> 
>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>> index 71fa0596ff6f7..fd10b03a19e15 100644
>> --- a/include/linux/mm_inline.h
>> +++ b/include/linux/mm_inline.h
>> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>>   	 * +-----------------------------------+-----------------------------------+
>>   	 * | PG_active (set while isolated)    |                                   |
>>   	 * +-----------------+-----------------+-----------------+-----------------+
>> -	 * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
>> +	 * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
>>   	 * +-----------------------------------+-----------------------------------+
>>   	 * |<---------- MIN_NR_GENS ---------->|                                   |
>>   	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
> 
> [Severity: Low]
> Does this diagram change contradict the active-generation logic right below
> it?
> 
> For PG_active folios, lru_gen_folio_seq() still computes
> gen = MIN_NR_GENS - folio_test_workingset(folio), so only workingset folios
> land in the youngest generation while non-workingset ones land in the
> second-youngest column.  Removing the divider and PG_referenced label merges
> both active generations under PG_workingset.
> 
> [ ... ]
> 

The point is PG_referenced isn't used to sort out the generation for PG_active
folios. After PG_referenced is removed from the diagram (for PG_active case)
by this patch, the diagram is consistent to the existing code on how the
generation is calculated for PG_active folios.

>> diff --git a/mm/folio.c b/mm/folio.c
>> index 7a3394e7c5dca..7d37ddaa32c27 100644
>> --- a/mm/folio.c
>> +++ b/mm/folio.c
>> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>>   	VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
>>   
>>   	/*
>> -	 * For refaulted workingset folios, set PG_active so they
>> -	 * can be added to active generations.
>> -	 * For prefaulted file folios, folio_mark_accessed() sets
>> -	 * PG_referenced so lru_gen_folio_seq() places them into
>> -	 * the second oldest generation.
>> +	 * For refaulted workingset folios, set PG_active so they will be
>> +	 * added to the most active generation. For prefaulted folios, they
>> +	 * will be added to the most inactive generation, waiting to be
>> +	 * promoted if they're really active enough.
>>   	 */
>>   	if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
>> -	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
>> -		if (folio_test_workingset(folio))
>> -			folio_set_active(folio);
>> -		else if (!folio_test_referenced(folio))
>> -			folio_mark_accessed(folio);
>> -	}
>> +	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
>> +	    folio_test_workingset(folio))
>> +		folio_set_active(folio);
>>   
>>   	folio_batch_add_and_move(folio, lru_add);
>>   }
> 
> [Severity: Medium]
> Does removing folio_mark_accessed() here also require reverting the
> folio_lru_refs(folio) > 1 guard in lru_gen_set_refs()?
> 
> Commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
> folio_set_active") added that check because folio_add_lru() pre-set
> PG_referenced:
> 
> mm/vmscan.c:lru_gen_set_refs() {
>      ...
> 	/* Promote on second access */
> 	if (folio_lru_refs(folio) > 1) {
> 		folio_set_workingset(folio);
> 		folio_set_lru_refs(folio, 0);
> 	} else {
> 		folio_mark_accessed(folio);
> 	}
>      ...
> }
> 
> With newly faulted folios starting at refs == 0 again, a second access
> reaching folio_check_references() -> lru_gen_set_refs() sees refs == 1 and
> calls folio_mark_accessed() instead of setting PG_workingset.  evict_folios()
> then resets lru_refs to 0 before move_folios_to_lru(), so these folios land
> in MIN_NR_GENS with PG_workingset and PG_referenced both clear and lose
> workingset protection under memory pressure.
> 
> In walk_update_folio() when walk is NULL, the same guard delays PG_workingset
> promotion until a third access and leaves stale refs == 2 on the activated
> folio.  Already-workingset folios with refs == 0 also take the else branch
> and spuriously call folio_mark_accessed().
> 
> Restoring lru_gen_set_refs() to unconditionally call folio_set_workingset()
> and folio_set_lru_refs(folio, 0) once the initial unreferenced check passes
> would match folio_update_gen() again.
> 

Well, I knew you're going to raise this question when I posted the patch. Here
is the answer I had in my mind: The logic of promoting the folio on the second
access in lru_gen_set_refs(), added by commit 6cbdd9726fb5, gives a bias to
accesses through page-table with more weight in the promotion path. This is
consistent to MGLRU design and this is intentionally kept.

Thanks,
Gavin


