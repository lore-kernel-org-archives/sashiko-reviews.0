Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378494;
	b=GsPSmyCcp3aUGWKRfHeOneIz3KeHBFLZEHE3zIEZLpOUAZhgHqbG6VxjRIpr3jtCiRMm
	 M5L52+IMclIZWS0nRVahPmVmpWx7sSkpI2shzVKRz40ILJd4DlBrzLMlOU3aNRlap5tAK
	 GR3Whx4PCppYJFYuD72yTlBYwSz82Aevr3Hg621D5OvP5PCGVncCBP8GvQFjoX3L+hkWU
	 dObeRv2ggDX5nDgmjATxzES6sL8Udgrw6F2w3xlAfcYs5NtniRMgTCWGezTkwxl5TFKHF
	 qtK/v+ro/x31RzP3ivkNxIPXTGcw3j2xO/18UJwWnC2t43U4eVqbf4UTj2XmMbGoICg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
	b=KHDvagXlsW+ci5K457kIg8cp7d2XH70tIxPNdVgGeSEMei5QsZ8pXtOFGxotGh8+zdY7
	 VndYIvLvKvrVhXIq6cZTJ5RaE2Foxq8GMIREjZLcUHg6fRKbe05RbINGZzaFbXAJaW1OQ
	 bJ7pO/qNDvi+uyZRMDToKccmFVxhvyUg26TxksK8o8MnO+GR0i9EGtNtliSpYFNixkdr6
	 /JvNKBmVUujcDKGIv9TSeBBs+lOUZc+FG5SUCLIbSmZD3sWAQ/pIZ3QEVmlEv2BXQ35L6
	 sMhtD8YfuA/743ZhRsc7NslPgga0qwoPhiBKTxqoLyL44esZk8OLaPHBIt75pO+P5rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yt9axbyJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F144606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F144606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yt9axbyJ
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1056701e87.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:48:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378492; cv=none;
        d=google.com; s=arc-20260327;
        b=lee93q0sDqFtHSsikZxkrfy4q+8DdI3ZA6JYnwltyKBHSYILu1e7LmXRR2f0+FbrFP
         5cA7I+GbySR7L95x0hovlpcwYbJogLLlg9hzxIwGVIQael/8WnUXq15LcbcjaboFkIAv
         xGJH0J2g40DDxrg2pQSR0j3rwVuyn3zHbdnMrtuRHLvb+87fb5B/aNM+FvrtlZB85aNt
         OUpASDJDWNkLjDo7DGNntdjD3Xn5X6070AFtv4XQ1SOv4eAdX6ZP1wS3Ru0+gS5nKoD0
         CQFWYgGtKOypgfyg4pHcbl4Z9VlKfFPfkOWn3GFrQym6w5w5NE605zKMD5iyV4KthGaX
         agvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=jUARUlI22BKUvf/sL0VJ6O1JMpCZ+HiuspRM0ltmOxkZX+d1bgkZxUNi3LjlR9ws4K
         Sc0PsTLl2DKmDHnX3Gdm6ktOsHgBv0U4brEZXteT4JlWUmHDnif8t+8v29Zz2jN03Zs1
         NXVkvkgjADrkwVVDRu3ib+ZsEgRFTnrrUOvY0Rx+Wo0cfOiSacBlUCEHa6emJsr8gJHq
         faccr6+gektQvOxvim40WMdWJfLPjA7BuJkOkMOGBr//IIPvaJ1wYk6rbt3Dnnhu0Iq9
         KdAqEicZUJwmTEmW3gA33nrSSDpyFrsVZa3ugo16mJ4MADE3sCO3lqoAmLcs3gHGnOwQ
         L0jw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378492; x=1797983292; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
        b=Yt9axbyJ9q4/dwf+dFqNzaBDk+B8Y1Y1QzTobF/jaxfQFbPsOcBF49LTFvOdhh/rpu
         Q21tTjohm+iEgH08QwhyBpKgm/ZSg50oEDTYggoAi9fHlXwRhN6C+NJlBBasBmzsavnr
         WeBvfOy3sKnWHKrcjAII4hgbdQb7UcGwcdtNczbMnm7xtSANZLGSFSlZtjAiUn37kro+
         Bbn9kOAJxZtG53TMLxkiVwqy7SfPtxSf4xbA64aKC2PSnvqQdAxjaKPEfi+ldL0ojUNE
         yXJc3ot5lDK4J/HzptP/N7L8Tzi1DTMKdNC2GdFrhKRyv4HCl9vGU7cQfVh6EYYT16ie
         /+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378492; x=1797983292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0S5bVygsWB49pI9wj56Qw/N8mqQVOMzwCelDhob+OQ=;
        b=f4RfNGpL/7QplvS1UZJYb4yj5w2DTajvfy+YzC0pArTV8C8sibacHFZxDVoRb8Rt3f
         RanNHSMc2r3ncVlEQleNcwdgB9rj0bdb8At5hOZOZ+ur0R+LRSgwAydtPGaTfb/SgPsq
         EeG52B9sLof+pKz2hEioHcM8UZ7fy5BfOnuj0XgrZq1OZrAUe7o/hHjJUdBq8A0t4ONF
         k/I7f+yKWKMevq3rnPbCyHINoUVOXtGblwN1Zodd7s5KPopSlI3uQF3UYBi8bYZbyRmn
         BTb1c3AdfwhIB/wKKmy3iMc/aIJCIfCwIuT4C8vWYbwFq7uCI36n/cdqZUmqLwfp0zfI
         7DXw==
