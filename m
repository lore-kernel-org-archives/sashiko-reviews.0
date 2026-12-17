Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797548934;
	b=HMKr3l7ObcKiRLy9ciQdOQEWAC3H+R9cjQnd8gQ4HP8IJ7XOzSv//tcMR2LsQ6gdh3tE
	 bd6om99KA6O4c6hIZ2BnLr2QruV8Wzbf+77vb/Gwh/c2RIb58rgULC/4Q588/UMLVqQvf
	 gBUJoyFVDwYdpyELAamLHonOx3+Kik+9bQ4hSqXwUPWCkN6FJ1KoTzqHMW9GgqjDJSsKC
	 wOfAXjQD62pzBAhFWxMKvkTJx/MkWiFOVc2ei5+kJ3MqX6rUon8b5F5tnRrE6Jj/mckz7
	 dOIUswhARsvt08b4zB2VV6YneD07NkoFnuCXs7d0ox5PtrrkHOqqvA7W/dzYskGyEpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
	b=e2TjAt77wlicTc+SKpSQellirdhBYmRMQofDITPU5gOlIvN/xGBbMG8I/FY13OqMUmdW
	 Q1ppHKnfkp0RuBq9jqTmTb5vOQtoe7RaQcFi3evl+aPI8Swb5WbmpOmA+AH8Wu/i58ZNK
	 TZS/n50VMHtlBoMIw+AVBmDWq45G6uJ8RNkxdbMI8FVa5Qf6Rh2/YAYNPyobQmWFD88YE
	 zEY+wylbbI8muMpGnWPMpsBE+PhC3WM+bPvABXNoss2H+FToFXg8VVVsdRAyEQz84X1ot
	 +InB7YgxWdQn8LtUPMlwRuiYQetQIVKqVJLtiJ1KgkQ7E7ii1Cr36UzKpndgG4R2F3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/cV3cgH";
	arc=fail smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B35A606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 23:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B35A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/cV3cgH
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso12783241fa.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:08:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548932; cv=none;
        d=google.com; s=arc-20260327;
        b=QgksY0QctDgqdolWq02VzIcgxZMKCEQmy73zzI6KCSlOW44YYywuulJDO/90JfzQwF
         qUKjT/UtBzEgUmJXQWOdcDYhyH1N/UrHf0WXbvXi7W+IiooYpB3CIUr/Q+QFe4xosRhu
         EUS69QwK5xx6JZdus8VTrxd+/tPPCa8f4alhXiQWLRzMfON2L0mrWbdtAamXYxBx0wfX
         EhJJj1dK5qfSSph7H+Ua9Rpfi9D1Gc7WL5MqM/rmBg2EfCb+JEiabJhIkPlPf099TroC
         bU0MoVmHxsDtm3ZK2jZmQ4TvocEPE99NQaUjeXQ0HIANO/e1kADbfdeF/EKxXGZWg6ak
         kuuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
        fh=abUwbh60MNqKEYhny2Pce+Z7A4G+aw3sxAGw3ftoZFE=;
        b=bQsNDbC0NVA3mFG62Q/xpd9OmOcLuMpsNOgjOC3iXwTGJtKVRVyPqe1tieR3Pli8hK
         8rGbTvNCObgxVOmqKQDzbHa3/i+y8AI6zPTxdd3atoYi1GUP+tGAEN+O9T8qDfAwxkZo
         L+aAvIFU7sMeG5/7vAEF6n1u2+ay+vkOQ8skOnbEo1f3mZZzaziFkmhHy/YioYuM+ejl
         nka4z+AY8w+5SgTzxwH/AZo8uPhs+mLYpkW1YBE2OXEZB0/Jf9CGmREypiqJZN2y1aIg
         rSPP4xZXpUYSFW4J+mvPXnYem43oQLwmcxZN+yxwZYb47XI7Cf/4gKAWQrJIrN0WYOh2
         3nXg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548932; x=1798153732; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
        b=Z/cV3cgHcnizZR7a9YosipJvfn2fVmX5Tu3A/tTZmHHPk/IEBL97ODjHM1EhIpCLCQ
         YsIZPA4rC5MIfANizqGRJJpurTFJM5v6+sfoF7c1VYtXKQQHLwwmY7RMt05ajpFxJ24P
         7pTSrw695PPZjZzR9+VoSLS/9x7FklQdRVzYxzJoOu9ypAdibv3hyC3DpKJ03rhzjaZX
         Z8g+g8LdLOroUb3DcqtUfr0xabVjrW6L/0jSqn/8EDe4In6BTZ50h4msD+Vpb9A4UWiZ
         tO1X743q9R8ElabI/hgLYQ1fhaf7YFa1R5vrq0w8bE3VHMPhoyA1oTWqtH94tSyhmsR3
         C7LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548932; x=1798153732;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzPwUPHrTq5U9FJx23xxLQPd1CBVfrK72bp8otzjlgM=;
        b=XMmNN2C2HNUrq9whmJqLYUcAmKOwO96sYWqtlzif/yWq6tJeZ4rlLMTubTQCHJ1t9b
         NIUURiOA8wkJcGtAgfQ4vobqq+lspwksosgkPJ96sxmL+v5EjlyEOBBGG1sTijMAz4aJ
         l1RPkFRi5wvAsCI/AtSlBt/rzddGwbphO0ByDDlJ6h+Gi0IfzBkaTItE3sSBrhlMTPDR
         /yR1zgukzUljnyBmtWMnEQtDfGLRIjmzJ103ZekrlY2LtAOJ9yfHMeoC46w2GEVCg4xX
         Hn6x2PBB+54dTwGnbwxZqHiX0jmngBNgTxtHfJtvBdKLp/NiyrVRP1Sepyj++fkVCtG1
         KMCA==
