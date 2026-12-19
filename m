Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714174;
	b=0TftbaPe24uCfIZYbJ98pTguehzCky4lUg5mxIYKJbHuAkRurxoNXuos7cIC0DBGLKXe
	 1OOsLdr5gkUCt08A60xI/og3kaiU2MzX35WbA17qsaFyHoqCAczR3RHkfywQ+X6iHYYAf
	 Bo7ECkkbBLrjZEU4/bMqp60er15DLAjlbyf/4W8MpzLsRJF9XeQ+6+tDH1eca9c6I84y2
	 ZtERN4dAKmYmM4+OalPpDnSoMglwDGIbKkc2Je47+c18mR2r2ghCjfv+5lkq2HwR+YJHg
	 ffUCitG8Mreb+YdhFm8Ct/C/JReVML0wtc/WCWfA91m7lJBYrQLHPrIPz77UtYSkUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=49JOjQLa/9L1Ph9UgXhSvGIUkyAdzTVejKPS7chCnik=;
	b=RPGm8YSMId9vdD4KJEhO4uB1IiRiXMwi/TZCzx+TxvIPJh46oKBRFOISqmfdeGI1xG04
	 oU05XMjtPr6Fr+OxqNufKiT1i5GgRhnSOokQuXu5xW0bRuNSvjrd4hmi93L00wfZHB7cx
	 IOT4swlOkQ2C8lYU1NpIIo2pO7qU4/EKD65rMlZs3Z4gi0tFbEgfZOLMWW0IXjDZCjbE+
	 bMIo241SCBepBPqUcNkvq25nR1CzoS9F7sR3uAePU6I8xyhm3n3hlkofl5ZXfjy04svD8
	 WzNe8hKqvBKY0e7r3QzodsHsa26kiSBZNwleMNJk9Pv4EnD1PR/J+BhsBdjM8bTnGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo+bQlDl;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D86D606A333
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 21:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D86D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo+bQlDl
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ee6f64b432so436593f8f.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 13:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714173; x=1798318973; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=49JOjQLa/9L1Ph9UgXhSvGIUkyAdzTVejKPS7chCnik=;
        b=uo+bQlDlDLSFjTYjs24u4IbdT2GUz1X0ajubdccys6cFMsmDPT35d/sTvPG8/03VbD
         CWiJ5KDcFOv9Ida7eTwbO4Lma/QLeakd1sWW6cDQMI7UEOfNm/qykmMEwFd6aNrKVqL7
         +Q+ql6vgEfoLRHiqnpr9J/OgQ+kEFlBciGEOozI861VEWUmo1wk5bI7l5R2/V5PVPIjO
         wTah8OiwIktz3Hz8P70TTns+6sfLGlV+208qJkBIH1CIOgr2vGgbtBggpgrpXMxfv3Vi
         b3Syvr4iWzxvkvZ+3MmW4tTYpCnBOa0h+7MGIu/8N8/yvlRM8l0shZmkHmeyVtIsftn0
         5gvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714173; x=1798318973;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49JOjQLa/9L1Ph9UgXhSvGIUkyAdzTVejKPS7chCnik=;
        b=t+t/RbKy2XQVLjGAIdOeODsoaSASJ+RMlkBu19nubfD/bAWfq2BqUVHWx20sCEjV4N
         5OKcPpoaWeZWi4tDId8Hc3RBNT+zynPf6+Mvq15JKDg5mktPrrH7PUBomaYcfekuTSGG
         f9nv6hhNkyTe/xdg1bGnmuVavUNGZhcPyJEL40npIvH9URVS/652JQObjrvw5XY7riC8
         /Xk/9siQLLxYI8S9ZJs4hKp3ODzbBOF2DQoTIfYpo8LV7CEV+Vfnk8m45jo1MuZ+XTpj
         f4Abo7uhvlyAOlGNQa2Px6ebtQpcaSFhpKDaXbAhQScLlT4p62sfYRfXaUHFIoJVWUae
         VlFw==
X-Gm-Message-State: AB4q+uHwhifwj1y6Fc8mcVbNL3fbkh1Uf1P1M1GSMedUGjNz4aTy/ram
	CADQsg/hxTMG2PUnsoUUTlJMxCN64P1fTWX7ydmc6AKpr/EfGwO7YjgS1DCkdg==
