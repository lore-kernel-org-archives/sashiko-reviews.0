Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153204;
	b=scS0PCNKcI4iNoC9sAP9Ocq3jBKaaq5Gx6g0pBcUTDOGY2CNg1ZzPHVsT6l8MZqtry4N
	 fLmn01+FFCKYoSTeYn7Vs3TR6mJSr67tVB01m1OixJi8O6TFSm3ySTLzSUf9hh607Gkhy
	 8vwJ8deUOi+JHhd+uLu6RsWfSf52i4s64oQRkKSKQPiHUXBN5hleCv7ZpDakfIhdP+4kA
	 bpFXB+SmPW1qvrEA5bjbI7j7tRbX54miMuJ9EUeUMWJwsrJF2D+r/CfkAwRS2gdOVbuwC
	 du/XHZ597fAhH0f7G4QhwY4Gh6yuDR0v2Zm6+sa1y0zyjUMPe0Fn/wbtTilcQKRVXXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
	b=LHuKT4ZbBqErrKvLEObk662ccAFyq+k5YC2yaMMFVZb2EJiuGnzubryq1nanFSKYpgCy
	 hOBaet0rcQfbFBhPHJ8JkGxtkCsGOfACrlikKP6qfcGNh/fkfdUp1EY8XD4z24G8KWsHY
	 F4zh9V0dRJzHzvjU84RH7tmJjjM/IGppzcamDUy64+jFnoUDn3FSIJDA+/dWasuQsvmEI
	 Bvz54XF6b9V22hcLt8k/etNRV52Fo7KiGn6zVpy2ywxCwdd74WodeQ+fLqRl+hw70Zfnw
	 fukD/yOQQYMwcQJcdVzWi29kvlRyQBD0FsrR6k9eyVI6YLLUyCe/hAFoP2u495oqBeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YF/AmRuc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3282606A33A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 23:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3282606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YF/AmRuc
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6820ba17bc0so3175496d50.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 15:00:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798153203; cv=none;
        d=google.com; s=arc-20260327;
        b=eGfGONDVUxVwRJ1+b6zdPMtjT1M6khHvybaZx3kSklneHQG78aYSDCWmN8YC+xTKkQ
         O6bcLGAZR4ChlOQwMrXdOP/6t4j/6SzMp6Uq7++s3HtgRym4FwDtuQMNDdV9i6IPw+jh
         MZieHf33z7LBsJgT/uSmBx9d3SmflhHfys5hdxuhb5F+8YR+zoXgnJVnZzAypIWqqum6
         QXKFpJGSuHHEs8R3Yxmr0VDq5tP4Qit2ali/eiTs0lCmnGHdzJ/oMjhWjhVshXDjhRTf
         6vf3jarWr5kSb7QNQA9HCINcALmvoEg9AwvdOToncP7+wwlFaI2IeHv9v5EFLkeU3q/O
         1rdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        fh=At1/IdrWJhbJCySSn+v0Wa5pU+JCViXdO5mPXg8y1tw=;
        b=fSErcx6OSWT8kOHoaZc4ZLf8qNuMJ5KMEsxmkXqRG8+uFGhIlKl1EBWv4/k5byrsxf
         UKVGSvS+jCDPAwbhL0KuDa9WHDSAiTYWovWL2R9svLuqpgm06Hn9uESjyrZoMprbuWhP
         iib3rgyWAGJl2EmtsrRWBt3/vfdfOKoSG+f4Qln9LUee7I5D0eLxJHE5SuNzQ9OMSCDI
         I54mM0sPmQulYku0t1aR7IV/p5G4AUAjWc4pnQrXNsxPRNofSy9AveoBdB127oO623DG
         jj1grVd8DHYQI+YrJbph2xAaA6jAy4C8mUQ9bGHicXqWwE4tXTsjN9jh0iz22CqH+Y8P
         kGfA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153203; x=1798758003; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        b=YF/AmRucwfpjL1OBfK10xZxdegjZsEE1NZBVW3s95/HG6erpFkH/v4pRSNXZnqEvo7
         9Ymt3puOgLo/gDOf1T0/2TQ5e0BhaMHsVewHuq5SQv2vTCcxKiFX2OXcf7XZJ3Daqhgq
         k0Hfxz6Nxa77oy57jNI5tDuadk/eqnYtdBE3ChP+iFZaq6w8RZ0EjIujyAosQyFejbD3
         4dD9lqZARJsbFxaSTck46byVasHme/6Yr8P4QtvUhsIRxPREEkfWW8lUkCJJb1HrpEhq
         yvd7UG+ao2fzQ4Iu4LVw+1+I5EdKecq32tzD8YfYMdMLDBhEFuPPbxdNfCXyZ85rcuFA
         otdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153203; x=1798758003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        b=WYs5A4hFKaKxQFygRTzLJ3Jo/1/BNiHoKrIfriyrzGBMY/1HqHuUk2N0WSiTT2FkNV
         AqWIwdpRmjq/+kxMSUZsoApFLcZ68JukmG2JVxX363WZ5dn4oYD824oGeyB88GmXWlI5
         LEf0d6QQlk+8z2mFZJeoJOejvv/egnwYvdLY8UFYQdYYvMBQWcXp7dSBZ0HUQ8C9IpaT
         FlbmHswXBbz2uhZm+fyr/a6e56l5/LtHo2wxTseqTaMahR3ZxlcGw2zk7pp6NTx+++++
         T6Y7skzduqGSPoHhivuoWeS7zSJjgMsjngpYx9eLr3DfDiyff+LmA9aDPq1ueViKBs4a
         n43w==
