Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764258;
	b=drTsAvPxDuzcnezXqTmecJxqeoyM/vZCpCCMSeAeeQcSYhE11mkAO0X/u6FYRqXtUm1Q
	 sdrf3ggrzdocP+cNitdPGzvpIPzFdazVyYCcY/uCit9/VFuuCqjPiH1CAMFZpgzfn9d3v
	 dOp43Ti/h24dJf/dN7/0SP/Wl0kM/3NWZC9d9eTEZ0Hbk9AbXS13jN+X56yUN16b0KEnv
	 z8gk6xS6Q0UWo2KllpiplDzcqAy+Nh01LTOuNPAA/VpUCCl8PR1K61ph9p8DBaqwLR8v0
	 WRbG9gwyHmZQxS6LGrUz/ZoTPnixypcXyNvQd/AsWjiuBpCQ9cN14gbrO+AifZRdLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
	b=PhXnier/mWS2kMpp2TttCBslgG7DcGvJ4offxBHMEy0htX7ZE8sclYqSD71NP2s7CJW3
	 iRwHtLadUxj2IYxljed7/2TT0nCCKNHSFlytOl7hA/suc/y9Auyyo1BHHvWUXPa9HWRTL
	 X0NOiD+yy+UliszaxcOclsFGvC78nRgJKjYZH/VWzjZ1/RmGjGV8Vma2ZFlP/ArgKBcdM
	 DEi8eQTDRYFqAwKK0tQJzXfWimVV4VCzaXoejWMaaIaq3f6AIGnYVeb8Jz5Go8348+EF1
	 PBDlvnXshs2e8pjYsGHyY0rNrmMuOYeejk41I3DJ/PB2TxKXKd9n9UIWwsHAyszv8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oTkxhvG5;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F519606A33A
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 21:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F519606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oTkxhvG5
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b724a664ebso2953477b3.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 13:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764257; x=1797369057; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
        b=oTkxhvG59t650RltolbhJ+0LzaFoX65P+y097M4bCNIUrgwXyR5IEpamYQSNwfsWzK
         YJESY0CfuxUBldXq2SpD4BTYe2cM+jukcoFiZpR+7ZeCKVIzJiww2yycKaiqcVXI30sq
         rNNuwVzpyFYMcBDDKOp96HB67RC2Ve4D+PQwY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764257; x=1797369057;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
        b=n0kcIiXwARWrPYYEdpxDXFtYoGMaRufK1qRdPuDF9oFcJ5UJLWi+mWPIRmANggfoav
         1Y105QHsjDo7HI87Xr5CyuNpKAEU43e12wmLvfECK9l0s8ymcC1JPW93PqZAsXQeyDL8
         t5AagOx4VkB4qvR4qP5RX6gndmnugxXEyH+NQVyd1Bh7QaTEGS2bE3Pm3F+QXWwYB+CW
         82PyHXOaErYSs3GXmuv81Pcsqb5tldQJZH2Em+/KiJ/3DHLpp7g7lukr4W0nkb5Ro73o
         k8FJaM8NpR1mg5MhvC1WvzVQVTwTRdCni/UfC3aFra4jOGwpH9TjEwqfRex/hDoHvP7L
         kviA==
X-Gm-Message-State: AB4q+uFbdwNAt/w0yHv+3sPbOlv2xG/tqhQ2zDWXB/P117r2rTkWEnsT
	lHbm8NsnK9MegN/A3ymJUf5IH7cL1+Ce1/XLjE51U6ynFPJtenZRgp6J5lPFAbWcTHM=
X-Gm-Gg: AZFdTZelv3B40ch7VHZn9P28gk/1EAOgkED9uVTF5Dc9Z1apg/Oc0XFdzOMU6LaAILA
	QfQ3VrD7pPjPDnoCu0LMay1BNXS6hXvq00aTGzJh7heSDpNqVteeeQxkBJnVg808VZFo1UUJBAA
	w5kX3L1ryB6Vb2XAAkXG1HZdBLG4eY8tMalRCO29BXz8BGgWmNDdQXq70CIyxkpDzctF7Z+ZV7L
	LdO4CSb+ly6EbhYyfO354xqOrVpwmBK6kL9fn/y8WG02B5A5cKpxRl1aXm1RnHJcY0SJ2lTYGwq
	ZuSdmYdLoKq5+mC8+w5zxvQ8JAOYr/iyVK0xcLaibFU5slFWd6iPtZ4N+u/T1uhFtJPEV7lsQGg
	Ck0PcSRRy+gPpX+1+GNThnKufx/GziTmP1xoipdlP5eXY7SA2ZjzFjk8hmp96iw6EN91w9+m/M0
	nx79Ri2dZMxvjyft7Hzi+0UNvqOVdjEdVRqH64tiBZMJPSN29wp2TuMJHEpfkxp40XuIFoVz1OL
	xfGqa4ZDRdJt3KHycY1tK4pvCDVN5xxr4X36Bg0LEPIf8KndX0uxt4g+EGC8lkm1PoqEpFy7814
	WUH0x+OL+rGOllwrEKnrgu/GjdYud5HKPf6tZgcHO60iGXdO1pqC9x8wDmMtL7QaNkKFmSGPzgH
	ze9CY0vhRc/RoWPENQnKksValoTNRJRtAdYvRiUShKhG2dLG88QHS1Pp/LivRJ7rcAa/0gWRIee
	KTcE+axfBrOaLCtb5z1jbqBXBO0+ihs4wkUioxVUfNEgS/Pc35YGLs1+0/3Ghrwu/ZVsJ8YpXoZ
	3ipS8mLvYGw0Pk8tlZpZMLKB39XMZMj9NDV6+FC
X-Received: by 2002:a05:690c:6611:b0:8b3:b5f1:89b4 with SMTP id 00721157ae682-8b735aa01e7mr2066527b3.28.1796764257406;
        Tue, 08 Dec 2026 13:10:57 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm1228927b3.26.2026.12.08.13.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:56 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:53 -0500
From: Chris Down <chris@chrisdown.name>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Oscar Salvador <osalvador@suse.de>,
 Frank van der Linden <fvdl@google.com>, Tarun Sahu <tarunsahu@google.com>,
 Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
In-Reply-To: <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
 <sashiko-outbox-255195@kernel.org> <axd2FNBrnj0e2zS3@chrisdown.name>
 <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
Message-ID: <axhyXXPZeneAOmjR@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Muchun Song writes:
>Of course, I'm not entirely familiar with the KHO; I'm just sharing a piece
>of information based on what I know. The arm64 platform supports a 32M
>gigantic page. Because arm64 supports contiguous bits. I'm not sure if Sashiko
>is talking about the issue in this kind of scenario.

I am also not 100% familiar here, so I definitely appreciate the pointers
:-)

From my read with 4K pages CONT_PMD gives 32M gigantic pages, but the
hugetlb_cma area isn't aligned to those. arch_hugetlb_cma_order() on arm64
returns PUD order whenever pud_sect_supported(), which is just PAGE_SIZE ==
SZ_4K.

So then with 4K pages the area is reserved with 1G alignment and the 32M
pages are simply allocated from inside it later. And in that case the
retries only happen for that reservation, so they still step by 1G.

With 16K and 64K pages it uses CONT_PMD order instead, but there that's 1G
and 16G.

I would definitely appreciate hearing from anyone if I am off base here!
