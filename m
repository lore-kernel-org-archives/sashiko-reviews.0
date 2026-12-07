Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651924;
	b=LAP7wJk+97uplz0HXe3HcS9Q5wf7HAYtW/UbvXYcNZGhzJelQ0/dPlk+F2fa9O6oO0g8
	 34KGbvfk4iorZ1njyFuaRwV2pakWl+Q13Bff0VbeSmW1hkYyvSEmxP7+wqk7SIuZ3B1L8
	 UiYDsu30aXfnCq/9plkjxKrJLyj+JokwA8Zql455yyw475R5JvLz+uIOgfWkmKpJmyJLh
	 mAhAlN5daypMEu53UR6xr41Iyv9p/ysLC2zqMHNJiXw86NfluvS5TZyLMsvMt8xAyDg7s
	 MF4VxWQuvCNkDz9r4SH9plWt5kqm9cPqFR8ZaVeJvoNhtvOjNozg2WtJ9WQBZh9jZiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
	b=MuMAKlCVMKf77by7rxUAAxmo++PqbOj0jS6GyBXAKYAy3+wBDY1WwxljzkzBAPqMcgbS
	 woDFXKa3JkX0/jKmMJo6vRbEJO7lTKVaZjXDj8KcEyspNoj8E+BNBZJ+vgWdk1nEHf9Sg
	 SRHt+mQZoq9EeAzNj49kQ5KZYoGFM6S180eDQ4IMpqWLleMVrzw/Paq2GFu6JdaiMIsFw
	 Q7USOKB0UQyees4snVs5oUc6DwHJtq9y1LmJI3AlDHd7scsu1QiBDmRhSplqEBnfXs0QL
	 yvMNgpJfWC2PUnVQkTfnxdnzonkB5EQqsdmd0z7dCQaPJ3dTmkKJupbavQhLkfcb+gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="S/eoGF6g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5B2606A333
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 13:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=S/eoGF6g
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso7063514a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 05:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651922; cv=none;
        d=google.com; s=arc-20260327;
        b=bczAK/u5VIeWzOsIigBg8E1qrINZwBibD1IUGFQXQLjT06yxNC2cFlXByiJA3Qyxkp
         IlUd3jk9A0yKtYamtaYqPtxrxc/Kr0lRjFDnwrm6qqEbZ2v4clLk368dA9QrrdQ7nJQy
         rI6kUqqVTWnHEZqaUHsXCXIEMf9+ALf+B073C+4+um1hs8zoZZToF5Eh+6E3B2xwsHKo
         /dePWIyVybHGyYqXGgv0J1G76pD9a1K6FxAJ6oZZHrlMWEbSe+Tj9f/oXXa0cCJVE350
         yBhb4PtGlbUL/wSaPSYmaLvbToA6/h6Z97BQ01R8f9Ri9nJiq+bWRlgIYwP5XLxl1Zyk
         UJBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
        fh=Si6J7aZSpytN8/EYrRjJiKUNQaMN86j+Ompq0+idjHg=;
        b=GimE/FtTOsBZ04OBmDmGrImcooM89NHEeCAUqAtU0F/bYftdZe/PH6NJv6GgvMwAx0
         Rkpa1TjB6aIFX8oBDBAcOnCdEJP3cbcMHlKStE8lr6tgTFIeEQg+MphohS2CAq9kB1hX
         WqNOFYrB+BXGRSvaeJosmlWsjMrHhDcFjyepBajpHahcEcjB9S9cubt70Kni3iaweg6f
         cA0HURqX61DaE/CgZM/zsy2+vIIxPW6tI3q2xXdp8nO722agGhVdMkGqTCYJ9qkIszw8
         +Pm3f0h/Zs+0AmeWLDvBhsmpPP3R5kNxdslR8RW8ZAYE0EhEKib8umhjbwiayC0aEfmE
         1wSg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796651922; x=1797256722; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
        b=S/eoGF6glamjeKG2udJG1C+YAogk5EJn8htkY7/jsJ/+Rv5HRuvZH1nedQWC4kXPRh
         l6Yow5Sw1XdecD410oV9C08V+TlOrAjWB6daNd3DC6yEM8kh1UqHfyJQvpJQmtkofzjT
         6RV63w4cE8n2WuQ0HHpAJ5YHVpUSW6ZMCrFn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651922; x=1797256722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
        b=NSprsa8i1ejku6or4mWRaCghuUI+Fn5FwHqU8GdflMa2SSFhaUTAl82Fwl/DTHVDuQ
         3c7xdsohiYPLiHLvWjWrQ/5H5nw3Ef/0q3XSbLOKaKB6yBS+K1+LdpJ38gH6c1Fdx/Uw
         WVMZ/xkmPZW2segxrpPUjnxSKsmg4QV49SCUCJiBo9ikzearRMybc06HCvOMJ+kQCorP
         S3B3jHosw+9wjQddduWNsljBn36AI31xT5J1OckrxR0yrfqrsPp+Gp0Bd3rb2gLoNXOM
         eIlTqYbF1qJnGJjo2v5wW4llwP/7e/QzM6O/I+ejKA8OgmJgD9yMn10pg61t7KBk5FGt
         HIoQ==
