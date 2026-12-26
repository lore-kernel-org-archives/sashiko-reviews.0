Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326447;
	b=4n0BrjXdeoHaq03V4Ip16woHBwrxgAt9nD3im+iGbmIzXalTmWSDvnjMtaQqwDrpi3du
	 Q7PqQqg6y9P0jAu9ob5R5gcpf6EjsY374Y6/bTH9k0c+AMOwjpY4aobH2jCZ0+V1sL+/U
	 N10hpNPkJoIxAVfG8S2Gp6c0uwwcfOxsLnaP7QpGddk5oSzMp2h1lnLI0PTJXCNrd8ZQ3
	 vfp1U9nSnrDD4mJJOgy0zB71FjY6rIz+L0lHaZs+rFPCdHoTqXcr0o8epAkogxcKejZXK
	 IgQpbyaE+t3OR3DaYeTtm6aUwD0yIpiq75JkEU3qMeN2hM4eKzd0cT3El8EHfAGII3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kyJyjfUM4CQTwyFY12ZVk+MPCi+72vtLFQ6AZwUBZa4=;
	b=C184Affq2G5TzIHUJPglfvw5F8lGBKtWVCiOn7B5xsr5p+p/IsW0SMU8q73W/hETILH0
	 zNvSzYS+0Ssp8PJE+FsjjtrNLwDyQHJg5g6EJxXlaoFUc7p+m+XTVcWe3vYR7v8RnNLxZ
	 SV20n0Z5t+jk5bodXimjCVujsY6nNEK7jJofja8AwIxT5tDFN95z4pk8odbGg4wa1KKFC
	 /jp0jYbfmZw6g9rLHH1WJSaullKFUNbB4Jy8jH5Vau+P4tNmew+9JGr96Qd5wmXDiNc9w
	 wZEVOUMAzrbDxtIJQ/xVJvn6D5no3MNQ9/R8Z13dmsj1hxF34v3Q28r0I4Ienc5iZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=PbeA+vGH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D68606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=PbeA+vGH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso33623645e9.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326445; x=1798931245; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyJyjfUM4CQTwyFY12ZVk+MPCi+72vtLFQ6AZwUBZa4=;
        b=PbeA+vGHgqrwJxKyp3OjEEaLTQky46eVp9XgWFAMLTn0psWPyi/BCd8ZfUzJIOvcBr
         PdyBX8GkMo7EVZIdwOxE0dwu2H9WSAa21UMpa41MrZ0LCOICt0g6VcZqSIdOmVSti8Kr
         E+hwiKA+/Ykxb/NIl9TEzAyjdjzyfgGzUxrYdyCFGt8JUElDF382SwThm3fhlC0tYYO6
         H8D9owHhD0U15p702m8M8AAUzXsREQawNzkrqK+i6C1Ehcc9Y1zAcF0gPUKNRKO6Bb9z
         iRboMMMUwtK0/fRVnPQwAh1C++HAqUEmrCutfkAlDtBaVCFa9BsL9Yow//NtRweWc4cW
         Bf8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326445; x=1798931245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyJyjfUM4CQTwyFY12ZVk+MPCi+72vtLFQ6AZwUBZa4=;
        b=jxu+Tvwl7FN9npV8YRJOoHolam/Mt4sWvrLCcxg+Inz0kDpcK3Di3g9U5KwpKPYsNE
         eGBQ6w3qOKurKyc4Uupwb3fl0xDmovRNMLqvIF2wsj4XVr4fOUgZSJM+VFZ476rJHl/G
         ugmT3S7k5e0DyABVQopoXtVBx+Fgsjeg052En0bDuFrCz1+CdysGOO7SMApzXQ57Ii+P
         TBeJZpPaHA/prRZ+/aOltHMpDL1O05Rnlu4s4x/nzSdH+F2QIC24eFCyP0ywq9kAtMcR
         YPFF99By1yPDcWVxQTWbnca/U4m53bCD4Rt/4o03yn1L43sHg+EtoDTYrZ8NyV3tE+QH
         Hn0A==