X-Gm-Message-State: AB4q+uHiZ6JdFJJoOqjvp3fRpwkgkqNXTGMKYg9Bvc9npvxIOee/xVUW
	zbzkJBDZY/rtiP6UfqMDaWnyIImcHQrIqMgt2EgyavrF5GJkpg9O9vIUZxsdjVPqjkRHPXEhPH4
	q/lva4zSqD+9bStM3+jTzMLIRcVDVCgvHxPusPFg=
X-Gm-Gg: AZFdTZcEJTZbBJM6xcP7M8/DzSQ/wp0ErOxqSEg7OGiM/JA5tGNh9Qet0MFDHK0/JFf
	Mtwp1Qm17s81rwN7oOI2RnyWSnqwtAhoK1MuwQ3uTHMOtYGfKtTjI+5pop0q2X7e11mvUZ7v7Ve
	lmay6xrSLRUhEN0ferW2tVsaZPHmT8N0MzzYiNbfffnWuLOvxe/Z1YYPBjKNeGXZ/8s/2bW9o7l
	0TPYHTqyN1kenb9X4jBaBRVcs5abhq90SIL8j4peyy1quV5DP0BxJ7OK6Rzh7qObHGlSUb+XfXf
	1eDtoKz+enzTvfOf+kKlCwgzhu+oIFnGfSWLb/Z6rSqAARQt/d9RsNxph1vESFQA5bdSriagUlx
	dgKDfjqSWi7/Ky4dTdPkdbrpXsVzJJBZ/1AOgUtwkuJ/S6TQRu/xTtUaMgPQH0m6Xz6najdb4yM
	TMSBCuHDQxu1RaBgxkUM/oALw4Uy2nYsyEt/oMQJQWTIABrzCRi1uGMqQYAsFx
X-Received: by 2002:ac2:4c52:0:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c54dd3ceb7mr100820e87.57.1797378492303; Tue, 15 Dec 2026
 15:48:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215232101.2409182-1-christophm30@gmail.com> <sashiko-outbox-271606@kernel.org>