X-Gm-Message-State: AB4q+uH+1xoDMODg8gTgqribBZ4R5rH9kVDEjBBUoEcatrPKL3bX80rO
	7k0ISMbLRq2OhW8xiduATgaIVGNWId/bAskiph9ftofMf6bsr8eAi9h2a2hEt95yLBdus4igof6
	9PxaZDDh+HzYL7SmiGSmVyavhdoCTSP9XHnHI9U3l1w==
X-Gm-Gg: AZFdTZe+rAq/RQhAcJXWKB6C5YtjpVJOd1iSjIEeFB9n8z6wV8DhlL6BSy9aO89+DKx
	KjHyEVvcZsI8hXNyWwjXzo3Xzv4fKzml2CNnJA0C5bPO0FaBkBTdqISvhXi82aXxKxC+RG94+rn
	pk3SyLYJv3QXY8n4QVGb69ha/pn7OIM2c8SXLP7XY4ShMF07PCtAn1PSniQ33RrQybLM5jP2AD0
	NvunIWWsqtaaReBhTVUZsOnVNMuflmgmodYpSD8WhF4Mag0Y8yQ9E6gupo75uvvmoOuQUfeiogj
	WSEwIL5Eqr46zmFlSX0lDd0arEFWBwfrehNMmP5l521Unw4rjDmcfUbyehKr8U8M1JU/Ium4ImE
	bG2kgN10Xd1ZkZMro4/M16Jfvni4QCuIIe02ea/MX0/oSxqJpqE+5gl+QrTeKkHGZN/O8bSM9mn
	PVKcZ1U9zcOAVW61ievFDit1qaGc2NN+337ce1QVPG0bBv4A==
X-Received: by 2002:a05:690e:a44:b0:682:2886:517f with SMTP id
 956f58d0204a3-682288654bfmr2131587d50.55.1798153202924; Thu, 24 Dec 2026
 15:00:02 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
 <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com> <sashiko-outbox-287678@kernel.org>
In-Reply-To: <sashiko-outbox-287678@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 14:59:51 -0800
X-Gm-Features: Aa3M54oDIgOXla-Y5zaH8B1O529xuOViq4E1WXpuwy34hCR47bftLbKdAuOb0-Q
Message-ID: <CAPaKu7QHZyWGx90iZUzXMwbLnvW5Fy2-Hfg_HLAHHAj4y9zKAA@mail.gmail.com>
Subject: Re: [PATCH 1/3] firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] firmware: qcom: scm: new PAS availability helper bypasses
>   qcom_pas
> --
>
> commit 9e3cce611c3e9dfd81c706375133adbf2ecd8538
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
>
> This commit exports qcom_scm_is_pas_get_rsc_table_available() to query
> whether the QCOM_SCM_PIL_PAS_GET_RSCTABLE SCM call is available.
>
> > diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/q=
com_scm.c
> > index ee2d801892b0c..1da2bc5544243 100644
> > --- a/drivers/firmware/qcom/qcom_scm.c
> > +++ b/drivers/firmware/qcom/qcom_scm.c
> > @@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
> >       return true;
> >  }
> >
> > +/**
> > + * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource t=
able
> > + *                                          retrieval is available via=
 SCM
> > + *
> > + * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwi=
se false.
> > + */
> > +bool qcom_scm_is_pas_get_rsc_table_available(void)
> > +{
> > +     return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
> > +                                         QCOM_SCM_PIL_PAS_GET_RSCTABLE=
);
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
>
> [Severity: Low]
> Should this availability check be exposed through the generic qcom_pas
> layer instead of exporting qcom_scm_is_pas_get_rsc_table_available()
> directly from qcom_scm?
I can add qcom_pas_is_get_rsc_table_available in v2.

I plan to keep qcom_scm_is_pas_get_rsc_table_available because
arm-smmu-qcom uses SCM directly rather than via PAS.

>
> Other PAS client APIs, including qcom_pas_get_rsc_table(), live in
> drivers/firmware/qcom/qcom_pas.c and dispatch through struct qcom_pas_ops
> to either the SCM or OP-TEE backend.
>
> Because qcom_pas_ops_tee implements get_rsc_table via OP-TEE rather than
> SCM, querying QCOM_SCM_PIL_PAS_GET_RSCTABLE directly returns false on
> TEE-PAS platforms even when resource table retrieval is supported.  That
> would cause callers to fall back to IOMMU_DOMAIN_IDENTITY unnecessarily.
>
> Exposing a qcom_pas helper in include/linux/firmware/qcom/qcom_pas.h
> backed by struct qcom_pas_ops would keep callers backend-agnostic.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-ads=
p-v1-0-798e8b7f7390@gmail.com?part=3D1
