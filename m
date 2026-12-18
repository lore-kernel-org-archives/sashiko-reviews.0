Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601258;
	b=nwzUa7kIgJ6vzIrZz3PPCTpZH4oBQBP/Wbp6Hs7MEQEmQxoSD3FZjm2frdVZAJbpo44h
	 a7yjHI/IHt85AYe7HDvQnydU5G9UE3+hc99kwkRkemKM20AxJLzPKPPOgje6BseFSrxxO
	 8hZ9sV4NuZRx+y7+AioUt1VPO1Vt83ehUoWMI7JZ8HYVUMG4B8UdGE2aW4ZRIh0l8HPry
	 /778GKugDYrZiN20IliNQy6qniKvAgSOcxRmdLQtaG0tWRbfRVZ3/U+gQsONR8jdbkDtP
	 PQ6GtxLghXPNnIZoz/lQz7cuaZ6cGbve09QXmy6TNroXrs4vTqTW9P0YeiftQwg46hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P6ghrvP1Qm+O6zAkdVVCMLDp6R/EhIhYiqNRc7DhElM=;
	b=vTaAMudpjz6ZfHgCDcLMe9XGYVQ8nNfogQAILYrSR76OR06DjNsitGaXNL49mu6b3z8C
	 NIATmLEuc1aBYrBJYA3HlUFpav17s/GIl2r/EXOrJ6bKstxmbsbuB0rzBSkIz+yOvoSus
	 GgcWk0Xcj7HWUxQ1tZ4OthaR42v1m+Iowh83ermh71zOEV8FXwwlf3qJCdPsu8pL3VOXF
	 ih6sKp/VBYelyiRqhtTuAA/U/NOOZ802UKLrdE9S/LJvzy+XvOcLVE8JYOHCAvvfOn5TJ
	 qTz+V0+52t09BoNj0s9xrFjz0U7HiE8Bb87FB3995QYxSSqRdqyaQ/BZorzl/Cmq40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+GFnDvi;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D06606A33D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D06606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+GFnDvi
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso395470b3a.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601258; x=1798206058; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6ghrvP1Qm+O6zAkdVVCMLDp6R/EhIhYiqNRc7DhElM=;
        b=W+GFnDviciiJ8qtpen8NdJbBL+bPnj9qdDoZ66XO+fu4dLubMbaQtfLTSew9pEbitg
         ci4MH/Kk6YoFlENusf9yUOq3ioL/j4128Xsd3x6cFKw534ABKZG29vObUa/9bphT/dlB
         CWCJxVKTIspQlf1pv9Kc0/4FHQsaK4u2WlGq7J25FbSUZZxVxrO/Wf14n9p0T9uq46s9
         o7kldEgUDw60lD3JSMoinguErjF9h+iV4wUrABos8XbFHwywoJeUywu8XZ/y79Fl3Zte
         RB6STvsfCfhBcd2fpivlepw8wJIz5x2ByWRjsL5OSiHAhId3SCNHVmRIoU1lJgvo+Fn+
         qXUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601258; x=1798206058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6ghrvP1Qm+O6zAkdVVCMLDp6R/EhIhYiqNRc7DhElM=;
        b=wMVGFf3KhZXFCkd3eaiYP4bb+wK0iCbG9mKbdHmpZOrtz5zGHYXJWG9gW333VZtQ1R
         QHW9MBBDSqJ16GvrQ5QnpKyeWpw9Ff7UzivrXyy36s3ZQ/402QGr9AlZ/8Q+1D7vaXfV
         xwljc1Bzn9qsVDRdD1GPfmakIeeiv5sUYuPLO9tX9ZevNbuu5EDk2vEWO7cr68VD4cMV
         +i9ChqqldD56aBvGLa01QaZq9WOH3kDrg1lET25hzs3ClhfAhl32OLVuuS6MDlHRI+FJ
         gqyZRtOgjttCwg7E6uZq6+sa1/qy95HRuAGswZCXz/XbAflHT6UPpDqkwOW11qsrszdz
         Ju/Q==
X-Gm-Message-State: AB4q+uFDXXTrNyKHIQtbj1vhNUejYSOBGwN3haFyWX5k+XfU5yee3VfL
	T8GzNLvcSYPO3kRjjYVrIS4xg4qFIqEuqsIKpPihrKL47Zet6n3W75I6ZbjKNLUfVeQ=
