Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810514;
	b=B25HGW5uvop44ctxyzjjAe3UHPf6P1jA35hgRCUhPGfPdQ8krt+dy98st05vxmMMCeoI
	 nfegkfsXxLDu2dS+J09GpEdiMVfy0/nciu97QUbMC2svNAex8pN32tSFrgxsCQZWgLKQS
	 Cjh7IxUNzDmtsePwPmlvGNbeSkWuGy6PZxbNKUE3zNtj50METj/XvNqzQSZiL6P6toYS9
	 OEwde2oGmgs09x6uqN9riMepdyJHgHs3c2lbx2KU41lS4FRslTq4tdtYN+Lh5uPlUlhjP
	 xRe7Wqq6/a/N09QuWQPOT/ZHejxcRj7XxQxEHAHN7kusD6nszfP9Z/yhp5clL7G7zjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
	b=2Gq6/K1VS7So5PhfpZy9arze9sOWtA7LsYGB4x7upkdu5FZ1L6VVD3t9j2nX5USut3CB
	 O+Yq2ztkcSMnIDtKBZVwo7y1zmnrk/6F6iqiglRNmsjJKQnyQNlXi66Nl09qqQ/DP+enp
	 ow9u5tCJQfjbOMTjK3D063d4FOBYtBalPAF/lwFtrD8sZH+rPhYlJ5eIMUKEHOVGi/oDS
	 UErmk8tZo98qTwaCTLxUsDSGYLyMkvPc0KBUEdnL2N7LGp7P/SMZLsbdIIbkMegSXX3YV
	 5lDJV9Gkke2c+2bwkdV4SNbc82HnYskmEfzknWUdQLzZ/BTDV+1eatfBR5Ylz9YUlzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tu/H/VJ7";
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4438E606A332
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 23:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4438E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu/H/VJ7
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b5ed0cb6c7so1912028c88.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 15:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797810513; x=1798415313; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=tu/H/VJ7MRG09ENx5ngLjvS5xfSemN9wenShbIKKiiJeiP3/u3fmu2MIdLmeKlglBD
         r0bfnuJAnmP8Hmr6SP4Z1528694QhZ1LOhzNw9AR2bPTDhpdw6NUhW7MJWal/jFdfSMM
         zOrRwnXmoBiatuMI6Qw374MhzE4hpNHlxSHh0YlyRQuXwnrfPzYECmEeXInZ8DxRfoDL
         sHeaUpSk1uzzK5zqQswMoaCoETMN273qGq/P+7AtoZewvYfUECuAnMpxb9yhWgEvuSb5
         ZjCP7VRlwdFAiszZEoCJw9scFwK5CtBbqjU+JqCRkf9YDz8Q6J31fQnhYU5soEY7eFGm
         S2PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810513; x=1798415313;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=lEfNn039GBR3EEcnV85MIo+qUMGyBQ0j7opTBmVUeP911vw4466PM0JKVnArOGx5aq
         30G8jtNJBbohLGDu5QsfO4Z65RBNLLbDvhObDwtq8Bz8JWBjPgzLAO4dNLypmRfpjQZL
         ojY3vtXLhELgxWH6EMzJdWkyWuyPqE9xnhf4xRC0vLglhWC02ldV6cX4UgnP57Hxsddi
         lcAHHo7NMzalgulbJjn1f1TS8KpI+qGtbVOMDrZtbF2P1feoix9uTkflDtPbxgUpnX9p
         yB8nUttK9eCnlPiiz0coP/KHWX8GhB5ZAVH5jFf8AbmJ7tgcP48zSJfSVuJM0NzoTjlO
         n9WA==
X-Forwarded-Encrypted: i=1; AL+hErFaLMHFCvv2b6/iOxtW4w10TkjrB8szphbdJsbcy+vVytOTTG60LPDyJj8u/VmG+siyR0Kx7ZLxcY896FMeBzk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHyIjoNWtrdwkbVpAbz3vs60/Pw1xPSD7SiaemMQnALICmwYPYI
	T8jyNWcTr/2DWg3twKQD3lc/3qaBW//vp25ipXKitBc5noyqN7bKA5XC
X-Gm-Gg: AZFdTZdsut7icmlhtPkf1VqV5F09NxDT4GFnHIet8dPhP4Egn0D6nJlUGQulRDRIgUx
	dRjHCHjsCFPvj+Zw7Lgb0Y3oy/BLDIS5WRyq3xBL7AImbwhb9sDak0t0H83fl6UhzgkYccA0e2U
	FcAD7BhAL8vEFo2H4cM+hZ8Hy9gtlFZndIC05o0drABxLo/uS7eEqNcMvqNCLuqqtCLcQkDcYDg
	0PxPtaPSpcfxXSiV/Zk5eLMMd+39ojtiCZIrr95lGnwyzZpy/PimEHIHAsWbpJfg413sNjzh8hO
	tKvHk3I2tUR4eU4v59lPKt+6YLm20fgTH4z7E9j9VQuTeXACQfQ1BhE3mfMX1SUw53L1dqxcDDZ
	sxfjioG3dPsvRvJOMKpexcZPJQzlNdQSRzO6Hjxj4beLd4WfODLKi1VVKmzgfH/lW4UrP78sR5F
	dB0SzPF4kdW4h/chGN8Olfam4VFU0tPDxaGNNnLjsHF0KdWoU5EyJHP+oTtfwEiG0Je/CVLRsiz
	H/jGeB4T6ZfT98cVH6E+9ilJ/yUmthNRTmr24KdFIIKvN0L+V6SIAJC7OZdi+7Fhk+Zwo/fIdf2
	JIwR+ekTfoIDhryMpjI6595oJQ81S2t6F4dlAsY3cO5t6lcX53awbi8l+5dnXEIdvZvBZ3rGAng
	a9zpsEt+b87+VierGN/2+IERWUU5ba8vbnMB6UNu5bm774wtbnBvEOea3PEFakaCZa+nU/vpxXS
	PolMaH54U/
X-Received: by 2002:a05:701a:694a:20b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1c14dd4bd04mr5691280c88.8.1797810513135;
        Sun, 20 Dec 2026 15:48:33 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm21118593c88.8.2026.12.20.15.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:48:32 -0800 (PST)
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
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:47:13 +1100
Message-Id: <179781043307.43889.4209524417477288864.b4-reply@b4>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
 <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
X-Mailer: b4 0.16.0

Hi Ridong,

On Sun, 20 Dec 2026 18:29:11 +0800 Ridong Chen wrote:

> Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
> look-around and the page table walker were added later by
> 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
> bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
> add Fixes tags for them as well?

Will do :)

Thanks,
Aveline Noir
