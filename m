Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796179250;
	b=kOKiSkr8Yo8HDt37hNErTEK7UO6mZH0M2bNWuFL3tJLKJbRAZUIzxHPoNZjQvwbnUN/X
	 tEhU0w5Z+sX11vPXK/t1Y30QSy2ifYp4HQk5hedzKFp3DnLttN8RGAPS0J9eqYMB7l1N9
	 6UU9Tr1Ab4xMVnPhqFPjqSQxIVHykGkqZXZ1eKm/1CmYZfYaOmLXohHW2/XsagT6TJ5OB
	 8dkXegYj88HQfzgHyWhouSnMPtwLMWA+OJ5J4pOD5qdOhoGQcoiNoOt99w1a7EiYD8bzn
	 6XaOVQaNH6kQS/H/jCmna6kltYBheCLtDck6l2Lz02UNyjCzkRG0L6yQFZRNGIkG9kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
	b=p/PK229q5vpiS15W8MfoN5JQOlBJHSWO3rD6onSVuzYKxLwDERHBipOcYW5X3ncD+POG
	 KP25YSXQD3QMZbAQSeOvMLk2nodvm+bFisvuojJ2keqikdUz+M0WzMaNMKbKMovj6vOEh
	 V/FbVNcNKetvKoBxm5fn9b0scXKtHgKekHiuKc1j+nW559ivrVez0jxFnsCa+h4OJhZJJ
	 JUeipcxaHvxKACqy1RlXKvERnAMKJfBahUeFNoBXtj5ueGuzTeFepu1VtpwZcncDTH9MT
	 cH0hb+QePSxGFrNmal0uH7tCTKgKAG/2Nq/5XnfEaH81MZWaY/+zrA4/viqGJNDa5gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DHLTwk;
	arc=fail smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D7D606A689
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 02:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D7D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DHLTwk
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48e94879f02so4048226fac.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 18:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796179248; cv=none;
        d=google.com; s=arc-20260327;
        b=iBYIw/uIjP5PcM+VbKY7snTOWe4SA6cOTc553ngnPVt92A5/tGYwX/9PhRtOSpvnsM
         MTouQiejDPvXcGfgph1tszsTzvDjmTSikU12fcwERrP1KUJdCkRSQy4jaihTaCIrr2Yi
         D/P0p85MOdmWVeVwgVYGMhVVz+szkiUU0yyMo+5MCJuq/dTEmbPfbyGAPnuIMo08gPdC
         qEC1SMUMoum+ybW5e69uG7zUCemJ08L6pTOafv9xj+LjzwnrvOzn+SZ63R/mwRSY79nR
         xXuNQgbqKS/dWM4ZLDkZiql6lTs8vVyPsShc8rUlXL9jR0cf687fwIUFCWDZuzZHiobQ
         bJfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
        fh=WEDxEI5lRczomoYTW1k15JZ7l1gEK2ne42mWkzyUa+A=;
        b=eh60Wm4d+tXSmApQpnIbYRohvEcYLsAu4OIDdqMIXTuBary4oqxtB+I8u3M7NffujR
         m2vDtHVSh0y2Jd8Y6rh3edZGPe52V9BpmV626s3VJp4DqRa//ba/sBTOXMuPC9HNP3HM
         W2A5/srd+k/ybzqZsZ1hijSDhdtCqRH52oVkeyUVpdw2XGr8rZO6spwMkqO24Lq+WFio
         q9B9PaQGKEs5WkcGKPh//U1l5fmCcpdGdqHMkQBQ8zbMUJMkwvhyoHIFzQSYyUy4HBvm
         Ahj7dtAXuZ97RZ++VyHbeNSkZC289BmW7T1wUXjb70ywVjd45cFAgVV2aojAr59HJDWw
         9Llg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179248; x=1796784048; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
        b=M1DHLTwkRqFNs28xIitCWSs52AXNErn3/mfGHNDoB6OTwH/MqgvEciTGobg5P55jwZ
         znMxoWiM/7pC9F4XPXMnMP6E9AOFyvTvs+G61yX6T1vIIS+ydsBcDGcJZtYWuouP261F
         G9D77OlUO8ZtOdzNFOvJPcbGeGN1AynR9/FGrnmbJETDuEzRHHS6nfl7ResdXhyGR9aD
         rEa2dPNoBWwiKuHkQs4+f0KUasQYrBN3qDhN+TNXR74pSeTVkt4PBG9MGUAjwHsqb2Hk
         hrkL5OXe/63rp3DHZNXXaqLhQrzXR8n6FVatkHKOqFVMp1qQh3k695XRZSa+ZuqJh4eE
         tHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179248; x=1796784048;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
        b=uDKm9Wr1D2OUf6koQ9eMCPIBXzLWhgDtMrvxuklMz5W2+UaGYzQFTO2jPMJCbaZ7Tg
         MSVvbxbt74qs7wX0keQZ87A//X0oo8dhdYq+agsyzhles1s7DmxJlrJV2vUxeY0N+LGx
         go+TPRQLY6CNig3Rfgjx0qqrjG51VD89hAWNTA2gLESvG9bvFk68BJsz++ByE3prQtEu
         CMMDC7Cmxs/PJ4BZYX89/zpbrTVcaJ4vHtSr9ECT7kq6OfeeS6ELlMAGV8mXWw0swG6F
         qHRL79Uu2OuneueY+Bki/mkK/eTewsHvyM9qprr8srv1URbEZ6T+CKGoP8bB8KyV5NYB
         m4VA==
