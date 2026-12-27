Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370404;
	b=hkFgQYiCZo7KiTg0cZlwnkgATEPgIDoE5tdzkaEM+dwf592rI+2j3LhKeqZYgFPWf/RJ
	 lbiD8beJdeWfd8N+sacIDV/KwKQdm38EENrwAOBfZ3+uBBBNLVgaF2K1h3igXSQBZI/lw
	 bR4JdkvpA8cCMOBKdrUJ+hQpB/z0mk60f9AJPtAlhHfLBr4+MI8Zgvx1mqhh6RVArfSdP
	 Rl70lwJx2UDC68LV/I4UnHmhgUfqyjZiAq5G+FpohD/1NHUMJGmCzAdtPtZHzpniWPAWl
	 DSHw/35Fz9KHQsEwNYHzcptxyzxRzyMA444RzNTskeiLuW3JhMrbcZLuOQSmvJevJsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
	b=sZ/ayeisAdeRkkKWkirOJQ/ZFoNs2xmUNu0C0C6UBrPoW5NUTnETLaB5V5Mz2C/V6SCN
	 j5vQgKCcCG1s5/LWnYpvflMUNYxlf5zJat6raXKCseVdiLH0zIVFNJtg8+PKIaKxs5umq
	 zSaL1Tzrydr5oqULh4HjnxzPUv56C8Ajlix8Stn8lgYBqq4X8lU3Ha/TcvBXL/3xVb4VA
	 WsEVjlteoO1eLfPRz9d9AHDDfiqETrOhyRwiIYGbMn7X6Sw7elG1mh/jQGTH5PEVj5EyE
	 WPh+iVrJ3bXa8cb7cqc5+tonZV9C6Uq3Cd2nQlFSKxR9IDn45VC5I9bWSBSG3vgLBWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v81ZyEFe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F39606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 11:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v81ZyEFe
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c344338b16so39735781fa.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370402; cv=none;
        d=google.com; s=arc-20260327;
        b=cIQEXOE5AQNVmBE6UfYUJEVH6xxnMoE7QAs28qSJlikDW4Gl7ssCGwh+OrMeLzdMd7
         fJ2hvm0tgqHItwzCwTG1Pq3l6MLJCHnPUX5GzdNIUHjnesKaONN1qn+HY9DfIin2umZr
         kJGsI7bWws16St6BGCoEmZJ6YopuTYRJ184HOWofZN2+lG8JJ8VFleRvNjMeRmE8b8Lz
         1+evOxmET5mDsXYJCWJ7fga5siyxLWY9DGpZfs9C2aULBHHqpM4JUb7y1+u4cYIZHsiS
         mqj3e6sY1KFJatwT/lSxMWCljpNLqmOusq+MDjdxoVRQkjxVz0emr9lhQ1mwzCQ7+01/
         MtjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        fh=BlPML3uaBKdsqQxAmXnrqLTSAIzQXe5WryXnoYQRL40=;
        b=IlyrUOA9ez8HArWLOvH+AxHdgcfeDgXQtxU7Qr52jEd1jO8T0ob+tEEChaSHJH1p0H
         x7yBHEAMCntOUyrShSgfydWGFFuozPglv5g/PimBGDefNxKZlmA+g3ALHVD1C//6KkK4
         QYqsWLyILPPqWKo7KlldEsFno+t+tnj3nc9qu64BVg+9v92QR1BnwDrOBionjIAC8tRE
         9zTux3Nu5OQyWPIMAUhar6Z1RBVBJQC4iYHGK0otJLxNjNkitVevYgMlcJWa7EIpFbNJ
         MvT0vJR3V8BRMSXnWmhIuZb4UZ3yYv5UFGuszdwfdn0N/GYDU8OPwC1GlG3uNMMmMITu
         JVog==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370402; x=1798975202; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        b=v81ZyEFeYVAxy+P4cC1FCBDmrMI1rMTEk6FLGGZ0YFDBfXOU2lckNLC+Qyw7Xw6zAN
         NT7zvq2cX7S+qan/FR/So8PgUSmMhbzz9cbJGUBS7tqCh61//B4Y7CTRLBfSUXE+wwW0
         mC1eiUpCYBSbXhwmFO0N1dHUhaFYUE4oUCC5LEolDuTn3HF2OlwVnytw2sdaScSjH/zP
         FvGiZuIZyybCfCL/5w4BUYoJjCaC+T2FIGcJU0x/rrnA9cGHXon4kmc0D492ReIyQrF7
         JUJOR2X4Ayay6oUqRTQKWWZp6JZlWEM6u0yHXwjYeZLu+VA1TGBZn29Q1EN/+fl9PRSk
         gFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370402; x=1798975202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        b=Qh/jKSZ1ZLGsixkbSiRtP/+7e3qwnAnDJ4LncOb1nr7LmcH/xLzW1o06126qs2bbjU
         X4RRGMelxwYcAAhwD56k/+Rjmib5sw+2KNNMBi67ex4CLL/y8jucRhbpt+zdQ1r+OmNI
         O4dn9+g/mUAMkfGo05R/C2vqYtX1rRErH209rISs+6m8awmypL4lfAbz0BjV9qSuoN+u
         RzNb+TdrsfNAN/TmqkhdsDitL8PpqU2DWecpjxld0eucBOUglshsxtDAZGTslotb9S82
         P3eAdeyKyt+i4Ygz6MTxnk8VCS0hPDAlwdcxu7RQlCglgkzhVF+tl0bSAkU0OFmBG8Ta
         lh6Q==