X-Gm-Message-State: AB4q+uEOsLCa3XyalQBx2eIEd6HVdZAbds1MOhXC5hCb1ySPay6AXSE1
	x5jJD6qT4gsJ3lADz2HgmdXRzznED4B32P5jRA3+fvbLLl923mq0Y7HSJQNMgqvaHbQtPf6k4oV
	cVMKtPTqIV+IpCmraKAnnKwBNU61yYeAoLeHxslYPNQ==
X-Gm-Gg: AZFdTZcU8E06newwpZtbxhOIt36Od69cggLP5mZZZRlYfwMd+Yk8eN0dS0YZK9Sltud
	h3C1Ust0fcxsDCAlsgMmJYdsoZzrT5K7tKrR7EuzzgWDpapNPuQ5MtoMXKLdtrINy8Oia85Jf1G
	GGAsSEtE40No3qqZl/a5qUPNf5717jyPk9jRaP4OzhgOeLHDDLxRiFD/PAYkSrIFXxqe8huTRFE
	eYP43CnH+QQ+N2x4wZRySN2+6Q8U9tG9BD0MwlGsoknT1O9D1+4kz6VOm319Sn7Lnv95JYLgj5J
	XlISEOIjs84euerCS+RHAN5fBgURWNOFT+TVTIoCa4yXXgc2axAjF38J58SBPuXtemefES+oMqe
	Hp7FvXBOI+Ll37K/rM/x1pJjgSTqmCY65WKLqBYXmTCRIcSYa2ATYF7uFZZNhMqf6r1p/FvSmta
	zyW/D6L/Dm+iJyOvMbdFLDK8GDzhVEGm9cx4o8Q7qKGDkmGjoMieH+fR51HAw9j0YsPxnkq97ko
	VwolStA
X-Received: by 2002:a05:651c:a32c:b0:3b9:ccae:4284 with SMTP id
 38308e7fff4ca-3bba50266c4mr8119281fa.7.1797548931966; Thu, 17 Dec 2026
 15:08:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217194131.6491-1-christophm30@gmail.com> <sashiko-outbox-276099@kernel.org>
In-Reply-To: <sashiko-outbox-276099@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Fri, 18 Dec 2026 00:08:39 +0100
X-Gm-Features: Aa3M54oM3CQS5FGZt52oHGdNINJrx1XEvblqK2FX3-aBGI0fw99zE2kKO8DWgOs
Message-ID: <CAHB2gtQnjLqx+s2PTAu4CEnw_8y5QJm=hO6f+rFa4mEcpygJBQ@mail.gmail.com>
Subject: Re: [PATCH v2] ALSA: hda/conexant: Fix speaker and headphone on
 Huawei MateBook 16s
