Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495893;
	b=b7kYQP1cAQrbu/F3g9xL26wAQ7/CNXm33AFqXkJpnPf8/yTl0g4N+iFg/50QQCxUWQo8
	 cmnNZkaAnJyDi/zZVxVkXU+/glJBQRqTswWhchHnW88wiKjTUZb/+3l9UMWDYKhza9qq2
	 +Y5lq1a+IoO6uH15zUS18YT1GWXECaotHsILGNAh/QC83bHlrlLoawcPzlbyhRsDh5lbU
	 xAWRxHQ9UY3fYYRSMLbqpV199buKDZXz/XLMEvrKsKHryPvuGTVA4vmRNUYW4TMjMRiJD
	 h823CafqJTfTmcBx7Yj5DNnrh35B11Ql67evVeXyir/iW4YQ4buN7JBFBfbeWFIzenA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
	b=LIGr/j/gzq7WGoZXLBxmkUCO78QUMhJeBwbJHEYc/LDO95AN3xMoLRcFXf1+B+fCGERd
	 WcD/RVrMMu2Sw1U+mjTyeZOry9bCaZivnNDTGazi89E27Zd1HMsNVYM4K7hcvFsZO7qiW
	 SbcSanymROxEknFeFYCVXu67WZIh7a5Ubo5/zzEcl6XpXd78NGcNFRD5ARWzH//WN/skO
	 tEpIA20XVMV2i3Op+Gv1F68CQYn44vfpsSiMUoHTa9z9EcXwzWhMfs0oHSzqLTjy7ZCwe
	 xnj1k8EyhKqLyczuo3FyLhjaztu75bW/wJgX7fvz+NqeeByUIC32CAx+zxTBc0UmJIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4zcAbt5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0C8606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 18:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4zcAbt5
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e31e33b00so20803291cf.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 10:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495892; cv=none;
        d=google.com; s=arc-20260327;
        b=nQnUfUQ6hRoEuh5DynRBQrPCLKWRjfaYIsEvTD7ORdRO3rEySvkC8PtCEwYExwUXXm
         jWcADN1QOa6MveNLdAUs4zjAdjSPXbiONLICQp4LRbgLC0ctDVmci//B5O+Kh5utSbH2
         456NDJKAhOHflY5LF5QDBKLM+1ROFXJoNqRAIePstesZXJe65Y0X1DxDysjj4bwv8F08
         2m1STyFRNwLfEBBPvOnmsIgivxaiQq7xpzhRIgohmJILnEWf/CVgno3YfcsbkEiIyF8T
         m//maAl0JKGL7ln9xxBTF+HEdKTni2DEs4MDjZTBYW8B3Mj9I9TUze8BKHeIymsmgGBu
         nPCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        fh=6FqcXRee7M69Mf2htSjGm2mQz7KRFFvnPJ1Pq4RxzEo=;
        b=rFuvyPfqDL80Jytp82UP8msZuZxKlgj9ryGgHCRG7x9GgIUb6aGOxiMTFFkZnnyUvL
         4Vz7w5tt93AQMCvKD7DG3gdWV1tdMiiAXmZNob3naq8g8aFapW3+s1EvS8vv/mv3kGuz
         rkXt3UOZs+LR9wZYkWa8apNDCW0pmmtqsSI7f0pmNH2nIwSeE9U8GduAK223BEAeQ+7X
         vi4XUmkpDi9oR1+jorhwTsEHUTCnkSewtwi6jvjsOj3XPJwaPjgKXXjBeF2lPepMdG3L
         7l2SgBjFuJ40fpIftqRQbWsNpoRCB90GE8AzCv44jElwuFrdv58yhNG1dG0Ul7cnlVMz
         gpyA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495892; x=1797100692; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=m4zcAbt5Tu5zB6L2y4jmB9CRy+KU2ACWm2cMYCoBbeIngYcZ9bstaB3Lm2Fo36odeS
         pC6XuYsFXfH/JUkklU5vIGwYyegsMHvjgkLZaRpeqecIyIJKE3SlYb/10ewNf+a+3mnj
         JxZXxJWUXVcIA65ulFP0rEUq71nhKG0o+LrsOp2lryEYAIncR8e6uxTLLIc0kc/PnE36
         CIaJqd94fwJJ8d+WcxLN19b6nGYbkc2IX30AzQJRMtD7dZK7uqwOZI+B22t/2luLFvKp
         +BabKt39dPn8h0m8rO5cC+V7ib9oHj9hWNlF4PWR67602gr+TotJRJ8U5qPyxY5DxvGr
         cNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495892; x=1797100692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=l3hRRXhW9qdBYp6z6OvZ9TlnavGK50yAIKFeYrkpcoeumnvD5vaAG83Jt9L0RufsDI
         0ezMlAM6KCMwboPSXjTNdg2eo6daeckwCNyJItZrPYT4hY48MBZUK4cKvW8vNbaj/6AD
         a+Vf0QR9GdJzVs+Ve/i8xKD9SCFpH9O+BFS3YEoCnikneDCH0g3OYUGIXs5F4x2ftUz3
         MRxX2sBox+vK7ZwfHCY3IYEspRyL7UteZ9ARerlhH1AyIO8KNm9qeBW1PGHwTWjy/clZ
         v6GIgW7/kw1NUPOrfhURpqv+FB47sdF2fl2blZv9by58ibyPitWYnClanKQ1EL3K4jCV
         pUOQ==
