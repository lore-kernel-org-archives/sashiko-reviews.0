Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131664;
	b=i0q+QBAtUoU7d7gn1ZbL1XsMoEFLLPKkXGs3mQHIflVx0IL4vibR8OFhXIuGY8blM0eZ
	 G0m6k2KpPxU+R65FmvxX53NvoC5EeHHJs4Xepwf4oSPLv5xR79Gs0xAWyuFVli2m1sX9W
	 WXAzeHKfX7PVqh9BaUhALJH+TRohpiYqz3U1gmuWREAssPJR0p6fJGhnt84D0veUBJkGx
	 gzcwOed5TK/snOZRNbd3H8i0EblVK5WOwQa+T/pPb1AVlndZT/ts771gOCiuOx1ArE0ey
	 zrijSETKYJSKEQoafnDNgBVR/r0CtxyS/3roSDrAfUdDEBHTY+Yo2Z9DS3g2LLPQ6cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
	b=DhueiA+EchVOb5NgaHxQI2hnvub2er2ew3bME2p3+q1iCUmB6Y16t0BlPsVJ+kI4COg9
	 5CDckJDKKffP3P08v7C9R0J2OM4Frw9Fbew1CiSBHYvzI1aafi8XEWcXbxdaF1gSSjXN0
	 nY2PO/r135pL3fQx2qbCiKazFD3jaAA70g57JteFfU82W3vqmPmg9OaLvfqbU9JwF5KsZ
	 coXt8d0wBxsxe0dpm++yRnCv4paNT/DiBXkrTxcypjCeY4nyEiMa+7/z8IEH+ocAyTBzI
	 kLoJ+4LP9xmRIydWGKQPnm9KjHRkr+kl73NcqHiPOy7Ory6dVxPpm/eyvmzBZuDZSnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYkiu6Dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E99A606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 17:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E99A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYkiu6Dp
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b90fc39805so28470697b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 09:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131663; cv=none;
        d=google.com; s=arc-20260327;
        b=bFCVRCN8u/vMCEaZPfpJd7tgE/HAi1qJnutJfFqkhtux4O28wZJvZ6CgXO8IWRkNPr
         C0rFxDBkgFCn3G0WYSR3KKQdhGkX+EVTppXghI+3HGzwkG/EL8xzzBm6vHV+kE+CBZgI
         eaKDgTCWs847vi5jdMA0ZYssTuFdg/QqUjKkVscITph1w8a1HTYmFVnulA3HimK6f0CO
         5Q/SGan1I7TNRev9SJq1fFbZXgq54cUC8I1U1S6Adq4RpFeH4R9Af3JLQiK+o6n7LA7g
         MB/B29Gl+jAwFSmu5XQmr22/IAaTsaObHov1K/EsUENeSaWydMsZMZlmnYeyR7+hoWqG
         CmBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=dxa34D1OqICHLBtQqPfz1nFsMGAD9FxMPqhUtCEUgM37g++pABr1wSsmTeTcVQwnhS
         CVcv7vP2H6WYZh6cDaVTUY7y/UQqxOO/ZV/xhLU+DFTBFxyZLZHH6z4lQg9SYl1ZccLy
         ZLWTzvFi4HfSDWPHmaSvxbk+tYF1bbgDRXX1+vZka5kvpJC+pdWvYGE08opXH0yrQioE
         1TnxCWovZZ7i0oIoVOCiByB6Qtb536zKgqSDjhkF4KpMCYWAiykRzjz4T6HbSJ9AZWLT
         j2hXSr9YlXu5VR1/jyuRcAUJ+09S3zgf2vMM7kKaKCSOWD7sYonhpnmF+DlTN/UebEwI
         9mdA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131663; x=1798736463; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        b=FYkiu6Dp3Gjv90ET9gf5nLjQUG/D0MWugcHwXSQuRucsGzQmCwNFuGnm5AKCbtp3VC
         /UOwJzq01YBZ1ZcgBap/l2rjX4/sGykPc0O2vvBUTb4p8x/cVZWuksZ3hQhJTDw5R2oY
         L4x33nwnsDrz9nYqWrx4Z8EplEpZo+aV9cj7FHdYiQtrz0EUVUvVc2RdoKMGgUYTnyOh
         1koFYadJSeRSr12lszzaXzELdr7nwDbL6IUcwzMEZc8PO6mc3gyTo1D3iBTgNDg5SpDv
         3VIaFDxeKFQoBhha50vLKNBQz+MHy7klDva83btWPxjuajAu9zhGFo4Wq+x6daVYIqI0
         irww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131663; x=1798736463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        b=ZkInlQeIZqU9Y2rizOck8ue0dYpTmzfM5gteHlXIXvtQerT499m4CrSj+KIg4II7IL
         9mdtazycZ9/uw6iEuwclOr6MyH4ftdw89Vtp+xkOquv7J5awuBduMVLBNSMLlcMsWm1f
         jqdWFv73EEG8sJRHeHQrIrt6RW8zZ2m7ij4TlhcQFU8ufKdPTwPvwOMYSrWjjl1s6VsV
         UwpklsGnYDILCodc7DxLnTjKDAwNF6YbEPj9oKskfxp4Cl207ipJmvRUCwCIpaaLBCAN
         T/Iy4Qg4EcPwmYUhSzb0bVjVKrEbQ6oZUaRXe/1Uon/HHAN60bqRpfvTWzW1bA3MFvIA
         Gpzw==
