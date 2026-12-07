Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627981;
	b=eXrljxfUzttK5ItkFfJN1o/PzIxdWEmRqFmi3LoGXdj1SbWmhP2WUCLK8tUPJyyDwgSY
	 cz6489oheBw2+5Bts0FLaNMOxJXmvVa6REE6CQuBGr92M6sciY1xUT18XpRq/7aPww+A9
	 gS+yaWO1xqKabKxW1EmTfo65Vlt3pFpXsL6EG+RQROrTn5kpeN2jzY7zeSPJmezCndgbZ
	 deyHsfn4begeonh94CD57D14ehFvFnK6wWYCWtEooRXn4aLd05fWhoXhmVLrYR3t8CND9
	 4zcv4Y/EFZHgtu29fT3jBxhsNpoz07mQdunY/uOshOMM0oESNsnXCeZas97hR0AV6JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
	b=qJKiGPpAR+xunYX71yEdTXfUVYZRAfUC38M0VxkIbQcdywLwFfSvLAdcDnh2sV1OChJ+
	 Up3lq1fEciSsghlVU/L5VW4e8/ngCgzJq+MT57rYIJ1PsZmRprKRa1g+BrTekDfulUu40
	 O3VLITMCebJMn5lOQir2sknaKMn2LOnA4vyqLIfHqQdsYtwTdpgAQ9wQi2azNsHq42X7m
	 ltcb1RfiHU0DB+RpNoqdhGYXOZJlLQG/Bu4/TzEJVwgFvZtO3RhxPm7rej7+axNHZvwId
	 Q6XCs40jCTNt9dpy4YwS4pAMTUxICr0QSCyr6SBxepsqDsUgSbIo1Fr/FK7brsg5ntA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eA7Yt/d8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D70B606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D70B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eA7Yt/d8
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86210f31496so1944806a34.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 23:19:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627980; cv=none;
        d=google.com; s=arc-20260327;
        b=hrAi34nGDe+T+lOdNedZBsKs8J1j6a2yI1sDyVtKEOm3ZTlzAsyduvVBh3dz4N0y7a
         V0Cm2CJ72T+SiXzsVRjtKja/XS+5JYjHJUuoeguFUDzcYW5g5YXR2DZuAh6wmrmigAJ+
         zp1p70Tu+mbpna69NE8D71rIxTF/uSEmIrjW132UhBQJRAzbLhbQc8G1QmkulsRt3tVm
         b2baf3qdqrAAjgXwluQu9V4mn1v12OKNjFF2UGa80gyruvJ2/a8aCyZqhDfjogbbjaoL
         g2Qm3DjRuwrJhQmwoIXsShUADW7Xr/0URDvz36YmVIUhc1DbFfLUZlHcsrAjw3QwbmJX
         rxeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=b+F/DYmiqkjtD8IrPmtOEaFJKjfbO4OaIw1DmeWzxubFJXjQaS1V52FmkTvM5Ap/7O
         QlIoLtioDh/sqEK5fr4g8zf2UrcAvaRsr32CDxeD0iKAwTy583+v09STeSTPI1yNnerS
         EvgSz1glWo0UsLUuaaXGEAgoNNKcoooaeBllCO25FazuOtMXJSaEpfTE5fEMAMHRtjMF
         a6G9u777R5oBh2Pwri9Ozu0gBgraqKes7ha2iIy8/hYKoW6ia4wAHgSHo9wOhn0auMpW
         jKNB60eSExIcO1sFJzcQW+1CbRnoL8pt8zVucLfKUYpqmBlZ47t6wI7LxzxI/eEAdFzP
         k8oA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627980; x=1797232780; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
        b=eA7Yt/d8Oh6nfjo3YoNvjI0JS090mjnIDi8ml+1pjv0zITuoWTYtP4MFf7HmkJ81Qy
         ZABnVzWlGmPQT8LLeEduvvQaysry1RBWmEPRBBhdRZFSzTL8lBqhdhTPYCLytrZ/GXPX
         n57eTTHA8U9JBO/kiYMa1UyTI2ezX6stvZsaUH6GFtd4fYfn0GxKV0M0wjWGceEH8QRO
         eiVW6NV5IKR27+V6mphemZ7txbvt1PutgtmvFolUd+vVnQfkcO2WNZpJpgY9cAP9Tt5y
         Sixk5b+qrB4BT9NAYEKdqH4hoC4RqHa5b1mTmzpoI45+o5oGKinPI/z1u3I7cVo8F9cI
         KFAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627980; x=1797232780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
        b=Syf9ZEyeQnmjEVWc+EmO8mKHSJtQH1ibMlAo1RFKRnwxE3LHpMXmSd56E41jrECShs
         mBG1quf2ODlHQynjF3wce3ft0Vg8L4p+VssK/QDq+NZ2fnEHtmOOY2g17w4CJkw97M3N
         DLyw7GZKAEVtKXKpoXLdDf2xEpC77e76KVdlzt7vX5Las3bHa/aDhB6IK6pwNZL3Qn35
         q/mGTEr3TfAN2l1wP5bATqkcTNTWoC8zleW2U18DweSf+VAXi6DfZ/uj0zUkMoTtyqRf
         MoIrU+acqoRWYd9ZcOq1V1A0zHjixlxVzpsKUa8a9KxCnOoUxM1F73ggeWtIfgaX9YyB
         uu9g==
