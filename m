Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235395;
	b=HE160GVClbaRCzbZQkwY7Y6oT+lUaYdEjfUGuM+Vi2IA1Yfzxn6RXkwoBmQ/U8BiU/Ga
	 z1MWDibu6EmlOben9bTuNBRoPaxalrcmtJQg7BXaSyozl/Z/Tf8wDOI2rD5VdJ39yAcU8
	 kmSn5GEIW9W04r3z/07cRkPqtht69gOSJ/ArMqBtIy8awUyZqnMZQDN+QiMmYDoLrhnH7
	 FaqJDSJGM9qqOg9EVZaHPwkcbyHWAe4lIEZgkI5zgegL9+BEUyDlodMQCTINkb5yCXzOw
	 AXp2ADaU5j9zWmcot9wBctknM68lhUqRoq/pBaZ+IARAT6joX5w/ZHqxA7C2zLNmZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
	b=5DDunsmSoCdPawX8/2LvLjNUhARz/rYd9AE8VOJ2lwa9PlhcVRVQo17RM7zv+t20FaqA
	 bDla13AFdGZ16Q+JCQaeEy0iKDm7fsb0KRT5Q+NY0m/TALNpc0gy7KXw/AOg8UOeCnFTQ
	 pkMl3GhM+X/7PIXahSumOzoW5hzWPzZoeXM1SBgkXZK1T2wVSPRKPnmA1LUwwFt2n9ix/
	 EZ+bnYsd04x0Fz1xLVQmSthQSMxMe6PhuufK8nQkOgVMUg3VlUMcJ+SX71f0fIVl5QYWL
	 XT1SYsrgRZDuEUlxE2E1Gyjh4ejdkDE/L0Eln3U7Sn1MvdJMv9j2NR29X1vk+/sxghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+QRo4Ua;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEDD606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 08:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEDD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+QRo4Ua
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso309735e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 00:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235393; x=1797840193; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
        b=y+QRo4UaFLYKQ+3C09jGv+0ggCmIWDl3MC9gKclY0i3DrpEEn72FwuHzm1CMW73kK6
         VyHFgJjTY6PdVPJ3/bH9/miKxzTipYyC9mmHcQhLxWtMVrolKLTW94Jkm2jTNeIK3dwm
         v3Fq5VTFC0Bjnn4PWyOxeUTcIQ7q2guuGBaUJzz0z6unBFvXBMuoegIxQ6xFFea7pdqu
         9EQeKg5UZAZ2TqPqqY+y6c6BRya/UbG+SaErOR0n1dSnrSUgrMDSt4xDus7GHEt3HfO8
         oKGytnmz1S1GB4PLjH/BLz9KtVREVFS1GgqbQoA1rNliJvNHpmM6L8ep5pgZ/p0NwNmX
         mvgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235393; x=1797840193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
        b=QT6S+Avs2FlkABAktI4PX+FsvDLda7Iiz3tOpzZNkza4zZnrkOCaAEGqi9xRrTiQxl
         5V+2scHmMEyDnVucMMiczKAyJxPcUxYKP6eJNqbEpwP1CBJzTPs5HXjqcRgzXhYnUi69
         ffn4JEteiETVc7TLVdzWiMEYRZicIFsJZV3hadcZCQVmMegNqpzLBr56GaXQV76fBkph
         FjJkqWHF7UgSAqJsADZZGQVAFO7jHwbxgo14NLJqife7lt4sFH0zvR1ZsxCGT+4kJRIR
         hDqsRuUYO4AT9heaMBaUDdYYgOWtlBsz2aQprDbc0zfmMeJrA6pNs92rsz+Xyk4h5yXU
         i58A==
X-Forwarded-Encrypted: i=1; AL+hErGa614G/VZYlZ0l9fRiR870VUmYHJICLBsscWT0UvF47sP2lgpTK1m8/X/XWJ1qRG0JOACZcuvBFtRDNYmzpmk=@lists.linux.dev
X-Gm-Message-State: APuU4Z84s3BMdLhes0YvNQZdpBqSM2eGcD9bVeEs8b3puv0bOiHzTSqs
	gT0ptkY3n22D8EkQS5h29/tvSh7sVJKX9AHQOQI3GWmqPjLKRwUO01rd
