Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249752;
	b=BD4OfSTHJPYXQ525kZiY9+wyDoksiqsEMrqev//tB+xdp5ww547HLnD9gOpo/qFSjQWc
	 UMVk8K2yY1+EB7b4GzoNd6IeoejL2tQ+VmZyJPxgrOkSRttTN6UCSMD4KZBouvKltHuaM
	 vnapozxHEKAF35mI7YYHE5UXgrAw+d5jXSO3SvIm4KKtLRPTwEzZAdwFNPDCfmwEwSusH
	 U6mx1zDDGgIIBWmgWRBX1K0TJaXgBMouxEhjlH9PPX/gizcUdUp9awOPJeaxX6/jLSzce
	 kx6o9M7Ei//MupXwjfIO/c1AjX6B1jDoUOi40R7Sv4/sDiUuVjolbL3bRRdqKva6+aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
	b=Y4i6z6TAnH15fCg+xyLaN2GjvtERyO5B4n/BgqJJcsOSdkv7xLFyCAKWvm7KDKXTJUMI
	 CTBpCxI4XUFFQQMo5rkNeapVnOEtKwA9gjqkcxbQMtPV3kvEOaHAxAwa00EBoZGKy4XhY
	 ABomcNXnQV8jfTMBUV1YA7O1O8dZTGei3vRTVVyYGOPAZ8Gon87gT1oSqa5wOqe0vUUOn
	 BbdFN3CENaj5HRfJBHpzMM0RlkFHDpVoRJQBEv8UtUCr4rvWjFverjkSHD1SEJi4XX9w6
	 KKO6PJ2N+CpSMM11RidV2+Mly/TIbjwSRzpLOomFvNA4jZ0U19u8Ep46541GSZKRzzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=eDVVfjvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85759606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85759606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=eDVVfjvD
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c527383d51eso485882566b.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 04:02:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797249751; cv=none;
        d=google.com; s=arc-20260327;
        b=N1YnbsAvLoiC5B+Q6PDfO3EvxFAStU9x4Fbj524AG+HszdMy2tKRn+flwRgJ6MQZIx
         PhhHIgbOHfvz48wm5f7JVpIpKTPR2deRqXb0QjRFIqiGLZk1IDmyu6XOHTn8/uWk5He/
         u/HTv+YVukimpybxbVtDE5atY64tRdLGDDZR56+8huA0RmoQrs3QBFTnY+pTkX1fgTXY
         8VLYG/Sz0wtVlS/OaMtszxnFud+t1HVNbUFLgQjJ2lEgqQVCNXunBi3EWb4havSeWFhf
         Iu4Hk1sU0f2wxNIOWb5IT1JEht8cR/g/2pR1YXdzqgRDuKTUMl2H2ij4v6xsPSYgBunX
         iNKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
        fh=hR24CXWAuy23EkoeoPud2FCHcHpAVPyusII6WacEDJk=;
        b=DEXRkYthYkwAy4q3uAc5+OjvcY81LfLdtKZ+aTU67GWUGIIHJgqSWVky3YmRL3riCN
         2C5TC77bhPTDl7XZX6crMCM5kZtwz0KlYdMZmnqSYLxSkcsxgMm+6PZQNRPBKBXRywCf
         pKbf0ARceUciWqND4WVgMTpDTknPTokBVqKrVydMlvrOyko3Tz6QbW+lr9QTD5wrR8p/
         q2w9/IFl0XYHhuhsbiDyWjnitxh7Fto3aG7cqiJQfVvQeq02727R2rZ+w3Cthxes8t/J
         qYwTw/LmNKi2LR4HTY8vVRywPwBWC2U49TDcJO7y0PQWWPi7qPxbhJ6cJTgenl20ZpI3
         zTpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797249751; x=1797854551; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
        b=eDVVfjvDb6Zr+qqHr2JJh33uEadgYNgz+eNtXWz8xAWMnHActeej7/bxGYcOVbbSoT
         mujUWL1YPZeWE4HDOAu092pIIZjqgh4x8vFhXcK9OjdJBGOhdedgao7wmiAxT7IfQqiv
         dsILB6ee/7jyUhFz9ZphjxGobvJOvycuztPCDxn29+n1yutAgmH5C/6au2ObIS0hQLA8
         Y+4adv0u7sstrvVJGDiR6fN7FucxCkwh9rGsqHECPhCXkk597+sHGA6kmrrWaSSNpG2S
         1hITFg+1WP6Gem80+t5s74unEbhhUeV46F9pfTzxdBRsOfk6HeM+hj6H2p1YwdEPp5iT
         mWkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249751; x=1797854551;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
        b=Ec7u4vPVJzo1d7u1vPgaWTBfTpnr28dbc3wk7FOKx2S3MOhMrtlHSgcS6ASQXiYRFM
         XcxUyNwjgfJjWGuqiXfaJR7P+LJTVCtSZRy5wFcVRtrtf1DgyYU2DdQanq7E/+s8rrn5
         2sRUTjozHnd2cNDHIMf9p7E+rXhOke4hgS+RIKe/iw6KLz8lfRM/VNgvPBuGOVZixz/B
         k1Of6c/7WsGWh/xr+QpL18e+mDcJ6L2FPHtPfN/io3NnCEr63aPMdvpCh0TJT65dYvRx
         RRkaE6RKPSYovtGre+Crwnych9kmQQ7mCNeiNCibgC4+tmEOiR6zzOjNZRJ1ec1SYKE/
         V9RQ==