In-Reply-To: <sashiko-outbox-271606@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:48:01 +0100
X-Gm-Features: Aa3M54orDurcj_PmOlZmXGUSyPZrHAiNYRiYaGyL95IPPhUSwO7CWytGYiqd_qk
Message-ID: <CAHB2gtR=WH588UyKMUv8uYpB3T1tiboUpsvpoNBg+7DTErugug@mail.gmail.com>
Subject: Re: [PATCH] ALSA: hda/conexant: Fix speaker and headphone on Huawei
 MateBook 16s
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:35=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] ALSA: hda/conexant: missing automute_hook in
>   cxt_fixup_matebook16s_sn6140()
> - [Medium] ALSA: hda/conexant: unsynchronized output switching on
>   MateBook 16s
> - [Medium] hda/conexant: unserialized verbs in cxt_mb16s_select_output()
> - [Low] ALSA: hda/conexant: cxt_mb16s_hp_automute() ignores disabled
>   auto-mute mode
> - [Low] ALSA: hda/conexant: cxt_mb16s_dac_muted() ignores right channel
>   mute state
> --
>
> commit fe19456414f602d2cbc31175264c09ce615373aa
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
>
> This commit adds a quirk for the Huawei MateBook 16s (SN6140) that
> switches pin 0x16 connection select, GPIO1, and speaker EAPD on pin 0x17
> from hp_automute_hook and the Headphone and Speaker Playback Switch put
> callbacks.
>
> > diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> > index 5b5250043a502..376a05f5c1527 100644
> > --- a/sound/hda/codecs/conexant.c
> > +++ b/sound/hda/codecs/conexant.c
>
> [ ... ]
>
> > @@ -888,6 +892,101 @@ static void cxt_fixup_matebook14_sn6140(struct hd=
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
> [Severity: Medium]
> Can concurrent calls to cxt_mb16s_select_output() interleave their HDA
> verbs and leave pin 0x16, GPIO1, and speaker EAPD 0x17 in a contradictory
> state?

Yes, see below.

>
> call_exec_verb() only holds bus->core.cmd_mutex around each individual
> verb.  cxt_mb16s_switch_put() runs under card->controls_rwsem, while
> cxt_mb16s_hp_automute() runs from unsolicited jack or jackpoll workqueue
> contexts without holding card->controls_rwsem or any codec mutex:
>
> CPU0 (mixer write)                  CPU1 (unsol_work)
> cxt_mb16s_switch_put()
>   cxt_mb16s_select_output(false)
>     write 0x16 CONNECT_SEL =3D 1
>                                     cxt_mb16s_hp_automute()
>                                       cxt_mb16s_select_output(true)
>                                         write 0x17 EAPD =3D 0
>                                         write 0x16 CONNECT_SEL =3D 0
>                                         set GPIO1 =3D 0
>                                         write 0x16 EAPD =3D 0x02
>     set GPIO1 =3D 0x02
>     write 0x17 EAPD =3D 0x02          <-- DAC 0x10 routed, hp off, spk on
>
> This leaves pin 0x16 (and speaker pin 0x17) routed to headphone DAC 0x10
> with the headphone amp disabled and speaker EAPD enabled, causing silent
> or misrouted audio until the next switch or jack event.  Serializing the
> sequence with a mutex acquired inside runtime PM (so a verb cannot trigge=
r
> runtime resume back into cx_init() -> cxt_mb16s_hp_automute()) would
> prevent interleaving.
>
> > +
> > +static bool cxt_mb16s_dac_muted(struct hda_codec *codec, hda_nid_t nid=
)
> > +{
> > +     return snd_hda_codec_amp_read(codec, nid, 0, HDA_OUTPUT, 0) & HDA=
_AMP_MUTE;
> > +}
>
> [Severity: Low]
> Should cxt_mb16s_dac_muted() check channel 1 as well as channel 0?

Yes, I'll check both channels in v2.

>
> Stereo playback switches update the left and right channels independently
> in snd_hda_mixer_amp_switch_put().  If the speaker left channel is muted
> while the right channel is unmuted (with headphones plugged in, muted, an=
d
> Auto-Mute Mode disabled), both hp_muted and spk_muted evaluate to true, s=
o
> cxt_mb16s_update_output() falls back to hp_jack_present and turns off
> speaker EAPD 0x17, silencing the active right channel.
>
> > +
> > +/* Select the output that is switched on, or let the jack decide */
> > +static void cxt_mb16s_update_output(struct hda_codec *codec)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +     bool hp_muted =3D cxt_mb16s_dac_muted(codec, 0x10);
> > +     bool spk_muted =3D cxt_mb16s_dac_muted(codec, 0x11);
> > +
> > +     if (hp_muted =3D=3D spk_muted ||
> > +         (spec->gen.automute_speaker && spec->gen.hp_jack_present))
> > +             cxt_mb16s_select_output(codec, spec->gen.hp_jack_present)=
;
> > +     else
> > +             cxt_mb16s_select_output(codec, spk_muted);
> > +}
>
> [Severity: Medium]
> Can cxt_mb16s_update_output() race with cxt_mb16s_hp_automute() and
> overwrite a newer jack state with a stale routing decision?

