Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602060;
	b=VoQIuyDDZv+Lp+aFlPBrkOSbmsy8F4mtG9Fuzy2Mgn5G4uxblgMESj7T0D1/SRMZh83r
	 30ONRZNDolpi+5KB7fmvaSNAYzkv7U9XsHcnOVF2KqHVK4Hbj0tOkGrdOE6PMM6IeppWm
	 lhKtYOMUWGfCp/b6/JdlvsA0RyoNIBsg2CGOfgOXHkxn+u5Mh1MNoYnjzsOj0f6rThuRV
	 ZKTmyUEGfiqq0B9///BaBvpdiXrM3DhEAxz3RDJL7/SjjagXiUIXTBUzee5pcXL2vptiB
	 BlBVe8Ll5Lx2SWyakysZa4id36H7zuXyOy+znuLRp17MFh0397ogaRggtT98MMRJ2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
	b=eob+p1xF6E94RzPrBwN9xaeTSmxZ3T/leXW+lvS0La+/fB3kCdDJpINRQ7gl/HSd2QO4
	 HDdAADT444/XVdWtwOqVEQKbubSVKjT/WMnD5EJnd3qkyPBG9uPwtcB3qdIgAbB3JBHfR
	 iTtcHaeMsZX2GUytihWDTzfbZx1FQtl/OevfXr3qxc/KYxUbsTDPZjKfqEXrSjCPveTyv
	 0OPhys8X2RbVTbu6cG8SJkT3/7i03nGJSH43gjaif6WBcX+Uig9HXENafpm/Vi7XTA/L5
	 Wlq4p/PJJfrsZjtWaMXNp0S68JHO6XYv6AujaPL86WhFID//dt7RWjFwaQ7L3OxYZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQhAETMB;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2ED606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQhAETMB
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02f04a426so14433435ad.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602059; x=1798206859; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
        b=uQhAETMBemDpqWSYGtF+ldUXVMaOXK+7bk4AShkqpptYNsE/Nh7+l1o+N2MvAY8Nfr
         xKU94UJtPDgh487mtSjoKGtaFm347aMh0u8+u+sKnlrij/Dp4kEYFwYJfsYZUNKdGaZq
         H3iUrR2r3MEYg7fR7Gci+andTsOOThBu2phb8ZGKijIY4q/80qDMIfuTrHUhJ5fxIOSL
         5MKiM2CFHSlclN582cuIotLodFI/0SaVz4hy0rdo9PXzyNPQGRih/ptk9kmEeaXqHcyA
         759ISM0UXqXH/IkUjvvwsAifDyKE+utGIVdPdZQGZKj8TGd7FbRISFxNs+uwDduB2rPj
         jY5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602059; x=1798206859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
        b=t7iT6DaiA6gP07VG2VEw54tAMSkIrqtphzHcFmt+TY//evqOZ0yYAF9A75pB4yIfFT
         MZ8rNeRhmZqXxJobX84p9EtfSD66lQcxH7TY5N9Kvo/AMHMftHjhH5O5UeMff5Dl9rvC
         LqjNJ8qHqBjtbyHGd2rHCS55QizASoY5z4JrcWrH7r+20bAQTkKAqusDxMx491TgPcT3
         f2XXEMWbQ85033H6ELyKl706KlyqqmCZ+A0s1l2DxdMv4D+Nbo3mru0WthIRkjiZHH6m
         7pfkSpbafLRu0jDAIjn0F+KfojXUT9pPBdaWDiV1r3WnvxOdowB3hawpvyP9rDBTpcdM
         leCA==
X-Gm-Message-State: AB4q+uFzZ+dCePeVn/vSqlIEgcnGY73dQVnZVy6TAuwFjYCHJ4Nh+leU
	EI8+r0qFlloNqtZif8XDyUQ/1L2CKzgof0ONajSu4/Q2Z6p9NNbDU4JumMj+2049GdM=
X-Gm-Gg: AZFdTZfMwzcvAVF+KCBgOGbUrOt33zcqIIY0TdOPTqvlwEgwhHGDm21ojp+XwJxZ8j2
	cDAxOZSrov63KrI3nLL9ZoQDSoe74U4RsqbcpruKG+yIC5wXqXBEAOAAjIfadKu3jU00VFikjSv
	Mj668HEiFHxpHZ3UNItnAqkC9AAZwU0YkTGZV1rs0zdtmk4bhGX8g5UO6kzhzV6y8zlGBbJy9Lc
	xnct+dDn4DlC1b3AmqmvP4va+WVKDt8YrHFmthruGzJqmsRNCC0zodJZ4esSRrGDrxu6i2Dqun8
	SEHyyhQwHHY+qMRYWK2OtI9mde2TjTNQ4RvIB7UWw4zjRglvb05QH7k+j010BrqOAvWIZ2FOAFj
	WmpoGClpditlfUo5kHr81hFSYnuJ5MbyHpsFV9q3Wfruh7BbfIrj/Kl6fnRMHJeNb628oK2qMg6
	S7QbUfNMqqWUXg2tYY84o2HlWoaT9NpQ9E7ZL3oUfBKm3agG9hW8ZxUhXnmGhfZHhpL78xPCjzo
	MY3l/7inGw97M0iITZ4dku3s4LizpPe6l3RioQ2KSwWuH/XWd98ZSAnyYCKX+CdHaVhTP3doie0
	jwICQ7SQF60TbQhLklvUbaOe/OIoI7pPEPUbh70BGU60L10q3Kh/ikEaockofzNoeRwK0Q==