X-Gm-Message-State: AB4q+uHDDIEX9pMwMS2MtVrcovyxPXaudimtSrECwgO9QkIIRW6UhhbU
	n8h4wz4066xDFGTQtvXlewYXKDSKpwPc7JkxJBXnnNEmhNvuyfCwyNDMFs5MT2sgfZdfXGXhmWU
	we8sGcLHf8rwiGvT/Zq0ppoaunFqtkcCUG3vwwU221Q4pfs4YP9b5dlddWw==
X-Gm-Gg: AZFdTZd4u87SPzvCptX/2/gW9WAanCgAp1S/xlzhHSMYQli3Vf5l2cupK8rjf3VtYge
	qjoQbFs7wkWB50KvgTmmu9d02otRWoI4fz6xdmJCa42pLnQMGqrLckcZYKYk2Fk51lwqtrvC8nI
	MOfwIybMaAuVcBA9SXsuLh2ZAsW8TpIznr3xfQkYcyh8mdAYejLW99FvN2k/GTKImtv8Qe0h9XD
	3BcgxwKmy06KicOywt5ob7yfkI7g9hOPl+UQwpyh4ZXHcQwdwHzhPTTHiMnRQUczTzpZhjdiEwn
	KIjy0UeZF8hK1QzxRtavhdZNAfSipCkUO3zzfyecApRc4cImPl9Ry5/CNIAMWwMIkmeR8P3nqVs
	pHYXw/K2EQn0RI1qho3G8usrlp3O2rwxS1b77ucBeJzk6qII9Cr8mKdNlB+zzfAPpjUaVMjji/8
	Pc3VAK/8tnnoUkebs=
X-Received: by 2002:a17:907:6c17:b0:c2e:4397:7c82 with SMTP id
 a640c23a62f3a-c55e9da1a06mr511254966b.6.1797249750776; Mon, 14 Dec 2026
 04:02:30 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
 <20261214-hd3ss3220-irq-v1-2-47cf854dcb42@flipper.net> <sashiko-outbox-268463@kernel.org>
In-Reply-To: <sashiko-outbox-268463@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 16:02:23 +0400
X-Gm-Features: Aa3M54pDTMiAKwV9brUABToSSHrefuwJwr4WuvlsqPPtqQ3xXvJFG1df4t7Ztr4
Message-ID: <CAKTNdwFnjhM0+M5C4xL8zSg-t3Wm6sSfx9CKEOYktkApEtEhmQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: typec: hd3ss3220: Clear the interrupt status
 before reading the state
To: sashiko-reviews@lists.linux.dev, 
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] usb: typec: hd3ss3220: probe race wedges falling-edge IRQ
>   before request
> - [Medium] usb: typec: hd3ss3220: hd3ss3220_irq() drops update and
>   returns IRQ_NONE
> --
>
> commit 1dafa449b7e37cb763bdf9c4037e63f153244c77
> Author: Alexey Charkov <alchark@flipper.net>
>
> usb: typec: hd3ss3220: Clear the interrupt status before reading the stat=
e
>
> This commit reorders hd3ss3220_irq() and hd3ss3220_probe() so that
> HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS is cleared before
> hd3ss3220_set_role() reads the attached state and updates the USB role
> and VBUS.
>
> > diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss322=
0.c
> > index f8204b4a9c0ba..e8b93da9f491c 100644
> > --- a/drivers/usb/typec/hd3ss3220.c
> > +++ b/drivers/usb/typec/hd3ss3220.c
> > @@ -278,16 +278,17 @@ static irqreturn_t hd3ss3220_irq(struct hd3ss3220=
 *hd3ss3220)
