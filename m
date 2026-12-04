Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414887;
	b=i7mL9RvtjanbhcQA0P1c+Tldw+cEmw507125yt7XW14hvk9lAOHd2HCnRxHCTOLssmen
	 zeqIdNe3c7kHVAAvfM6gqXVbr7wmBc0gH63IVnycG5UOtUthrZMTpygwE1XBQe/K40zL1
	 qToO0eL5Pe7/wJ4bt63XcxlaXLpY7osh9VHuEgXSQOk6xhQKYehHh+/wK79UNZlPXxoSQ
	 6mpsoeINRYV/572yMzHabu47jaYAQm4h7GnPE0kxNDUPgfQK5AIrQp5dbsxlhq4cAT+8K
	 S6TvufjycZG0VFC7XOAr6qowi80U96mm5MJrhWAEohAkH7qg1yP3hQFd/ZWIEZRic6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1XH6vGBEC4tQ6t0zOog9SqpwPc4nCoB0LLhIHZUevpk=;
	b=KZGFRQH+6oUd4vb5J08VlkdFTlDBfN2uoOdqdpaJC6ThJpSFmdom+xwYHOWKwTicQxmm
	 r7Z2QW1BpXR950iKzoL+f+MLHt4U7VsTePclCEOby1roEPdnhlYD8Sf6+/t/ltwrD2Tqi
	 v6KSg4MvlV7gVwLoqQHPgjNDml0OeuiZzK6edBJl86RuqPkHg73EuwSoaYgJbcILiQBkX
	 zXbIttIR/qbQOhepD4oAeMqKiDtRgVJTegcoVpLEW2p6QGG/0o9UvBrAREP8VxC/ZHRuE
	 Be18i9+Gt19r/Dff5XI+g0WyXFYzMn8MEd2ixeeM23+8UMwa/QH+J40MrfpkzZGWrvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C38xLnSC;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FFC606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 20:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FFC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C38xLnSC
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f052ae3c86so9197155ad.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 12:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414886; x=1797019686; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XH6vGBEC4tQ6t0zOog9SqpwPc4nCoB0LLhIHZUevpk=;
        b=C38xLnSCyaoMru3xWZOlAq4z/dbd4+L8xdZTSUt4FrhG95MErzpLlt9opDoZLz/GcR
         8Ws6TrWXsRLC4KlPFAFzn4mebRW5rpblvRWlcmn3+iJed0YbpreFQ/sSI8/s4+BhrnvJ
         jNik0P7dRAVIk7ypfKkBrWEawNPtjbNDqMSCADPoHEtv6sN56lwXlvogZjl3vAvQMl2d
         QojyBjYnDL/TQiZLrdwk3+ry2JCm2Tb6C5xLOF3rB1w+RQdaTJGlsmqQfDMAQjdko0E/
         FhxOG3nEAUK2puoBBou3SG3DVKw0Yb12LxvXiQ97eSotGuJhwTy5MwrUReicRW5voJ0h
         5htA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414886; x=1797019686;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XH6vGBEC4tQ6t0zOog9SqpwPc4nCoB0LLhIHZUevpk=;
        b=dLwepk48dKtoh+hJqPq+LGif/uXWCTHoeBKInov6cW+Q5aEgbiE5upvRZpFDI9EyMc
         c9XzGCYZQ+CFCsNuNrPUj9lLT7JGnKusqg/r6AU4pz32qgJrceTwVGQL+8nvVrRQY6EA
         bqi5hW3JJRqDbQkdOJjtXnnAKR0KA2GqkrJlFvPrUxlNoEBoJXvSC7WB3dVsxcn72MsW
         ocML5BUlmob6ALjRHxPuY+ZGJ0ssfsMSMNp2ZPwo54pHwBzqhgptVkdLrGl0YnUk/HFX
         L65BOHm9cK9QjdSAEhxSHP14gioViTtE11dvwmObb1ZbpN8TCjul4jPn0/kkbMNufNHM
         ZyWA==
X-Gm-Message-State: AB4q+uGJ7DXhwKje4hZzHXhFRR+BWiwQRXIzKe9G10EcrqDVKrKyvOtp
	31msi+j/3Lr+DV7WiIxWR3XPQ36R5EZkTvHpPi9OaVspk4ZHKAFJemo4Zh3FM44PwB4=
