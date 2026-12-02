Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226838;
	b=U2/0M4wFUu4geeFA9xv1XFFb5yVhZ10gKqNH2nMa0IMq3LjPp0gFfoCzYYEGDfSahvd9
	 L9VFKZGJH8ujw6PNjLqBD+87sn6cbscbJIv146N7K/jBiyDi4vLYy9lHDenXJapBoaVD0
	 OX8b4vl9PrQQZpfV4XiPITukGROfiIecFuImStaNUV7mEUVd1uhgeKvG0090VSnAtckCC
	 NlP8vEpAVjsNBwfmwdPYrp8f1sC/SzZnJugAuzWW7oaLkO/8GaJiwf+y0+ScpqX1hRWMB
	 ylRjCzGlCufm5m8lG30lbYK1pI/B8iKzTd0CsM18WmFZk5OcU4swmFK2BkkzkZ+D6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226838;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ip+xMat2sl8ArattsXeH9mqTYAZaV0MyGK4qwbEKIlU=;
	b=h7bJWYmH24vSHnNtdJU3R8GDz2kRCyBM/H8g81wNUfnriFAatDM3cqDCjc/ZXfqCYRn2
	 8YgrQNWDGxtixEnkk31Oay0Bdc88yYA5CpMiV+iAgI3sSOP48pFN/bD4iWPESZ7Ey8Jph
	 cu8+0CVsVJzZid86JouPgKpSoo6lVtgMy32MrBKDzrIxN9GM9KuG/2f1juhNFHedCiWRL
	 TSDVzAHnBkYp99c/+NQjdcG7rPoj7P3GaH9z+iKRsfrPzAtr0GzaZ8Obmgyg55w43Dr/8
	 Xr8YCbFpCxUxTX0dgRhtDfPxHYbC+V1ZT2Kihi2JVHON7Z0Nhe7rz3W7yLwlVsppBPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B01606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 15:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862d919fb1cso6495330a34.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 07:53:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226837; x=1796831637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ip+xMat2sl8ArattsXeH9mqTYAZaV0MyGK4qwbEKIlU=;
        b=LiEQ2zXFsUCC1WijIVBCpkYgGzq9YH2WZ/mlLEUtLg0tey9IVg4udSXkuEpByG6xRq
         NQ49PPX6pF2hF+fidqcgy8OwH3lpc8eE4aGvWe13axpVLGVpesxwyZnBCovwsK3z+qyW
         zUwCvBvn6+wq2SfcgTefr4O02olb5VjZR5TtRfLI6MrlP8PfavuxHBrzq0PvyiQfygjn
         h1YXcIuFqWpjrqQsN349SekF1OggC3wAeFFFIlvWBodJSPgO9ubOC7puc4u65z1Pvbcj
         W4ESM2iHitcLBHdVTFr8r9Ino+DRoZHUHc4fEGh72C+uiWdEe8/NBT4b5oLFhEuVQxnP
         DNww==
X-Gm-Message-State: APuU4Z+HnV7CZ4gP+MiM6sAtWu2iYHbCYQQ1b+Zuz8pfvqi37qY8sf+I
	jUStWBlRvPiDjSwaf+SLsB7VijsfAC1wVgC4v3ZWMmPr/x7memal9EF9qtE7b8g=
X-Gm-Gg: AZFdTZcV6yL3C5V7sPPOE5OGKFTA+NWZTW/sa0tWVW3bMfa1u0uhbgJZR/BAvEUP2Mc
	oWgSnLnYku3fPAdzh8dGfpLCY2vX5M3hlIreCjHA4pxP/tG12SBfQQ/mlCC6NiZ156+hNArF4gN
	yKE0JPweu0qHbflTGhGlfmHn0qrhdkWYD1DOIOXlgwfZzhbziswfx6UhGHDuqIGtfRzfjV9zbUx
	uvFJBUJnN7E4Fj3B+ANnZoEvX8Rj+ucBmEdqpW2tpq3Cx3AZSbTSpT3MtI7ATsOKHkbxQMYZmXn
	fbUiYWyExLSBh0K3xt2PLMyZZQdbX8zyPV0Dsmw9uSVju77RGNcJjZBjqPl31j1KRdpbDkavkXj
	FdiNt/SShfE6YVYINR185AYvwe1+4JcGZOWdmbJBSNEyNy5mxCPCdyPOZFjOeok4y/JJyga1D4v
	VXIJwiZSuBc+SjNq8XjlNAAYftp8eFACDNQTGnb4TcoWhswOO/kGTPKD2sf7ZG+Y9Ny5p+Qzrdy
	OQWzzI+PiZIA0CHC9zoZBZdjiNYy9bZvARApKWVo41QVO2eIayMGSprxwqKqttftZwR01JLHLhd
	adNrKWx2FzjRwowEx23Y9ZyjeuHt5wfJ2FSdOLeUVz4r5nKTxotD7QFqQNg/Ms9La6EdnM+uRYK
	yZlNl9XYDNnakMyBNhsFMZ3nF
