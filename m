Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795563;
	b=BV4EfIMChUIdLbYN0fUc0p8SWA0Le3ARAIwfTMi7PWnc5fddpSmEbqCNvKZqQCzDEDLP
	 A133lSCx7/DKTkFeZUX0j2hp5Yg9NerWRVCbBzPP0TKE06cIi56LnLaji8Hkw1JH31Smc
	 QyabRaSCkTQhhgdhbCh/GgKokjT0V/ApHy27VVu3HWTcQwFddzrB8dSpEt6mRTpwv6UaY
	 qrX+bIzNqZLVf6GaC4AWAnINs/h0oiHfa9cG0JraxgXzShxpUIB/mAIJJxwKiBOW0Ew+J
	 sfVpUwgRvcYXXsNBOPM3L+/8tO4Z4HBokcIOn7gDyNFVOGZl2tJWagHlZeebVxbBa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795563;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ENngOzRtd8nKnJI06xCRdYyBEmoorAzGuFAGJBCuD9o=;
	b=25q/eevVXyDNvQz5oKty8PueaO3BPSRE85VLk1mF8jeIksPnQtMMAZ04DCKSVLW43diP
	 Uw5ELa+1Cul2twqASUWAZl0HO9GFuq7VxyvgFhdcag0uhpuzN1GuRrDDcjrvezu5VHlqM
	 RO6oHUjn/0cj7YFJU8k/HxRWb3bf2Y03KJT5mi1KpyotZPtCSxjpm0bQ0l9jH+a2EVKCK
	 iJIRrcNJ+bYuvEqlQWVRlk3dEcGnMN/LDKyhPh3F4FaIfjbmHDwebCba3+nVSdIV4JEEf
	 +AHHEbZUoFF9w1XT2TsXX/rl9vh1qGgpOPoDrk+FVhKafXaggBewlrQeVDDqNqpuXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SIYU3cMW;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A02606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 05:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SIYU3cMW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796795552; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ENngOzRtd8nKnJI06xCRdYyBEmoorAzGuFAGJBCuD9o=;
	b=SIYU3cMW9DLmflfYdAMfSWIFDUXvkX1DAftVOy7c27rfgWhk4lkzusIUYjB7lOaugyCLwyhUA0ZMLo/tar6VeOxNXacXXGMMw+7Fdad5h1MAn9WatwKdeiBXLh9OapqlSDJZI1IzYULyJGonewuF6taF5kSS/m+ZTXEeSnVN0E0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XGrNnmJ_1796795551;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGrNnmJ_1796795551 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 13:52:31 +0800
Message-ID: <b80be8f6-fa02-47e2-bc8d-842b2be14ada@linux.alibaba.com>
Date: Wed, 9 Dec 2026 13:52:30 +0800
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
Subject: Re: [PATCH 2/4] mm: shmem: poison the full folio range on swapin
 error
To: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
 <sashiko-outbox-256800@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256800@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 10:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: shmem: shmem_set_folio_swapin_error() drops -EEXIST,
>    wedging swap cache
> - [Medium] mm: shmem: missing xas_nomem() retry in
>    shmem_set_folio_swapin_error()
> --
> 
> commit f42f8697e3a2fa5c012f37aeba5bbaeb4d2007fd
> Author: Baolin Wang <baolin.wang@linux.alibaba.com>
> 
> mm: shmem: poison the full folio range on swapin error
> 
> This commit updates shmem_set_folio_swapin_error() to validate and poison
> the entire folio range under the xarray lock before releasing swap
> references and updating accounting.
> 
>> diff --git a/mm/shmem.c b/mm/shmem.c
>> index c9392312d6ad5..ba0a990656216 100644
>> --- a/mm/shmem.c
>> +++ b/mm/shmem.c
>> @@ -2474,18 +2474,34 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
>>   					 struct folio *folio, swp_entry_t swap)
>>   {
>>   	struct address_space *mapping = inode->i_mapping;
>> -	swp_entry_t swapin_error;
>> -	void *old;
>> -	int nr_pages;
>> -
>> -	swapin_error = make_poisoned_swp_entry();
>> -	old = xa_cmpxchg_irq(&mapping->i_pages, index,
>> -			     swp_to_radix_entry(swap),
>> -			     swp_to_radix_entry(swapin_error), 0);
>> -	if (old != swp_to_radix_entry(swap))
>> +	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
>> +	swp_entry_t swapin_error = make_poisoned_swp_entry();
>> +	const unsigned long nr_pages = folio_nr_pages(folio);
>> +	swp_entry_t iter = swap;
>> +	void *entry;
>> +
>> +	xas_lock_irq(&xas);
>> +	xas_for_each_conflict(&xas, entry) {
>> +		if (entry != swp_to_radix_entry(iter)) {
>> +			xas_set_err(&xas, -EEXIST);
>> +			goto unlock;
>> +		}
>> +
>> +		iter.val += 1UL << xas_get_order(&xas);
>> +	}
>> +
>> +	/* Require complete coverage by the expected swap entries. */
>> +	if (iter.val - nr_pages != swap.val) {
>> +		xas_set_err(&xas, -EEXIST);
>> +		goto unlock;
>> +	}
>> +
>> +	xas_store(&xas, swp_to_radix_entry(swapin_error));
> 
> [Severity: Medium]
> Can xas_store() fail with -ENOMEM here when replacing split swap entries
> with a multi-index poisoned entry?
> 
> If an order-XA_CHUNK_SHIFT swap entry at index 0 is split into order-0
> entries and higher entries are deleted, xas_shrink() collapses the root to
> the shift-0 node.  xas_for_each_conflict() then leaves xas.xa_node == NULL,
> so xas_store() -> xas_expand() allocates a new node with GFP_NOWAIT.
> 
> Under memory or memcg pressure that allocation fails and the function
> returns early without poisoning the range, releasing swap references, or
> evicting the !uptodate folio.  Wrapping the scan and store in a xas_nomem()
> loop (resetting iter = swap) like shmem_add_to_page_cache() avoids this.

Sounds reasonable to me. Will do.

> 
>> +unlock:
>> +	xas_unlock_irq(&xas);
>> +	if (xas_error(&xas))
>>   		return;
> 
> [Severity: Medium]
> Should shmem_set_folio_swapin_error() return the xas error instead of
> discarding -EEXIST?
> 
> If a split large swap entry still has its head slot at index while a tail
> slot is concurrently punched or reused, shmem_confirm_swap() in
> shmem_swapin_folio() only checks index and leaves error as -EIO:
> 
> mm/shmem.c:shmem_swapin_folio() {
> 	...
> failed:
> 	if (shmem_confirm_swap(mapping, index, swap) < 0)
> 		error = -EEXIST;
> 	if (error == -EIO)
> 		shmem_set_folio_swapin_error(inode, index, folio, swap);
> 	...
> 	if (error == -EEXIST && folio && folio_test_large(folio) &&
> 	    !folio_test_anon(folio) && !folio_test_writeback(folio) &&
> 	    !folio_test_dirty(folio))
> 		swap_cache_del_folio(folio);
> 	...
> }
> 
> Because the -EEXIST from the tail mismatch is dropped, error stays -EIO
> and swap_cache_del_folio() is skipped.  The !uptodate large folio remains
> stuck in the swap cache, causing later accesses to surviving sub-pages to
> keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().

Good catch.

> Propagating the non-zero return value from shmem_set_folio_swapin_error()
> into error in shmem_swapin_folio() allows the error == -EEXIST path to
> evict the mismatched folio and retry.

Sounds reasonable to me, and will do in V2.
