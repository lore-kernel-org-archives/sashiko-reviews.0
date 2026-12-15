Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378161;
	b=QpS+vYQnq/DmhHOwODCqPp2Gh22ZE861DtHJIYqIt52YsmPkPJGNYTUPxjwON6QVggqP
	 RoP77Up4DsuCl93xN+9FbkEyhl2f+E0XhszCaVzWpZeeGox/Q1U/5aI744yoTNOdroBHB
	 5Q81yJSZMObKxadc6n5Muv2KaKckGVvxvT7bmGJlNnSGRJZ34nmJqwXlwtVQ3z/zU1XRu
	 +fn0INTCUde0lplpL/JS2fZjEu+1xSO6/mtTLBh1UhmxKeKH6ZJoEfrl7qm37jUeSfaRT
	 W9jxYDyjwU45zu9pgbBHECRgovqYDWqACxhXvzXbsHpLP8JcLXb2ScH0J6nz5RjWexQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
	b=FJzwh2V4Z5MO/AYNZrgGV5k9oaP/GjzBNEwvizQqJyXSAVFuq40TIBsA0ch+7rrIPmDF
	 vJi5aGvhsMOdrvi/jnM7HXGtiw6g17G0vgI/mbsEDGOuMKVAh4qlcbtyNuKaX24xkfIwE
	 RoMB87JQSuqs0GircPw9/FrS3Oyy+/oh8g5hz34F6tumtgWJp/n7pIy21GfxuTuqp4TVx
	 X6uiBEWE+snIAWxSAF7g8KC/wocpkZp0cEAcoP6JIiDfoYjWipRY9skNWKg8oTAFqtiPE
	 5VznY1tc7/53CLqcbMFP6UP188Zp21JlVotfSnJMxKUmdKMiD3rMFMk4Bxt3xxR6YPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yz6dE8bc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A24606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 23:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yz6dE8bc
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b008db1662so15106631fa.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:42:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378159; cv=none;
        d=google.com; s=arc-20260327;
        b=TVRTnyKOTQ6yzXowRK3s8kduqyxxk974ozeqCg5QEtdG15b1A7FLg7veb/VILZHu14
         f0B9MZCfurQ0W3I6r3D+aG33pGoRsdWxraEZn6mWSI/rjixYXtEjk30DItzZz3sZW+NK
         qa0BrpIO4Mt7OAJvM6KLEJtHXn+bvJOxQQ1nywa4vJJ2GupCYUIR16v5ty5l4fk3wzQl
         AO6YCdbNGjYzoZhBA6oOSxFFjJ32b3pXXkWflKUo21nKKwHLywcZVuQAuWZ9zXjPiLJ6
         Oq9ryKBZX7TnPLL2rpYMO6wHl/3stinjj1GVOwc4t/RMX90osQqZ832UVkV/ZUVgFeMr
         hJ3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
        fh=0hdvEPJRino8wRvGrrw1gATkOs6ExpSix2L2F38xNVA=;
        b=pmqCFofVQ9+D/EgbUERrtMDsz4ktY+yERAZZNJGSlnG4HNTrz3f0vp/+dSfCAIKVH6
         hRj6lLde2hHqFjU1F59wFhTPznArYayvxmAMy+Lh7llyQPmw0TRhVO9G3wS36DDR+rHe
         AmX7DScTi7muzhCAE7Tw189Tgw7x8xisb4krkCHeHfOydYKy6x10nxkSvCksaK7J7rGv
         IJxVAAWUbs8qvS9TEoU9bjtDlSdQsPLFmijgEdukP7plxVRU2v0uHd/hEdN7YL/9Tao3
         hiaymRSsecRkxcep0ubWlnfsp2Y3zuzdWcamn/FRmljOcPzsmid7GKu6JoKX1oQ6B0w4
         TScg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378159; x=1797982959; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
        b=yz6dE8bcMwfUQVodgHcZM+IAMBeFVFVC0y/r9DJQE7fIBzfr4ozSGybf/c+5QudS5e
         Ur2+t/Wvz3zb/nkR05vCWvExqhSa9oTsfrOP4sPgUpRZfz9Lx2L71BYCXLGOxwWBiQ0w
         Mm7F1LhI7BctkvN6na2WWFZPk6C59p/uM8AO0lheoaU0vQJYkIBQBArH/5nOnZsHjOK1
         1J8U+L/v16p20k6mmdwbdUaGldQmYzfzeKp72/65SldZPiw+sOOazbjgipofqEDaFqi9
         9yCb6p/WoOVw9dtbeHUGYWZMvY5HQXN6+sXz0s0ShXLqxqhFy2SUzBjfglfQFXvuBJi1
         JQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378159; x=1797982959;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
        b=KkuJDQ/rjRQ/wj0t5eZ94ChukxtDPJO/ZiYF+kyojnhH75cTL8DtaxdmT5gDgYn0Kd
         i9ob7wAEOdli/vBJcUJd6GAqnAfdO58dNmvXwze1K6SVdMV/CyPO8Za11Lmu+tnXb0uj
         89j0+ohxH7WgzD57lM0/AyaTOe8d+vOT7yNIdD+mRifd3Fki3WArBZ2W2lsJhFbrLIzp
         BcXQY1M5qnQZAP3Mt8Aidm2yiFSCvQBsNfRVg3sA//4KD7Tm3r8eQygaeXuRTZHYR12T
         QzrYX61EJhw/b4DESj/ZhIAK5+CMYFOE7GIdvirU6atm5l3bH8AE9/2x53Yjum2JvfdO
         oNFw==