X-Received: by 2002:a05:6830:2b21:b0:862:a48e:24d0 with SMTP id 46e09a7af769-86315963916mr42568116a34.24.1796226837301;
        Wed, 02 Dec 2026 07:53:57 -0800 (PST)
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com. [209.85.160.49])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316822ad4sm28168885a34.3.2026.12.02.07.53.56
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:53:57 -0800 (PST)
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-451a49abd8aso12309441fac.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 07:53:56 -0800 (PST)
X-Received: by 2002:a05:6870:b0d6:b0:4ad:8667:442f with SMTP id
 586e51a60fabf-4bc8289cfebmr37306178fac.25.1796226836614; Wed, 02 Dec 2026
 07:53:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201153214.25157-1-fourdollars@debian.org>
 <20261201153214.25157-2-fourdollars@debian.org> <sashiko-outbox-243637@kernel.org>
In-Reply-To: <sashiko-outbox-243637@kernel.org>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 23:53:44 +0800
X-Gmail-Original-Message-ID: <CAAT15mPCm=b5g-yYOELTzfAq08n2xoZQWf=28BsCzisoynYMMA@mail.gmail.com>
X-Gm-Features: Aa3M54p__Vggx3igGiVPYqciYFSTWNKNlmSWVOjN6x_tJwXofKdKCHoh7PTFTfs
Message-ID: <CAAT15mPCm=b5g-yYOELTzfAq08n2xoZQWf=28BsCzisoynYMMA@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ALSA: hda/cs420x: lock inversion between gpio_mutex and
>   runtime PM
> --
>
> commit fa5307267e50e6ff89619572855f03b4f32adc6e
> Author: Shih-Yuan Lee <fourdollars@debian.org>
>
> ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
>
> This commit adds a CS4208 fixup for the 12-inch MacBook (MacBook8,1) to
> configure its 4-channel TDM digital speaker link, pin defaults, vendor
> coefficients, and GPIO0 speaker amplifier control.
>
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561
>
> > diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus=
/cs420x.c
> > index 6cba01228c271..d389fd8961d60 100644
> > --- a/sound/hda/codecs/cirrus/cs420x.c
> > +++ b/sound/hda/codecs/cirrus/cs420x.c
> [ ... ]
> > @@ -118,12 +126,55 @@ static inline void cs_vendor_coef_set(struct hda_=
codec *codec, unsigned int idx,
> >   * HP/SPK/SPDIF
> >   */
> >
> > +static hda_nid_t cs4208_mb81_hp_pin(struct hda_codec *codec)
> > +{
> > +     struct cs_spec *spec =3D codec->spec;
> > +     const struct auto_pin_cfg *cfg =3D &spec->gen.autocfg;
> > +
> > +     if (cfg->hp_outs)
> > +             return cfg->hp_pins[0];
> > +     if (cfg->line_outs && cfg->line_out_type =3D=3D AUTO_PIN_HP_OUT)
> > +             return cfg->line_out_pins[0];
> > +     return 0;
> > +}
> > +
> > +static bool cs4208_mb81_hp_present(struct hda_codec *codec)
> > +{
> > +     hda_nid_t hp_pin =3D cs4208_mb81_hp_pin(codec);
> > +
> > +     return hp_pin && snd_hda_jack_detect(codec, hp_pin);
> > +}
> > +
> > +static void cs4208_mb81_update_gpio(struct hda_codec *codec, bool writ=
e_mask)
> > +{
> > +     struct cs_spec *spec =3D codec->spec;
> > +     struct cs4208_mb81_data *mb81 =3D spec->mb81;
> > +     bool hp_present;
> > +
> > +     mutex_lock(&mb81->gpio_mutex);
> > +     hp_present =3D cs4208_mb81_hp_present(codec);
> > +     spec->gpio_data =3D hp_present ?
> > +             spec->gpio_eapd_hp : spec->gpio_eapd_speaker;
> > +     if (write_mask)
> > +             snd_hda_codec_set_gpio(codec, spec->gpio_mask, spec->gpio=
_dir,
> > +                                    spec->gpio_data, 0);
> > +     else
> > +             snd_hda_codec_write(codec, 0x01, 0,
> > +                                 AC_VERB_SET_GPIO_DATA, spec->gpio_dat=
a);
> > +     mutex_unlock(&mb81->gpio_mutex);
> > +}
>
> [Severity: Medium]
> Can cs4208_mb81_update_gpio() deadlock between mb81->gpio_mutex and codec
> runtime PM?
>
> During runtime resume, hda_codec_runtime_resume() calls cs_init() ->
> cs4208_mb81_update_gpio(codec, true), acquiring mb81->gpio_mutex inside
> the runtime resume callback.  However, cs4208_mb81_update_gpio() also
> issues HDA verbs while holding mb81->gpio_mutex, and each verb in
> call_exec_verb() calls snd_hda_power_up_pm(codec) ->
> pm_runtime_get_sync():
>
> cs_automute()
>   cs4208_mb81_update_gpio(codec, false)
>     mutex_lock(&mb81->gpio_mutex)
>     snd_hda_codec_write()
>       ...
>         call_exec_verb()
>           snd_hda_power_up_pm()
>             pm_runtime_get_sync()
>               hda_codec_runtime_resume()
>                 ...
>                   cs_init()
>                     cs4208_mb81_update_gpio(codec, true)
>                       mutex_lock(&mb81->gpio_mutex)  <-- deadlocks
>
> When cs_automute() runs without the caller pinning runtime PM (such as
> from snd_hda_jack_unsol_event(), or from mixer control callbacks like
> automute_mode_put() even after commit "ALSA: hda/cs420x: Support headset
> mic type detection on MacBook8,1" wraps unsol_event in
> snd_hda_power_up()), snd_hda_gen_update_outputs() releases any temporary
> per-verb runtime PM reference before returning.  If the codec is runtime
> suspended or concurrently resuming when cs4208_mb81_update_gpio() enters
> snd_hda_codec_write(), pm_runtime_get_sync() will run or wait for
> hda_codec_runtime_resume() and deadlock on mb81->gpio_mutex.
>
> Calling snd_hda_power_up_pm(codec) before mutex_lock(&mb81->gpio_mutex)
> and snd_hda_power_down_pm(codec) after mutex_unlock(&mb81->gpio_mutex)
> would keep the lock ordering consistent across all paths.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201153214.25=
157-1-fourdollars@debian.org?part=3D1

Good catch =E2=80=94 this is a real lock ordering inversion between
mb81->gpio_mutex and codec runtime PM, both when patch 1/2 is applied
standalone (via snd_hda_jack_unsol_event()) and with patch 2/2 applied
(for mixer control paths invoking spec->gen.automute_hook without
holding a runtime PM reference).

I have reproduced both the self-deadlock and AB-BA deadlock sequences in
our SPIN model and verified the fix locally on MacBook8,1: adding
CLASS(snd_hda_power_pm, pm)(codec) before mutex_lock(&mb81->gpio_mutex)
in cs4208_mb81_update_gpio() keeps all paths strictly ordered as
runtime PM -> gpio_mutex (matching coef_mutex_lock() in
sound/hda/codecs/realtek/realtek.h).

I will include this fix in v2 (rebased onto tiwai/sound) once
maintainers have had a chance to look at v1 and the design questions in
the cover letter.

Best regards,
Shih-Yuan Lee
