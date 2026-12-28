Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798424880;
	b=bAr3neIX0IYeirqe5GE0rhyH3XvLq30SaAOz3faQnskcEXL6xRxK9wT3K7SVVdyvquo1
	 EQDijaP0B15Rk6IfN1Kdbp3WDbsTBuc6H0Q6MJxhmqCEYAjKD5QQFqC03Ta+am1qGxdxK
	 Ti3oyxb/LocDqHHbh2WfHca439O4YNuaL08vqZzcU533i+236N8ciVg1oRlabJH4sYjMe
	 1mtE1/gyV859u9cv8T2mqO3eky4vPdKyz1+pSmoa/zI9Sgwuw7iCuqVRfJy77Lj4Pjivt
	 NZGZUQkjYDQjOt5WoYdjWuEioLoJgDU+Fa+hGCBXGecqs8eZH0b8uclcrWQt8rNC7/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
	b=xsBVssekeu8PgJfZXtR+Il/BFdbk2KhndeBM800vrrTsEgu61sfdUPa6VBq86H4NW6Qw
	 9YmQz+r0HuRXprSwoyn1dkwD5KEIyJRWTMrnGMZVn7PdTYQPAwqa4eI0nsK7kdF2GSQ3x
	 voKnloauoXSNe/zu0XllJ9AV3phW55U+k45TQKvyF17Js/pcaKLEOMhqnPQz4uKeMktas
	 TO9bWaYmUfTwCELWQFVjt0A86xBWjuFZodYhEOxn7nIfP/rAvdBvLx9o5vrwjHEJrs9eA
	 sC6r+FKTM1Pg95pnt9uAHSx4wNiCdDvJotLx4VqdZv9bLtZvQQANny0rgVGVnTb5emw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7+8K2kX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0DA606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 02:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7+8K2kX
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9265cc57429so27795326d6.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 18:27:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798424879; cv=none;
        d=google.com; s=arc-20260327;
        b=h2VB+e5+6M0RiZyH6A6Ev0gwzU/T8ze2pEJdklUChfLd14QvN2YPJB1sMuwivrZIZM
         9N643hwDlFcb4R81adc7/vjEkEhwrY9+2uzSFdMOhJ6zd+gHJh6ehHsZwvGCDkRZER2V
         MhLx2ZlfnT2/u34O5uNumsUB/c7I95Qr11uIs23uvSP+S5AyL7UdERs9fBvFnb3h9NIT
         RLzZrl81L6u4DQ/9f4EBwMJ55jHgTMOPzAYKlbhbq+RsEKStRdiJuxKVizGyka+HUkEe
         r2/2I3u4vvF8Yaxr2ZwVeSv3veumdkPW4poikbYTgs0pT4QHiwRdgPL4n1V79HYPtps7
         go4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        fh=jf8HzkpoID8nUWsyJUw0GQzZocbe7OtsZksMfUEhr6w=;
        b=HvUgZHpoPk6DlC1M7RZ7w5Urax9M5ya07/ZDnKr1Bm50pyzOy5yRqvVPNlPEr+y5n6
         Ih1fXmu0Z9+N284wHGoBtLJBf51ICp6q5D9SwXXtsFoJF6jBzDwjqPHuCVVcmL70UcLd
         IclHuC638M/VHNPhe50Z5qj738Qume1UqQw8kq5rOkiPjtl2PQxCaUUF+lG0VzSjQS8U
         1NVeHYFIC1bVq60P6fPp+QXX8/NlYVRMA84Q72tq3YW5zZ03X4UadPupC1lsvk8a1Ftc
         1M2Yw2Xx6sLmgDD5ReolTnGUiXRf12tUt3/iAYfI7EB6I3FG5NhQ8Jgtx+2L0umximnO
         Wdiw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798424879; x=1799029679; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        b=g7+8K2kXPFnPMLc3d9aMH1eYZqrE7ahTrK+JsUW1f75xKHl1WkLYQmDzCUzvee8Sqq
         3mHTg10V7HA0ktcEJRSfXN90LMI0/HejfdR/SyLd1YxlDkNJLn7ONtRmnQY0IzVX8yeb
         CqI/lmJVxmw/Y765CLw3/VuJE7v2ikxCDF94UGnfsJSoyAOKtDu2lJNdDDN23trQVVmM
         JZdkubJj7g81DKA09RDKjTHYCvd1sRCGhQuOTu3AGf9QcmDXuzfk2zdRUK3CAPvS5XJ7
         LfBwL8LCAeadDemibOr2FtxvEqhynzlUWaxZfc9X2m+T92zHeIsIyxz+qEtDKsJjviSf
         CD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424879; x=1799029679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        b=Qw/Fk3bjA6lR/QLvoB9Q3h4NEQqPr8x49eghvPphVmwhIVv87EympGmwU8sNXxS7ju
         o0X287bouGjra4QFpwof9jVzAm9mhTcWtDue5Ce0uj4G6gcusAWkfoDpHkV9SaOYScAE
         4IgkWcPkPMDdXVtI0i3XfkiJqhGnHZAMgQ1eEqXkAl1GSQZUOzDCfyp8suzNEf6TNGtA
         34ZOFIBedwrBiDHJqAlWnFi96nrmt9wD3mCL2FSF2uu/1MyJiuvQbmTu0X4vshlgaxrD
         btNuPb/VBN+whwalPonYYflEP69C91jRZZI8rg7m3eg8ZTWwcRNlJT/jRs4nHdnjnTZJ
         aUHw==