X-Gm-Gg: AZFdTZcD3zoZu7tt1u4zlSIVUfyY/l9oBh//P1HTgJhRB0WDAJaIsk6KnR6w+hXgLNf
	oZM4491hXVt1m9FDtpqGrrbXfYQXEe0h5pNI0vrHk0Gzuit1yXoGn0Fk/wZ713QfxY8RH8QRJGt
	QTDIYkxarZvFqj+f1O3AzVmGyH4X5jwxKXjsrpCnZ2AozNDQeef/p9ScuKfHWn2089jrFxbZIP8
	qIBEmE0Vqgslw+BTOaNaht9+Vlss6xpENh4mjdvcdJHUEtMiAqD+jPu5OYfRbQ847UsXsfbj2k4
	qrhVR98TKdHOWZUq2DY+0xo7yaWpabphxgLdqgvKPLeqjjir+I7zQ+JMBMaOlTKLQBEKovqP1hX
	3hPhGyjP1KEFdMpUL0DR5rn34Lc6UXjH7elfzOgsfoVsNzabURnGP7hE1xEelx1IkYT4s6lxWPM
	Ob0etJ9J3rm0djtdRylC5yGv00Y92hQzOZ8tbvFMT/eXWdk+kQmTB9HqfnYbZNN9QAAFoXZ54Yy
	rHUjloYT83FCHfMdj6+IjWSRGE+3BJiXgcLIVvtzp70MGBaMpxa+GKUL5oVckTAdLtIJuvmr0i3
	T7/xg7nE5qd1vf6HkMYtN1I4CrLflOoqjS/PBUIeUpgFKb/dVqet1Dx8NuMkfPYmeaDIvJvtmKd
	xSj+OmZzjIJ6YDiQ=
X-Received: by 2002:a05:6a00:a90d:b0:8f2:2d23:345e with SMTP id d2e1a72fcca58-8f22d23369emr1542565b3a.44.1797601257615;
        Fri, 18 Dec 2026 05:40:57 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.239])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm10973976b3a.0.2026.12.18.05.40.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:40:57 -0800 (PST)
Message-ID: <808e9568-6326-4c5b-b313-3a16803272b0@gmail.com>
Date: Fri, 18 Dec 2026 21:40:45 +0800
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
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered
 path
To: sashiko-reviews@lists.linux.dev
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, tytso@mit.edu
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
 <sashiko-outbox-272871@kernel.org>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <sashiko-outbox-272871@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/2026 7:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: mapping-wide AS_RELEASE_ALWAYS adds hot-path
>    reclaim/truncate cost
> --
> 
> commit 70e7f311bfbc62548eb00cdb1bebdde73f6df489
> Author: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
> 
> This patch sets AS_RELEASE_ALWAYS on non-DAX ext4 mappings when enabling
> the iomap buffered I/O path so partial folio invalidation reaches
> iomap_invalidate_folio(), and clears it when disabling the path.
> 
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index 07a62d8569d31..0a4793c7f71b9 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -6260,6 +6260,16 @@ void ext4_enable_buffered_iomap(struct inode *inode)
>>   
>>   	ext4_set_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
>>   
>> +	/*
>> +	 * Let partial invalidation of a dirty folio without an ifs reach
>> +	 * iomap_invalidate_folio(), which can create the ifs and clear the
>> +	 * dirty bits of the invalidated range, and avoid the race between
>> +	 * partial punch and writeback, which could otherwise write to freed
>> +	 * and reused blocks and corrupt data.  DAX doesn't use that path.
>> +	 */
>> +	if (!IS_DAX(inode))
>> +		mapping_set_release_always(inode->i_mapping);
> 
> [Severity: Medium]
> Does setting AS_RELEASE_ALWAYS unconditionally on every non-DAX
> buffered-iomap mapping add avoidable reclaim and truncation overhead on
> clean and single-block folios?
> 
> With AS_RELEASE_ALWAYS set, folio_needs_release() returns true for every
> folio in the mapping, bypassing the inline fast path for clean folios and
> single-block folios where ifs_alloc() never allocates an ifs (e.g. without
> CONFIG_TRANSPARENT_HUGEPAGE when s_blocksize >= PAGE_SIZE).
> 
> In shrink_folio_list() and truncate_cleanup_folio(), every reclaimed or
> truncated clean folio now takes an out-of-line indirect call into
> iomap_release_folio() or iomap_invalidate_folio() (with
> truncate_cleanup_folio() also calling folio_cancel_dirty() twice).
> 
> When buffer_heads_over_limit is set, shrink_active_list() additionally
> performs an atomic folio_trylock()/folio_unlock() and an indirect call to
> iomap_release_folio() on every active folio even though iomap folios hold
> no buffer_heads.
> 

The extra overhead listed here does exist, but I do not think it will
lead to a significant performance regression.

First, ext4 currently enables large folios by default, so a folio
containing multiple blocks is fairly common, and when the block size is
smaller than PAGE_SIZE, even an order-0 folio is already multi-block.

Second, only in the relatively rare single-block folio case do we take
one extra pass through iomap_release_folio() or
iomap_invalidate_folio(). For a clean folio without an ifs, these two
functions only do some folio state checks, and an empty private check in
ifs_free(). There is no locking, memory allocation, or I/O involved, so
this should not become a critical overhead on the truncate/reclaim path.

I also check this with order-0 single-block folios on my machine. In a
pure page cache release/truncate scenario, the extra overhead is about
2%, and less than 1% on the reclaim path. In end-to-end scenarios that
include other normal overhead, the impact should be even smaller.

Therefore, I think a mapping-wide AS_RELEASE_ALWAYS is acceptable.

Thanks,
Yi.


