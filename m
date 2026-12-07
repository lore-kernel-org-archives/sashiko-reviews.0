Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637314;
	b=PiRiYduAuq30PALGFUJqcgor8LeoYZPO7Y30g6PXX1C6Y3+kFw5FBYAT9z8ljNzJb1/i
	 QQVQfn8lxq6f9OY2zEEawDA0iZkDKmBPaiZPhn3ZHaPiNf5DJobI6lGeIRVw5sETD1bbX
	 YvUAhU0f91ChPVFYndfsFcMAHKCl2JkyoiMfFrhsvg0oPuGL0rfYGzy7be/5hgXv1+T61
	 v7AeNAcxU3V5nmfZT+P1hh7YKRHlxaIyE7gfbzb2V2KMb0nhrXfQ6IpBAUCuelH5xWBQc
	 aJ8/OKgcnNjMG3ud0GLh58b1xz4j5+34y8o7VEakR7cAagIrVJ/LtthhbwO52QUj6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
	b=l84BIPZ0iPYbhBWAbZ5y/oJMzBTYV3RHi1P9Kz1qVesAn8D9nAtBvEdfU/0+SDB+l4yH
	 wAY6ZsPEA0smb9B4DZvAp/NtKdSX0YejWTWGKAc3Le9+dyG3hVSSelaoxBslDBq2WEpM7
	 NKdcxusR/NeAlLWm5a5qwpATutrUot5+85enBOT27aXigw5xSZJiA0EYf7+zjxv1TtvC5
	 P0nPjU6b46hl1oIdlFaF5+36rhBzJGDdc4hypnmFqTVwCE2X83cnkFWJMS/gwvdbckRar
	 i4cZq4voruTPEZ/v+kQKTuck4tKT785X+nRzQn/YtSMsbdsN8ByUZ/PVNmiCTUfOlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nvWx8KR;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27F4606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nvWx8KR
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f045b921caso20867835ad.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 01:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637313; x=1797242113; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
        b=0nvWx8KRM/wZWSznV6nCzTlbZ1zrwO5TvpmylEzSdvSBNfDfFDuwjJGW4bp5K/69bc
         WZrt1DEKCtSFjRUXW1bAiETLxqz8JY4Km/0R/0OZQen7SqWmcOjG0LeeAQdGS6TpD0DB
         1FEgSVep7KSrOypPfKfKEx1iIoYhSPIrWs0je0fJvS7lwS3HSAadhr63KjTeMcvhyDdB
         /Gv5M380Vjuo18hFCnESCiiGE4Z6DxwgSB/VmGN3WlW99BrcWqNzA/OkXrEKaZUQteXY
         OX97v6Znkon8Xu8QHPjwTVeMpKqUuW6POa1breXdtVTdlWTJYhjtDmhkwsOiIufdHCoN
         0X2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637313; x=1797242113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
        b=2Id2louVgnSx8crB8IdXoG6lOk7uB0xk69ydIV0yw7dFaHrgOENhZrBWDtYELRuBAE
         WFIW2+Pck06MTRW6FNg6JI98fSeJE4cGAnj5opHRUE6Fa7RA9oIIyW7FT/1j1LBC+sXg
         r3UQGwpQZR+e6uI5wXmHT3G/L38D/p0HBUaQolMekx1iYw7s+lo/SyM8yug3oLcfvtKJ
         nyaqOUlmBmcim8ImU7STIwU2CLsxY9m1xJLKF39mwMqsSoG8uEs351FuqHzREX1m3g60
         5f7KPbns/+b/Xny9QVN5HflykGolrZoPMNzcP3KoRA22+2SJDoUSujodWl2WI3Ka7/Kk
         k3ug==
X-Gm-Message-State: AB4q+uH2MPMQgRopVKh4XGPokS3ekzW9f1ZRsns1DLeavsHDCvq1cGJS
	XdXWLpE9kWrA4Gb3Fi0Q3UUhC1kHdRiYVccRDQcd9WDwhTWEIppoGDCN
X-Gm-Gg: AZFdTZeiaHuwdT1aYmhKL6DDf5/y39yGa1rTI17prtRVhH7swkEWCywgOLif/0I1oSo
	hGb8yBvAXL2ybyTEPGJjKe7Yrr1hEOKS0CwQJN03tfbcDQXzgt0ov1Hx2qbDE8/9M0mnn/48n2l
	aPbfls4Yn7yDu94pCp2rF9o9YbbBpUC9znfKlUnxF2Ou/a2aOhNUSlRvawd9XiU286PREYaB97D
	ewwe3ilusF1f7ZLuZbKIy+AttKNH6M1Zj9QRxFt3/u/ZIp0gDHhksXnjH5nE78AMxvJ2lxk09G5
	xVmfKvlI1cGvegcPr8FjP6D2TkdpLFF1aOp9sKFSxnyKtgXaufZssDQW1dDXf8G9O0Tj9VZpkmx
	ToJW6MGe1xwZg6RRD39zc7rORXV046j0K5zKisquqJMJB3Tq+wqIclUR9nqZtaDs0Q0M+C4TdKh
	kOyxRNiW3RbEdBqAH1ZprW8v8r1QdJn4XpE5Sctbw6Qr3pVJgKgedS9HnBw5UjdY1GBduKNnmbG
	NGUAST5HKrFR7iQ5CFDKqoobMavvJhwux+G/JwJW1Ta7dbyQO5CGn+kw+mt6pyLqU3UiWCWII29
	ddv4kT5yqYgUkKupHu0uMtbs3GdW4+cN0YOEvR6B/N3LBuI=
