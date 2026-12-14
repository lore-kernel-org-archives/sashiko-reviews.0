Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220677;
	b=xbowb5hj77d/E2oWKjOIJJKMwC0YxKYnv9RM+Ts/DoQJ4LOL2EHpLoG83lH/tmqE3hGx
	 4xHtT3fofn1hj785A2/zpL24hzv2JWACuuvBU6/o0qrPxhNqZ2W6GdnmK8sTmAprZo5kb
	 g7adqJwcUGyRThB7rQ4tBBAP1TmJEbPjn5s6vuF2aWhlx8EKksDYq5T1YJAVk/dWXEORv
	 7tgeTZXaMTHFlpHLLZ5XPT7omJ/SJrZ/dTfZ4K1NdxeVgUDvLgjL0Q9IiCDG36WL0MAcx
	 QubDhQktvRTPe58ihr8B8KibcdaMrq6F/aO3Qvcnc+Z9hxWsFSyMLQ6Vnz1um0XFTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CVtXCuyI+MnPeO+IAOvUeMGnkrCPSxhSdw9jD2g6h0Q=;
	b=VD4ky/LZ96jL5jWRGCMUGjslN/HF7ndPXZamaitevqYlj2dbO2J0BRADGAyNx//9G0gV
	 1QiaXEUQxTsMBPYkTFJUo8OMze18QK/24EJnb0Vned0TTEOh2c+Egy7XBmlOxD36ueSjJ
	 +JB6Igu2Q3RcTGa5HVBA+Iy5/OcBNsN0D+iZvigYSc6a93bS22QH2yhRwFZV0lwMt/YvK
	 DA04394a0yqmXbofTEMynu7vbGVSGdhkfxjKQ41gS2/ga08XgZyRf+wcdRXWVn7dSmFkk
	 doH6MzkzsMG3Tj04aCZTof5XLSX8OIqegAfrp+IFNSJ4uyGXiBun9I5weI7dlGPaDEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXJcjt54;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AF7606A32F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 03:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXJcjt54
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f4b1592265so6947495ad.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 19:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220676; x=1797825476; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVtXCuyI+MnPeO+IAOvUeMGnkrCPSxhSdw9jD2g6h0Q=;
        b=rXJcjt54PEZMta73t0t1zgHk8B8U6f/6XXk2m6vt5rdnGE4AzWQ6KbM2cKd2lXSn/A
         QRREgsXdyou7K7IIls0mBKLicf5Y5Xd5HWQgc0iRe1Pn+BovCNJvEVVWjvzZnoxuLlms
         qDyBhf0roUXi+glS9+gTqw+KZuNSfd6Fv3rblahALMaiyAQJUJPK/O9f6Guka0cNgw1Z
         wb7tfeFWZ1bLK0meVSJv/SCvBRC81Zmvsl/OdRXyxT32fLpSMZeymoRJMSQpWioxZlZN
         h6+uChxWCeKMhPfNSelRImxpnbxVDmryHfx2o/D3NfVIUxbznUyTmISGNA/DlIgjHYg3
         IawA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220676; x=1797825476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVtXCuyI+MnPeO+IAOvUeMGnkrCPSxhSdw9jD2g6h0Q=;
        b=pCNNEFNDgKZk5s/RrtphsCCzVM279lgrBB9sVVusjDtP+XO6xrJhL68h5ToHm62ZHH
         qo5VOB5yebXyx7ThdUVhtDadw8zWpmBho+DxB2+qcGOawZsmCsgAT/vKftBq9rjSEOJW
         0o/FBv0Vc+gb+FYDhQyRwXSo+tNImjmBNiMRW4Z0hcuppabhKcd40+ZB2Scc/c8TsAOh
         Flot96GyIpZWUEihfk2MEvjchywQYyhu+Dek8q3Qj9U6R6B3bhT35k2BKNbN6wzE4vL7
         rCKKMPeHMaFZy/BTtknNJ6aEyCLuZDGwTCrvhBCJU/NYxSF0e7nC9XCrtPAQjK2nxP0H
         QCKQ==
X-Gm-Message-State: AB4q+uGQpTaa3lfkp2Hg5TdQQFZ3EPlOnTVl9b8tP/0wDsDwYSX7HV/l
	4uFt1Ved1WrqyiluKos5XsFvdhkY21aR8wEP89pXv0Ts/lXjkye0pDLG