X-Gm-Gg: AZFdTZfkRTZHDzL1RTj6RGajEcN/uk0piPwme8vR2K0pAq/HEs3MZmqFRKQDCGFEr78
	QwmhFQSEM3tShClkqGXlY+1zyHGJoDXla74TVsfKCWibi5aQoIOGiwxEb15NHN+Ps4spqAU9cMd
	ogCb9BVHXiqEp+ifdn0tLYbGTHIBVW3vCfDscx4QGgpEQGmh00gVgseUSGfwkAQtNEtSnrsvXRH
	x1WKi+BAqLCQVGyPnN5geNBJdoAbjzbckKWs5qUIE1aW19VQNgYp+vjVfrwd9aSqu3A68FuY1PR
	cJQWOJMSg0t3VwFxEJdoOELKiLwN0dl+tWyNVC+TGw2dK7rvKD72o4C/SLWhzXPs+80eoKeC2x+
	bYM5sGN4HSxz4oU9zcYh1/DqTe/I1lK6+szQoD1GqQAhLmSg3NysBCueNEXeXTZLmEo+aguUgtL
	DmSwU1oRUtlYCrX36BbH07jeNw6yBVpc5WpZzxdNuCqkZQ3Mm17m7nqHWFQwf6uDXvtr31thVVA
	5cbyDRkQ93W0nK9Xf2Rntl9esMWLbUuvgx+cSZILfpQCr4TIqE67Bkbj1GzlrnlUA32OSECT3DN
	S/99dI/QYFnpjh3Hyt1ipYpaq0eltLNZLe3YUvv+Iv6HEE3H7SQWAGLjGi+0HL9PYs9XjC3zgxc
	HXweklPpFBwmg2kg8T3hyzPKteipAtQ==
X-Received: by 2002:a05:6000:4a11:b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4eee36c7f22mr4698334f8f.21.1797714172757;
        Sat, 19 Dec 2026 13:02:52 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm6137736f8f.42.2026.12.19.13.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:02:51 -0800 (PST)
Message-ID: <3f70383a8adda01e0a6b6b3ed30072a4fdac3a98.camel@gmail.com>
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-sunxi@lists.linux.dev
Date: Sat, 19 Dec 2026 22:02:50 +0100
In-Reply-To: <sashiko-outbox-279824@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279824@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:47 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ASoC: sunxi: component registered before DMAEngine PCM in
> =C2=A0 probe()
> - [Medium] ASoC: sunxi: missing reset assertion in
> =C2=A0 sun50i_a100_codec_probe()
> - [Medium] ASoC: sunxi: system suspend leaves clk_dac and clk_adc
> =C2=A0 enabled
> - [Medium] ASoC: sunxi: missing precious/readable/writeable_reg in
> =C2=A0 regmap config

All of the findings make sense, I'll address them in v2.
pw-bot: cr

