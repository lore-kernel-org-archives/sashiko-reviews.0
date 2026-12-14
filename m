Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262886;
	b=f8J4iV7wFEEEtMwWKCivaXMv3UlngSwyYCESwTqjlSx7WdJC8s/WaC09cEl9OChF72eY
	 MC6Cnspn5RTQEM+AUuPgZ1ZDid4aj0yMzyj8zJpxzrw0gEy99yRaavTg0jsnT0/TZIa6T
	 cYsSjSzRGpgjQx4v9PjYQ00+ipM8TcBnzF6/9BaFTGIFjG61k4n9mQz3X4sPfmxmiclMN
	 gRUyRQBtUlLLwoEHGfUPHW3PFoweg+TpLfvUTb8BDzuOJVxRLSLJC0sFFQvMYMaxuYUMA
	 SIyHsEjNvfQMRa82T91BVhQeLyHNnGhdyy+Wqgwr1TQWpXhgMbVNjv7BozC2hwLzjWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
	b=Ucar3Mr/dHPidc1dPAHyzrDiJh8yr8G+0lqKkRDv8x0V5asn1aH5bIg0Pdg9q9rnDuCU
	 y3oR0gmTdgdQxRxewE4xhINSzhDC0O9lCR9BQadCPFbcK7vvMXtrnanctttF+PNlFENwN
	 HPRHa9GJnNGSn0lmPhclXEzXSVN1fiGCotU59c3r63CeFLEy04E5uqGMyPnH2Db767iB8
	 MN+QpwxlmMcJRlyX8ZlreARluOkg+Zfw8zLwPsYMHbZEdeRTCMzQ1XJdFBCY7D/NMVy8p
	 e3iTTCXB6Ba7YG70Sq/xfsUpi0OpHScBBPQEVljAyV8eXSW3fO571BEkuH7aqT1/9qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZJvaB6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70933606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70933606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZJvaB6g
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so8625139eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:41:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262886; cv=none;
        d=google.com; s=arc-20260327;
        b=RCPlPOrDATTUSDFYiITEJuGs8uYG7gDAJ9lnJUcFNjHFYTmKcIzeBx316LCm3653xi
         ozRcmaONs8tOb9mKKzfHyKEu8oxHHzg3rtO93rkGs3jcOqJov2WvYtdmjOYO51KoPes8
         mWe+I9A9EL+HP6kiU7q9smsDNXUPtTUItifCFqEYBemvVN8czJKLAd7WYidw7BLfW7EJ
         AwTgIXFhhNvwGKQIiJGU4U69Qr3ToZCwHVMiEnZSmc/Boz3WhBQAhZgHiayXYd8tvjP4
         OFJ9y/MZoN1/3VGmPpZrt8vTajn17G7Pf5iGaIOIPnUDUwe+tbo0NDha6Qv8cTTm9ia5
         cBfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
        fh=HZryOPEkYnlYAhDK07J9wYM+zyAXbWyr5ecBZJpMGFk=;
        b=dzGb8i0sASO/wbapT3OGKSLs5kPxEmCrehLuECS8yE6UeQSGKbDeZ2emRW4Sqkv8Qi
         lr/ka+B7yh/EEb094dW2UsCeeLJZ/sezG4QfJhXMunzBcI1odheztzrd5YlbgGhQZCBb
         hsxSfGvXxtqY3Gm/IpkEENmW0cSun7zuKSkBx9Na3CiRWXW9Y6sdklB6bgOPHtVDTnqI
         SZeRl9SzJjDPOTuw48ezCsAWLAJ2EQ/5lgi4ZR8FEHBatIqFzh1UmP4270i9rY+DvFtu
         NxjhzMt+PXb9e/8kWV1d0UzyDIscbCKiv43uT6Rdp0tqT6D6a0wA0HTk3E2hUftF4ghb
         lsNQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262886; x=1797867686; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
        b=rZJvaB6gmkp6SkEZk9Iwuf2LYWlYr/rPujIGgCpgFx0DXtGx+OXmszD8RnTwU1g1vi
         lKE8r7yAHiSGzXBXmhwDm4w8T7AKOnPgzn4L4FZ/WaxPG/esGFqKFHuMpWvdOXhHi90F
         2VOdKLGL4h/YiR6jDm7RU0i3LieAkOl+zsuZrY/zHjfp9fktgZJhc+IstnLzAeAMARWW
         n3BRZyBHGHOC0YDzv0pvdYdRwcXgs+lE8l1wlMFD8FqqnQKBXFfADtlUcVILotOzvK+0
         4nEKq72In493sTUPJkwpinxK10F19W7KdRsN4qyN+kxjYGM1LzaepfU0MxsARE786dr9
         zq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262886; x=1797867686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJTgrDSatVLLU6CKoA/3Tx0bSutsuzpsBCdnzaWL958=;
        b=lff7+xlPPuETBo1GvKBadoc/HdE6mJTgMLPwsEuOtO85GJfTCCxYSK3zypzRRA3HL+
         Kudg/pL6kZM2nIEc5PLJWC0v9lGkul+UaIrJzINzM2zHdehh4Ut3aA41P4f9yc/NefMJ
         SJAYBHgB2vqE6CG+ji65pNXd10TM+Dh2cP0e05BdnqdeQm1Qc/UzoPR2pjn0D4UQ99T3
         NwINH2mhmQy4nGQ7K64JQ4USToeaPxbzCpF/dqR1n03k9kOq3uTyUrDbiMIfoxNClJ0Q
         mHsJO3GbxVJaz7y+3fw+RnTO2brCicP/CJunITqZ1YxT2Ap++spvJRbNM17JQkEphZtI
         tbbQ==