X-Gm-Gg: AZFdTZeWa/aTYCE4HkLwLx360vRicypsxxmMAEacl/xOAX9OuMQgg+CZ/kZhcWVwM2C
	bjO6+t9Sg6BXvGC1mgZ6faYpxOP3E2gaDjjuwW9jO8xhcrPWJeAf0uQ5PDMRVAFAfNT9mruEOoW
	mV1OTC9GjxEX+QdpkROy5ZxBOP496bwI0HzW+WkhQ46zKnEe9QeoTgoH17oqDcGR+iy50pUbpCP
	ku60lW7Y/kn7RpGDuangKtekpsbiWq2FgN+v2cv/g1g0Wy5HJlZGMVcah2i/LdWhedO/BGu4r2u
	3V+ijqtmozs9nhJm0uJ8LM1GPSGDDToiun9+hOW3krXX1Tf4ixFZ715CrNDoPZDOMCdJHQR5+NQ
	DSzUpXfaccHY2daJ0yRL13KpYlM+Vt5XcajI1BDUEf7oXydrigBRdIl/eVN5iFKJieaDKobTOvb
	0E+lIPxDMD0DQJT+EbnAw7a0Pi0BK9akBxt7k5HbHSVa6MWZPXZ0EZBrLzp0m2kQsMUUTqJVQDY
	0jpDfueFEKfvDl2m7qFYNFamGeG82iBkIlPkrS8T8XqB1Sb9ZVKWSaeFHt/o43M5+koVvPhJwMy
	fi9qqmqRJWUCMd6FZoEtY8J6j+2WbyuaFJnK6XlqKEIgcqg=
X-Received: by 2002:a17:903:1aac:b0:2f3:eaae:72bd with SMTP id d9443c01a7336-2f49f577e66mr37032815ad.60.1797220676305;
        Sun, 13 Dec 2026 19:57:56 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm28984505ad.20.2026.12.13.19.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:57:55 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: nzzhao.sigma@gmail.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	zhaonanzhe@xiaomi.com,
	linux-mm@kvack.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	shakeel.butt@linux.dev,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com
