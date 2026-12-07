Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642945;
	b=v3g1p4j0Vns9MP9PckB+OT5KGwaca+u+RMPIj6YuCkczNMuP8V0YlAnGRXprZxgXtlRG
	 qpUj5+6hlaouS0UJKKLezVBK9pECVpozyXri9aEVKN0eLi6haJ/qc6wVvkM6Kx8Bvh9N+
	 T5a13zrDwwYwM7XeYv72+aQSlS7ZRTWpWYGpgwYOAeGtIS9iP7QyNTsUyIWwIcyZsJ4+q
	 5TRXem/wX8hauk4fgaqBRERAV9hDtO6nr5Q0aqqt3BGIKmtyY+P6Fr9vtyO+8Lszl65Zb
	 LwBR2BDIVAZhj20eQeydlIZ+xgQuEmgK3PugjFvGGYdw1c4P0k7z18TIYM6KudHrgwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
	b=oM397r/2yKWQqvpM1BkVr+uQXqhrran09My4YCHJILw/40RC82CPVFiGSJrHSQ30cuKW
	 s6tzjppBiY3+eTO9Da/11SD/yzcqrs2bt4NZW/mk6+lVNmKol2TnRbcBf2tiYesPoyOy2
	 omMi5iGEjz2xSj8zyyR923sCwnZ424sJMhsUlfLHznJ6SRA6Hp6a8WEhZPL83DnCtrRGu
	 9Pdc1NvzZNzuhDzbVmJMsJ2ZBLyL72hfk/l8IESNCjT9UgnKBFlPZviRVCkLWfdgxvx8v
	 GWmmYdhR/fgr4qoopMT+lxgtzbQXm6C/ETAzM89gJNhwQNGFfKX0/d0V+Nu8EinESYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=cLK4fdCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FF7606A322
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 11:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=cLK4fdCV
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50aaad19fbso386649266b.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 03:29:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796642944; cv=none;
        d=google.com; s=arc-20260327;
        b=O6PQBKuvpk3gAQVKB1CGn1kvs/q02J2PyjXH9/jvTt/9TP3wmeUbPkSCdoXr/iRNSd
         7ogkF/kCZ2AJ8uAEF/UtgptKd5ydBkWLkGS4M+95HrzFhI3rCCAriBsB3TjGy/eXG1mx
         r6NyGDoAuY05lXK6IInmpZZQUfMwz/SFFDoFZOyHfIqC90X/1QVUxEH3vOTNA6n5LhwH
         ObB47i4Etw6kbq2nWEhEr259r0APkMjb/rrUEuMj8YVDG9Dw3yefGm+M8ARkfZD4vi+1
         N5jm87Bp+NH3GCH6FdV3oLry05WLfLnqzjeOp28aEvFs894TqNTiQZNTam2dfTSxHxK0
         Ovaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
        fh=xBw+xI1W0sqn8Te1aJKtlv6MH2BlJgMUqhOQaX+flAU=;
        b=ifCd4SZ+XCfskmQogeR42plEVbWsDZWTc5X2XYcxInXpOxkao4eezZtz1VYctuuEFz
         4bej8XXOwIOeFCJIFYksABPpOE2xSqqJ47EoHkro4lRvlJsEhwNyDipI4a242P3y+YhM
         RagFOKSzYzSZGaeeGCmNnaGSGFD5s8b6pao8UH9guTSbuxjnUwtm5t0+Oypsrdlgk6Dr
         7Kv2rSWetN3yPohqp07oFhqrqNX3sqsR+4YWakqaykqlkKd3H+TiUDhF4eGdQu50UR1C
         IWpIrXzAvwhSPTzjgVRcCFMTUAdqJo1g5yTumDUPCKFwN+cheDWfBbwcwc6Tp411JwZD
         hniA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796642944; x=1797247744; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
        b=cLK4fdCV4zIKEKFtuN0xAHD7ulCmXfqX/ah8Kz8kZrJzaIXw5fk5DfuzmtMMph9XTb
         EyJy19WkYuEbali/2XVoHxHVD6A6kalWPLjOPKD1nCU3yQf9x93j5UD2sF35KrGw3eKM
         lg5/n7tCEHKJ8y8XnUqOw3r8GUTtOE5EyWG1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642944; x=1797247744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
        b=xqBq7D2kCx6/94n3sCxlXkT6gSOB1ZPs481PaFDRG1u/lZt1gfa/a86dQsPN2q//d0
         An4hA1kIvmRY1ZB3toQGGI14ZTkTPF9p0jKoiIgfLgW4RVEbP5w2Alf1Q/kcAF+MPivn
         /HDYclYG2EzRLoqg4PREsyh5MQznx7Loaqktygbw54vb881PMWo1RbQ1i4LIUckjPT0x
         IHcDfk9Uq8jyJC8GnNJwgCHpYZWUnuG8QVDdrbZdGLk/6+VEK9htKC8UHhtLMtjFITec
         OvBYzQn9+8zSIssMas+qbLl9nNxoCIl2fyHk1rRoRxgiLe/G7DMRs2ggcqIdmB/KT/Qp
         ueOA==
X-Gm-Message-State: APuU4Z+480lbIhfdEq4gVXtMIaY829ZN2S8ZJSHOajNDyXLd2n5GoSHh
	wB7M4F+etcl6RIRBWXnbJv5DcU+ZILbViujdRCGr6uEOSpxMVx8JvYGfutahfa0I4fCnAptpUcy
	sXIOkbSiQ6V8yeq+kznmrQePHviZy2yU51YvgpSDy5CCJ1Ws/tgwK1pHWkWGc
