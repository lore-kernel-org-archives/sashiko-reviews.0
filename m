Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307502;
	b=vd9SJituRmwS7TC4qLzE7j4XCPwSd7IkVukxuep1NpmJm4vzUShJLUzSzbLoRyPvPFsk
	 T9u253Lgu6l9359PcoJYUbJ3gvOfg3yNrqoZvwvWObuc8+4dEx0v6JtFtQUHQWrxWUFtU
	 q8S+APlI9Qhkotcq+6NykCzyFduCeVMJK2z2IBknzpp/6ufztiI8T2zpBdNNlqjLCaLKR
	 jKUVKo1tb1K61heoXd/Hodv+9FiW8irbIvIcCsPOBYS8oM9LnfHUCrTklaXOCywE/KCiX
	 Xst7jQh31ixeKkXrH/L9NB92F3SJPQG/mfi5dfaHTyD750gM4QSJvtyw/Rh71qtk2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
	b=E/urgsX+Ay6kUqdTXYTTyT3D6V2XUbA6Fguh2KayQhyTAiWiLDhi2kIt9ZXY1YFH5cf2
	 mZ6vKvf+H8iUeBV5kW2FjKua9aNkRoKSYN187ErwHDSJXfRIc2VwQEPDGRhS5VJYOLCkX
	 Nk5kdgDqjjoupaSZkoM3XUdbW4+33xKYa8bhG+NUp+cE1t5ma0zU4bE2jIsl5ZSIm0x8b
	 m6z84HcEFbk1Vdkl2cBhR/+DxQGsZHuCvusHvDvMzE6YguGpT/uUwPnjx9Bv9va6/Wf5Q
	 blLrDpKIs0K/5V5BQwxU8+AscnBgaBe6JvglaohcPxDXv88VS2aIguIu658H5XULD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HUTVyH5M;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C83606A326
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 17:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C83606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HUTVyH5M
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3115252f8f.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 09:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798307500; x=1798912300; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
        b=HUTVyH5MAoRNrlfR3VJrzDdv23joJLOVcCNXarfeKdAhjSYAYFdGf6/Rd5X06SbQ0X
         /sjhRfuXOYjbIrHYk9a8qkeAXZh2gm5oJlYo08H6eAn/JN/RDpHpd+OYxXy3kQfbweqi
         3ZdBMj/BN8wRmKvWIATsAqCLBJMl3YN6i4p+LYvtwvLhI0LzzRUd3LAK1ATY0hDzELTy
         2A9FWbcryG4dvyjLQ2TmwK2w54jjQaOAqDVFZPfT5bf3s+/F+qXoZSRYtGGoqoaVl/CU
         d3NbDG5GD9lcQp6wsNAuTpvpvH5BHHnefJKT1AIMApXcGynxZELYOt4vB0LgPLCZrM4x
         ZmBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307500; x=1798912300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
        b=YLQ1Z0kdnAZJgfKPzC5kc29WDM+Q/iHQs1VauYpdr4CChSoyI9odbV30ofBx6KnMaH
         j9nu+VqY7AemLBkeiJ5SENieHEZstHweORTzXptRACbLWbkpoIStKeHng2pS8mk2vKwb
         Eb1f7IIsfcHWLR2q7RX5I/ufBUhvuLZwu3fCD7jz0NLDU7A0qEbPqMFUOLoANXbJjS5C
         OXSqjb11Z69pegCGEsrOVSvFccgA/Ur8TBQHfRr/HZkU0DL1jhJ67swNpfFnfkicDH/g
         8jOlYI+NH9Ey0rvaA9L9nKLrpsoo+cndQmpJV6GmsXPQ5J84EV3xA4H6dNa5nS8SwZ2k
         C4Hg==
X-Forwarded-Encrypted: i=1; AL+hErGth9FgoMzoAPhSU57ILGI9RvwysH79jDzF0FEthkBwz/ztwo6z2a9U9T+fiBf+CUA1EABpDqj0+XX9eoSKzYU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHwoAKAxKd3TVtu3OVvQb30R1AQgCTlbghbTkMhVmYtQWUXyOlh
	0uY9JpHzf9cxhWEKqbhijcYsDZ3TOGgwDA6BA6AALtLw6fdtsXxB2dGPleIc78bcbxE=
X-Gm-Gg: AZFdTZcPVZo1b+bftuAQ1SBL586PpWDveMDiBgyR95WhBQN9P/JfrTK1iY2n5mO9taO
	889xB2mQCqvmwVydVjSgmiag+kr6HpGDhld15PNwBsSNq1TwUHoArIinA2q1kw/pq400nkCrrAM
	4/qorEt3wCPxTm4ZsopbnV8XNmn9/e4PWbY5oCY7R0YWebwTvhmhaxwTrDrPigzWHi2ACs8RqM3
	Qsl5qW0yFNdqGXqJaxoex6Xfg2BtkfHqlFOzXkCWnm6RyTdeRkwo/rKUACC6Yg+VKZsVspPoZGJ
	2wiN8dePuhDyA9BeOCiq+eRKB4T/Pgvz/8nB14tgFOoxkYeWtfFixG6EZJ6NZyaddozuSyPUy78
	U2ELK5htSNW3BXhTBoX+LGnrJ1QdFE51QTBl3AsqBvuKwMycA2BSVBTmSSzU4l1nPRkhyJ5y2SV
	0j2DE13L/f5OF0V6PS5PYK2Yu0GeCIe59YYN4W1KKC9mOZInjgV1rmRQH5jRECo5Ln3lGZv+al6
	0Oyzg8ua3rOaqtQ13C7Fx2nTj8wABsvlaC2fxXrpXQrKDArspIltZy162qvOHmDGRmFWsD/ZDN9
	aJHfK9CUjVQMw9MrK5gwfAIE/ss/03VEM1EadKlWE4tieHF6ND0Vxdrch3hxc1UGIULNIHpDtFc
	dY/c+LXW/buMvI9/eyRH2gqEBmrUQW6pJzsfyDCKrW7xu
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr261598665e9.6.1798307500141;
        Sat, 26 Dec 2026 09:51:40 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm735602805e9.8.2026.12.26.09.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:51:39 -0800 (PST)