X-Gm-Gg: AZFdTZfgghGRxpL26o+Vm6Ee9w4xicMvGnap7e0cnQeKpCrh6lFUCbL9jpH0qQQIb2c
	0lcrNuc/o4xEpulLCWvhUj1A+kxUxdjJwLABnyM1+R70Zpji7LyRLPmHXFB9up08iWw0KOmeLwL
	1HHOYQZkAeKUVzAdSsNh6Y8Mc7+FXjAN/hPmZs960GGPncs6z8fx4YEhPVIaAfzAp//tOBUiAbX
	zIGwROw17I7kMVd9H1B/ueSHlVFjwde92pyRP8wQJZ/Av63ZQxEXKXW77p0FEemJmJI6ZxySG/T
	xIEjrR3d7b34sk7AMtDHPKQS5Z4F0TNOQtP18utRc1/sRpNAnYUCHm5tWPtYQtCgm+8Z77Oz8Ru
	j6PMPBxFb9h0voskQCqSrLASYwk9hWdNt6kAgVxh4vSkbDyPuoT4DquO7GFcZTvG5XfQJaH+6/5
	CgO8rsY/0gXOfVGJC7E4xJ75lZuxO4LoxEdJaK8r6UT/4SK9qmnV84EOrVGDQ1qhHESb53e5RXG
	sjfir7JbSEk4ao6AExt7LOUJkCCDGEpBwHW0UKUp7ARacYLOL7jZuAtFaKUk0pvpCBr+QMs5gyq
	A8so4nFZoWfjHyxcUwA3OVu+fxTMyBqVQLuql2GDrYoc/8btpJibchV5
X-Received: by 2002:a05:600c:8b04:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bc31c2b332mr132219765e9.12.1797235392968;
        Mon, 14 Dec 2026 00:03:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd84d3c197sm29913595e9.9.2026.12.14.00.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:03:12 -0800 (PST)
Message-ID: <efeef8c6-e19e-4889-8904-ec86b1dd76c8@gmail.com>
Date: Mon, 14 Dec 2026 09:03:11 +0100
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
Subject: Re: [PATCH v3 2/2] mm/hugetlb: fix subpool usage leak on
 alloc_hugetlb_folio() failure
To: Aveline Noir <jm5905938@gmail.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, Wupeng Ma <mawupeng1@huawei.com>,
 Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 sashiko-reviews@lists.linux.dev
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
 <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 6:05 PM, Aveline Noir wrote:
> A failed hugetlb fault without a reservation permanently consumes part
> of the mount's size= limit. Repeated failures make the filesystem look
> full: statfs() reports fewer free blocks and later faults get SIGBUS
> even though no huge pages are in use. The subpool is never freed on
> unmount, so with min_size= its minimum reservations also stay in
> HugePages_Rsvd.
> 
> When the VMA has no reservation for the page, __alloc_hugetlb_folio()
> charges the subpool with hugepage_subpool_get_pages(spool, 1). If no
> subpool reservation was available (gbl_chg > 0) and the allocation
> fails, out_subpool_put leaves the charge in place, because it only
> handles gbl_chg == 0. The charge sits in pending_hpages on mounts with
> both size= and min_size=, and in used_hpages on size=-only mounts.
> 
> Move the rollback of failed global reservations in
> hugetlb_reserve_pages() into hugepage_subpool_unuse_pages() and use it
> for this case too. The charge did not consume rsv_hpages, so no global
> reservation has to be returned. Zhao Li posted a fix for size=-only
> mounts [1]. The min_size= case, which Karl reported [2], is fixed here
> as well.
> 
> Fixes: a833a693a490 ("mm: hugetlb: fix incorrect fallback for subpool")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/
> Link: https://lore.kernel.org/20260428113037.88766-2-enderaoelyther@gmail.com [1]
> Link: https://lore.kernel.org/20260923065714.20781-1-kmehltretter@gmail.com [2]
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>


-- 
cheers,
jose a. p-a