X-Gm-Message-State: APuU4Z9gRyQRkzdNLA5kisl5mO4T2ugliBQbYbdGUxF7HJbNG6Nzs6v4
	Jz3fbKG4RP0yNXlX1SKjh80jLOdokGxVz5GKBYpbENM7wTHjXjjt8Xwxo/Z01v1y9o5L6f6DS3Z
	mTlir/JGErtnVvKQ9pWS80U9YbXKNrZ+z6w==
X-Gm-Gg: AZFdTZf5vZUGnzdeIkmMSi3Z70HlBTPRwF56AqoQDuBU8auEioa1RH0ehC6cQ9MrJjy
	aRPmGpi5r3AThtl/xTWltTiw87/FGxwUfYxPWPFs1QPJHNAX0GWAaF009rnIs1NbSyUa3Xdlxvh
	xfRCoee4h3tNJbRymFQd/H3Y1zaFNwEEjvzGdjzUtL6TI9rjx9PFE/nHFqT8MfyCS85fhlkr3EP
	TT/jhiiADJn62YsG/BQ1qnc0ZGrHHj5prU4K56KO4ySeHIdLCmwLYSVK1/7q2wpSlCU8nawkTEq
	0XGKO8DD8CVIL1QmC8dRALpI2Rcxd2+J8uPfttDskD40UM49gC5R9MXOxehoN8zJmhk5Pvt5vVS
	QB03eXpTQ5/ZsJFTHdTjvLNKHQXbqG5LpiLu0JzFkBP9cQjKri8gHOWps3egWEJHx3hVaTY9F2q
	Y8uVBUGL0K2g4hRb0jQq31m9bPl10=
X-Received: by 2002:a05:622a:4d47:b0:55d:6cfa:3e66 with SMTP id
 d75a77b69052e-55e38c64c7fmr89769201cf.28.1796495892502; Sat, 05 Dec 2026
 10:38:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com> <sashiko-outbox-251755@kernel.org>
In-Reply-To: <sashiko-outbox-251755@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:38:01 +0000
X-Gm-Features: Aa3M54qj03DFtycANcSufe6XcRXyNQ9UfG7RYtL0_GBy8MePd9RuhmZMEq4iMMQ
Message-ID: <CADT+UeC+0feNaf3ULja9wKRfd7rvtdCns1ZDDYB=Emmsn+9BDQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] serial: sh-sci: RZ/T2N clock claim unsupported by
>   rsci_set_termios()
> --
>
> commit 05c1400238002902941cd903784bfd2cd2a1ac11
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> serial: sh-sci: Add support for RZ/T2N RSCI
>
> This commit adds the OF match entry and earlycon declaration for the
> RZ/T2N (R9A07G076) RSCI, reusing the RZ/T2H RSCI configuration data.
>
> > diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
> > index 40db9daa4272d..fe947826f52cc 100644
> > --- a/drivers/tty/serial/rsci.c
> > +++ b/drivers/tty/serial/rsci.c
> > @@ -725,6 +725,7 @@ static int __init rsci_rzt2h_early_console_setup(st=
ruct earlycon_device *device,
> >       return scix_early_console_setup(device, &of_rsci_rzt2h_data);
> >  }
> >
> > +OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_c=
onsole_setup);
> > diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> > index bd58bbfa65aa7..5ae02b88699eb 100644
> > --- a/drivers/tty/serial/sh-sci.c
> > +++ b/drivers/tty/serial/sh-sci.c
> > @@ -3667,6 +3667,10 @@ static const struct of_device_id of_sci_match[] =
__maybe_unused =3D {
> >               .data =3D &of_sci_scif_rzv2h,
> >       },
> >  #ifdef CONFIG_SERIAL_RSCI
> > +     {
> > +             .compatible =3D "renesas,r9a07g076-rsci",
> > +             .data =3D &of_rsci_rzt2h_data,
> > +     },
> >       {
> >               .compatible =3D "renesas,r9a08g046-rsci",
> >               .data =3D &of_rsci_rzg3l_data,
>
> [Severity: Medium]
> Is RZ/T2N external-clock handling missing here, or is the commit message
> inaccurate?
>
> The commit message states that a separate compatible is needed because
> the RZ/T2N serial clock is fed by a CPG mux selecting between PLL1/PLL4
> and an external clock, and that the driver can determine from the clock
> frequency whether the external clock is in use.

Currently the driver does not support external clock. Plan is to add this
later when we have a board with external serial clk to test the feature.
So driver is using t2h device data for now, later will change to t2n
specific data once we have external clk support.

Cheers,
Biju