X-Gm-Message-State: AB4q+uEe3IHdnBwUHACZsxifIBUr3urbUlejf/bHNE6OBJ80kd9J5oBc
	dGh7RPjeXEUeCerDYWRiVPxlXJdDVcITfePNxnLpARM+pXfyIhM7aB4um59JTZaeSv1JHT9L1q3
	IeoSmO4f6qEwiUs1adh3sP1YErSzWF8Pnc+qPDNw=
X-Gm-Gg: AZFdTZd2lHxFR4rsqPykvvfJhxHyT+xI5I/nc9XYS7Ke3qSuW7bil+C9AJf994Ge53s
	6/bqCaNr3mFtgaHBmsoU4tDZC/n9LqKpwox7XFLTNTx0Po1rs7HpPpMpUersj0LUzQgdCb+aBtz
	5mbW7jBibiinwbH0hMjAEVuJji89EaVFXUkwitg+AfW7jenCwug/Q/E4Eno1FaLCLiOfJeJMcRE
	+sr1S98wBqbShS85nBiJJc61N/+tQkmpqdQ+3zRMuzw7dZZTaSzALIouabDcqA5wejFmsckNJNz
	oE5RrACNiAqZuDfvkw2FDEi29waBML0+UoVP4GBvAF/Pu2i1tGNHie8OAL4g6IkWkxWvYDBbOka
	IRoNDaxesRB1Ml1UNUyMAgmlx+DQz5CLtj3A4l/CnX6pS0EjLHNp+fyjTF8I6iqzVNRrdgBKx4e
	Yz8mPbwYjaCQvzJfTjxShVx+Bh3QTa7aikIogF5UkvGA2qobGa7ktY1XA/zRY=
X-Received: by 2002:a2e:be88:0:b0:3b0:318e:2c9b with SMTP id
 38308e7fff4ca-3ba06c01b90mr721401fa.0.1797378159021; Tue, 15 Dec 2026
 15:42:39 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-3-christophm30@gmail.com> <sashiko-outbox-271607@kernel.org>
