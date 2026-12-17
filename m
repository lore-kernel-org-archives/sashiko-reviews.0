Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506293;
	b=G1hBQCPAc3ZeE8C06Lqna3rZZhus4RW09pF2Wfj69YxVmuAf/uoOha6pX4IKJ1XFWgAn
	 gxhlD7CXBAsxMVgKxhJ3/aXRc0yo77+ToAusuNS6rlIxu/bWV0vQx4DS76K6GK5iO8pBy
	 a21RC+OwZYJB0zqbejK4vDH3vkhfzmj1zIrI9Qw1INthrZ/AQAZC1mw1wNqY9z9OuNRKI
	 JMRWy1K6WpYvi/5PeJgdICiawUlEcOVPHEHtRAMPSXxsiDRMkzmYDnTGeXGYA511/QMxJ
	 oT6+7qa/rGKJoaTNFns7NbhAM6c1hBmts7ip3LbvIL8DQ1Cx7J+ZRLJMqEI7EUtKQSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
	b=2hqeloRMwyTfiwAzVE37DNqj4xMjGE64J/OxBOf/7+VNDcQ0ukDS8wvKzBtG8wHSrgr9
	 iCK/HQyUv1eWYE0qoKd2o+GsTC9HnpmqUbZRQqyN6414/V0bWMg5C+yTNP8lOyrvEwYOg
	 D9NAOxwe+nb/bKZmh2aulFzLqXHKUXwkcWY/cl9AgeqYI8wge1YGIDi1EseL/1xynZu2p
	 LNGmxMJf/OUdkowUDHBz+BmUc+gV2qH4QtYPDUmYKrQtRHpoQczx/JZh8R54e21NODBrK
	 mhzepKXQ1afAr+NNs/SA8YIAwT44E1mf+T+NkbnfUjCNusQkB3Uy4l0D1AKDrwn08GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1fWHtSF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E13606A68B
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E13606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1fWHtSF
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so483647f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 03:18:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506292; cv=none;
        d=google.com; s=arc-20260327;
        b=m10ddveoSPLzz36kSkCWtLEgeSKOW6Frl/nn4XDs+dIyoh8TLJySEk6ahygjSMwg66
         mBjWqFFA2iSvEWHlbz0QrxKTUImy1IEcFfkb8O1As9PsvDCOpAKchqt92Yxxr725otJr
         ytS+IQTraeaTEpbDgKAuFe1K6TfqB+1IUJFulD4oFhUc+z/DRbshRwzs3FXCoO0XyCI9
         aEFhLcBYIrhzyrO54u4ZvuXHy9xZ0s0ZC6YUQuydmmFClxPiCA5VE4CfKtCUmVXr4OY4
         8bjyRaJTvMxmyVxe3QVYL+pshpaDxFKIwCSO0c8AOfw4cLUcOi4aoyLCj2PNkP7Ut0my
         yF4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
        fh=INx2dNxBo7ixNAiojWSipSnqppqJHFXM0uYiJQh/zcA=;
        b=r23V7JjIQ0PacPkJZacKAd9FjpN9W6/laWvo+e63CB37ziXaz1JBANHqi+wCMkBtxt
         N8v0rDeGlr9ervy4n8TmuRRdeUUWsst11PPMQW8SIUAbObnBjRObu9iA0tN0kGvOkb6x
         5Rp1VuIBjs4ilTYs0Kfy7aJcuCT12N8F//cujUB9d/HoXte61yE8odurHfkBEqr/vgl2
         Ml5otfhVQo+YAsJrUw5p5J6yp5mOHG7twIi46aVqd/KWrTm3crgwsT6lTiyj801AZVU9
         2YaD+oByoEYT+Rbl+kWCX9xM9OOjDo6+4wzweiz8DfKpN3M35oe0lwzea5a7h33fg2SU
         prUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506292; x=1798111092; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
        b=S1fWHtSF1BJznrN5CfAMXfxTS082qTic5jExEWdYgH/jaV08jWjY8sOYqpFkX8lQVG
         9XGxEJp9bx7orEllxrr0rzy9ex01AFKyVp+vAHHued2oCUoOegi070gACkrN1KOBUO6V
         xJkMl7B6TiNO/bfK5rHdlbmbCwDlrNmu/KmnLn0s/CU305dxIoBKW9TiSI8WlKoUiVrn
         VjBGSOshIx3Q0WKxZ3hCA/wo5IKwDLcQ6CDUMxR/wvajxt9yO0gUq08cCc86HkJ3/gtl
         XQKvrGYS5gDxOZcgQl+uUj69tNTcG6oZhgwvJ4/VWFqK669Y4rxz2BhuY2PKv/bTG1sQ
         zVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506292; x=1798111092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
        b=vp8IHSzWO3ZIFrxXjJmHfiVoC8EX8z0L+KO1eqUtiykwGSSjXb1S9sc4b93sB8qA50
         6TsCrUmxGyXzLnpv1w0BXqrSYquMXItkjl4k/zDeZvKLLXiqQIlj0DkJC5tdNCJ4Hi+x
         Ys/c9InyRqZGl1QSHbOh9GzIWDFamDgZ4p5J2NrfBB2lOnaJ3l4hFCpjnOSXXitreqtp
         oJapD4O1//IvmlOFcFsY0Xx4nsDvCG/mKRpdRINcYD2wdKA86VI3bjBW+B5AXYH36UVh
         rEuT5SLM0KF1w0hpIlMff837CA0pE/5kzfXd956EDIcC0OblwUoe1vITdF72DwQ+inYw
         LleQ==