X-Gm-Message-State: APuU4Z/fQon/RgCyPyniLOrVHSe6Kvq1CSlEcmn+TFfVC6xPuhRrCFbY
	rkMAG5rf018Y/iwPv/5DLsx9QTIVHafXV3rSOKnQ/lfVBrEWRo81ZSs4XLhJCTb48klob90v8M8
	v/aBU6RHGYQ9AErO/2vYT1Ak5Ep19zAVO6Fa/gEU=
X-Gm-Gg: AZFdTZdb68eMjYXChomPiJYMnWtVU7vXPJwCKugGCLBuqJRrz8EEjeAEryA/Vp/9Nu5
	hU3rrjLgPkown0eOaf24HFqygSjq+owBAwaOeWBwjRfNhHJSWLx2u3hq+SvU/uAhijy/zliI9ux
	HuEVHUchjaaSXEsaNakl60xN2GaIYSxKkxjqSBVWGe9nXz+qEbyVc6sW68mRqh0dvk5/eRbXPoJ
	QnsD5os6pTNfJ3rTqSIZf4wJxbNURCFhg7OExmjZ3gVCfy7pxaXOCNCbg2SnqkjB7tABiu2szU6
	HP4XNYEuK3Qr8kybeZQ30PC2S6Bo48xvzh7EVEaJFdaHlkiosj47Kbeny/zuXpoLW9fYWkKWXHg
	Z8G1G3yt/Tsp9nsIyjIn/rZtQchLh0b03J/RRiib4LiAm335H7BknkU0DCpyq3+bmfBeO
X-Received: by 2002:a05:6808:11d0:b0:571:a186:d6a8 with SMTP id
 5614622812f47-57f205e282fmr7298216b6e.17.1796627980044; Sun, 06 Dec 2026
 23:19:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207065554.1051065-1-priya13swarn@gmail.com>
 <20261207065554.1051065-3-priya13swarn@gmail.com> <sashiko-outbox-253449@kernel.org>
In-Reply-To: <sashiko-outbox-253449@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Sun, 6 Dec 2026 23:19:28 -0800
X-Gm-Features: Aa3M54oamq7dQg938zm11s5kRNuppZGlb-yuBU06DDhBFnES8FJD80UMt_97BFA
Message-ID: <CALwH25SeGCfMr0x1ukrgc-X2bHq3oV2S68Z9o9hX-B7rZ7PNGA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test 32-bit results whose
 range is not computed
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks. Right: with x in [128, 255], x << 31 is not 0 for odd x, so
the check does not depend on the count 32. In v2 I will test w7 >>=3D
w6, and w7 <<=3D w6 with bit 31 cleared, in two separate programs.


On Sun, Dec 6, 2026 at 11:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: weak w7 =3D=3D 0 check in
>   not_known_shift32_lower_half()
> --
>
> commit 96dedcfd3c574c64ce34cf618c6772038926e0ec
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> selftests/bpf: Test 32-bit results whose range is not computed
>
> This commit adds BPF selftests verifying that 32-bit shifts and signed
> division/modulo with a range including 32 zero-extend the upper 32 bits
> while leaving the lower 32 bits of such a shift unknown.
>
> > diff --git a/tools/testing/selftests/bpf/progs/verifier_alu_range.c b/t=
ools/testing/selftests/bpf/progs/verifier_alu_range.c
> > index 649739cc93157..e000bf2b121de 100644
> > --- a/tools/testing/selftests/bpf/progs/verifier_alu_range.c
> > +++ b/tools/testing/selftests/bpf/progs/verifier_alu_range.c
>
> [ ... ]
>
> > +BAD("not known: the lower half of a 32-bit shift by 31 or 32 is not kn=
own")
> > +__naked void not_known_shift32_lower_half(void)
> > +{
> > +     ALU(31, 1, 128, 127, "w7 <<=3D w6;" UNLESS("w7 =3D=3D 0"));
> > +}
>
> [Severity: Low]
> Does the w7 =3D=3D 0 check actually catch the verifier computing bounds f=
or a
> 32-bit left shift by 32?
>
> With w7 in [128, 255], odd values shifted left by 31 already produce
> 0x80000000, so w7 =3D=3D 0 is unprovable for shift count 31 alone.
>
> If is_safe_to_compute_dst_reg_range() fell through to
> scalar32_min_max_lsh() for count 32, tnum_lshift(subreg, 31) would
> falsely zero bits 0..30 while leaving bit 31 unknown, so this test would
> still pass.
>
> Testing "w7 >>=3D w6;" UNLESS("w7 =3D=3D 0") or masking out bit 31 before=
 the
> check would catch unsound bound computation for count 32 as well.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065554.10=
51065-1-priya13swarn@gmail.com?part=3D2