X-Gm-Message-State: APuU4Z8N97a7K6XieLPsBCeHKG9c4uMoztaytaquC85aGCDU7+s+Cg58
	wqw7DTE23TSlgytda+8ZLHEVeZ809+j1lc2Z0W7wvBx4zPmFQU68ject4j1LY4psaIe/nzEohOV
	xWF0rWE3iMbZKxxblE92LE5b4xhRCtNYse5jUUQa9jw==
X-Gm-Gg: AZFdTZcezh7meoQRVoqNtQnbfPEcNV+oAS68sOpjoBoYbmJ5fPLc1t2vCFnGo/ov4hQ
	WBe99KskgClWDkcbFDQOWiFyBsqa0fWYrEeKlsc15LHRbALyPsBG62hcP2YgHHpjlDnD1hkhLJ/
	u9SudCG0GITvzlgWLRowiBKbX3yi2Wjx0su4ZirOvxmsThwpDmNIFebPq+FTeJP0wFfYoKIo01C
	ahdUgUgVvgOmv5lWqE4EBGizTlQWsSvsI8EWIIQ0VVd2EdBPhCALGnUjy2zn25xF6cngMR4zl0c
	T7El8DrTku38o1JTiBbvr+XD3YYitUKM0/Ogd6aHgRa8UBnMM71UKfgHRob2kSbbH30qsQCPDl3
	iTsuBgqe8NrkavSE87pgUpzPVVWUA6n5XRdy8I5AtPYE/8WrAGUCVVsLVxrESdlnTaLpV2T3B5z
	GvcJ/Xrpqd7bLvSDD0+OuHUjrwrcjzAh37NIHmDcKwHPCaP5uw9MI+26UhijCII46vzh8GFpI/s
	erHKelhRPYhJtNmqXTHyRic8x2uAY2x/VI=
X-Received: by 2002:a05:6808:c236:b0:568:39f2:1254 with SMTP id
 5614622812f47-57a0b6512b7mr39311563b6e.47.1796179248596; Tue, 01 Dec 2026
 18:40:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201072532.68398-1-yupeng0921@gmail.com> <20261201072532.68398-3-yupeng0921@gmail.com>
 <sashiko-outbox-242797@kernel.org>