X-Gm-Gg: AZFdTZesAFpU8gTeYmImtcLTDKnx4v0VMuXfhAlZaHdj4g3+CKlJfa0AeLvCYL4Nigu
	jWpH7KonLxAgIG+MEfIdRziXZBk/DURQu7eBcg/V8meUtiVL72MJ+hx+WuuwB2+WDIa8lt2MW0j
	iNv0UT4lxWKlBzspUmDmvCbOxz8Lnd9sBlYnuun+YJ3X5fv3FwK7ef0nfUTBKqmDo+YoLjMo+g8
	7LzuLDm+8QuMnoPbeSkug1+WgeMqClClm+Y6b+5tSIOATpfKooSc6J1H0TPNgBmaSRU1RSlY2RQ
	ZhN09D4ZYFHP/oOjwjK2ARwPSue6N+yuFrJ9fJ6QMFwnoaIbxUnFcEJiJxdVn5o9p2XSnLvTkLw
	b+p6QufigylvG8NkHLAfKjnnY4bID9mBrQrrNdK54GZVMsTP7WbCPkNxTQfzDm2qAZfXxr1DWqj
	GOf7DSmP55i+LKAjUVB6azwDxoZNO3uujoV0LB3PN+WvXUqpR/hXchPjo=
X-Received: by 2002:a17:907:961e:b0:c55:7046:e095 with SMTP id
 a640c23a62f3a-c557046e1f0mr5790366b.2.1796642943771; Mon, 07 Dec 2026
 03:29:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ext4-xattr-cache-cmp.20261206@iiitd.ac.in> <20261206183029.1771074-1-piyus@iiitd.ac.in>
 <sashiko-outbox-252735@kernel.org>
In-Reply-To: <sashiko-outbox-252735@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 16:58:52 +0530
X-Gm-Features: Aa3M54rJR4SrrKgzDSH8IJsWOAVGm2yYa11mU95WYuEN0scZw7BUQpAsSSSIAxo
Message-ID: <CADq=QSwKcxJVrMx5u+hyxDjmuCPVVnLsrg05zu4y7QCjK2gYeA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check a cached xattr block before comparing it for sharing
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Just submitted another patch:
https://lore.kernel.org/all/20261207112652.2350490-1-piyus@iiitd.ac.in/

On Mon, Dec 7, 2026 at 12:24=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] ext4: newly created xattr blocks omit set_buffer_verified()
> - [Low] ext4: ext4_xattr_block_cache_find() leaves corrupted mbcache
>   entry reusable
> --
>
> commit 44ff28bde766507eb1da04ff97f99ee77e0ca471
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> ext4: check a cached xattr block before comparing it for sharing
>
> This commit validates candidate xattr blocks returned from the mbcache
> with ext4_xattr_check_block() before ext4_xattr_cmp() inspects their
> contents, returning the validation error on failure.
>
> > diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> > index 277731c424a09..cd90595acb997 100644
> > --- a/fs/ext4/xattr.c
> > +++ b/fs/ext4/xattr.c
>
> [ ... ]
>
> > @@ -3196,7 +3197,20 @@ ext4_xattr_block_cache_find(struct inode *inode,
> >                                                (unsigned long)ce->e_val=
ue);
> >                       mb_cache_entry_put(ea_block_cache, ce);
> >                       return bh;
> > -             } else if (ext4_xattr_cmp(header, BHDR(bh)) =3D=3D 0) {
> > +             }
> > +             /*
> > +              * The mbcache entry outlives the buffer: if the buffer w=
as
> > +              * dropped since the block was checked, this is a fresh r=
ead
> > +              * that nothing has checked, and ext4_xattr_cmp() trusts =
the
> > +              * value offsets.
> > +              */
> > +             error =3D ext4_xattr_check_block(inode, bh);
>
> [Severity: Low]
> Will freshly created xattr blocks hit the buffer_verified() fast path
> here?
>
> When ext4_xattr_block_set() writes a new xattr block, it calls
> ext4_xattr_block_csum_set() and set_buffer_uptodate(new_bh) before
> inserting it into ea_block_cache, without calling set_buffer_verified().
>
> The first ext4_xattr_block_cache_find() lookup therefore takes
> lock_buffer(bh), recomputes the block checksum under metadata_csum, and
> rescans all entries.
>
> Calling set_buffer_verified(new_bh) alongside set_buffer_uptodate(new_bh)
> in ext4_xattr_block_set(), as ext4_ext_grow_indepth() does, would keep
> newly written resident blocks on the fast path.
>
> > +             if (error) {
> > +                     brelse(bh);
> > +                     mb_cache_entry_put(ea_block_cache, ce);
> > +                     return ERR_PTR(error);
> > +             }
>
> [Severity: Low]
> Should this clear MBE_REUSABLE_B on ce->e_flags before returning the
> error?
>
> On a filesystem mounted with errors=3Dcontinue, leaving MBE_REUSABLE_B se=
t
> keeps the corrupted entry reusable in ea_block_cache.  Even unlinking the
> inode that owns the corrupted block does not remove ce, because
> ext4_xattr_delete_inode() also fails ext4_xattr_check_block() first.
>
> Every later setxattr() on unrelated healthy inodes with the same h_hash
> will then hit this entry first in mb_cache_entry_find_first() and fail
> with -EFSCORRUPTED or -EFSBADCRC until memory pressure evicts ce or the
> filesystem is unmounted.
>
> Calling clear_bit(MBE_REUSABLE_B, &ce->e_flags) before
> mb_cache_entry_put(), as ext4_xattr_block_set() does, would let later
> lookups skip the corrupted entry.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206183029.17=
71074-1-piyus@iiitd.ac.in?part=3D1