To: sashiko-reviews@lists.linux.dev, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] ALSA: hda/conexant: snd_hda_power_up_pm() races with runtime
>   suspend/resume
> - [Low] ALSA: hda/conexant: duplicate cxt_mb16s_update_output() on
>   auto-mute
> - [Low] ALSA: hda/conexant: follow_jack overrides disabled auto-mute and
>   switches
> - [Low] ALSA: hda/conexant: unlocked bitfield reads in
>   cxt_mb16s_update_output()
> - [Low] ALSA: hda/conexant: pin 0x16 mux switched before GPIO1 disables
>   HP amp
> --
>
> commit 21ce1acf2d3d64baaf7aba4645610fb5ae81a34e
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
>
> This commit adds a quirk for the Huawei MateBook 16s (SN6140, PCI SSID
> 19e5:3e5f) that switches pin 0x16's connection select, GPIO1, and the
> speaker/headphone EAPDs in response to jack events, Auto-Mute Mode
> changes, and playback switch changes, serialized by a new mutex.
>
> > diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> > index 5f2b0b55ab6ea..89a1f6305c9db 100644
> > --- a/sound/hda/codecs/conexant.c
> > +++ b/sound/hda/codecs/conexant.c
>
> [ ... ]
>
> > @@ -888,6 +894,121 @@ static void cxt_fixup_matebook14_sn6140(struct hd=
a_codec *codec,
> >       cxt_mb14_route_unmute(codec);
> >  }
> >
> > +/*
> > + * Huawei MateBook 16s (SN6140): the speaker pin 0x17 ignores its own
> > + * connection select and follows the one of the headphone pin 0x16, so=
 only one
> > + * of them can be used at a time.  The headphone amp works only while =
GPIO1 is
> > + * driven low.
> > + */
> > +static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
> > +{
> > +     /* The pin control doesn't silence the speaker, only the EAPD doe=
s */
> > +     if (hp)
> > +             snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLE=
NABLE, 0);
> > +
> > +     /* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
> > +     snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL=
,
> > +                               hp ? 0 : 1);
> > +     snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);
> > +
> > +     /* Turned off by cx_suspend(), and not turned on by cx_init() */
> > +     snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0=
x02);
> > +     if (!hp)
> > +             snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLE=
NABLE, 0x02);
> > +}
>
> [Severity: Low]
> When switching from headphone to speaker (hp =3D=3D false), should GPIO1 =
be
> driven high before changing pin 0x16's connection select?

That is the better order. As it is, the headphone amp gets the signal of
the speaker DAC for the time of three verbs. I'll swap the two for the
speaker case.

>
> cxt_mb16s_switch_put() unmutes speaker DAC 0x11 before calling
> cxt_mb16s_update_output(), so switching pin 0x16 to DAC 0x11 first briefl=
y
> feeds speaker audio into the still-enabled headphone amp across the three
> synchronous verbs of snd_hda_codec_set_gpio().  Disabling GPIO1 before
> AC_VERB_SET_CONNECT_SEL when !hp would keep break-before-make ordering in
> both directions.
>
> [ ... ]
>
> > +/* Select the output that is switched on, or let the jack decide */
> > +static void cxt_mb16s_update_output(struct hda_codec *codec, bool foll=
ow_jack)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +     bool hp_muted, spk_muted;
> > +
> > +     /*
> > +      * This is called from the jack work and from the controls.  Powe=
r up
> > +      * before taking the mutex, because resuming the codec ends up he=
re
> > +      * again, see coef_mutex_lock() of the Realtek codecs.
> > +      */
> > +     snd_hda_power_up_pm(codec);
> > +     mutex_lock(&spec->output_mutex);
>
> [Severity: Medium]
> Can snd_hda_power_up_pm() slip past an in-progress runtime suspend or
> resume here?

snd_hda_power_up_pm() is what codec_exec_verb() calls for every verb, and
what coef_mutex_lock() of the Realtek codecs calls. So a control that
writes a verb while the codec is being suspended has the same window
without this patch. I'd rather not handle this differently in one quirk.