X-Gm-Message-State: AB4q+uHhOGlLIV2YVPj4qZFclGHZZxl4MYyQCGxmYAiv0Y+rkn4N8PyD
	jZZ31msYdPxY1DAr7Mw1k0IYFdHPGYVxPkSD6XCxqsZKkMC+IIIxaGeLqSw59y8Qdw1AMPrHkds
	KBiwRlbnRb3G/lzfXBhQ/Ep83aBSt54bLS6vS6Eo+I2A+Cvk=
X-Gm-Gg: AZFdTZd6oeDflURMEYjVRSSpznHsXH3smRf1/rdZKPKV1taX0OMp2sB1brjPbrsqZH1
	C4jaDtNslJb3mSuJ2vXpZtG8riNCdOrCyLI/HKRbTPz+LapEeXsyB93PNmwmBSpZvTHKojE3RuU
	jhvd2HoUt0R4SNUTmgDJRTckPOPe44wmYviugnkXaetoFGTDChk8ULY74NwWnBWItnLV2tnm0RH
	15jO7M0mW0r3Jo6OwOCUxhtCUAyMvGIorsn4UzxmRXTveVwCoUeH4Ct38KjKP/fBHWeR0hECBhf
	3T0WykuVnyhRzSi8VeZDkAHsG8pKB2/rwSrHzvLRe2q5aa+6a9CWiIlH4XjhEU+ITg9BSR4fZ3o
	g+hAueK0XZ4eoo8+jHP8d41Jb4vInFohO6Huepb7gGprnzY8g6XXA2l+BTB/AF2r0/1adcB2bLn
	TqJvXvec/ALL/+kesV0zCy+TUJyQe1wAcr/QGc5nei2PA46i1s541hpjVKig==
X-Received: by 2002:a5d:5f01:0:b0:490:88e5:92d6 with SMTP id
 ffacd0b85a97d-4ec1e801e88mr2741963f8f.49.1797506291404; Thu, 17 Dec 2026
 03:18:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
 <20261217-batch4-work-v2-1-41a94471a302@gmail.com> <sashiko-outbox-274929@kernel.org>
In-Reply-To: <sashiko-outbox-274929@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 19:17:59 +0800
X-Gm-Features: Aa3M54qDZp638Pf0LTVSv84KjjXKLZjJgYa-iTPavAqa-RmFyMiLLwCUlFVKbQ4
Message-ID: <CAGdLfDfK6EE37AOt1iMiwdZJXO5H1oB1vdfXZ0Myq-g06+kuKA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] pwm: th1520: preserve latched polarity when
 rounding waveforms
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 09:50:58AM +0000, sashiko-bot@kernel.org wrote:
> Does setting status =3D 1 here regress legacy PWM_POLARITY_INVERSED consu=
mers
> using pwm_apply_might_sleep()?