X-Gm-Message-State: AB4q+uG15hmPfHALqwRQspM6yaxOTGrXiQZEnOjwtQM0oFb+eWKxC6Z1
	CwwJ78XrjeKsucuy7YhKQYsSAikU2yp3c/OMq0ZaqhNqcKzcUABRj46VNnLNoJxZGx7l3Wf0YXo
	DKnRj2lPVYiD7nLvN5YPu3jfpE9Ecm5C+SwafJZM2jC/Rrk5+m6YUiyWjb2qo
X-Gm-Gg: AZFdTZdUxaDhU09pTW3xbAEiB+E9EW0o/QA2e5Qay3xYPUc5e1Tdl2UrQGqzfbSaRG2
	k2Ree+cUg4df8ya5XLvt9TFz39fVSxDWKLnbPiWtRetrthiUPEAvdHwTpKfOgsBkM4HYrut9m9D
	Ui4uyD7unJw9pAefDLhrAI8q1aebrixAHZjIIq4XGniH3EAhXQtmcEUpRx2/ZcuVeAKHHQTPYtX
	sGGpNtuWQMLpHInPMsITXgd5+vTgCAnYUy6M9Nx+lGOeJpGrbRIyr2U4Z6W/PVrQQPW16jllzRE
	ok1gxyz5463gpko2IF5OcUcbdhotmjUyP1y7mMdA6UczVP4OISYShvIDqP79INvQbgEmEuTD83G
	cyB29YxjZTWCaow7cz3vCRB6YeWnwRz5aos2H3+fFtF6AHFxm/2cuf/FNf2JKgv3abEOYZaRA05
	a62mNuHAtuAbZy7uxZhdE/ELTx8dWb2D/gwiFR7LhPiBLcn+VaV083BVCsdUoVPI6BycpefQGQX
	U2M
X-Received: by 2002:a05:6402:1596:b0:6b5:8c7c:d540 with SMTP id
 4fb4d7f45d1cf-6bcc0c63336mr5878182a12.13.1796651922072; Mon, 07 Dec 2026
 05:58:42 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207112652.2350490-1-piyus@iiitd.ac.in> <sashiko-outbox-253946@kernel.org>
In-Reply-To: <sashiko-outbox-253946@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 19:28:30 +0530
X-Gm-Features: Aa3M54rf2Cr_mP7Fn9HSGClx3riQfWDqkuKNHAwR4tAAIIhMO0SW3AuU3s-LZF0
Message-ID: <CADq=QSytH0KmxhcVYmMK6F1g1rmx1yaRutUvNAeiFHpWEj9Caw@mail.gmail.com>
Subject: Re: [PATCH v2] ext4: check a cached xattr block before comparing it
 for sharing
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We submitted another patch as suggested in the review.

https://lore.kernel.org/all/20261207135714.2574316-1-piyus@iiitd.ac.in/

Thanks,
Piyus

On Mon, Dec 7, 2026 at 5:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ext4_xattr_block_cache_find() fails setxattr on
>   corrupted cache entry
> --
>
> commit c57e19c1038f7f7c94c5c825cbdd28b2e08986c8
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> ext4: check a cached xattr block before comparing it for sharing
>
> This commit validates candidate xattr blocks returned by mbcache with
> ext4_xattr_check_block() before ext4_xattr_cmp() compares them, and marks
> newly written xattr blocks as verified.
>
> > diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> > index 277731c424a09..5de5fd687c4f0 100644
> > --- a/fs/ext4/xattr.c
> > +++ b/fs/ext4/xattr.c
>
> [ ... ]
>
> > @@ -3196,7 +3198,22 @@ ext4_xattr_block_cache_find(struct inode *inode,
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
> > +             if (error) {
> > +                     /* Do not offer this block for sharing again. */
> > +                     clear_bit(MBE_REUSABLE_B, &ce->e_flags);
> > +                     brelse(bh);
> > +                     mb_cache_entry_put(ea_block_cache, ce);
> > +                     return ERR_PTR(error);
> > +             }
>
> [Severity: Medium]
> Can returning ERR_PTR(error) here corrupt an unrelated healthy inode
> under errors=3Dcontinue?
>
> On an in-place update of an unshared xattr block, ext4_xattr_block_set()
> modifies and dirties bs->bh before calling ext4_xattr_block_cache_find().
> Returning an error here sends ext4_xattr_block_set() to cleanup: with
> bs->bh already dirty in the live transaction.
>
> With an ea_inode, cleanup: then drops ea_inode's refcount and frees its
> quota while the dirtied bs->bh already records ea_inode->i_ino on disk,
> leaving a dangling ea_inode reference.
>
> When !ext4_emergency_state(inode->i_sb), should this clear MBE_REUSABLE_B=
,
> call brelse(bh), and continue scanning with mb_cache_entry_find_next()
> (matching ext4_xattr_inode_cache_find()) instead of returning
> ERR_PTR(error)?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207112652.23=
50490-1-piyus@iiitd.ac.in?part=3D1
