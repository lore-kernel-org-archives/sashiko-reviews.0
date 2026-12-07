Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610925;
	b=1WQpfy8whWh7gJuFcslN59wFscMw3+TaRgYHIptOoykiEfQ4KKgtxuXSO8jecHvaoox+
	 Rx55e19ddMf0PMdBjdMhQdGq1IoVXxSiuGqSpCW26B8sfEK0lxehJMNpqduNHv64IIc+x
	 Weyv97ubc8ZgIthOu2zq5x2dDIuFpIdUYVweOsHF6G9tTGAE+SuL+JSFQd6kFKCzQ6cbL
	 6YxgZKsOkK63Piaell2QW61YpMlEqCOvIY2DOOVL7sfhpVH0NnHeW1MYV9MAAM1W/wREK
	 v5I4CisVXXFXdPCmie9Jkp8hZSMdz+P7IVOvhSzseeb0iOZF+E0Z85zn13ziPWyWFWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
	b=NSYhK/vlKP4bk6EFnecWbEQKnizqAyg0bccmGmAYG9GIVpmAKpJ02sRF+m77/j6FyAfL
	 38ouOE2ekuFsiXMfIIwloOETPeQ6DqxwR6QJtzlqsLhaaP0iOi1AtPKlF1pzHuldSHyY1
	 p3Q6DJgJbOg/hqPkmmPYVzyhhAkI9I5AI7C6ouho5+FtVl48XOTsjnws1noWzMkpvcStD
	 gnuz3r4nJKYGr4jrLz3s7KUG1s4BYgbYVnRwB/rkh+nWSiqMiQg2DLrSazuANNPk0Yk3p
	 sOFGt9TSQZFblrxnjEnqH55ScH+NPwTNtHtH2TRu04+yCYijEMM+nNS4xAtLMxU1vVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1qxejyV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C92606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 02:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C92606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1qxejyV
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff61583c8so2337921fa.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 18:35:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610923; cv=none;
        d=google.com; s=arc-20260327;
        b=m5gFz3IjphDT5tF3Z0MgCxYzBWZq3/x4YIIg+2+k2aSXyFSAX4oxNpT6Ka7poyTw/J
         SqnzIdmndXNcDIfyz3KgHT3pMd2rd2mO6GRYrTv3wmTv6xmXDIifCAXOzSLSG4fsENFC
         z66gUOIQAxDPqr0bijgoYZF02Oyp8yOO46/bQTydHFCrvJuMq9TUxFoHZp6XKDrV4khl
         v9PJecRHa1GS9OI9xpYOCFx9MsJeXHBVGKtHmBzRF9w06G/ohrWaUo97keFDi+h+wO/g
         ZaqplSrsHoZSn+YQ0Ztn4dqG/rkYYaHfWp8i6XzHSssTImlPNRl51LNXL05cnv8x7+2I
         jo2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        fh=5ux7T0aiHT26CKLHAzK6rTs4ODbmgbsxqxKCtlAQh2E=;
        b=MnGF7HS82+nyEIooQzGwIVJyl5oF0lTZvToNkt1cWZs2G2PzCTTlEobMINEXlcLGyG
         sAQuk19iejI7rMAKkFaK//nqOJJHSqWNqyiT8yXc8ttRfg2ORJj6EOft27zLfUbX4MsP
         BS1bR46DFPYzDgOMMQ2eQH0INXhn8lP8wyX4QYzMmsKXSWHyCkjjLRzm8938pt4qLgcK
         bzqcNgJf0VJsunjFuX5am0WjMxU7Ilpe8Tk/ZAFa+0Nn+VWOY2q9GMo3/nqGg1zL15vs
         8vC7FYV2VkI7HzPXU8JjZfXxa6qgFAvPUSCudMcQKO27Ts//fecbeJXBY8wYMD+snnXv
         UohQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610923; x=1797215723; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        b=S1qxejyVUu227npxGOwXnx6QdV0IgjAuXLvSamfgQoohpTHeOHb8y1KN6gDgWyS6t2
         yEI71P7/ovdfik+rNOJ1XzM2Bi1+A4j0INqLlA8DIrCUFt1CNJwIg+aYRC3nPf0OhmsY
         U3Bk0qmAk9BOiKHVwuJX1Ah+johsS0gy7j9kN02pID5n3FKy/JZV2/jRE5PwgxKFcQm4
         QuCvQPHwGeDwwWGy+h8hbJNuGyFnG72POA+aO1diL6PuwrLxjpnZYhtCTPoo5ZO4nrXw
         ITk/P374Iqs8h4+ThdTBarEunpBWMu+b9zHJ75zVvnTqLo7NQzBy8mM9jpVKtJKT5yc+
         Q/Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610923; x=1797215723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        b=iPDabYa2ioHV1IS7z2pLnHzYTof4ygA1Q6j7XDWkTkZmm/9F3kutUXuDJFQN1uBfHH
         Es2OBqtYPoZ34PNLQ7kYjo5U0Rsi3A/9DLnbThdJqA+DJu9ccFxpsyLNfp92/uY3cY+E
         Vowf6mClLobGorheeVuTgTPguZLkIMIYoZ87s4g/ukMmqp/OJrn0TtIlQ9vYj4YqfNVt
         aIqfSNBJdXPtUuWSD/+hZ3iyeGfak7KQY3tQoYFNyIxJaIBy+lDsiurBzeQwMuxiwQlJ
         vRU2Xuccd8aQwbn41QxtDK3IqXVGOvBbDxVCASv7bKLHNGfsvvc5N8pR8GqvVQ85EPP8
         me4A==
