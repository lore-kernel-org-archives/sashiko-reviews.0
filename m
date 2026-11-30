Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796073438;
	b=CU4oWKHw/jj9hDjVAt1Qu89no1KvRS3hl0oTxZSePmGW3vMgF2lP4N/+s6dYu3FaI0BI
	 PjzTR98pFcxiybh7XPJTmWrNcs/lNje/x14pK91h/+P2keXhDrJO+74HS4Sl3Ybb2KvaD
	 7S6GP1IR6DzoMbHADu+9MFdW0WY7IQ4sopm15i8fMTj81Hghf4y2NvT0XFiV2gZ4S6CyK
	 DFLnbH6n0kKsFQH7fQJEqer3JFGqFRro3FngQqbpvX2dwURnQCL/El9NCHknXZhQDK1Al
	 pEq2dHBki2aTwr0UxazILHosIp2zOQzDJJTxtMMdxLp6armso8tDBSsHlLzSARWADuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
	b=dOFxxjDwhsWknA08b6VCRk/BvIj8gcYfZzqcHhzjkLNBFev7XZU7LFZyH31uHbPEx9qg
	 CRwm42IsrG4UnHiPcbz/NVJ5exJBXpG3BSuAGLKhu0gHlj8FTZfDPxhATXI7GkThd0PkZ
	 H0SCAEnW1YC8rStHYnLN1tvDl91sQjDDqj2/35kEFCJQoSKCJS+ZAzc9zP0M42CIYfT6/
	 v1Pd1zvrZ/lVSXi2+PIp8U0/4rNKQNU3P8gfgXl+QXhPjFPPgPygaDbi5SahnjxPG+FpE
	 Td1uAOhd0qNNDMxntHcfbGHQ0E46mqfeHz3KV3WikVAXZ3rlHYwJ9PnKo23VslALeRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BKLkr8MT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F28606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 21:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BKLkr8MT
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5118deebcfso1651742566b.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 13:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796073436; cv=none;
        d=google.com; s=arc-20260327;
        b=ECAvqaXTt1lDYVvaCnqgdluvSW/0/T5wvpWSgUx1qWmQhMsGtbHbwUsi0DM7zVGQbk
         ArYGVJDSteR9wrBUOo8b7Vm1GQUa/R8EgMltn5eb31HSF7dVUOsHfUvzuzqwG3hJUL0v
         UPk9URyJgXjTtKq9OF8RbJuKqZQOAfPQu7qaUaw8oIM7k/rfMoN5L+tU45Je8M9m6MKP
         6BxSZrIsDFsNF/nXFrVW4mL7mQZ23g8TOO9Xwt4EFQdf0IjH6WOinlZ/PA04+AyOMDiG
         SVT+JwYOXRIOk2547Hf2Co57IJ3SNX2sdh5Ak8IBukFwg3mtUvq5i+6ofHhxWLyPiiHg
         fB4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
        fh=yyWxi04RUo9+5b08HavMWN4XnnIHFhnk8gDcQpgpkr8=;
        b=Z7s6lQS6AJvTj0mag7Y7LDUejzuMcva1qLncWXW4RDMqheZn9yjGwt308upiAxqnEG
         6bK3h8UwJKnWTQ2NWlNJwjj2x98hdAeX1mRFz0N5Zm4s/o801tVHr2eV2SFK0bcPTe/c
         LISCM9psodPTn+u/bFMNhXoEMd/qxj1/AX4l7AYOgT6Gpqej6rlO6XYFVqdBHQCBJ1YQ
         /DGX1gijedH46HeUDFqqbf+l/1RWh0nsTRubZEIeWBbg7vHKe2J0hrbZ0OseyZognPAp
         Zi9X1Nan4JqB+qeSXVng8hGKx08zk8QgeVQxrZxV4H6W1stFUwPmbfQgI5P/IVHJBKLm
         VXHA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796073436; x=1796678236; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
        b=BKLkr8MTGrspWmYbgGqWqwr7GJjvuMdL+14O3Zgp+Gbn/i+JBaY8dx3P2QCj/tskul
         9KiU0lpI7SLB+SktMYqVhNJ9XjgVHlb0+d7OwBOueP7VmQHkn+hHjMxkEh9Gs4k9MemT
         STXuTG1JaX+stsR6Q0rDqgmN3voP0SLFK0+1CpKxGlXnUlsGBIHsrLTsCFLricdUOTIf
         kwpNzezdkL7FENs278pfR8v3O155hDwXx1VgdIyYHvgS5mSh3Yfq3V0fLtn4A/lspzQt
         W49f4YddmoWHbBWes1oXghwxArkn9wqd5rElzYpQVStlXDBiHWOoWwf2Vg4uY8HIKgoR
         Fgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073436; x=1796678236;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
        b=HC8HgzN/tE34n1BsDcR15sc9EfyPIp/op9qJcs/Mi6zXsbOiG1cpJHGUb+QctsQktg
         QB72Pu6T2eCisoSebBZ4JM4EepH/J3Ppn+1wTaZF4OBB9BT6Yl52p7dZYHUqaBcx2x2M
         zbcne7XRDgeada+M/jfdiew3ilxBRW8jIttb5C8fsDgOS95j01QJcmM86x8KGPxw8ynW
         fFWHzepSvq6IgbKsb3KeMPqqriLcgZIP7PuUeECWwCn4TTLBWAu+1zho1Ocq6/JJKuPr
         S2egwV1jLh4vWNwkOcoTwo3/eRL+ySZyALIKIVNj8WSWuhkYmYMjG+VhFc5bgKP1kMXd
         oHaw==
