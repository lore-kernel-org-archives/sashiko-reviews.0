Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853817;
	b=FWd8T1V9v//tgAU0qoHJU2tl8tHt9dPIbRcUZ8hUcrZ3s+vo10f4Pt/LCpwPURRiwLoN
	 IVkRhCXrWVz9g6rFtN1H2wvSZAm8YJzw6bSKi1EN9TA7rK/8L5TrZkXAiDlBw5meuWLHz
	 hQb3Hm6jcAByLDlHu1I27YHUr+DjL4HqLrS5Pn6J6vQAOJjnYjJEO+Hqucm5rqUpL7bHS
	 zcmUlyMdlcuEiUOUZiMuKCxValF5sjnHPXTCcwm2Ud2Tq+ViCv8tZnCG4K7LVv79fclSM
	 78VoxzpPtQ3C4pd1o/ivQFOWl6BVMGi5hnX6/RluUNS/rY1O5sD7NVBuqIB23JAMj4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
	b=yvv8vz7DXJfVrOBL0jpEArTlF1OMByYXKQcgvtmj1DucmY81AlTnUqmCZPvqccBW6Wd2
	 VP1Y0A5wQFRJ+4Xp3BoBaD5j/KHiN1JGvVy8TjKIgJXkkKVRePSjVSw0VFT0Rjs2lUcqg
	 AiN+jzWtvhxhiXg3UDS+VlDRkZCFPwpGFTFvhSHX1BAXn43nFnJR9LVsG/JS2LqqYye8+
	 DZcXMvhJ+i4z40quGtkxM/z7fJiF58xG8iNTIJSCpZ+oiSMOI05D1MqvLUcu9Pmt1ncgg
	 pWP0ZsERsmcSLwJ8VqyhYowrfdo8ttRYrSjsVtviW4f9kVS+VvdnF4axSse74YXe8Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LR56Q4M1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493DF606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 22:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LR56Q4M1
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71acd8968cdso78468eaf.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 14:03:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796853816; cv=none;
        d=google.com; s=arc-20260327;
        b=mKqKapZizwVFm7QF56IRZcUySH1/jFoti/8kj2VB6TGp6vmp/vYywAF0VzMSsAu25w
         tqSTynzQn2CmqVBjg6zCNiZ6H/nRDC0U4w33ASV8DVSjQlVziNm/21O5ktJC1Thv8CmQ
         CDv6xTiqNKZXMtZJTAXCfd9GoVvqBEOO2Zcu6bFrs5XUBHe6PatcgRaUozmRoe2J7GQf
         bYXL5AFdiYG/y9bJgPVtnJXfQG7SwFlap9NgxEwGMI/bIPcv6t4ws3PU7Y3Hw0Ki8wXR
         L9BImsu3Argt4qOJkE++W732W9w9P//Q1geZUp182AK8N2QPp49r3EA6tdjFTOT3IEb4
         aMvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
        fh=PDhgsrir5YNBsZiyrO67cBzjpuG/tQVQ23AwtNV2S5A=;
        b=g0B/kASKWfgWBMyGg5DEdB+sOPa/hv5qtxlETKH9lzR1XCIcVYZ6UvtuFNLwI45+A4
         UqE2tPdV9LPcEmJ/5YX8wLjNkVIRabTL0wAWyUByWjcy1yaBIrAp9TzDtcuPLizEAtu8
         cal6GggS7jdspYHaYS/PbLEKocD/e7agP3A5lusM8kE6fJFNTQ00V3mXW+sbgn/9yLaa
         IhWwISI8iC6QLCJCT6GA2Zxa4IeecGWXw8X0DnNeb7voQUAtT9uSanSj8PRJJN7+CCO9
         eVz6mFS0eT0jyd1LTCvDgTGpu/1YICEjRrLXbU9xn/5nZjMllbL0tHGkLv9m+Ovj+mqZ
         ikNg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853816; x=1797458616; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
        b=LR56Q4M1rO+27Lh8v6mxX5FG58vBZiz6lbIJYICmpCmknmvnMEJn9V67RNzB/ivF1b
         2kzuZob3Pe4NSLBzShjTbQ5gGWQ0hCjYcC7ZNJyCG6asgCheMSoIsbzDnT8/Paw+eEms
         Y4bsrnA+dkpyTSDi8LUaTEzPSSHRzHlU8EfZGrlgamMrpsibAWvoRvr6LTgVBD3++Frt
         DCYC5VmjslY8rAqk25DT/cOcd5aNPXjRsfa1OPQfAcB8AsKEl80gBck5BoLpAt6+oYG0
         LPcpB7Fy1MEyY7wlgoaVW9T9fyOSMgjh9X7K5QY/BH8ZlCCR9nCrjNw4z9f1CJKnLyDc
         yXeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853816; x=1797458616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
        b=GxOuGW7wRovJ+rSqBqZvvhlYlB87SSRNvEuZ7HwabTPGwy1yYDlHmmAThn2tXSk4vQ
         SKmG8W544uAYuNJB6LBAttCLot3Dsky0DTlqUVXREsF8thDjwCRnxX/t3GpvZKdjBRLC
         vZ0hZ0vTYrIzbO6dcYwa2v9Pk3oE3fdXY8QHl5j3ZmAY5uz1OOQ1+0zzmE4SXlKGH/gN
         0zgpizp+mfHrLrtkGUndf5yovVLA44sVqCeTo1MNRepH5KLdXQyc724VzWY+eQ+65R2K
         bo4uA95+cAS4jtNr+FJw2lmu6icOfMnbxKBV5eWLddljp7Dry3s815sxMfIvOU48Y6lk
         5p1A==