> >  {
> >       int err;
> >
> > -     err =3D hd3ss3220_set_role(hd3ss3220);
> > -     if (err < 0)
> > -             return IRQ_NONE;
> > -
> > +     /* Clear first, so that a change from here on asserts INT_N again=
 */
> >       err =3D regmap_write_bits(hd3ss3220->regmap, HD3SS3220_REG_CN_STA=
T_CTRL,
> >                               HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS,
> >                               HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS);
> >       if (err < 0)
> >               return IRQ_NONE;
> >
> > +     err =3D hd3ss3220_set_role(hd3ss3220);
> > +     if (err < 0)
> > +             return IRQ_NONE;
> > +
> >       return IRQ_HANDLED;
> >  }
>
> [Severity: Medium]
> If hd3ss3220_set_role() fails after INT_STATUS has already been cleared,
> can this silently drop the state transition and misreport the handled
> interrupt as IRQ_NONE?

True, but quite far fetched. It requires an I2C read to fail
immediately after a write on the same bus to the same device
succeeded, and the result IMO is not worse than what this code did
before. So I'd rather not special-case it, as the complexity of
retries would outweigh the benefits for this super-rare edge case.

> Previously, an I2C read error in hd3ss3220_get_attached_state() left
> INT_N asserted so level-low IRQs could retry.  Now INT_N is already
> deasserted, leaving role and VBUS stale until the next event, while
> returning IRQ_NONE makes irq_thread_fn() count it as unhandled.
>
> > @@ -512,10 +513,6 @@ static int hd3ss3220_probe(struct i2c_client *clie=
nt)
> >       if (ret < 0)
> >               goto err_unreg_port;
> >
> > -     ret =3D hd3ss3220_set_role(hd3ss3220);
> > -     if (ret < 0)
> > -             goto err_unreg_port;
> > -
> >       ret =3D regmap_read(hd3ss3220->regmap, HD3SS3220_REG_CN_STAT_CTRL=
, &data);
> >       if (ret < 0)
> >               goto err_unreg_port;
> > @@ -528,6 +525,10 @@ static int hd3ss3220_probe(struct i2c_client *clie=
nt)
> >                       goto err_unreg_port;
> >       }
> >
> > +     ret =3D hd3ss3220_set_role(hd3ss3220);
> > +     if (ret < 0)
> > +             goto err_unreg_port;
> > +
> >       if (client->irq > 0) {
> >               ret =3D devm_request_threaded_irq(&client->dev, client->i=
rq, NULL,
> >                                       hd3ss3220_irq_handler, IRQF_ONESH=
OT,
>
> [Severity: Medium]
> Can moving hd3ss3220_set_role() between clearing INT_STATUS and
> devm_request_threaded_irq() permanently wedge falling-edge interrupts?
>
> hd3ss3220_set_role() performs sleeping I2C, role-switch, and VBUS
> regulator calls while client->irq is still disabled:
>
> hd3ss3220_probe()                 Hardware
>   clear INT_STATUS (INT_N high)
>   hd3ss3220_set_role()
>     ...                           attach/detach sets INT_STATUS
>                                   (INT_N pulled low, IRQ disabled)
>   devm_request_threaded_irq()
>     qpnpint_irq_unmask()          <-- clears LATCHED_CLR; INT_N stays low
>
> On falling-edge platforms like arch/arm64/boot/dts/qcom/lemans-evk.dts
> (IRQ_TYPE_EDGE_FALLING on pmm8654au_2_gpios), qpnpint_irq_unmask() writes
> QPNPINT_REG_LATCHED_CLR when enabling a disabled IRQ, discarding the edge
> that occurred during hd3ss3220_set_role().
>
> Because the HD3SS3220 holds INT_N low until INT_STATUS is cleared, no
> future falling edge arrives, leaving the port with stale role and VBUS
> state and permanently losing further interrupts.

The hardware is pretty clearly level triggering, so I'm unsure how
well lemans-evk is working in the first place, and I don't have that
hardware to test myself. I'd rather suggest fixing the DT instead.
Adding Krishna, who added the trigger mode in lemans-evk DTS.

Best regards,
Alexey

> Requesting client->irq before clearing INT_STATUS and calling
> hd3ss3220_set_role() would avoid this unmonitored window.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hd3ss322=
0-irq-v1-0-47cf854dcb42@flipper.net?part=3D2