X-Gm-Message-State: AB4q+uEff07orbdHEGSX0Y7NeLYB0HnBn/I1FAs0FrdvU3AUlh2Kbkd+
	B77/FnvgCz/7WOlVXV24iNqJFaMTXNZrOIWSZ1EAZp5rSl9HMfmUjjY6m6Rskja7e6oz3OW8rXJ
	bo2rsShE5um4AWskqlUDjacc0PVltYzvucJmfvYmIwSe/
X-Gm-Gg: AZFdTZcAcRkhgEPBM3smq59J9Ry2pPGKs2mdgU29r98ml2tCHccE5woLQB7bZ8we6Sn
	s5TjufhR4YeluIzkrcBN2DCCRpeg/J7a0ERCxMfiQ9gn1GZ26lKc8TjqFFQlcgm6yf0n/7XtxtA
	QZjIJPBrMAHk4d77Vt3W/EnfvCA3qKRk5ZaROzTtQvdZq2hhRcoaKykMs6Di/+UbGbV79Sdv3f6
	ac9gNkixbqsj/Z/gqX6SbEOe+PIF0sdqiuKY8pHJW/CSeSRPuAIt/7oPS8sulW3kbKpB13XgVmF
	MMHPgnrD+Z9gHKZ/pkf+5rb6vH/X3RKU70fiMAQtv/TR7+mE1Zu2bZee/VzdiHKCd2viovl7lyL
	r+i47EGCPk8Ygm333vMjRHz08yfivGDRm4MOVuO3y08yfi298Ld1Az0HKOJlnW/dGBGodQ4XVZq
	7VSwAaeVv08+9FS1BuSnBaljMs+C803L/fawSmSGv0i7KM93TGe+0gIdOuCnnPdNFnrhANkFiOB
	w==
X-Received: by 2002:a05:690c:31a:b0:8b5:6c1:e363 with SMTP id
 00721157ae682-8b919154516mr26297027b3.9.1798131663382; Thu, 24 Dec 2026
 09:01:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224164554.970498-1-robimarko@gmail.com> <20261224164554.970498-8-robimarko@gmail.com>
 <sashiko-outbox-287537@kernel.org>
In-Reply-To: <sashiko-outbox-287537@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Thu, 24 Dec 2026 18:00:52 +0100
X-Gm-Features: Aa3M54p7UFWSBLZ0qF2BJLYgYjC0EB_ssR7bbXZeUW01euXQVnc0Ttva_k7QwwQ
Message-ID: <CAOX2RU6voB3a93bJRympWWE1SsLr_5yJow6MAurTwQxCEBNW8g@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 17:56, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: ipq8074: hardcoded external PMIC s3 supply in
>   SoC dtsi
> --
>
> commit a747c314f90b5332682430d2a3de69b5c52c2a2b
> Author: Robert Marko <robimarko@gmail.com>
>
> arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
>
> This commit adds the APSS CPRv4 power-controller node, CPR performance le=
vels,
> and CPU OPP table to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to =
the
> APSS clock and CPR power domain.
>
> > diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dt=
s/qcom/ipq8074.dtsi
> > index 1771130f9d5ec..53cf2ef064efd 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
>
> [ ... ]
>
> > @@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
> >                       timeout-sec =3D <30>;
> >               };
> >
> > +             apc_cpr: power-controller@b018000 {
> > +                     compatible =3D "qcom,ipq8074-cpr4";
> > +                     reg =3D <0x0b018000 0x4000>;
> > +                     clocks =3D <&xo>;
> > +                     interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> > +                     vdd-supply =3D <&s3>;
>
> [Severity: Low]
> Should ipq8074.dtsi hardcode vdd-supply =3D <&s3> on an enabled-by-defaul=
t
> apc_cpr node?
>
> The s3 label is defined in pmp8074.dtsi under &spmi_bus, which itself dep=
ends
> on ipq8074.dtsi.  Referencing &s3 from ipq8074.dtsi creates a circular
> dependency between the SoC and PMIC files, and fails dtc compilation for =
any
> board DTS that includes ipq8074.dtsi without pmp8074.dtsi.
>
> A board using a different PMIC that also defines an unprefixed s3 label w=
ould
> silently bind the wrong supply to apc_cpr.

All boards, as far I know, use the companion PMP8074 PMIC, which is
modeled in pmp8074.dtsi
and will be included in the board DTS.
We could include pmp8074.dtsi directly in the ipq8074.dtsi, but I dont
think that is recommended.

Or we could set the 'vdd-supply =3D <&s3>;' in each board DTS?

Regards,
Robert

>
> Leaving apc_cpr disabled without vdd-supply in ipq8074.dtsi and setting
> vdd-supply =3D <&s3> with status =3D "okay" in pmp8074.dtsi or the board =
DTS files
> (matching ipq8074-hk01.dts and ipq6018-mp5496.dtsi) would keep ipq8074.dt=
si
> self-contained.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.97=
0498-1-robimarko@gmail.com?part=3D7
