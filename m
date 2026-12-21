Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852811;
	b=1A7b+OrToshBsKC3kGravA1imMaj2oY43QdvRJ/awB702pFJuhks41t84VR2HozLPIVm
	 idYzS5Kev04QBCvqGN05SbUsMpi5GIlcMGr6pbscdn26K9aYV0eOST1Sb7UW/Z92KwE9N
	 ZTe6VGgkgzBPosAVtdDkwS32Iuw7Dfy29UZPn9aOr3EwdEGXc23VjkJ2Urg2YGmvIVkXF
	 MOFc0o5EovdVVvbPZ3mANT/W4FFglKmzgE6sTBDWke3dRCMmj14wJG14R2i1EvYVu5fnt
	 F1emwcffWVoITPLwPnhEsC64EW8ARPDzCaIJiIcwM1YWmuK71AF5PZRepNqJgPtr8ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
	b=aCxpvnyLV9so34Mazg+sWH1F+AlKQTVb3P9+3nWiEP/LNpZionfmdN5V/Zj75RX5Khhr
	 QPAgVC9/x9cvBKfTkRKGj3f+hrCOFr1s8IRFeDmZBbvA6iCsUjzBKc5woXIky+UjxtTyM
	 D5maCxkVFWRpIoAbtaJlmCvG4AprKN9m2gh1K8swFRDEH0XdAfs2tH38ah7RTmLFBefF6
	 wgThWX+WTT55nJ7sCW7CEJfxFxiW6yiYuKNMYoN+4YQ+350y06n0Xk+KRgHR2mOBM+cCU
	 tdGFUF2yAQmlYG/7efRtz2KwgxAe63AXseh7n1wdharBtGZOJwvs5theXH9V7Q15Beg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="Yh/BjNT2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AC0606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 11:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Yh/BjNT2
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e30a5a8so337323166b.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:33:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852809; cv=none;
        d=google.com; s=arc-20260327;
        b=FTMBCZmshTkevwT1DiNdD4auaYIrqNX7vGxe+JyooJ6N217ewEbhfawvdRmTkDwTYD
         6ANecQYYab0i+sWBteA7Q4vBjpIHLXLBxCp5rjz2S8RMzZKY6fUJTgtwW0ZALI8wC8FK
         hJzyVejG6GfOQr+wFuQRIKA5PFICJnM/xT8hIfPE8UplGOF1EE8l4zZKhCm6wm3d+B50
         /NW94jMNnWfPVYF4dOdokqMng5/6UOA4+K3XOnK5z+94pUKGY/tUVEOQJ3louePv5Dw1
         EbDi9gJq2kHtbSiwKoH/1rl+4MdjDKWqB7BHdTzlVMpBJmln5yYe8o0QRUKRlOmjlbBZ
         dGeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
        fh=q+lAnyMLFlesM+r4Nm6e+FJHPrrclF7hljeXIMHpoRA=;
        b=kC4rlflkd2/oBGk8D/hk1h6NvcCOHh5696Std6c6ddLyZ10RPqeaEJjUuYGmfhiaUe
         p21wiGXRR7m8pxhbP0vmwtGH8ZhvtSxZOHpgMNvRAFLWJU6pYj3LoXYJf9LmdHPKi6PF
         zMTqdewvrjVByWxgTzbHTg0Ir+Z5Wu81uHpv/aFBHhiOoz2X4qUq7B/FlbtPfqHaHO1j
         ekxDSxxU4KfSIkEpBV4GDLOfdpFgg1PRyR/P1NdUt5FMWCltxznECR7w1dzj36yHQVWW
         tMmxn/uxiku0SvvYwQOORgj0z3UthroMa/BgNI19V+qnCSPoCIWy4fCzUd2Yb90etHhY
         kkGg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797852809; x=1798457609; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
        b=Yh/BjNT2caPtks6mVpNa950n6emvXpk5t9rUp5ajfToYNYHi52uw35876SB1Vx6/Xf
         tXjDI6YcwpXbnvEbXpdpVWyEjfauhVw5GkxcQa/f2unRo2CBQuiNzlyhfoZJu0Gt25t3
         DO6qSG+3G4mu603XeL3mTHrKigkU6Cu99Fv1L7nXR+zH9tLalLaPzvhfGDytK2dUb05J
         +6FRKPd4iE68XIzxlNzlHlc/5z2gaCzEp9SjSaFdm5S6wVSQHLkCnwFbDVG7p44lu2o4
         MPuoeTBFXzxrg1Ymp041ouW50h1SgL1LeuZANhEOEIhfp1A+TxlHsAVX7IwxWrppyM/W
         jdMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852809; x=1798457609;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
        b=tKtA1kqdPi8wGH4PzbY8EjN2Ohx3aI5KEHTCf1wcUsiu5GI3mr/06/2CtwSZ0JO8nU
         IIYX0eVlNVyEQoYWbI0+HWSe0EapjTid2Z06i7/EYlp7pAiTnmB29QPvlRB7IkHj+bWB
         w5YUJryvELf1d03XejZI7k9jA6Lwo0+rEOPe9yGfIdB5jjpW0kqLku4/8nDD05oJKGk2
         1DFF2Cr3aGzbZPLg5JbqJbsP2a1VkXUwr/9n3+lNt49g1C3OX73t7TNysby66AqqObWI
         atZY7SL6aFHvryPpyPhoD+0Z+c9KPK5NMzgHce0c2jnkwjNhZyXF9CHGsjg0UyMnhzlg
         DOQQ==