>
> Unlike snd_hda_power_up(), snd_hdac_power_up_pm() skips
> pm_runtime_get_sync() whenever codec->core.in_pm is non-zero.  Because
> cxt_mb16s_switch_put(), cxt_mb16s_automute(), and cxt_mb16s_hp_automute()
> do not hold a runtime PM reference from snd_hda_power_up(), a switch writ=
e
> or jack event can race with hda_call_codec_suspend():
>
> CPU0                                CPU1
> hda_call_codec_suspend()
>   snd_hdac_enter_pm() /* in_pm=3D1 */
>   cx_suspend()
>     cx_auto_turn_eapd(..., false)
>                                     cxt_mb16s_switch_put()
>                                       cxt_mb16s_update_output()
>                                         snd_hda_power_up_pm() /* in_pm=3D=
2 */
>                                         mutex_lock(&spec->output_mutex)
>   hda_set_power_state(..., D3)
>   snd_hdac_leave_pm() /* in_pm=3D1 */
>   snd_hdac_codec_link_down()
>                                         cxt_mb16s_select_output()
>                                           /* verbs to D3/link-down codec =
*/
>
> This can re-enable EAPD on pins 0x16 and 0x17 after cx_suspend() turns
> them off, or send uncached verbs to a codec already in D3 with its link
> down.  A similar window exists during hda_call_codec_resume() before D0
> power-up finishes.
>
> Taking a runtime PM reference with snd_hda_power_up() and
> snd_hda_power_down() in the non-PM callers (or serializing cx_suspend()
> against output_mutex) would close this race.
>
> > +
> > +     hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> > +     spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> > +
> > +     if (follow_jack || hp_muted =3D=3D spk_muted ||
> > +         (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> > +             cxt_mb16s_select_output(codec, spec->gen.hp_jack_present)=
;
> > +     else
> > +             cxt_mb16s_select_output(codec, spk_muted);
> > +
> > +     mutex_unlock(&spec->output_mutex);
> > +     snd_hda_power_down_pm(codec);
> > +}
>
> [Severity: Low]
> Are spec->gen.hp_jack_present and spec->gen.automute_speaker safely read
> here under output_mutex?

They are read in the same way as in snd_hda_gen_update_outputs(). If the
jack state changes in between, the jack work selects the output again
right afterwards.

>
> Both fields are bitfields in the same word of struct hda_gen_spec, but
> snd_hda_gen_hp_automute() updates hp_jack_present outside output_mutex
> and automute_mode_put() updates automute_speaker under controls_rwsem.
> Besides the KCSAN data race, reading spec->gen.hp_jack_present twice can
> see it drop from 1 to 0 between the condition and the
> cxt_mb16s_select_output() call when a switch write races with an unplug,
> transiently selecting the speaker instead of the headphone.
>
> > +
> > +/* Called when the auto-mute mode is changed */
> > +static void cxt_mb16s_automute(struct hda_codec *codec)
> > +{
> > +     snd_hda_gen_update_outputs(codec);
> > +     cxt_mb16s_update_output(codec, false);
> > +}
> > +
> > +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> > +                               struct hda_jack_callback *jack)
> > +{
> > +     snd_hda_gen_hp_automute(codec, jack);
> > +
> > +     /* Don't wait for user space to change the switches on jack event=
s */
> > +     cxt_mb16s_update_output(codec, !!jack);
> > +}
>
> [Severity: Low]
> When auto-mute is enabled, doesn't cxt_mb16s_hp_automute() run
> cxt_mb16s_update_output() twice on every boot, resume, and jack event?

Yes, with auto-mute enabled the output is selected twice. The second call
is needed for the case that auto-mute is disabled, where
snd_hda_gen_hp_automute() returns before calling the hook. The comment
above cxt_mb16s_automute() is wrong about this, I'll correct it.

>
> snd_hda_gen_hp_automute() calls call_update_outputs(), which invokes
> cxt_mb16s_automute() -> cxt_mb16s_update_output(codec, false) before
> cxt_mb16s_hp_automute() calls cxt_mb16s_update_output(codec, !!jack) a
> second time.  On headphone unplug with Headphone Playback Switch unmuted
> and Speaker Playback Switch muted, the first call transiently switches
> the hardware to Headphone before the second call flips it back to
> Speaker.  The comment above cxt_mb16s_automute() is also inaccurate, as
> automute_hook runs on jack automute updates as well as mode changes.
>
> [Severity: Low]
> Should follow_jack override disabled Auto-Mute Mode and the playback
> switches on every non-NULL jack callback?

On a plug or unplug, yes, as explained for v1. A jack event without a
change of the jack state should not do this. I haven't seen one on this
machine, but I can limit it to real changes of hp_jack_present.

Takashi, these are three small changes (order of GPIO1, the comment, jack
events without a change). I can send them as v3, or on top if you prefer
that.

Thanks,
Christoph

>
> When Auto-Mute Mode is disabled with Speaker unmuted and Headphone muted,
> plugging in headphones passes follow_jack =3D true, turning off speaker
> EAPD 0x17 and routing pin 0x16 to the muted DAC 0x10; if userspace does
> not toggle the switches, audio goes silent until a resume calls
> cxt_mb16s_hp_automute(codec, NULL) with follow_jack =3D false and flips
> routing back to Speaker for the same mixer and jack state.
>
> Even under UCM when the user manually selects Speaker with headphones
> plugged in, a spurious unsolicited event on pin 0x16 invokes
> cxt_mb16s_hp_automute() with a non-NULL jack before
> snd_hda_jack_report_sync() filters unchanged state, silencing the speaker
> without notifying userspace.  In the v1 discussion this override on
> plug-in was noted as an intentional tradeoff for UCM switchover latency,
> though the resume divergence and spurious-event silence remain.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217194131.64=
91-1-christophm30@gmail.com?part=3D1