X-Gm-Message-State: AB4q+uEZKhU2RCacV15Hr313B1oRy/BN/WxbuV9F8txA/1mvxBPeQo7Q
	1mnQg0M4ZPP9OaMbnxfl1oYsgAREUFZ5aTAoLOTjbHFJVQZ37yByiyAzFwqI286b4roTrbd5L/x
	GE+5AaKD69dP/ygq1S6vmx7DMC/8Ox2YLGP8SQbFHpg==
X-Gm-Gg: AZFdTZe/VNRBrG1Xva6vpjjgBuoi/tWzAz9KyRoG+xSfk/uoWKJihSKyZpjtdv0zUvq
	h3gxqNQzbXtlALmD8P0Gd6S07ZHho9ACx+NC/3SVczDNb16wZbJ/VuYewEEWyvTQ+AglnVLMCVw
	i3p8I0HfLD/l+x+kbrHrPfe4mHnMav7TRgQhxdFwY0IxKfUnH/S/vHwEzaeKDJ7IDEHVN5Lu07q
	4kwmihS1pdgm0seQTPgyIMYoGI8qA4wSohNn++5cSrFiJuXfjOYwkdEqqW8+jiQVuV+WPh8q0Wn
	L9h5CKJTHe7QmZrilsBJ5J3bNbWL6XDPZGP602sKv8B6Um7XLBiXLQJufMb+QKKI9qr2L4eqSNl
	eSj7xXojVeeLYe47Huov7BcyMIJzw/qbtAd3X+3nDbOUCwcfH+2/OutHUqQ==
X-Received: by 2002:ad4:5e88:0:b0:924:87ad:30f2 with SMTP id
 6a1803df08f44-9249fc97c58mr336688786d6.23.1798424878880; Sun, 27 Dec 2026
 18:27:58 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
 <20261227-lumia-03-clk-rcg-dsi-v1-2-92ddf380ee8b@gmail.com> <sashiko-outbox-289146@kernel.org>
In-Reply-To: <sashiko-outbox-289146@kernel.org>
From: 512KB <0x200kb@gmail.com>
Date: Mon, 28 Dec 2026 10:28:00 +0800
X-Gm-Features: Aa3M54qaSD3VbnyyAJHC-2U5FGjAz0uHGolyyNfO2sP8aevTAFrLvYjyW2ztgWc
Message-ID: <CANBr_bobjaDnbwMVB5dDSQ=HVmG5OMuZhL=Tk8XRDjWFsWLQtw@mail.gmail.com>
Subject: Re: [PATCH 2/2] clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for catching this.

Agreed that switching clk_rcg_esc_determine_rate() and
clk_rcg_esc_set_rate() to DIV_ROUND_UP() breaks dsi_calc_clk_rate_v2()
(which passes a floor-truncated escape clock rate) and inflates the
divider past pre_div_max when src_rate is not an exact multiple of
div.