X-Received: by 2002:a17:902:e5cf:b0:2f0:dbe8:bb7d with SMTP id d9443c01a7336-2f56b692d15mr26187035ad.53.1797602059267;
        Fri, 18 Dec 2026 05:54:19 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm97525705ad.49.2026.12.18.05.54.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:54:18 -0800 (PST)
Message-ID: <8487dd75-d1d4-493d-9a75-8b5ab3c1bc99@gmail.com>
Date: Fri, 18 Dec 2026 21:54:06 +0800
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
Subject: Re: [PATCH 3/3] ext4: drop the punch hole writeback drain on the
 iomap path
To: sashiko-reviews@lists.linux.dev
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, tytso@mit.edu
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
 <sashiko-outbox-272893@kernel.org>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <sashiko-outbox-272893@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/2026 7:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Critical] ext4: dropping punch-hole drain in ext4_punch_hole()
>    corrupts freed blocks
> --
> 
> commit b961dc46e1ed725d2e5140aca2eff14586a97ddf
> Author: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4: drop the punch hole writeback drain on the iomap path
> 
> This commit removes the unconditional filemap_write_and_wait_range() call in
> ext4_punch_hole() on the buffered iomap path, relying on AS_RELEASE_ALWAYS
> and iomap_invalidate_folio() to clear the dirty bits of punched blocks.
> 
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index 0a4793c7f71b9..24bffa6534995 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -5397,14 +5397,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>>   	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
>>   	if (ret)
>>   		return ret;
>> -	/*
>> -	 * On the iomap path, partial invalidate of a folio without an ifs
>> -	 * leaves sub-block dirty bits uncleared.  Drain writeback before
>> -	 * removing extents so that any bio in flight on a partial folio
>> -	 * completes against blocks still owned by this inode.
>> -	 */
>> -	if (ext4_inode_buffered_iomap(inode) ||
>> -	    (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed)) {
>> +	if (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed) {
>>   		ret = filemap_write_and_wait_range(inode->i_mapping, offset,
>>   						   end - 1);
>>   		if (ret)
> 
> [Severity: Critical]
> Can dropping this writeback drain allow writeback to corrupt freed blocks
> when a partially punched large folio is writably mapped?
> 
> When a dirty large folio has a dirty PTE on an unpunched subpage and a
> page-aligned subpage is punched, truncate_pagecache_range() leaves that PTE
> mapped.  truncate_inode_partial_folio() clears the punched block's dirty bit
> in iomap_invalidate_folio(), then immediately calls folio_split_or_unmap().
> 
> Because iomap_release_folio() returns false for dirty folios, folio_split()
> fails with -EBUSY and falls back to try_to_unmap().  try_to_unmap_one() sees
> the dirty PTE and calls folio_mark_dirty() -> iomap_dirty_folio(), which
> sets dirty bits across the entire folio and re-dirties the punched block:

This does look like a valid issue. It can be triggered when punching out
part of a dirty large folio for pages that contain full blocks and then
failing to split the folio, though the conditions are fairly strict.

However, this should be a pre-existing issue, as the traditional ext4
buffer_head path can also trigger it. I believe it should be a problem
in truncate_inode_partial_folio() in mm/truncate that needs to be fixed
separately.

Thanks,
Yi.

> 
> CPU0                                CPU1
> ext4_punch_hole()
>    truncate_inode_partial_folio()
>      iomap_invalidate_folio()
>        clear punched block dirty
>      folio_split_or_unmap()
>        folio_split() -> -EBUSY
>        try_to_unmap()
>          iomap_dirty_folio()
>            re-dirties entire folio
>    folio_unlock()
>                                      ext4_iomap_writepages()
>                                        ext4_map_blocks() -> extent valid
>                                        submit bio for punched block
>    down_write(&i_data_sem)
>    ext4_ext_remove_space()
>      frees physical block
>    [block reallocated]
>                                      [bio writes to reallocated block]
>                                        <-- silent data corruption
> 
> Because ext4_iomap_writepages() takes neither i_rwsem nor invalidate_lock,
> it can submit a bio for the re-dirtied block before ext4_punch_hole() takes
> i_data_sem and removes the extent.  If the freed block is reallocated before
> the bio completes, writeback silently overwrites another file or metadata.
> 

