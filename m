Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878450;
	b=TVJq2Q/4uLPRgLUahvhTPvxjjPgFG/Gwo24lV+qHzz9bPJ1OI2xYOjEKpy3XcWFRBXC3
	 p9T27DoZk1udjGEo314xlLodTgqrjoe9imj+bScPyj9EGM6NPWKMcKH0Eze6q/14ru2ur
	 hLB06KgcQr2BBCDu0v87sAGptwFqjcUIeEB7CsrNqcTKP+8I658WwQqmggDJOM4La93R0
	 YijQ+uCoaVRnOCzaPphpAr8FusepFOwZIapOpgLIEec266W+QRmvguduDRPqgbJqLOY2r
	 13cxDK4uGMubPptD0wlEFZElswbQGYUG+PvT+cxSqRZrnDu09UEEVw87f77VP8mHMkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
	b=cjsZqTJWwkyWcwg27PSY/KCnr3Gcadgkt6tjSaFHZJyNSjiednLaQcOEIkuqo1UEsuhQ
	 znLwLNO9c/Ds77JZJxGv4a4GQr5hK+mEtsOwLWlCZ4B1qvP+GMiLPJr3a9KAM3zmeZW4m
	 f5gQf9xFAQ02TlqihAhBlgoz6XqcdMlOKtVdQO8m32GPJfBd5BO+k1mTdx2sQSzB2Ig7o
	 KE5r19oAu3Ku4t5tvM5Tby+3PbmHCbVZpM4OFE4fW91jB+QsX0CfBAMh2S5ZkEZvgiyu4
	 gfddxgB9Ww7GQM6Ws8fs8fePpYd8INFKwJr/Qihhf4Z6e03BNjYqdZaC7TUgaw7FeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwUK2auJ;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B2B606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B2B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwUK2auJ
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so321636a91.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 20:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878449; x=1797483249; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=vwUK2auJbp0irLH2tyMCjenpbfBASqr9sAnANWWBLlTDUZXZ/OMsw/Rk+5Jat+5eWD
         sGkrcEXN1KTlICTP/Wkx5HTSOWbFmbiEbNxq0wxXIYoJrw/k1WrDbM0/8SbWuyPylfsP
         ZNXjia9InYACidNv3ciwEs2WdBZ2uxuIG24bCxBycQOg/BOHR2xkEoKszoGt5vlIb2Qk
         AO8aHbi/67WeRAKLrsN5SORzBHF4Ciiwy53dPLhfHU0Slus4dpXvvGY8QPfYEsSfBA6z
         oi1N25FJ9q3B+kCsf2AwJd7Weos6+dlQg+kErQ8M7CRbVTu6Y/n/orRS6dcBeKRpRJfp
         FE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878449; x=1797483249;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=eDYLxaK9DguHAf6PFXdHl0Q/Uyahc++tLVNnU20Ym0EmrWDgn9VRQT4Ixrhw1Wd5TQ
         9pKSmwEDw6qVI7IuO87mWT1VJQV1NR0WDhnvJAkaF+lXySmizNwdkRARuAkTpGF/rOZc
         WOG8KOF2kpF0Vd+I/Ia/4tVO0fKvS45oucHIlJ4ALAKaJEcdlqxGuskIyofRZxmhXmOc
         16d57DOKvbDK2qTFbSyH0ADvH9aur4c/d4AbDb70KdIRHG9cVtva46vNapj0QIRCbgdQ
         yewKR8nEVZjnJsoN5a3K2C3C7h1bkATdJGQOcMiF8i6MMoL/e8upYWtb8San+ZAr1bdT
         W2iQ==
X-Forwarded-Encrypted: i=1; AL+hErEZXxRGC4ZRMdhPFTPtYvto0f27JHq1zPgb5qQemm0V13vAeHpvOgKRZNPDghjXD/YkvbYD66y+JaqfaZnvmy0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGVYIL9KPpH663+i951b5EpeLxQRfEcJKbeH6CHpCWoicYtqtAh
	o+nUFmpcmIlICKrgwk/LiiB7BTBYe2J6bKb65p3UAFQvYNnvVSCffLHZ
X-Gm-Gg: AZFdTZcUsvgLr261INxV3uG3og3FFfRhTgQAhezxgeOunHxpsZAiyXOgrRe8/nYyRm4
	g8urbNkrXnT9pN2+WoHHeemz395Nr8ytHqNYr4+Pupg/akPxyIFH6M3x9b32JC9wnjkrTCkALEk
	xsdsInwcL8LDWmDGs8oJPstG+mZb6h3nEkQDcXRLThCKuOThV3VSqVdFtPQ2GYpIcq5s711F5U6
	RiMMLXDRUE1Mb9F2xRUmdspXxUB43Z+KhJiq11ZL9xOKv4pPjTfUEJB8wqaawRMwUSeUY7WUtlZ
	VcmPg7ltxA7LFwG1iiWVeT78c+vThJaDI0c3TWm03MmDou/78aUGx2GGzyRt8rnOgi/EiM7TdpO
	Ao9FLmflG1dAj/SP92F/Xm8uCGJb1wKelKhLkyOjNTGWASHqcFR62gsq9ggrF5D52e0W1g0VsFd
	qaQvmayLzFdpUrOW3CUdpK5aX4Ns0ir7ruKS9AWpN1lZm0GCyOU69Do0JxINBQAkLXpVnvWXwYk
	hqZypD/yMzjhOCOpxiXEqmVKtASLa7xwWE5ORaF0qa8VE8ngyMJzB6rA1CRItFONDpRilQ3yZZp
	o0hXZeuSjueQ7IR7sYU8FXcEF9GMVKdVJVlk2wnS5C/UDfmYb5QyD58QNmBpyqUPbFyqocF7nle
	qb4R7vYEaSqcmnBg3PzI61eljSXGr4PahRSpMuzdXDqtUtmycReWS6W1g0IFJohg=
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr4563855a91.54.1796878449039;
        Wed, 09 Dec 2026 20:54:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f99b243sm904074a91.4.2026.12.09.20.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:08 -0800 (PST)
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
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:50:30 +1100
Message-Id: <179687823067.2.17019287329055344427.b4-reply@b4>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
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
 sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
X-Mailer: b4 0.16.0

Hi Vlastimil,

On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:

> The "below its minimum" part was a kernel bug, not a normal state, right?

Right.

> Will it be still useful in practice now that the bug has been fixed?

I think so. Even when the count is right, it might be still handy to be
able to tell which file or private mapping is holding the reservation.

> Which I'd say makes it a better fit for drng contrib directory, as we
> discussed on v1?

That's the part I'm still unsure about... If only a handful of HugeTLB
developers would use it, IMHO maybe it won't be a good fit for drgn too.

> Yeah I don't think we add maintainers for single tool/ entries, sorry.

Ah, I added that entry because I'd seen one for another tool. Some
guidance on where these scripts belong and who maintains them would
help here I think.

Anyway I'll hold off on further changes from now on and I'll wait for 
your opinions to decide whether to drop the script...

Thanks,
Aveline Noir