Maintainers, please drop this patch (2/2). I have dropped it from v2
and resent patch 1 standalone as "[PATCH v2] clk: qcom: clk-rcg:
Bypass pre-divider in clk_rcg_bypass2_set_rate()" (Message-Id:
20261227-lumia-03-clk-rcg-dsi-v2-1-d64c12aca35a@gmail.com).

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8827=E6=97=A5=E5=91=
=A8=E6=97=A5 02:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] clk: qcom: clk_rcg_esc_set_rate() inflates div and silently
>   fails at max
> - [High] clk: qcom: clk_rcg_esc_determine_rate() rejects
>   dsi_calc_clk_rate_v2() rates
> --
>
> commit 6c04ec01201c1fb64dd762eaa232ec998bd463e4
> Author: Bin Kong <0x200kb@gmail.com>
>
> clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops
>
> This commit switches clk_rcg_esc_determine_rate() and
> clk_rcg_esc_set_rate() from truncating division to DIV_ROUND_UP() when
> computing the pre-divider.
>
> > diff --git a/drivers/clk/qcom/clk-rcg.c b/drivers/clk/qcom/clk-rcg.c
> > index 4c47e8b85dfd1..97d9c0077e684 100644
> > --- a/drivers/clk/qcom/clk-rcg.c
> > +++ b/drivers/clk/qcom/clk-rcg.c
> > @@ -691,7 +691,7 @@ static int clk_rcg_esc_determine_rate(struct clk_hw=
 *hw,
> >
> >       src_rate =3D clk_hw_get_rate(req->best_parent_hw);
> >
> > -     div =3D src_rate / req->rate;
> > +     div =3D DIV_ROUND_UP(src_rate, req->rate);
> >
> >       if (div >=3D 1 && div <=3D pre_div_max) {
> >               req->best_parent_rate =3D src_rate;
>
> [Severity: High]
> Can this break DSI link setup for dsi_calc_clk_rate_v2()?
>
> The only in-tree users of clk_rcg_esc_ops are dsi1_esc_src and dsi2_esc_s=
rc
> (pre_div_max =3D 16).  In drivers/gpu/drm/msm/dsi/dsi_host.c,
> dsi_calc_clk_rate_v2() computes esc_clk_rate =3D byte_clk_rate / esc_div =
with
> truncating division and passes that rate to clk_set_rate().
>
> When byte_clk_rate is not divisible by esc_div, DIV_ROUND_UP() rounds up =
to
> esc_div + 1.  At esc_div =3D=3D 16 this returns -EINVAL and regresses DSI=
 link
> bring-up; for smaller esc_div it programs a slower clock than the rate
> passed to msm_dsi_dphy_timing_calc().
>
> dsi_calc_clk_rate_v2() would also need to stop passing a floor-truncated
> rate (for example, using DIV_ROUND_UP(byte_clk_rate, esc_div)).
>
> > @@ -728,7 +728,7 @@ static int clk_rcg_esc_set_rate(struct clk_hw *hw, =
unsigned long rate,
> >               }
> >       }
> >
> > -     div =3D parent_rate / rate;
> > +     div =3D DIV_ROUND_UP(parent_rate, rate);
> >
> >       if (div >=3D 1 && div <=3D pre_div_max) {
> >               f.pre_div =3D div;
>
> [Severity: High]
> Will clk_rcg_esc_set_rate() inflate div and silently fail at pre_div_max?
>
> clk_rcg_esc_determine_rate() still computes req->rate =3D src_rate / div =
with
> truncating division.  When src_rate % div !=3D 0, DIV_ROUND_UP(parent_rat=
e,
> rate) here computes at least div + 1 instead of recovering div.
>
> When div =3D=3D pre_div_max (16 on MSM8960) with a remainder, this comput=
es 17
> and returns -EINVAL without updating ns_reg.  Because clk_change_rate()
> ignores the return value of ops->set_rate(), clk_set_rate() silently
> succeeds while leaving the hardware divider stale.
>
> For smaller dividers, this programs a lower rate than determine_rate()
> reported, breaking PRE_RATE_CHANGE/POST_RATE_CHANGE notifier symmetry on
> repeated calls.  Rounding req->rate up with DIV_ROUND_UP_ULL() (as in
> divider_determine_rate()) would let set_rate() recover the same divider.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-03=
-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com?part=3D2