X-Gm-Message-State: APuU4Z9QP3eQhReD8thFlf4WqCxSjQB7mx3cWe4t1pyf6FdSUJczVqLP
	6VwV9JETyn5FGWCpMmf/FRwfJquoUGRsFMTa7/fRFpSCrQKdP992LUirtGy5IjQTWMcdEH8YP8U
	5PLFz2KVkdpATzTIiUr79fkfirrFy2JwxoC1g
X-Gm-Gg: AZFdTZdwa5/KZ9f2iYRIQ3E1peU9DHLdOZBPKIciFabdSLN2KYSoWGquILbD90Vck7L
	HcDFpxoGPKXLxikuEV46hR5zjVl6KQ4omsUMhWecMlTbwpJQaEMsudP2Sr6LrL97JGr5wXJWuh2
	QBAY77ioSc7XIJr8lJYfk4siCyd7ddfS2I2xrxYvn3ZBhSGcqzVN4vsQ/Hx574aXnoIdS3niYDq
	+IRo5tzXeOnX74iGt6/wAGnxjq4iyHJGaIlMnmSydEgLkYmWwptmMbWWLljzAhLIvo8y0iGOKZL
	ONKFu9sPlkl9YPYnuDZUqemuUAQgQiTYkKXEzimvGrKe6E6WuOZSuosfABwtiXGoLbkYIVBMTEu
	/KvBs2MdChHJ5pymldZb5IM1CDr2DGYw25/cVvSmRgABqHnTyjR14kP2AlJp9algencDta5eNtq
	PEQzE+h3yW+2aGp2KKGAL9vT0EpzmK9iH82gY0l4QXwZoStlxa9xKJd/sfW+a+KgPm8Tee1vc6U
	rJ36RPeqg==
X-Received: by 2002:a05:6820:f168:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71c2aa75cf6mr3833582eaf.2.1796853816044; Wed, 09 Dec 2026
 14:03:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ngwYR5Nt4Ml-S-hCvIPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0PuicEm-Cs7xce2ZYQMw=@proton.me>
 <sashiko-outbox-253262@kernel.org>
In-Reply-To: <sashiko-outbox-253262@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 17:03:24 -0500
X-Gm-Features: Aa3M54oIJqh0s6zv3ko1HcTqQCl56nVtZk0Fg677878vVITXb1jt6a88H5zmjXk
Message-ID: <CADnq5_MZNOJ9hL-ni+Lg+BxPVtjMA-UohBQORvSzyWZKd5bnRQ@mail.gmail.com>
Subject: Re: [PATCH] drm/radeon: enable DP_VIDEO_ON and fractional PLL on
 iMac10, 1
