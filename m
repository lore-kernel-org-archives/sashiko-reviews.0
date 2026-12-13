Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182699;
	b=cnoBuGUDLBabi4IAUbapKbSAvUxvG34o9De+1GcswpwcFHKog2ENr56oXduG55IMYvP9
	 htIoPI6hTQWVBJ4rAG0tkOxHbC9UeWN2SzqDSjSoZVKBedCiDL+eLguaQUAgs2PPPzzAx
	 mYH6Mutyq1WGQ2eh4kCaMpdcZKK0h2VR3Vqv9yGUwD318QEweygGTzuX64CNeF0kQD/0i
	 XNa5oeENrXLKyzbPC7bzmCuUZH3HQzA09ddkoSKHskMWGxKuX6jO5B4JAxnp98Pr97RIr
	 4QXbbLHDTuNtf+nhFqb2rS2oR8ZyTH57RqZzUusdMd+d03zYAMFCjNNDk5IPtqDGCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
	b=zAVTJhzdKNZiTfZi0uTO86ngDJnGL9izq2sqH2zzR2qbtpjRYe3t1obiQNHhVK5x4IcP
	 aAyeC8hhN/tvR0zJY0FJ1IIUDNNJ8uukH7nTquGwfPds9phZ4hzd8UZBGWefIlBuaFJ2Y
	 QHulm/zhTL6UFrGGNJ2+zVczdfysLDaswKqwmJkbCrfY7/ZPLyNwJ0+mWhqIOmhsNtf25
	 2mC7x4APxCZHJRKxlsObV+4VRIry4+yc6Zj1AcVMvkgttUzc6Na0VLZKQp71nb/bR650i
	 Tkrf6AmUUhh4BgLByBJQdLhYa6RgZgxUQiyvL//46eFKKb/ajam3JrW69LOlG0UZdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrihRRLq;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB287606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 17:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB287606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrihRRLq
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so10572755ad.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 09:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182698; x=1797787498; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=RrihRRLqaTXKZ1UwUWt/1Tb+bSRDoY+nm//+zd6LlIgvnI5oSShzZADNsWqLnasMcv
         x+nj4Haoq577v4KQryTOE1JQbAQF+Zf9T8yxEPUwAtdeeq2d2wTc9bui+QQBRJByAta8
         o00UysOF3Z9BbWCWXTibJyNsKsIXfW0QuXj7X1Kut6M3xTJmKUfKiIbj2YqkfkbFq8CR
         DflcmH8+yuxQo9Kt/Ykcm2jRGy1h/7W1QYPW8z33LA4p+wgCzOi6c8UG+OfqCZEIBhac
         eZ/2trKqtO87+b+MLvsGuAbxcG8pPNgvUbaTClWaD5szZEhnjWlOLdy2g7gTcwzYR67U
         OM7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182698; x=1797787498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=L402LdkS0wQ9u2K4LaNyV6ZyQGez/L4J358MNfROwODQzhYd0ryysipSzgVf249LxI
         yUXyryc3u5ivW4vIq2jiMiFuD74SJh3fhGBgaCmycKuSyhJDmGf3Br9Mg8LBZQYMBEda
         5hhZb8u+CM93KuHl2JdUOunevEwoOF5CJOuNZcvySpWmSqV/x1GGBodcCtxSTrlcxOZW
         CytKGa3XmmPzpFl2Q1T8xPTRdVPnLhT058nfCvR95KWPsK3yGyBoTABOeBEVgO3Fc4iB
         A54t+AYGipRhWJ3w3nqoeCMxkKeljtQh9bMoi6D9NJhTVW3vcqdfSA8bdnKyZvIv7aVe
         Vlrg==
X-Forwarded-Encrypted: i=1; AL+hErEnkjjHDViWSTFMIXKBG1urbGwtTl84tsmM46L6c/FiiGxTNhYO+5h1q6A8yIKycTNX8YYZuHWHzjfHFGU1caE=@lists.linux.dev
X-Gm-Message-State: AB4q+uE7Vnhdk8tXXUQKwKpf1gwdzNLr9u+Qy2GOH+y28/HGCJiipRVR
	86TDRK/IYyZArVyYm3bsvNM1VW29C8L4YhKCm0S1YTeT7bezrJYS/ZRT
X-Gm-Gg: AZFdTZf+vnbNKgAVQekG/d4HUJfU7PCo0MUL6CMygEv7eVUyJJ4ixQItO/aKnAacuZf
	rCClB7ou16xraHhsqnwp7sLZa6lYtvDWjzKr+L104iglycDlazkYNRWP++9fcx9DGmNs6Ovm5yI
	4Bp5DqpjoVKVo9IvLIrK3unqz1HxTPYLb1KxgeXHjBzClCk0BU0/pLbdsIjcFXR4ngtnOAaV9yt
	ZUxz9bvqtaHH1Hkdp4YHcxKSsWXYP/p5uINYc8fZC1RpgeeL7n3/0JEk49ONcoj1PER/gVtEFQY
	oqRmwA3C1r3IV9X6vZeGMARaA4a8LNfNtaZeqFmZx5tsKcGgKdZxttnNfmlEyE2y1OnzXOe9VRc
	217EaS2GwXCyiqWUOUV6U4+92LfArbifKuhmbuIAMNtVWtvUzMf9evLd01ImlCP8TXOiBtuN6Ua
	nIzvh1/hE8jAJCztzjkyYO/0TNsaYEqLuxdLAzb4rAvBnZXCPzzeDokkKjY+dQMy6rynYI+Xg8M
	Sihb31O6O0+9ydsgFnd40TSxm/F17mdGv9cUYHWrVlGtH2OSqNxRyTPUcLzU9udpp+/pBL9Rre7
	vqWlwYdik0u5KsHVOxPtuBpZe7nW23isjoB3bTTEUgVF/jib3vx431tTPMed85aeL9rx0C78pEc
	0EZksa0stflLLB/YOXDsCfd0NkT5DdWtYnzgq0AyLTgszjZ1TeqJ03Qwz+AX3+Q==
X-Received: by 2002:a17:903:3885:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f4a9296853mr33947175ad.15.1797182697851;
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm20598525ad.76.2026.12.13.09.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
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
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:22:32 +1100
Message-Id: <179718255268.388778.6537896078957883212.b4-reply@b4>
To: Lian Wang <lianux.mm@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261212092649.40485-2-lianux.mm@gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
 <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: b4 0.16.0

Hi Lian,

On Sat, 12 Dec 2026 17:26:50 +0800 Lian Wang wrote:

> As a short-term fix, I tried clearing PG_idle in FG's existing
> cmpxchg. The bitmap then picked up all 128 pages I read, without
> a separate atomic clear. I can send a small follow-up patch for
> the walker if that would help.

Thanks for testing it. I think the same trick covers my patch too,
since folio_mark_accessed() goes through folio_inc_lru_refs(), and so
does the look-around when there's no walk context. Clearing PG_idle
in the cmpxchg of both helpers would handle all of them in one place,
with 32-bit still needing a separate clear.

If that sounds right, I'd do it as a v2 of my patch with your
Suggested-by. Or we could make it a two-patch series if you'd rather
send the walker part yourself.

Thanks,
Aveline Noir