In-Reply-To: <sashiko-outbox-242797@kernel.org>
From: peng yu <yupeng0921@gmail.com>
Date: Tue, 1 Dec 2026 18:40:37 -0800
X-Gm-Features: Aa3M54pAXoFhUY6nGhscEYU5i4Ydkdtb3l5ev-idGzvEsHaSp9pI90Z3X2L-Gn4
Message-ID: <CAG3TDc1n48h-uh4E9hEATaeSgV+dzc_ZLA-LrZZGH+4q15bLqQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] dm thin: add wait_for_commit pool feature
To: sashiko-reviews@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Joe Thornber <ejt@redhat.com>, 
	dm-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:52=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dm thin: unreachable aborted-changes check in
>   complete_discard_mapping()
> --
>
> commit 6186cc8a4374967ef907958ccb4e31311f078113
> Author: Peng Yu <yupeng0921@gmail.com>
>
> dm thin: add wait_for_commit pool feature
>
> This commit adds the wait_for_commit pool feature so that writes and
> discards on thin devices with uncommitted metadata changes only complete
> after the metadata transaction is committed.
>
> > diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
> > index e695fc356c4dc..6485c19506e4d 100644
> > --- a/drivers/md/dm-thin.c
> > +++ b/drivers/md/dm-thin.c
> [ ... ]
> > @@ -1065,6 +1085,40 @@ static void process_prepared_discard_success(str=
uct dm_thin_new_mapping *m)
> >       free_discard_mapping(m);
> >  }
> >
> > +/*
> > + * The metadata work of the discard is done.  With the wait_for_commit
> > + * feature the discard is completed, and its cell released, only after=
 the
> > + * commit: until then no other IO to the range may see the discard.
> > + */
> > +static void complete_discard_mapping(struct dm_thin_new_mapping *m)
> > +{
> > +     struct thin_c *tc =3D m->tc;
> > +     struct pool *pool =3D tc->pool;
> > +
> > +     if (!pool->pf.wait_for_commit ||
> > +         !dm_thin_changed_this_transaction(tc->td)) {
> > +             process_prepared_discard_success(m);
> > +             return;
> > +     }
> > +
> > +     /*
> > +      * As for a FUA write: fail the discard if earlier changes to the
> > +      * metadata could not be committed.
> > +      */
> > +     if (dm_thin_aborted_changes(tc->td)) {
> > +             process_prepared_discard_fail(m);
> > +             return;
> > +     }
>
> [Severity: Medium]
> Can dm_thin_aborted_changes(tc->td) ever be reached here when true, or do
> discards instead complete with success after an aborted transaction?
>
> td->aborted_with_changes is only set by dm_pool_abort_metadata() via
> metadata_operation_failed() -> abort_transaction(), which immediately
> switches the pool to PM_READ_ONLY:
>
> drivers/md/dm-thin.c:set_pool_mode() {
>     ...
>         case PM_OUT_OF_METADATA_SPACE:
>         case PM_READ_ONLY:
>                 dm_pool_metadata_read_only(pool->pmd);
>                 pool->process_bio =3D process_bio_read_only;
>                 pool->process_discard =3D process_bio_success;
>                 pool->process_cell =3D process_cell_read_only;
>                 pool->process_discard_cell =3D process_cell_success;
>                 pool->process_prepared_mapping =3D process_prepared_mappi=
ng_fail;
>                 pool->process_prepared_discard =3D process_prepared_disca=
rd_success;
>     ...
> }
>
> Because complete_discard_mapping() is only called after
> dm_thin_remove_range() or dm_pool_dec_data_range() succeeds, and both fai=
l
> once the metadata block manager is marked read-only, this check is dead
> code.  Meanwhile, any discards processed in PM_READ_ONLY or
> PM_OUT_OF_METADATA_SPACE mode are completed with BLK_STS_OK by
> process_bio_success(), process_cell_success(), and
> process_prepared_discard_success(), even when wait_for_commit is enabled
> and their mapping removals were never committed.

Per my understanding, the check is not dead code. It might be true when a u=
ser
sends a pool message.
If a discard is processed in PM_READ_ONLY or
PM_OUT_OF_METADATA_SPACE mode, the metadata is in read only mode, so
we don't need to worry about the uncommitted mappings.
So I think they are not problems.


> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201072532.68=
398-1-yupeng0921@gmail.com?part=3D2