To: sashiko-reviews@lists.linux.dev
Cc: Tom60chat <contact.tom60@proton.me>, 
	"amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 11:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/radeon: unscoped iMac10,1 quirk in
>   radeon_atom_encoder_dpms_dig()
> --
>
> commit 92710580d0eeb4314a2371ad8a3b2562100b26b5
> Author: Tom60chat <contact.tom60@proton.me>
>
> drm/radeon: enable DP_VIDEO_ON and fractional PLL on iMac10, 1
>
> This commit adds DMI_PRODUCT_NAME "iMac10,1" alongside "iMac11,1" in
> atombios_adjust_pll() and radeon_atom_encoder_dpms_dig() to enable
> RADEON_PLL_USE_FRAC_FB_DIV above 165 MHz and ATOM_ENCODER_CMD_DP_VIDEO_ON
> after DP link training.
>
> > diff --git a/drivers/gpu/drm/radeon/atombios_encoders.c b/drivers/gpu/d=
rm/radeon/atombios_encoders.c
> > index 5b9c72bf40994..3150dd8963809 100644
> > --- a/drivers/gpu/drm/radeon/atombios_encoders.c
> > +++ b/drivers/gpu/drm/radeon/atombios_encoders.c
> > @@ -1739,7 +1739,9 @@ radeon_atom_encoder_dpms_dig(struct drm_encoder *=
encoder, int mode)
> >               if (ENCODER_MODE_IS_DP(atombios_get_encoder_mode(encoder)=
) && connector) {
> >                       /* DP_SET_POWER_D0 is set in radeon_dp_link_train=
 */
> >                       radeon_dp_link_train(encoder, connector);
> > -                     if (ASIC_IS_DCE4(rdev) || dmi_match(DMI_PRODUCT_N=
AME, "iMac11,1"))
> > +                     if (ASIC_IS_DCE4(rdev) ||
> > +                         dmi_match(DMI_PRODUCT_NAME, "iMac10,1") ||
> > +                         dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
> >                               atombios_dig_encoder_setup(encoder, ATOM_=
ENCODER_CMD_DP_VIDEO_ON, 0);
>
> [Severity: Medium]
> Can this unqualified iMac10,1 DMI match regress iMac10,1 machines with an
> RV730 (DCE 3.2) GPU?
>
> Apple also shipped iMac10,1 with the Mobility Radeon HD 4670 (CHIP_RV730)=
,
> as noted in radeon_atom_apple_edp_pwrseq_restore() in this file.  Because
> ASIC_IS_DCE4(rdev) is false for CHIP_RV730, this check newly invokes
> atombios_dig_encoder_setup() with ATOM_ENCODER_CMD_DP_VIDEO_ON on DPMS-on=
.
>
> For pre-DCE4 GPUs, atombios_dig_encoder_setup2() dispatches to the legacy
> DIG1EncoderControl or DIG2EncoderControl table, whose v1
> DIG_ENCODER_CONTROL_PARAMETERS ucAction only defines ATOM_DISABLE (0) and
> ATOM_ENABLE (1), not the DCE4 ATOM_ENCODER_CMD_DP_VIDEO_ON (0x0d) action.
>
> Passing an unsupported action to the RV730 VBIOS can break working intern=
al
> eDP or external DisplayPort output on those models.  Gating the iMac10,1
> check on rdev->family =3D=3D CHIP_RV770 (or !ASIC_IS_DCE32(rdev)) would a=
void
> changing behavior on RV730 iMac10,1 hardware.

@Tom60chat can you verify whether there are different iMac10,1
variants that might need different behavior?

Alex

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ngwYR5Nt4Ml-S-hCv=
IPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0Puic=
Em-Cs7xce2ZYQMw=3D@proton.me?part=3D1
