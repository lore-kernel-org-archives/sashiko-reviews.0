Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362668;
	b=0/7JLKvc31p/c5pbqVvff/NIu5ICGGsIyp8sfhG8khgWGdANEJsYEcHA7DSrdRzMGRf6
	 5XtZ/JBob5NMsEj4+qeurhcKBPIXnHe3wkMywdfRC1rptS9fDi1l1CfFU9za0oiGj3yxl
	 Kqb2yOUgGQeHcNZ0yED8yOio+SOh+kGi1/bSjlfm3v14vMjNTH5mRo9CJ/WI9OWrcJ1y8
	 RsXHS4hC5DefCo707FXc7erJbCStnini0zYJCDWoysxQGw/DmJOAqaB6UJZRsi9elo2qu
	 k21yGiMUCUvn69Ic93eEr/MxUwUWn3UbwAsZQN9DWq/2sE5aOGy8Lud4i0avYn/B+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362668;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EmHJbsTxKLyFMkUPEWufarWpiOrDLJO7VJ/thz5F71U=;
	b=kYMwdldHYXcOg9VQZOplW5x1RqdjEkb+TwDLIjb7QNDWocTD0sN0cndr09/uC6Et9nvm
	 7zGOeqRSy1Rz6N/5Web4NwRYTDdP0nzHug+07H7EiefQCTzmRsjbFj/DDBz9SF/9jaE7+
	 9JROxN1S4tnMHvTNAr1I/5NQgqDP7gUHYohdEoUsIG4q+JuqNp7LLrPWMUEvCkfc57dGJ
	 mCGYNokOCoYytw/kvurWyLwwd7/TOWV+NEXMU8QDA9hf1yONmQAuRVpU52rHMX8pEn5Y2
	 owOXgoLQHkKj+M6I6Ks9cZOsJmEzTdEpNFQ8SPpb7lnksMxeHDEVnoDDKhZ8wHoCKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUhcVwcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9DC606A327
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 19:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUhcVwcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290791F01566
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 19:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362668;
	bh=EmHJbsTxKLyFMkUPEWufarWpiOrDLJO7VJ/thz5F71U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YUhcVwcJotG5D6VLNRxQun5j1g3kwp0rkGCQfYwtNiiznIkVBsnfRshIFkZFWHUSq
	 2QHL2h1WnUOwL3mQwq8cyYdwrp8CfMOMJCzQpYvAMKsiI8iEcEYOdQS2exKmKqpkaN
	 5IyxDA5b0hQOOAaeUMrJ2xn6eIQjgRsOFZmcKJEhtDMF8Dnive5qD5AgTC7rScYBUY
	 4I2DPhHDD7RcgIIEqFaF7DHuNfdgXmDKmlhBUzVyMW8Eg8vEc6daWAWsvWBbjO4T5U
	 bH345DsGcQ8LyFni+jDLjCea8W/PzM3RtmL/J1kw1O5xWCvyrHEw6huFmYKnN0GdRx
	 f36owWAbo3bXw==
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so341028137.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:24:28 -0800 (PST)
X-Gm-Message-State: AB4q+uF7/vziGGwwbXxKHBRfPBGU5eatLna1y3SJj4theb1qwq7vzeTZ
	yS2M1xUwvrl5z7dpBfj264kn0dfx7p4fECLjw3mptvkwYiuPXqwHdyJF6U3XkE1HEeoHXh3GQCa
	sUm8EP9m3TJ/KP27F/FNnu9oexfI/+Kc=
X-Received: by 2002:a05:6102:2926:b0:7db:ea6:922b with SMTP id
 ada2fe7eead31-7dbd0267bd5mr253907137.21.1797362667496; Tue, 15 Dec 2026
 11:24:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
 <20261215131554.799168-3-liuxiang.277@bytedance.com> <sashiko-outbox-271323@kernel.org>
In-Reply-To: <sashiko-outbox-271323@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 03:24:15 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xFeUb9aR1zXYTywD5=uROeWxOnraw3ic8o-bjGC1mG5w@mail.gmail.com>
X-Gm-Features: Aa3M54o60tp7rgY5YMvQCw4TcVvUoMllKih8RL0o7cHVNz7ae_pFgy2IE7TBC8E
Message-ID: <CAGsJ_4xFeUb9aR1zXYTywD5=uROeWxOnraw3ic8o-bjGC1mG5w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] mm/mglru: drop set_initial_priority() from lru_gen_age_node()
To: sashiko-reviews@lists.linux.dev
Cc: Xiang Liu <liuxiang.277@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Bo Zhang <zhangbo56@xiaomi.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:22=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/mglru: premature OOM regression before priority cap in
>   lru_gen_age_node()
> - [Low] mm/mglru: inaccurate commit message and misleading Fixes tag
> --

Yep, I've checked Sashiko's comment, and there's nothing wrong
with the code here. We just need to squash this patch into
patch 3/3, making it a two-patch series.

Thanks,
Barry