X-Gm-Gg: AZFdTZddhCPPIZ0MIOhNVPJLmiOrjqLM0VpYLB1x5Lg8Ov5SruQbLLw9oFxmWT3eegQ
	XhGTJNkgputPnGuMYtJ958N0hdWju9P1FVJjCkSEmO78pVwEXtPpwX6tTg0gXTXa2RC7gMjyydQ
	f2s83OVkxMbdF16CTOD6MZud8O/CcdvW763e3vLmF67gw+kF3MlHvC+eIa//XhOIJ9gqh8Nf/OM
	FLSUMYSETSaM9v5JQ+tJY6RftbeDcdh7MdFLMrsmJVaESJQJsIduoPquxd6mPifIstggUIBkPhy
	ccaF/DEMq1uNVqgNeFn9c7rLlTKGVDDtWdJ1UR40uxaNu06xiC8vYtqOki37VagBp8bRMNO6WeM
	rE5JtNbP452TMI94zDvFW2ofJ9vIKi201CffUArqlYoGGL5ysHPFIBiAZyd03WoLWVrUFTbuRfS
	4sZ+fvzPZCewMqF9VH3mDLXWSkvxuig+v4Ba4XH9Kr34ggsU1MYnrUT//e+wLR4qw5BxUEz1oWf
	mk9QimQasJja1LHa9vbSwLr+K/IUVLf6Md5xSlnNora94y5ZKxdZL6jt/y62qwNclyLQHQZJXtn
	e7fCRVgdnFEZVt5/d+IYDzHGNivnY++7wy5Ilg401Ugo8B0ozWIamwOMBdOHf+ZVOvIu
X-Received: by 2002:a17:90b:580c:b0:3b5:32db:12a with SMTP id 98e67ed59e1d1-3b5e05d62bamr2447456a91.19.1796414886366;
        Fri, 04 Dec 2026 12:08:06 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm10909061a91.12.2026.12.04.12.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:08:05 -0800 (PST)
Date: Sat, 5 Dec 2026 04:07:58 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, damon@lists.linux.dev
Subject: Re: [PATCH v8 00/19] mm/mglru: frequency guided promotion (MGLRU-FG)
 and flag cleanup
Message-ID: <axMcAsAgUDBXHY4T@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <sashiko-outbox-248753@kernel.org>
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
In-Reply-To: <sashiko-outbox-248753@kernel.org>

On Thu, Dec 03, 2026 at 10:39:15PM +0800, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 19-patch series:
> 
> - Patches 2-4, 10-13, 15, and 17: no issues found.
> - Patch 1 ("mm/memcontrol: allow update of LRU statistic without..."): 3
>   potential issues (1 Medium, 2 Low)
> - Patch 5 ("mm/mglru: make generation page counters atomic"): 1
>   potential issue (1 Low)
> - Patch 6 ("mm/mglru: skip the flags cmpxchg when nothing changes"): 1
>   potential issue (1 Low)
> - Patch 7 ("mm/mglru: frequency guided workingset promotion (MGL..."): 6
>   potential issues (2 Medium, 4 Low)
> - Patch 8 ("mm/mglru: make folio lru referenced times count a ge..."): 3
>   potential issues (2 Medium, 1 Low)
> - Patch 9 ("mm/mglru: move add/del LRU size accounting out of lr..."): 1
>   potential issue (1 Low)
> - Patch 14 ("mm/madvise: adapt for LRU refs based operations for..."): 1
>   potential issue (1 Low)
> - Patch 16 ("mm/huge_memory: mark folio as accessed more accurate..."):
>   2 potential issues (2 Medium)
> - Patch 18 ("mm/mglru: folio LRU refs based active/inactive numbe..."):
>   1 potential issue (1 Low)
> - Patch 19 ("mm/mglru: make folio_inc_lru_refs lruvec lockless"): 1
>   potential issue (1 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 1, 5-9,
> 14, 16, 18, and 19.

Very interestingly, the code didn't change much but Sashiko suddenly
got very suspicious on this series. Maybe the model or prompt changed?

It took me a while to go through this, only two or three micro
optimization suggestions are good to have, other are either really
tiny nits (e.g. commit message should include some prepare info etc..)
or pre-existing problem that are orthogonal.

I think I'll send out some seperata fixes, they are not depend on or
being depend on by this series, and a v9 just to slightly adjust a
few commit message and include a few micro optimizations.