X-Received: by 2002:a17:903:2f81:b0:2ef:e285:7085 with SMTP id d9443c01a7336-2f1ba1c0fc8mr103760485ad.44.1796637312935;
        Mon, 07 Dec 2026 01:55:12 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm46410065ad.25.2026.12.07.01.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:55:12 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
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
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 1/4] mm: zsmalloc: support objects compressed based on multiple pages
Date: Mon,  7 Dec 2026 17:55:03 +0800
Message-Id: <20261207095503.2811143-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-252066@kernel.org>
References: <sashiko-outbox-252066@kernel.org>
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

> Does the opening paragraph right above this hunk need to be updated to match
> CONFIG_ZSMALLOC_MULTI_PAGES?  It still states unconditionally that zsmalloc
> "never attempts higher order page allocation", which now contradicts
> alloc_zspage() allocating order 1..3 compound pages when multi-page support
> is enabled.

Agreed. With CONFIG_ZSMALLOC_MULTI_PAGES the multi-page size classes are
allocated as compound pages of order CONFIG_ZSMALLOC_MULTI_PAGES_ORDER, so
that statement only holds for the base classes. Nanzhe, I suggest:
 1. opening paragraph: "by default" never attempts higher order allocation,
    with CONFIG_ZSMALLOC_MULTI_PAGES as the exception;
 2. second paragraph: limit "0-order pages" to classes up to PAGE_SIZE;
 3. multi-page paragraph: note that these zspages use higher-order pages, so
    allocation may fail under memory pressure, and they are not movable.

> @@ -85,7 +98,9 @@ obj_used
>  pages_used
>   the number of pages allocated for the class
>  pages_per_zspage
> - the number of 0-order pages to make a zspage
> + the number of pages (or higher-order allocation units) to make a zspage
[ ... ]
> Does this description of pages_per_zspage match what zs_stats_size_show()
> prints?  zs_stats_size_show() outputs class_pages_per_zspage(class), which
> computes zpdescs_per_zspage << order, so the column always reports order-0
> physical pages rather than higher-order allocation units.

Agreed. The column is in order-0 pages, so the original wording was already
correct and can be restored.

> @@ -115,7 +121,7 @@
>  
>  #define HUGE_BITS  1
>  #define FULLNESS_BITS  4
> -#define CLASS_BITS 8
> +#define CLASS_BITS 9
>  #define MAGIC_VAL_BITS 8
> Does CLASS_BITS need to increase from 8 to 9?  Both struct zspage.class and
> ZS_OBJ_CLASS_BITS are sized as CLASS_BITS + 1, so CLASS_BITS = 8 already
> provides 9 bits (512 classes), while ZS_SIZE_CLASSES is at most 481 even at
> order 3 with 64 KiB pages.
[ ... ]
> Keeping CLASS_BITS at 8 with ZS_SIZE_CLASS_DELTA = PAGE_SIZE >> CLASS_BITS
> (and a static_assert that ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1)))
> would avoid both regressions.

Agreed, 9 bits are enough: the base class step is unchanged (>> 8 before
and after), so only ZS_OBJ_CLASS_BITS grows, which causes the two
regressions quoted above. Nanzhe, I suggest:
 1. keep CLASS_BITS at 8;
 2. use "PAGE_SIZE >> CLASS_BITS" for ZS_SIZE_CLASS_DELTA and
    "ZSMALLOC_MULTI_PAGES_SIZE >> CLASS_BITS" for
    ZS_MULTI_PAGES_SIZE_CLASS_DELTA;
 3. add static_assert(ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1))).

> Can zs_obj_read_sg_begin() emit a zero-length sg[0] with offset equal to
> page_size when an object header sits at page_size - ZS_HANDLE_SIZE?
> With CLASS_BITS bumped to 9, riscv64 with default CONFIG_ZSMALLOC_CHAIN_SIZE
> = 8 gets ZS_MIN_ALLOC_SIZE = 40 (an odd multiple of 8).  Class size 56 then
> places obj_idx 73 at offset 4088 (56 * 73), so adding ZS_HANDLE_SIZE sets
> off == 4096 == page_size and sizes[0] = 0.
[ ... ]

The arithmetic is right. It depends on the larger ZS_MIN_ALLOC_SIZE caused
by CLASS_BITS = 9. With CLASS_BITS kept at 8, ZS_MIN_ALLOC_SIZE should stay
32 and the class sizes should remain multiples of 16 (base) or 64/128
(multi-page), so "class->size * obj_idx" cannot be 4088 on 4K pages. I
think no change is needed in zs_obj_read_sg_begin() once CLASS_BITS is
restored. This is from reading the code, I have not tested it.

> Was zs_rebind_handle() missed when updating object offset calculations to
> mask by class_size_to_zs_size(class->size) - 1?
[ ... ]
> offset_in_page() truncates 4160 to 64.  zs_rebind_handle() then overwrites 8
> bytes inside object 0's payload while leaving object 1's actual header
> pointing to the zeroed src handle, [ ... ]

Yes, it was missed. Nanzhe, please compute the offset as in the other
places:

	off = (class->size * obj_idx) &
	      (class_size_to_zs_size(class->size) - 1);

> Does adding the multi-page size classes significantly amplify
> write_lock(&pool->lock) contention and reader stall latency in zs_compact()?
[ ... ]

Both effects exist today. Empty classes leave __zs_compact() immediately,
and the contention check still runs after each migrated zspage. The
difference is mostly a larger zspage copy per round, which I have not
measured. I would leave it as is for this RFC and revisit if measurements
show reader latency impact.