X-Gm-Message-State: AB4q+uEkazag2janbseeEOZjjfHhQg2c7ax6+2K5lDRkCb4yIYAvUl/J
	qsnKlSCdNI6FrIGsco3JekVwlw3rjxjZ793wW32o2dHDB9A8zMdQovm16S614Lh/JL4iM/IVtNv
	2w7NrfrMYm+g=
X-Gm-Gg: AZFdTZfnew4FYcU7FRPN/iTSDnJ2xQXS25WkrQDUVOZOGbo6X7LStLlMhPlXh/HhcP2
	ULx/dfB3/2cbinv6ILk51c+vcMA21HBlTEzrKJwsbvTRaSJpe7zBQbtF5MqPtJwN8FEOCWt6HY8
	FaGsoIvQc+rXDVTJ4V1+3gbBoVA2PuKtjDpj8AH6lZ23hQpX/DL6lzs8Fc8l4qxlnRgYm2cqrKU
	jaGdh81FMt30Tjiu3tbufVs5EBCluWOs9I0luUAh+nCxiq9T2YHY+RuXHTwOF9sIN00q/peJbnI
	1ZHm0OGxyBWb55Qb+GaMYoqk5oulmLV70KM5nzQVZiRQdrEd6ldRwffR0ikZ7Vs1X2ulg5wYzjD
	/iuq86GUmcTq4LaWo5NORAtzQl3Gmg8+7h9O1sCDYktYBIpqAq5vHCIPZ8L4UE7eRJia7Uo3U2+
	DWXu2F6TIjRThx3+HFa3QIOS4LRJ5AVYRCuEj+6tX3RkIcrhGsWAR+D8Vac2Vc2Y9fblWwzWCII
	gJeFXmYpNU2N3F3IbUCNn/bAdV7asl4dcdTuVydhX3Rcew9OHon9R5+gHQJedZbP+sIt5830vH3
	Id6W9b93HGLlUwCGjBmXDiiNjMFroXDbOnaag0WjUmJt67iIDmQ0jo6aX1S1hdsri1iuwoC16LE
	tsGYDlcl6vnyx6V6eOCGAiyymAJhPrtHOGz/X5360QIjzWn/eUn5biJK/onkaYNtS3OPB6KfZah
	GE2Y5boCMAUrvFJh2r+20qxoWWMy86XWxjU25cv3MdJ80a7qHL7AwAcI10ymuxKqRIS1nhZzCt+
	trhwQcvstH8IpzQMs1HQb8JjTqpHokLhJRzm7XcgJ7L0wvY
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr242984895e9.29.1798326445477;
        Sat, 26 Dec 2026 15:07:25 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm598951645e9.5.2026.12.26.15.07.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:25 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Sun, 27 Dec 2026 00:07:23 +0100
Message-ID: <20261226230723.42014-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288989@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-16-sebastian@sebastiandrazsky.com> <sashiko-outbox-288989@kernel.org>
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

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Do equations actually bound the size of a call without CAP_PERFMON when
> Spectre v1 mitigations are active?

They bound the size itself, but not its sum with an offset. You are right
that bpf_equations_max_sum() returns no bound then, as in bpf-next. But
max_size is the upper bound of the register, and the equations lower that
one too. With __u16 a, len and n and a map value buf of 64 bytes, this loads
without CAP_PERFMON and CAP_SYS_ADMIN:

	if (a + len > 64)
		return 0;
	bpf_csum_diff(buf, len, 0, 0, 0);

and this is refused:

	if (n > 32)
		return 0;
	bpf_csum_diff(buf + n, 64 - n, 0, 0, 0);

The sentence does not say that. In v3 it will be:

	Without ``CAP_PERFMON`` the equations still bound numbers, so also
	the size of a call. But then, unless the mitigations are off, they do
	not bound the offset of a pointer or the sum of an offset and a size,
	and they prove no access to a packet: the cpu can go on behind a jump
	that it guessed wrong.

> Can widen_pkt_jmp32() (from commit "bpf: Compare packet pointers with a
> 64-bit jump") widen a BPF_JMP32 in place without re-verifying a
> speculative path that already passed through it under 32-bit semantics?

Yes, and v3 will repeat the pass then. In v2 the barrier in front of such a
bpf_csum_diff() can be missing. bpf-next has none there either if one jump
bounds the size. See my answer to the review of patch 3.