I'll look into both the inverted waveform rounding and the channel
state detection during probe. I'll also allow time for maintainer
feedback and address the findings together in the next revision.

Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=
=A8=E5=9B=9B 17:50=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pwm: th1520: status =3D 1 on inverted offset breaks
>   __pwm_apply() with -EINVAL
> - [Medium] pwm: th1520: probe() marks stopped channels enabled if PER is
>   non-zero
> --
>
> commit 4d9dda4405a356df7943b0d679e06c0b97bf1a7d
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> pwm: th1520: preserve latched polarity when rounding waveforms
>
> This commit tracks per-channel started, polarity, and enable state in the
> TH1520 PWM driver so that polarity constraints are enforced during wavefo=
rm
> rounding and constant-level outputs work on inverted channels.  It also
> seeds the per-channel state from existing hardware registers during probe=
.
>
> > diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
> > index 728993998446e..020b4eb1a6747 100644
> > --- a/drivers/pwm/pwm_th1520.rs
> > +++ b/drivers/pwm/pwm_th1520.rs
>
> [ ... ]
>
> > @@ -137,11 +151,26 @@ fn round_waveform_tohw(
> >
> >          let mut ctrl_val =3D TH1520_PWM_CONTINUOUS_MODE;
> >
> > -        let is_inversed =3D wf.duty_length_ns > 0
> > -            && wf.duty_offset_ns > 0
> > -            && wf.duty_offset_ns >=3D wf.period_length_ns.saturating_s=
ub(wf.duty_length_ns);
> > +        // A channel's polarity is latched by its first start. Apply t=
he constraint here
> > +        // so that the rounding and write callbacks describe the same =
configurations.
> > +        let channel =3D data.channels.lock()[pwm.hwpwm() as usize];
> > +        let is_inversed =3D if channel.started {
> > +            channel.inverted
> > +        } else {
> > +            wf.duty_length_ns > 0
> > +                && wf.duty_offset_ns > 0
> > +                && wf.duty_offset_ns >=3D wf.period_length_ns.saturati=
ng_sub(wf.duty_length_ns)
> > +        };
> >          if is_inversed {
> >              duty_cycles =3D period_cycles - duty_cycles;
> > +            // The offset is unique once the period, high time and pol=
arity are fixed.
> > +            // Constant levels have no edge and use the canonical zero=
 offset.
> > +            if duty_cycles > 0
> > +                && duty_cycles < period_cycles
> > +                && cycles_to_ns(duty_cycles as u32, rate_hz) > wf.duty=
_offset_ns
> > +            {
> > +                status =3D 1;
> > +            }
> >          } else {
> >              ctrl_val |=3D TH1520_PWM_FPOUT;
> >          }
>
> [Severity: Medium]
> Does setting status =3D 1 here regress legacy PWM_POLARITY_INVERSED consu=
mers
> using pwm_apply_might_sleep()?
>
> For an inverted state, pwm_state2wf() sets duty_length_ns to
> period - duty_cycle and duty_offset_ns to duty_cycle.  When duty_cycle is=
 not
> cycle-aligned, rounding duty_length_ns down rounds the inverted low phase=
 up
> above wf.duty_offset_ns, so round_waveform_tohw() returns status =3D 1.
>
> __pwm_apply() in drivers/pwm/core.c converts any positive return from
> __pwm_round_waveform_tohw() into -EINVAL, so nearly all non-cycle-aligned
> inverted duty_cycle updates fail instead of succeeding as before.
>
> [ ... ]
>
> > @@ -343,12 +388,35 @@ fn probe<'bound>(
> >              return Err(EINVAL);
> >          }
> >
> > +        let iomap =3D request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
> > +
> > +        // START is not a persistent history bit. Live updates can cle=
ar it and a
> > +        // zero-duty output can clear FP, so also recognize retained c=
onfiguration.
> > +        // Treating configured channels as started avoids changing a l=
atched polarity
> > +        // after unbind/rebind. A completely reset register bank start=
s afresh.
> > +        let mut channels =3D [ChannelState::default(); TH1520_MAX_PWM_=
NUM as usize];
> > +        for channel in 0..TH1520_MAX_PWM_NUM {
> > +            let ctrl =3D iomap.try_read32(th1520_pwm_ctrl(channel))?;
> > +            let period =3D iomap.try_read32(th1520_pwm_per(channel))?;
> > +            let duty =3D iomap.try_read32(th1520_pwm_fp(channel))?;
> > +            channels[channel as usize] =3D ChannelState {
> > +                started: ctrl
> > +                    & (TH1520_PWM_START | TH1520_PWM_CFG_UPDATE | TH15=
20_PWM_CONTINUOUS_MODE)
> > +                    !=3D 0
> > +                    || period !=3D 0
> > +                    || duty !=3D 0,
> > +                inverted: ctrl & TH1520_PWM_FPOUT =3D=3D 0,
> > +                enabled: period !=3D 0,
> > +            };
> > +        }
>
> [Severity: Medium]
> Can probe() mark a stopped channel as enabled when PER is still non-zero?
>
> If a channel was left disabled by an earlier kernel or completed a one-sh=
ot
> pulse with PER non-zero, read_waveform() reports it as enabled and
> write_waveform() skips writing TH1520_PWM_START because was_enabled is tr=
ue.
> The output then stays inactive until the channel is disabled and re-enabl=
ed.
>
> Checking ctrl & (TH1520_PWM_START | TH1520_PWM_CONTINUOUS_MODE) !=3D 0
> alongside period !=3D 0 would avoid treating stopped channels as enabled.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-w=
ork-v2-0-41a94471a302@gmail.com?part=3D1