X-Forwarded-Encrypted: i=1; AL+hErFEUYPxkUd9ql7fjLNOIDyFHFp5SyvC2B+UeLpz7KDuG7mpiV9ECKkUhdDTw1YcW8bIEFcBf0HkvVkKhgatcQM=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1fegB34m3t39eni6BJJ3nODE/M0zgVyRBifVl+k4nZm1KAi/r
	2D3zC7IeF/bRSgH/NPbM50gXc372y93RFivdhtnJUJ9K7Y3LTUcWJ0VeI3KdxB7U0yRna6EYisQ
	jOAIxJXbNb1deBrwZFzPF5pUD7va4J+c=
X-Gm-Gg: AZFdTZe2AmEj0qFZgPct58PX/m/tmYU92gzxl3gpk8ImxcDrgeFGjvlW7+Yt5W2WcpJ
	uja23zBdZRtpjL6GIPyiwApQ/TKr+87Z43wqu8uvnKAPZCpsqgWhQAm/Dbwh2KNQdnNLC1PIaSv
	DTmQlLnlNVgjZp7A7kw8K1uwrSfEYr40TeN1R+qxFaWszMZpodheiCbPOD7NUgzt8sEaqVJ+qMQ
	Wdz4JpIIlGteUkyw0ytmmKypodrrlENPwczZXb3La6g/w9KpLkHyL3qG6Xq6J6mhjKA67nO+E6B
	L6OzqPaLqypxa2q3LRU6kNvwTXIkuLTt7NP5jTXTxABnCkq6F6y21zZEDZ3ATxFFbCQ4A3aDW+q
	lNbxdjrFdS8nOg71SW7hOOLPeBpxPDowpx74cKUweTe4W7FuNVunaekkI+7p6B8GGL4LYPf2pNT
	C9lwqc3/jq1OC47IaF4+pRaqrZLY0+/Q==
X-Received: by 2002:a05:7300:80ce:b0:389:f2a8:c1c7 with SMTP id
 5a478bee46e88-389fc95621emr8664833eec.22.1797262885568; Mon, 14 Dec 2026
 07:41:25 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214151432.57753-1-clamor95@gmail.com> <20261214151432.57753-2-clamor95@gmail.com>
 <sashiko-outbox-268850@kernel.org>
In-Reply-To: <sashiko-outbox-268850@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 14 Dec 2026 17:41:14 +0200
X-Gm-Features: Aa3M54pa33JB1jd4IZ7whsfLiPQ1iJriErw4WCh9kRGfucPI4ATRrR3q8bdjatI
Message-ID: <CAPVz0n2ghhJfESWGgg5cpiiBgovD2ejzYMkfyD__p-VKT7GMoQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] leds: lm3533: Clean up probe and use managed helpers
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 14 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:2=
2 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] leds: lm3533: lm3533_led_probe() drops cb.dev update, losing
>   per-LED logs
> --
>
> commit fcc5845a67989de25229595ea9583d9e60655c44
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> leds: lm3533: Clean up probe and use managed helpers
>
> This commit cleans up the lm3533 LED driver probe path by using devm
> helpers for LED registration and ctrlbank teardown, removing the remove
> callback, and switching to dev_err_probe().
>
> > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
> > index d5997cbd88dfc..bafa2e6115bbb 100644
> > --- a/drivers/leds/leds-lm3533.c
> > +++ b/drivers/leds/leds-lm3533.c
>
> [ ... ]
>
> > @@ -683,45 +683,25 @@ static int lm3533_led_probe(struct platform_devic=
e *pdev)
> >
> >       platform_set_drvdata(pdev, led);
> >
> > -     ret =3D led_classdev_register(&pdev->dev, &led->cdev);
> > -     if (ret) {
> > -             dev_err(&pdev->dev, "failed to register LED %d\n", pdev->=
id);
> > -             return ret;
> > -     }
> > -
> > -     led->cb.dev =3D led->cdev.dev;
>
> [Severity: Low]
> Was dropping the led->cb.dev =3D led->cdev.dev assignment intentional?
>
> Without it, led->cb.dev stays set to the shared parent lm3533->dev, makin=
g
> the comment above about temporary use until registration inaccurate.
> Helpers like lm3533_ctrlbank_set_brightness() log with dev_err(cb->dev, .=
..)
> without cb->id, so runtime errors lose per-LED attribution.
>
> Restoring led->cb.dev =3D led->cdev.dev after devm_led_classdev_register(=
)
> would use a freed device if lm3533_disable_ctrlbank() logs during devres
> teardown.  Initializing led->cb.dev =3D dev instead keeps per-LED attribu=
tion
> safely across probe, runtime, and teardown and drops the stale comment.
>

YES! This is intentional! I am tired of this LLM slop!

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151432.57=
753-1-clamor95@gmail.com?part=3D1