X-Gm-Message-State: APuU4Z+1KXgiQpeVUFNRNeJaJBtPHqUg4oAsG3Qz/b2z15RhMY8cUoZa
	prZYRQpPIDK86Aflz6106FkghyhbYx5ub9KZxM+FuO42nkxcDwvyTC+gRjFlm79OsEh+BtKmLk+
	1scylubk4abHxmtB6noqOZRFiXxbv1CNq62L9+ayY
X-Gm-Gg: AZFdTZdVxWZ858QZRAZ2L2WuFjT5DYddLEg1hUtyOKqoxwjfiXj0lkLv200hTdBEbNl
	ZaQGvrB0hTETgiRbrfH1olE9cfp96SdDIQ4kcPwi8lKUGxynVxTCiSG/AkOUzEXT1rSnB+Iw0S3
	ViD7MLF/S7pFncEZdegnj9iK1LAG3+sy23wWNKtLkARVraWiM+yEhjY8oAvIlJR6tdILBGeUa+y
	9SOuqG7D2tKkFVCmfrPzOqw5fa7gizaIrsyr9Xql46xOBtPFqZZUSQ917s/HUsrlU3h9YNE476t
	ovzG/3bbqeITdlM4rKxpbzA81WkoGBQTh9H7pGWDwHcpRTb4uxZCtC2bLI/PGddtnbJ2rY3cNqA
	JHHEkZox2WkES2GQpaKCFGACC16JkXF8lHOlx5txmqu2tiUbF/pZ/u//HOWZf7tMiG9zJCmoh4s
	qaEhTayolIzo5bqxfcw66uFuA7s8vHZol/koNqdB9xcs9Q7YpcxbLTUJvAh0g/D/NAGrThHJ71c
	Sk5gHeYmg==
X-Received: by 2002:a17:906:4194:20b0:c4d:31ad:f641 with SMTP id
 a640c23a62f3a-c513a47d3e3mr2185539766b.3.1796073436149; Mon, 30 Nov 2026
 13:17:16 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122184453.2668189-1-jthoughton@google.com>
 <20261122184453.2668189-17-jthoughton@google.com> <sashiko-outbox-228645@kernel.org>
 <CADrL8HWNAByKifcNgre_YAX3M+bwAW0BgMrfPmWHubOEs+AfDQ@mail.gmail.com>
 <5028917F-EFF3-488C-903E-9E19E5DDA3D1@linux.dev> <CADrL8HXtwnZ4P7E4OhMKs03b2zgzfxnmAHMw4mknjivAk+FVKQ@mail.gmail.com>
 <F29037A6-A177-4DFD-9864-285E9566D7B8@linux.dev>
In-Reply-To: <F29037A6-A177-4DFD-9864-285E9566D7B8@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 30 Nov 2026 16:16:38 -0500
X-Gm-Features: Aa3M54qYHLKX2u97097iO6paH5pB2nFXyT7pnbt194sSF0CGttUL-nZlU7qIXvY
Message-ID: <CADrL8HUcU-mY_d=5Rdp7D5_3AAKScUBkd2+6kGN9UJ8txt_=jg@mail.gmail.com>
Subject: Re: [PATCH v3 16/19 DO-NOT-MERGE] arm64: Implement
 try_populate_vmemmap_pmd using AF trick
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Will Deacon <will@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, David Hildenbrand <david@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Nanyong Sun <sunnanyong@huawei.com>, 
	Yu Zhao <yuzhao@google.com>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 8:47=E2=80=AFPM Muchun Song <muchun.song@linux.dev>=
 wrote:
> I'm just wondering: once we merge the deterministic patches, would it be
> better to submit the second half separately as an RFC series?

Yes, and I'll probably need to do that. For v4, I'll still post them
together, but I'll switch out the "DO-NOT-MERGE" tag with "RFC",
that's more appropriate I think.

I want to include the last 5 patches because I don't have any BBML3
hardware, so I kind of need those patches to properly test the series.
I could always just drop the BBML3 requirement locally and hope
nothing breaks; I did that before, and it seemed to work. But I'd
rather just include the patches.

>
> I'm not an ARM expert, so until I'm certain this behavior is correct, I
> won't review this part of the series.

That's fine, thanks Muchun. :)