Subject: Re: [RFC PATCH v6 2/4] zram: support compression at the granularity of multi-pages
Date: Mon, 14 Dec 2026 11:57:47 +0800
Message-Id: <20261214035747.2893227-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-266214@kernel.org>
References: <sashiko-outbox-266214@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can a torn lockless scan in __test_multi_pages_comp() lead to a slab
> use-after-free on tmp in zs_page_migrate() or migrate_zspage()?
>
> When a group starts with only slot 3 flagged, an order-0 swapout to slot 1
> can observe 0 across the whole loop while the group stays continuously
> active:
[ ... ]
> Because __zram_write_page() does not recheck __test_multi_pages_comp() under
> slot_lock(), slot_free_group() frees table[0] (destroying slot 0's data)
> while keeping ZRAM_COMP_MULTI_PAGES on slot 0, and leaves table[1].handle
> allocated even after zram_slot_free_notify(1) later runs.
[ ... ]

Agreed, this can happen in theory. Swapout writes do not hold the cluster
lock, so the free notify for slot 3 can run while slot 1 is being written.
It needs the lockless scan to be interrupted between reading slot 2 and
slot 3, and order-0 slots allocated inside a partly freed group, so it
should be very rare.

Nanzhe, I suggest:

 1. In __zram_write_page(), when the caller does not hold the lock
    (single-page path), recheck after slot_lock():

	if (__test_multi_pages_comp(zram, index)) {
		slot_unlock(zram, index);
		if (zstrm)
			zcomp_cstrm_put(zstrm);
		return -EAGAIN;
	}

 2. In zram_bio_write(), retry the same position when the single-page path
    returns -EAGAIN, instead of treating it as a write error. iter has not
    advanced, so the next round sees the group and takes the multi-page
    partial write path:

	if (ret == -EAGAIN)
		ret = zram_bio_write_one_page(zram, bio, &iter);
	if (ret == -EAGAIN)
		continue;

 3. In write_compressed_page() and write_incompressible_page(), do not
    kfree(tmp) if the rebind cannot happen, since the new object still
    points to tmp. Check before zs_rebind_handle():

	if (WARN_ON_ONCE(zs_handle_is_allocated(&zram->table[index].handle))) {
		zs_free(zram->mem_pool, tmp);
		kfree(tmp);
		return -EINVAL;
	}

   With the recheck above this should not trigger.

> Can a concurrent free or write between the lockless check in
> zram_bio_read() and slot_lock() crash zs_obj_read_sg_begin() or leak stale
> decomp_buf bytes?
>
> A non-exclusive reader of /dev/zramN (such as blkid or udev) can race with
> swap freeing or replacing the group:
[ ... ]
> The reverse race also lacks a recheck: if a single-page read acquires
> slot_lock() after a multi-page group was installed, zram_read_page_size()
> reads an empty member slot as zeroes or fails decompression on head with
> BLK_STS_IOERR.  Both directions should recheck under slot_lock() and retry
> in zram_bio_read().

Agreed. The comment above the WARN_ON_ONCE() only holds for swapin. A
reader such as blkid or udev is not protected by the swap slot lifetime,
and since such a reader can trigger the WARN, panic_on_warn would panic.

Nanzhe, I suggest replacing the WARN with a recheck and retrying, the same
way as the write path:

 1. zram_read_page_size(): after slot_lock(), check both directions:

	if ((page_size != PAGE_SIZE) != !!__test_multi_pages_comp(zram, index)) {
		slot_unlock(zram, index);
		return -EAGAIN;
	}

 2. zram_bvec_read_multi_pages_partial(): if the group is gone, unlock and
    return -EAGAIN instead of warning;

 3. zram_bio_read(): retry the same position when the single-page path
    returns -EAGAIN:

	if (ret == -EAGAIN)
		ret = zram_bio_read_one_page(zram, bio, &iter);
	if (ret == -EAGAIN)
		continue;

> Does this add an unconditional kzalloc_obj(), double zsmalloc occupancy,
> and zs_rebind_handle() to every compressed and incompressible zram write?
[ ... ]
> In addition, __zram_write_page() now holds the per-CPU zstrm->lock until
> after slot_unlock() instead of releasing zstrm immediately after
> zs_store().  Can the replace-after-success path be limited to overwrites
> that actually need to preserve sibling slots in a multi-page group?

Agreed. Store-first is only needed for the multi-page partial write, where
the old object still holds sibling pages that are not being rewritten. For
a single-page write or a full multi-page write the old data is overwritten
anyway, so the previous "free first, store into the slot handle" order is
fine there.

Nanzhe, I suggest using the temporary handle only when called from
zram_bvec_write_multi_pages_partial() (e.g. via a flag passed down to
write_compressed_page() and write_incompressible_page()), and restoring the
original order for all other writes, including putting zstrm right after
zs_store().

> Does __zram_write_page() corrupt a newly installed multi-page group when
> entered on the single-page path?
[ ... ]
> Rechecking __test_multi_pages_comp() under slot_lock() when !locked and
> retrying through the multi-page partial write path would avoid this.

Agreed. Same root cause as the first issue (no recheck after slot_lock() on
the single-page write path), and the same fix covers it.

> Why does zram_write_page() acquire both zstrm->lock and slot_lock() before
> calling __zram_write_page() for full multi-page writes?
[ ... ]
> Moving set_slots_multi_pages() into the slot_lock() section of
> __zram_write_page() when page_size > PAGE_SIZE avoids taking either lock
> early.

Agreed. A full multi-page write does not read the old state, so only the
store needs the lock. Nanzhe, I suggest calling __zram_write_page() with
zstrm == NULL for full multi-page writes too, and calling
set_slots_multi_pages() inside its locked section when
page_size > PAGE_SIZE. If the recheck from the first issue is added there,
it should only apply to single-page writes, since a full write overwrites
the group anyway.

The partial write still needs the lock across the whole read-modify-write,
so it can stay as it is.

> Can zram_bio_discard() free live slots that lie before the discard range?
[ ... ]
> Because the loop does not check index != data_head, slot_free_group()
> destroys live slots [data_head .. index - 1].  It also subtracts a full
> page_size from n while advancing index from data_head, leaving the
> trailing (index - data_head) pages of the discard request unprocessed.

This needs a non-swap discard (e.g. blkdiscard) on a device that is in use
as swap, since groups are only created by REQ_SWAP writes and swap itself
only discards free slots. Such a discard already destroys swap data, and the
group is still freed consistently under the lock, so this is not a memory
safety issue.

Nanzhe, it can still be guarded cheaply by handling a start inside a group
in the loop, the same way as the prologue:

	if (index != data_head) {
		unsigned int skip = page_size - ((index - data_head) << PAGE_SHIFT);

		slot_unlock(zram, head);
		if (n <= skip)
			break;
		n -= skip;
		index = data_head + (page_size >> PAGE_SHIFT);
		continue;
	}

> Why does zram_read_partial_from_zspool() unconditionally use
> ZCOMP_DSTRM_EXCLUSIVE?
[ ... ]
> Using a per-request scratch buffer under
> ZCOMP_DSTRM_SHARED and falling back to ZCOMP_DSTRM_EXCLUSIVE with
> zstrm->decomp_buf on allocation failure would keep the shared fast path.

Agreed that stateless backends should not be forced into exclusive mode.
Partial reads are common, e.g. whenever a large folio swapin falls back to
order-0.

Nanzhe, I suggest choosing the mode the same way read_compressed_page()
does, without the fallback:
 - zcomp_shared_decomp() true: ZCOMP_DSTRM_SHARED, decompress into a
   temporary ZCOMP_MULTI_PAGES_SIZE buffer allocated with GFP_NOIO;
 - otherwise: ZCOMP_DSTRM_EXCLUSIVE with zstrm->decomp_buf.

Both cases then match what zcomp_decompress() already expects, so the new
mode parameter of zcomp_decompress() is not needed. If the allocation fails,
return -ENOMEM, as the partial write already does for its buffer.

> Does flush_dcache_page(bv.bv_page) leave the remaining pages of a
> multi-page bio_vec unflushed?
[ ... ]
> Every page or folio covered by bv needs to be flushed.

Agreed. Nanzhe, I suggest flushing every page covered by bv in
zram_bio_read_group():

	unsigned int i, nr = DIV_ROUND_UP(bv.bv_offset + bv.bv_len, PAGE_SIZE);

	for (i = 0; i < nr; i++)
		flush_dcache_page(bv.bv_page + i);

> Should zram_want_multi_write() check multi_pages_bvec_iter_len() instead
> of iter->bi_size?
[ ... ]
> Under memory
> pressure, that unnecessary allocation fails with -ENOMEM and fails the
> entire swapout bio with BLK_STS_IOERR even though the slot is not a
> multi-page group.

Agreed. Nanzhe, I suggest:

 - in zram_want_multi_write(), treat it as a full multi-page write only
   when the current bvec covers the whole window:

	if ((bio->bi_opf & REQ_SWAP) && !offset &&
	    multi_pages_bvec_iter_len(bio->bi_io_vec, *iter) ==
	    ZCOMP_MULTI_PAGES_SIZE)
		return true;

 - in zram_bvec_write_multi_pages_partial(), return -EAGAIN before
   allocating the buffer if __test_multi_pages_comp() is already 0, and
   keep the recheck under the lock.

> Is ZRAM_STAT_BIO_WRITE_MULTI_PAGES overcounted when
> zram_bvec_write_multi_pages() returns -EAGAIN and zram_bio_write() falls
> back to a single-page write?  zram_bio_read_group() similarly increments
> ZRAM_STAT_BIO_READ_MULTI_PAGES before checking for -EAGAIN.

Agreed. Nanzhe, please increment ZRAM_STAT_BIO_WRITE_MULTI_PAGES and
ZRAM_STAT_BIO_READ_MULTI_PAGES only after the multi-page read or write
succeeds.

> Can a single missed slot_trylock() here permanently pin a dead multi-page
> object and amplify subsequent order-0 writes to that group?
[ ... ]
> Every later order-0 write to any slot in that aligned group then sees
> __test_multi_pages_comp() >= 1 and goes through
> zram_bvec_write_multi_pages_partial(), doing an order-2/3 allocation and
> 16-32 KiB RMW while keep_flags = true preserves the stale bit.

Agreed, this is the existing miss_free behaviour, amplified by the group,
and it does not affect correctness. Nanzhe, could you share
multi_pages_miss_free vs. notify_free under a swap stress test? We can
decide on deferring missed frees based on that.