In-Reply-To: <sashiko-outbox-271607@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:42:26 +0100
X-Gm-Features: Aa3M54pXqgPMnNLHQ89ltuvuazgFth-XalTO32wiXNvRW4aVY5ie18PT5MPCGso
Message-ID: <CAHB2gtS7xcpCZ2aKcZQs8=+SST7PwWZTmTwTXwOKSMm5-1OnJA@mail.gmail.com>
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:35=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] platform/x86: huawei-wmi: NULL dereference in
>   huawei_wmi_i8042_filter()
> - [Low] platform/x86: huawei-wmi: stale static state in
>   huawei_wmi_i8042_filter()
> --
>
> commit 16de14aee353794f097d19cfa1206911d86c4683
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> platform/x86: huawei-wmi: Add keyboard backlight support for MateBook 16s
>
> This commit adds an LED class device for the keyboard backlight on the
> Huawei MateBook 16s using WMI commands, and installs an i8042 filter to
> catch the Fn+F3 scancodes and notify userspace of hardware brightness
> changes.
>
> > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/h=
uawei-wmi.c
> > index 8cf99cc4dfb4e..f406cec86f129 100644
> > --- a/drivers/platform/x86/huawei-wmi.c
> > +++ b/drivers/platform/x86/huawei-wmi.c
>
> [ ... ]
>
> > @@ -336,6 +346,121 @@ static void huawei_wmi_leds_setup(struct device *=
dev)
>
> [ ... ]
>
> > +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char =
str,
> > +                                 struct serio *port, void *context)
> > +{
> > +     struct huawei_wmi *huawei =3D context;
> > +     static bool extended;
> > +
> > +     if (str & I8042_STR_AUXDATA)
> > +             return false;
> > +
> > +     if (data =3D=3D 0xe0) {
> > +             extended =3D true;
> > +             return true;
> > +     }
>
> [Severity: Low]
> Can the function-local static extended flag carry stale state across a
> sysfs unbind and rebind?

Yes, for one scancode. I'll move the flag into struct huawei_wmi and
reset it when the filter is installed.

>
> huawei_wmi_driver allows unbind/rebind via sysfs, and removing the filter
> does not clear extended.  If unbind happens after an 0xe0 byte, the first
> normal scancode after rebind will be treated as an extended scancode.
> Storing this flag in struct huawei_wmi and resetting it on setup would
> avoid that.
>
> Also, if two 0xe0 bytes arrive back-to-back, the second overwrites
> extended without forwarding the first 0xe0 via serio_interrupt().
>
> > +
> > +     if (!extended)
> > +             return false;
> > +
> > +     extended =3D false;
> > +
> > +     switch (data) {
> > +     case KBD_BACKLIGHT_KEYDOWN:
> > +             return true;
> > +     case KBD_BACKLIGHT_KEYUP:
> > +             schedule_work(&huawei->kbd_hotkey_work);
> > +             return true;
> > +     default:
> > +             /* Pass on the filtered 0xe0 before the current byte */
> > +             serio_interrupt(port, 0xe0, 0);
> > +             return false;
> > +     }
> > +}
>
> [Severity: Medium]
> Can port be NULL when serio_interrupt() is called here?

Yes. i8042_handle_data() passes NULL to the filter if the port doesn't
exist, so the 0xe0 must only be passed on if there is a port. I'll add
that check in v2.

The same call is in samsung-galaxybook, hp_accel and panasonic-laptop,
which is where I took the pattern from. They look affected as well.

Thanks,
Christoph

>
> i8042_handle_data() invokes i8042_filter() with a NULL serio pointer
> whenever port->exists is false:
>
> drivers/input/serio/i8042.c:i8042_handle_data() {
>         ...
>                 port =3D &i8042_ports[port_no];
>                 serio =3D port->exists ? port->serio : NULL;
>         ...
>                 filtered =3D i8042_filter(data, str, serio);
>         }
>
>         if (likely(serio && !filtered))
>                 serio_interrupt(serio, data, dfl);
> }
>
> For example, during i8042_remove(), i8042_stop() clears port->exists and
> port->serio before i8042_free_irqs() frees the keyboard IRQ.  If an 0xe0
> followed by a non-hotkey byte arrives in that window, serio_interrupt()
> dereferences &serio->lock, causing a NULL pointer dereference in hard IRQ
> context.  Guarding the call with if (port) avoids the crash.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.24=
20890-1-christophm30@gmail.com?part=3D2