Date: Sat, 26 Dec 2026 18:51:37 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>, sashiko-reviews@lists.linux.dev
Subject: Re: [RFC PATCH 0/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <ay_-qR3vwI8JQih3@grappa.linbit>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>, sashiko-reviews@lists.linux.dev
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

This is one answer to all the Sashiko reviews of this series, because
many points come up for more than one patch.

I will fix the points below with v2, but I will wait some more days
before I post it, to see if there is additional feedback on v1.
Comments on the interface are the most useful now.

Will fix in v2
==============

block:
- Add an end argument to ->seek_hole_data() and bdev_seek_hole_data(),
  so that a query on a partition or on a dm segment stops there.
- Fail the lseek() if the writeback before the query failed.
- Handle a partition that extends past the end of a disk that shrank.
- Use the device size, not MAX_LFS_FILESIZE, as limit for the position.

dm:
- Return -EAGAIN while the device is suspended. This also covers the
  table swap, and the dm-thin origin_size before preresume.
- dm btree: release the spine before the leaf walk, and stop at "end".
- dm-thin: use a smaller window under the root lock, and ask the origin
  only about unmapped ranges.

loop:
- Read lo_offset after the Lo_bound check and the barrier, and guard
  against the overflow.
- Handle -ESPIPE as "no hole support".
- Report the block with a partial last sector as data.
- Patch 9: do not depend on a stale cached i_size.

null_blk:
- Report the whole logical block as data if one of its sectors is bad.
- Take the lock in the error path of null_init(). This is older than
  this series, but simple, so I will add it as a separate patch.

What I do not plan to change
============================

- -EOPNOTSUPP instead of -EINVAL if the driver has no support:
  This is intentional, so that userspace can tell "not supported" from
  an invalid whence. QEMU handles every error except ENXIO as "no
  information, assume data".
  File focused tools usually do not copy the content of block devices.
  GNU cp tries SEEK_DATA only on regular files, so would need to change
  before it even sees this errno.
  The users I have in mind are qemu-img, block level backup tools, and
  in-kernel users.  If you know a program that breaks, please tell me.
  
  If you feel that this is non-negitiable, sure, we drop EOPNOTSUPP.

- dm-linear on a device without hole support should be -EOPNOTSUPP:
  "All data" is a correct answer, and a table can mix targets with and
  without support. I will mention it in the commit message.

- Look at the page cache instead of writing it back:
  mapping_seek_hole_data() reports every cached uptodate block as data,
  also clean zeroes that were only read. A device that was read once
  would lose its holes. The page cache would also have to be checked
  before the driver is asked, or a writeback in between leads to a wrong
  hole. The cost of the writeback is real, but I prefer the simple and
  correct version first.

- dm-zero reports a hole while the page cache still has written data:
  The target drops all writes. These bytes are not stored anywhere, and
  are gone when the page cache is dropped.

- Second open of the backing file in loop (leases, fanotify, cost):
  llseek() on the user's file would move its f_pos, which userspace can
  see. The race on the f_pos of the second file is harmless, nothing
  uses that position.

- No limit for the recursion through stacked devices:
  ->report_zones() recurses in the same way: dm-linear calls
  blkdev_report_zones() for its lower device, without a depth check.
  If that does not need a limit, ->seek_hole_data() does not need one
  either. One level needs about 185 bytes of stack for dm-linear, and
  about 235 for loop (x86_64 without KASAN, calculated from the output
  of -fstack-usage), so real stacks fit easily.
  Only a cycle of dm tables recurses without end. Building one needs
  CAP_SYS_ADMIN, and I can not stop root from sabotaging themselves. 

  If you want a limit anyway, it could look like below.
  The counter is in task_struct, because loop recurses through vfs_llseek(), 
  which cannot pass a depth. It could be generalized to be a recursion
  limit through stacked block devices for other call (report_zones).
  I don't like it.

    --- a/include/linux/sched.h
    +++ b/include/linux/sched.h
    @@ struct task_struct {
     	unsigned			in_nf_duplicate:1;
    +#ifdef CONFIG_BLOCK
    +	/* Nested calls of bdev_seek_hole_data() */
    +	unsigned			bdev_seek_depth:5;
    +#endif
    --- a/block/bdev.c
    +++ b/block/bdev.c
    @@ loff_t bdev_seek_hole_data(...)
    +	if (current->bdev_seek_depth >= 16)
    +		return -ELOOP;
    +	current->bdev_seek_depth++;
     	ret = disk->fops->seek_hole_data(disk, start + pos, start + limit,
     					 whence);
    +	current->bdev_seek_depth--;

- Recursion in find_next_absent_single() on corrupted metadata:
  dm_btree_lookup_next() recurses in the same way. If this needs a
  limit, it should be a separate change for both.

- dm-thin reads past the end of the external origin when the pool is
  read-only or out of space:
  Such a read goes to the origin, while a pool in write mode returns
  zeroes. That difference exists without this series, and I think it
  should be fixed there, not in SEEK_HOLE.

Thanks,

    Lars