Both this and the scenario above are possible as far as I can see:
the switch put and the jack work share no lock. I did not see either
in my tests,
and the next switch or jack event corrects the state. As far as I can see, =
the
generic code doesn't serialize these two paths either. Takashi, would you
like a mutex in the quirk for this?

>
> CPU0 (mixer write)                  CPU1 (unsol_work)
> cxt_mb16s_switch_put()
>   cxt_mb16s_update_output()
>     reads hp_jack_present =3D=3D 0
>                                     cxt_mb16s_hp_automute()
>                                       hp_jack_present =3D 1
>                                       cxt_mb16s_select_output(true)
>     cxt_mb16s_select_output(false)  <-- overwrites headphone routing
>
> Because cxt_mb16s_switch_put() and cxt_mb16s_hp_automute() share no lock,
> reading the DAC mute state and spec->gen.hp_jack_present without
> serialization allows a mixer write to overwrite the headphone routing fro=
m
> a concurrent jack plug-in with stale speaker routing.  Holding a shared
> mutex across both the state check and cxt_mb16s_select_output() (taken
> inside runtime PM) would close this race.
>
> > +
> > +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> > +                               struct hda_jack_callback *jack)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +
> > +     snd_hda_gen_hp_automute(codec, jack);
> > +
> > +     /* Don't wait for user space to change the switches on jack event=
s */
> > +     if (jack)
> > +             cxt_mb16s_select_output(codec, spec->gen.hp_jack_present)=
;
> > +     else
> > +             cxt_mb16s_update_output(codec);
> > +}
>
> [Severity: Low]
> Does calling cxt_mb16s_select_output() unconditionally when jack is
> non-NULL ignore a disabled Auto-Mute Mode?

That is on purpose: with ALSA UCM the auto-mute mode is disabled, and
without this the speaker keeps playing after plugging in a headphone
until user space has changed the switches. The case described here
(auto-mute disabled and nothing that changes the switches) is the cost
of that. I can follow the switches alone when the auto-mute mode is
disabled, if that is preferred.

>
> When Auto-Mute Mode is disabled with Speaker Playback Switch unmuted and
> Headphone Playback Switch muted, plugging in headphones still clears
> speaker EAPD 0x17 and switches pin 0x16 to muted DAC 0x10.  If userspace
> does not toggle the switches on jack events, both outputs stay silent
> until a switch is toggled or suspend/resume runs cxt_mb16s_update_output(=
).
>
> [ ... ]
>
> > +static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
> > +                                      const struct hda_fixup *fix, int=
 action)
> > +{
> > +     struct conexant_spec *spec =3D codec->spec;
> > +     struct snd_kcontrol_new *kctl;
> > +     int i;
> > +
> > +     switch (action) {
> > +     case HDA_FIXUP_ACT_PRE_PROBE:
> > +             spec->gen.hp_automute_hook =3D cxt_mb16s_hp_automute;
> > +             /* The hook controls the EAPDs, cx_init() must not turn t=
hem on */
> > +             spec->dynamic_eapd =3D true;
> > +             break;
>
> [Severity: Medium]
> Should this also set spec->gen.automute_hook?

Yes. Changing "Auto-Mute Mode" ends in call_update_outputs(), which
doesn't call hp_automute_hook, so the routing is only updated by the
next switch or jack event. I'll add an automute_hook that updates the
output in v2.

Thanks,
Christoph

>
> Changing the Auto-Mute Mode mixer control runs automute_mode_put() ->
> call_update_outputs(), which dispatches to spec->gen.automute_hook or
> falls back to snd_hda_gen_update_outputs(), never hp_automute_hook.
> Because cx_probe() sets spec->gen.own_eapd_ctl =3D 1, set_pin_eapd() retu=
rns
> early and pin control alone does not silence the speaker, leaving pin
> 0x16, GPIO1, and speaker EAPD 0x17 out of sync with
> spec->gen.automute_speaker.
>
> Installing an automute_hook that calls snd_hda_gen_update_outputs() and
> cxt_mb16s_update_output() would keep hardware routing updated when
> Auto-Mute Mode changes.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232101.24=
09182-1-christophm30@gmail.com?part=3D1