X-Gm-Message-State: AB4q+uHwOIc2FXf0RjQDcEllAW2FiyMAsoSzb6bLZ8Vffby7symxQkdl
	pC28fbhVXkDP06uV+uZHgh2hLVktPo9lYasqY02GSg0KDdVohkVeNXD55V3aEpNMAm6IBWImgg7
	W6Khxe5xFChSPUx4MM7ZkO7Nd4RGJvfa57w==
X-Gm-Gg: AZFdTZf197CZOLzTfJwIynqNCVUclaVKAOwQ9Q+ded0elaOlRVdkRyDX3qKC3vQ6XD/
	s/QYo0esB7uTfPXv01Td6L3CFxqrvbeaW9cMT4JMv1FGxdDRES7rXj6Emk/3/pVz9w52P2SNGlo
	J+BnBWcZNtnKhUC7qp4YDRTeEr8mu9+FQs36tf87WNaaubcAY0BS/w69ytBLWFraFL3f5NBOXQR
	PLmlGSdpBfJZWYqCmOvcZiBnmZdfNptMUHhb34U6rymPBzRbgPG8LaEaMjBJUTXxDHhv5RIK3v1
	rksH43bGnmDC6rC7cJ8usRyQTLcgrRhTOj2RvJNB/JbAdHV6RfJslwZYCAYSlLMb9rJKrpgJEW9
	mOQ1Ohwx5fzaQNWK9mUFtvFOUnG3aE09IzDCoQkTfX0hU1BqfGCIGYsG5Aw==
X-Received: by 2002:a2e:bc1e:0:b0:3c7:c3ee:f199 with SMTP id
 38308e7fff4ca-3c7c3eef2e2mr8731211fa.7.1798370401926; Sun, 27 Dec 2026
 03:20:01 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283875@kernel.org>
In-Reply-To: <sashiko-outbox-283875@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:19:48 -0800
X-Gm-Features: Aa3M54oMBDGEEtGUnKkp2HxeGjIVgOhCl8_EhFX37vDNUUS3f1ksLUTKJN5iSN4
Message-ID: <CACpmpodZbMeXzUo5h9BkpCDX69s19q-s5t_jep=BJ=kne7bBYg@mail.gmail.com>
Subject: Re: [PATCH v8 03/10] mm: zswap: Store large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: zswap: drop or fix struct zswap_store_context in
>   zswap_store()
> --
>
> commit 88eb352381b6dc22b532ed96116f60ef055281be
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Store large folios in batches
>
> This commit replaces zswap_store_page() with zswap_store_pages() to store
> large folios in batches of up to 4 pages, and introduces struct
> zswap_store_context to hold store state across batches.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index b3d83b932caa4..87613267985b6 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -225,9 +230,17 @@ struct zswap_entry {
> >
> >  static_assert(MAX_NUMNODES <=3D S16_MAX);
> >
> > +struct zswap_store_context {
> > +     struct folio *folio;
> > +     unsigned long folio_start;
> > +     int nid;
> > +     u8 nr_pages;
> > +     struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> > +};
>
> [Severity: Low]
> As reported by Yosry Ahmed on v5 [1], can struct zswap_store_context be
> dropped?  The commit message says it caches batch-invariant state and
> keeps parameter lists concise, but it mixes two folio-wide fields
> (folio, nid) with three per-batch fields (folio_start, nr_pages, entries[=
]).
>
> Batch-invariant pool and objcg are still passed separately, giving
> zswap_store_pages() five parameters instead of four.  Declaring and
> zero-initializing zc at the top of zswap_store() also keeps the 56-byte
> struct live on the reclaim stack across shrink_memcg() writeback I/O.

Resolved, as suggested.


>
> [1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D3