> --
>=20
> commit 8c2297fe0bd0dfc974421f418de99a9837ec442b
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> ASoC: sunxi: Add Allwinner A100 audio codec driver
>=20
> This commit adds an ASoC driver for the audio codec embedded in the
> Allwinner A100 and A133 SoCs, exposing the playback and capture FIFOs
> along with the analog DAC, ADC, headphone, line-out, and microphone paths=
.
>=20
> > diff --git a/sound/soc/sunxi/sun50i-a100-codec.c b/sound/soc/sunxi/sun5=
0i-a100-codec.c
> > new file mode 100644
> > index 0000000000000..f9c8220caccfe
> > --- /dev/null
> > +++ b/sound/soc/sunxi/sun50i-a100-codec.c
>=20
> [ ... ]
>=20
> > +static const struct regmap_config sun50i_a100_codec_regmap_config =3D =
{
> > +=09.reg_bits=09=09=3D 32,
> > +=09.reg_stride=09=09=3D 4,
> > +=09.val_bits=09=09=3D 32,
> > +=09.max_register=09=09=3D SUN50I_A100_CODEC_HMIC_STS,
> > +=09.volatile_reg=09=09=3D sun50i_a100_codec_volatile_reg,
> > +=09.reg_defaults=09=09=3D sun50i_a100_codec_reg_defaults,
> > +=09.num_reg_defaults=09=3D ARRAY_SIZE(sun50i_a100_codec_reg_defaults),
> > +=09.cache_type=09=09=3D REGCACHE_MAPLE,
> > +};
>=20
> [Severity: Medium]
> Should sun50i_a100_codec_regmap_config define precious_reg, readable_reg,
> and writeable_reg?
>=20
> Without them, reading /sys/kernel/debug/regmap/<dev>/registers while the
> codec is active reads SUN50I_A100_CODEC_ADC_RXDATA, popping samples from
> the capture FIFO and desynchronizing DMA, as well as reading write-only
> SUN50I_A100_CODEC_DAC_TXDATA.
>=20
> It also reads all unmodeled and reserved offsets up to
> SUN50I_A100_CODEC_HMIC_STS into the maple cache, causing every later
> regcache_sync() on runtime resume to write them back to hardware.
>=20
> [ ... ]
>=20
> > +static int sun50i_a100_codec_runtime_suspend(struct device *dev)
> > +{
> > +=09struct sun50i_a100_codec *codec =3D dev_get_drvdata(dev);
> > +
> > +=09regcache_cache_only(codec->regmap, true);
> > +=09reset_control_assert(codec->rst);
> > +=09clk_disable_unprepare(codec->clk_bus);
> > +=09regulator_disable(codec->avcc);
> > +
> > +=09return 0;
> > +}
>=20
> [Severity: Medium]
> Does system suspend leave clk_dac or clk_adc enabled when a PCM stream is
> open?
>=20
> sun50i_a100_codec_startup() enables clk_dac or clk_adc until
> sun50i_a100_codec_shutdown(), which snd_soc_suspend() does not call on
> open streams.
>=20
> Because DEFINE_RUNTIME_DEV_PM_OPS() uses this callback for system sleep,
> clk_dac, clk_adc, and their parent audio PLL stay enabled while
> codec->rst is asserted and codec->avcc is off, wasting sleep power and
> clocking a powered-down peripheral.
>=20
> [ ... ]
>=20
> > +=09codec->rst =3D devm_reset_control_get_exclusive(dev, NULL);
> > +=09if (IS_ERR(codec->rst))
> > +=09=09return dev_err_probe(dev, PTR_ERR(codec->rst),
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 "failed to get reset control\n");
> > +
> > +=09codec->avcc =3D devm_regulator_get(dev, "avcc");
> > +=09if (IS_ERR(codec->avcc))
> > +=09=09return dev_err_probe(dev, PTR_ERR(codec->avcc),
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 "failed to get avcc supply\n");
> > +
> > +=09/* The hardware is off until the first runtime resume syncs the cac=
he */
> > +=09regcache_cache_only(codec->regmap, true);
> > +=09sun50i_a100_codec_init(codec);
>=20
> [Severity: Medium]
> Will sun50i_a100_codec_probe() leave the hardware out of sync with the
> regmap cache if codec->rst is not asserted here?
>=20
> If a bootloader or kexec kernel leaves the codec out of reset with
> non-default register contents, the first
> sun50i_a100_codec_runtime_resume() will not reset the block via
> reset_control_deassert().
>=20
> Because regcache_mark_dirty() tells regcache_sync() to skip registers
> matching sun50i_a100_codec_reg_defaults[], those registers stay out of
> sync with the cache until a later suspend/resume cycle.=C2=A0 Asserting
> codec->rst before enabling runtime PM avoids this.
>=20
> [ ... ]
>=20
> > +=09ret =3D devm_snd_soc_register_component(dev, &sun50i_a100_codec_com=
ponent,
> > +=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sun50i_a100_codec_dais,
> > +=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARRAY_SIZE(sun50i_a100_c=
odec_dais));
> > +=09if (ret)
> > +=09=09return dev_err_probe(dev, ret, "failed to register component\n")=
;
> > +
> > +=09ret =3D devm_snd_dmaengine_pcm_register(dev, NULL, 0);
> > +=09if (ret)
> > +=09=09return dev_err_probe(dev, ret, "failed to register PCM\n");
>=20
> [Severity: High]
> Can calling devm_snd_soc_register_component() before
> devm_snd_dmaengine_pcm_register() bind the sound card without DMAEngine
> PCM support?
>=20
> When simple-audio-card probes first and defers onto unbound_list_head,
> devm_snd_soc_register_component() registers both DAIs and synchronously
> calls snd_soc_card_rebind() before returning.
>=20
> snd_soc_add_pcm_runtime() then attaches only currently registered
> platform components without deferring for the missing dmaengine PCM
> component, leaving the card permanently bound without PCM DMA callbacks
> and breaking playback and capture.
>=20
> Calling devm_snd_dmaengine_pcm_register() first avoids this because the
> dmaengine component has no DAIs and will not trigger premature card
> binding.

--=20
Alexander Sverdlin.