X-Gm-Message-State: AB4q+uH9hM8g5LUwaxs/sxhg+U5hEqZvCpxgRFwYwvYLSas+CcqLs/Hm
	Yin7SkhqxrhU+ZBJcG3Bx8CgZwCz6Z1JuMMLU20BYOhv6UU1rBz8mizlipG5PnZ8pzVqhzJix1x
	KAcqS/79YLXhnjooQ/6QbjN1bPO8v82n6MngGwW2CvQ==
X-Gm-Gg: AZFdTZfw3cd5m5axik9SEY21kIFGoPEz4riQbNnwkD+Pgi/BNrOzHYzPlxwPJNDxYCd
	4qrrefXW6mhufizboChEp9jHremShRFCA1Lq/ycW2YVDtOy9GX14p9g8UdetIBsxKKfYAN5kl50
	rQazSfjmCRtvxmigW7TJAVv84kAcA28liVIUgsTAZzW/G0127ft4TAHpaSe7Y/s8jhP3LMDsalV
	4A4Bb0g/+SpsDXWgCRPd2hcYP5jg+rsAab2gdiyj9tOVqmj9MAZjkkTIMXt8b6J5U97sKiuc/h+
	nOtRspxvaFZbnvX1+/K7U8mVM3xa95yVrt6ayIywh+hwBpXVhPC8kGqLHy0lJlQdjPQZswAsreG
	05mR0xA4XcTGJOj9Nk9A+yxO3cT8hClLnHAZQzQ==
X-Received: by 2002:a05:651c:1403:b0:3b0:2349:7e72 with SMTP id
 38308e7fff4ca-3b023497fd8mr4352561fa.1.1796610923488; Sun, 06 Dec 2026
 18:35:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-3-hanchuanhua802@gmail.com> <sashiko-outbox-251056@kernel.org>
In-Reply-To: <sashiko-outbox-251056@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:35:11 +0800
X-Gm-Features: Aa3M54re-Ra7396qWprsJN4DL7j35cg1CQVl_8XHZp5cynubTc4o8NrTUa0frIY
Message-ID: <CAD0eUrbB7P_vNcHrMyjV0B5pNZoE+9AcX-48uq88Oxsw6CKU3A@mail.gmail.com>
Subject: Re: [RFC PATCH 2/2] bpf: use try_lock_next_vma() in the task_vma iterator
To: sashiko-reviews@lists.linux.dev
Cc: Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can calling try_lock_next_vma() under rcu_read_lock() run synchronous
> __mmdrop() inside an RCU read-side critical section?

Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), which this series depends on, as the cover letter
says. That commit is in mm-hotfixes-unstable, but not yet in the tree
tested here.

> [Severity: Low]
> Does removing this check introduce a 32-bit wrap-around regression when
> data->next_addr exceeds ULONG_MAX?

Yes. On 32-bit, an addr above ULONG_MAX is truncated, and the new code
returns the VMAs above the truncated address.

--=20
Thanks,
Chuanhua