X-Gm-Message-State: AB4q+uFKnOQoew0MxK3Zcgg8x9qyuGVsF2hI2MgLWjGsKRm6MXzMm4Ji
	61eS3ZlvXzGl/BJGzpXoqS4n23CRrOHhV0J56jSfWPyxm0x/OxVPwodUKrXtyjrsSPBVKqp/yOy
	EYRvdgzKUdM7toQ51hJZGfORP2gyxWjjx35MdmOoVuacsMbEvJRDkfaYuMQ==
X-Gm-Gg: AZFdTZc2keUod+VfEC+XTtzck15OG2KLQKalWqFYjWBiw3IXe/I2u1Uibj3LdiwYF1G
	cftIAppHFm7nAdp1xamVAWwoihEJoAoNopatDFCKarraiotTkyE27Vy2CkWFluh/2C5k/KPuITn
	s8k6ftQUngMl9uCgNOsCxUttWx4ZrzQRfBRk+Q6DUNVuEOy51f7UwNoOzJNO99kziesMqz1gcNR
	C8f4zKSSO4iUq+SbQ7GZfi3rkND52Z0t7jA6KglJQK6ebK/9XPIgpbn4W1F+HG9KENy9K7tpq8F
	ljzR2gaOzHrataG9CCFZhiT55uiTId/pC6jDuq66CKi0v7ht4IykolM4RPwSjAtnlAUrtsVOwTx
	E+uuiavICKcDCZy9So6yahosLlEm1/36gRuPBSi6tJHn1nIiMcsNCbjJeLhXVCW6FuYB/s7o79T
	Rsyf0SHVudBYtz
X-Received: by 2002:a17:907:9485:b0:c55:92bb:2368 with SMTP id
 a640c23a62f3a-c599c1ff453mr397748166b.1.1797852809182; Mon, 21 Dec 2026
 03:33:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net> <sashiko-outbox-281515@kernel.org>
In-Reply-To: <sashiko-outbox-281515@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 15:33:21 +0400
X-Gm-Features: Aa3M54qJaw-MBP4mLj3VC3NGhPjA5RbUjz7NpT-ll6STLY9whBVzt95yofBZBX8
Message-ID: <CAKTNdwE7upF=wKsB=MNyytssn49TY9YrLY5gUrjK8BWZrG-3qQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled
 rates without sink SCDC
To: sashiko-reviews@lists.linux.dev, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:03=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/display: hdmi_clock_valid() omits info->is_hdmi in
>   scrambling check
> --
>
> commit e3b4dc1f771dfc3b8cd360e5f6654a71fdab80ec
> Author: Alexey Charkov <alchark@flipper.net>
>
> drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC
>
> This commit rejects TMDS character rates above 340 MHz in hdmi_clock_vali=
d()
> when the sink does not advertise SCDC scrambling support.
>
> Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel=
.org/
>
> > diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/=
gpu/drm/display/drm_hdmi_state_helper.c
> > index 7cdb7ca3dc12f..0d56701611da4 100644
> > --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> > +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> > @@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *conne=
ctor,
> >           clock > connector->hdmi.max_tmds_char_rate)
> >               return MODE_CLOCK_HIGH;
> >
> > +     /* Rates above 340MHz need scrambling, which is set up through SC=
DC */
> > +     if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
> > +         !info->hdmi.scdc.scrambling.supported)
> > +             return MODE_CLOCK_HIGH;
>
> [Severity: Low]
> Should this check also require info->is_hdmi (and info->hdmi.scdc.support=
ed)
> to match drm_scdc_sink_supports_scrambling()?
>
> drm_parse_cea_ext() parses HF-VSDB/HF-SCDB via drm_parse_hdmi_forum_scds(=
)
> independently of the HDMI 1.4 VSDB, so a malformed EDID with HF-VSDB/HF-S=
CDB
> and SCDC_Present but no H14b-VSDB leaves info->is_hdmi false while settin=
g
> info->hdmi.scdc.scrambling.supported.
>
> In that case a >340 MHz 8 bpc RGB mode passes hdmi_clock_valid(), and
> drm_connector_hdmi_enable_scrambling() then fails with -EINVAL at enable =
time
> because drm_scdc_sink_supports_scrambling() requires info->is_hdmi, leavi=
ng
> the link unscrambled.

I don't think this one is real. I've tried overriding the EDID on my
4k@120Hz monitor (dropping the HDMI 1.4 VSDB), and it detected the
clock and locked all three channels with all error counters at 0 using
a 3840x2160@60 mode in a now "DVI" mode. No errors, contrary to what
Sashiko fears. None of this is spec compliant, of course.

I can add `!info->is_hdmi ||` to the check for v2 out of abundance of
caution (it's cheap). `info->hdmi.scdc.supported` check is not needed,
because `info->hdmi.scdc.scrambling.supported` can only be set when
`info->hdmi.scdc.supported` is set anyways.

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-hdmi-scd=
c-max-rate-v1-0-d0c2a13cb690@flipper.net?part=3D1

Best regards,
Alexey
