Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538618;
	b=th528FdA/is3IqNJGzOOlDOK4XuaYKM6Bv57Jj4c+iJV3XZYZm0CR+d2QgRoHQGRbb+s
	 tN5mKauRQ1KMYy7oPgmdRAfLSwiBVk0nVamc7fjYvFUMVGozQteqVCgmWpdAXVjcy+7On
	 soWiVqGqApmnMOn8KUeu07sWmCwCx904im62HBGSMagMHkC4fYZT9nZNneT9Yq0lZq6TW
	 8OgUG7mgvkS4MwH6xlU/pLE1RuQhifgi4An/IvgIdTzroQ10CnO9upa5SNRn7pjXCZ8SL
	 oasV0WcRKwsIQ09ABYT4bcL/jm+pSkHQfxXjUE2wGbHJtYQZXp8Mj4oXnm+vDUe6qvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
	b=TuWyiZGqhfJEzwSCuTMDjoTAIT28dJKRg/rleK8p3CSw4WgCtoBKQRU739weypZiuOIa
	 gFaBne6IUcfkGkPs+Amm2BglPHuBexwNUBJujgLlkVB2fZepriRj7jfnNhnKOZdRMjkvH
	 5Z2CHNbBK/Q46STeBz2zAUSx6kKENmb2/WlgOwseDAhzffUYtNtv9TPO67E2gu0rdd+GR
	 sRaDPKRRAHw8tjJF8B2H7o3ix9JNrEnSBXiwXNKg5Y6ryLjVgktqOrnS+Xg8AbJPYkRHA
	 8gR+WiQ542dXUQXrBhG6E6Xt9WvV5sk2YARq0k/9swipvy9nSPT2ShzalxSdzHSD+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpqFEdUU;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C910C606A321
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 06:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C910C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpqFEdUU
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so649627a91.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 22:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538617; x=1797143417; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=QpqFEdUUanwoBF3hpNyGuzs5y1b/5/64jEVVD2FB0Vr2hqL1PtSUVEyPwmm037Nt0e
         CNgEjfFaiTO6mb7MjMiWPLBiSJhZN0qjRFZL5CBhqDSeMtV4iFvDdHMyAi9gEToT3Gy4
         xedWElGz3EYJwZ+HK0AYOGCpVAzYy9N8AmP9gRvNZvXBtn8HRrjd5h8RiYNeCweGUUDi
         4agoxNBUKIlRwA3ovDl19RzANCCAsV9mT0iVZv462VTo01KcevWxGFN+GvZeVNL0GWEl
         OU/JZn3AAhyTNILuURJlLe216Mzqeh2HcdMmRt6b+yaiuVe5Ct0/JzRtqfcUvCsrSS9d
         bLmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538617; x=1797143417;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=acp+u5wB/kGErsmn/dQ8FBvVNJDsKUNhElhnFwwhDAJq7BLhKpquq1Os2Lren7sWg1
         6uRh/nkY3m6/zARoox+9Cklvl1yNxZZ1Fg7vmx56KYa/zbS0YMj/4Ip8s0Q4PKsp05yZ
         M8GL/Lql3zLX+ar34aq9S5K0yt5DeCmqDHn+Nm1GAB5mPqD+pglwXGxcLxaYvrGBXXYS
         KlEDxziGRPO4m6d3R899ffGrBCSeBEjnJGLhK/KKFTQuNwIZhRb/eKjpXDoIKciCTw+2
         kpPAGIKI5Ff7sX3SxsJ7noGnaC0uc4n/MF3em0z8c9FpbtYBl7uaH66G6h3lWxuSiXoZ
         tX3w==
X-Gm-Message-State: AB4q+uFQz6ImSGoPxwffw1PXidr/RAv1OY6FAK0bL1ogjHGv/E4QOY6g
	UjyE6uNtquNknnBlfztZej/X9UcCGHWI6EEf0ruWqRKxxfzbsR3mb7GKCRv9wzaaHjM=
X-Gm-Gg: AZFdTZflXveMlY4yhRbuJxwiXf8/bH3qB3lSoMc845T2jxapl777L/Zz3h1IGDoIIFv
	zV+hZuRUw/YepLbUSDfXuyKRw/dJIi8y7GT52o+WochHb3NqTCMusmXXFMNrGGLUqwd6pZMzJiy
	ALetpF8q1CHR1H7V2ZnO00uQxx/ud1MhB24h8EaYsLFecf/a8zveHnuRtLtv2MYekF8x4auEiJe
	ysyCyLySlEPmrpBxOd/geepaujxWEhw5frPs42/cR+9A3bWQM7qc3AZ33agW/xArojsc61ne9+m
	dvoMfSQiX29Vpvw38KvpnsxGChdkpd9mL8TvGdk0NXvHxbOKI2Z9cB3CKFgmuaj1F+C4G7Xtlrd
	YObE1brlK2whfkbK0wdPVh6uD/+9APCBPN0LgO4644DOSrjB6Hj2vcWGMFu2SK7qUAwNHu+KlFi
	zyeez/YWFkl1Ruer/OC2r+FZJlMPtFycjft0MQ18+TmXQ4owinyswUYpR4w8JFB3FDddCN5aHMF
	y5bF1sCm3lz5U3zKrEsNJvBAMCAAfxgNi/Sn2NX1ArzRnkUFlGIh2bkXs8+FtLtGNq1lLfoQ/Vx
	MBuelq4veASbPIHTKePTcBtde+KS4aLk5bfo5bmKEAG+6GRE8EcErbEIUlfb4KDy9gVbRafwW6Y
	U6Y0nTnTnACS42Xd6ACYvkqNZ1exs/s4MR6i1Im11R7RZiv/+5aur6uAhu+k/yQ==
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr6653961a91.47.1796538616942;
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm16875360a91.4.2026.12.05.22.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 17:26:07 +1100
Message-Id: <179653836707.1483123.8470666280016473618.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Ackerley Tng <ackerleytng@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zhao Li <enderaoelyther@gmail.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-debuggers@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Omar Sandoval <osandov@osandov.com>, 
 Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <sashiko-outbox-252190@kernel.org>
References: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
 <sashiko-outbox-252190@kernel.org>
X-Mailer: b4 0.16.0

Hi Sashiko,

On Sun, 06 Dec 2026 05:44:34 +0000 sashiko-bot@kernel.org wrote:

> Does this container_of() drop all inode names on kernels older than commit
> 2420067cecac ("struct dentry: make ->d_u anonymous")?

Yes, I'll use d_u.d_alias on older kernels in v3.

> Can private_mappings() walk inode->i_data.i_mmap on the already-collected
> hugetlbfs inodes instead of scanning every VMA of every task?

Makes sense. It's a bigger change, but I think it's worth doing, so
I'll take some time to rework it.

Thanks,
Aveline Noir
