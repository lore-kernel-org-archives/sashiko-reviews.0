Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666583;
	b=5HatzVWEBhEOzjYHi4aUYZpdFeiuw0nO9e/PCXA3MuVw0dtDAUC80To5D4f1wxJIN6NP
	 LM5TBbPt0W1v0mM21yVQ4swQyDUxGZNVHVliA8zhEQlXHx4ESEl9LrvZo9tEJREdgWLx/
	 9EtnB+GO/Y/YsschBVx9N++0xBXjXapreiKyMH597rPP6Pfy4i9UNuhv325D0aK51xsyq
	 G5OJViMuBpXNy540khTBDd7FP1ohvCt0x64Qf5UjcSLtxVvfTXnNMymwG1Z2qH55cblQw
	 iOaO/mfI1EENJcX2wlDxqnFs6zbT3v4Ld9l7eUPLjIdXmkzvGqR4tFuEUHoLyAM4yMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
	b=Q/4wV31pq17CqWGapkMaXDbem4GXqlOoLy5S/HBtdQVeDc9PKcihu3JOUt3RUnDGnVo8
	 jYPVcAKsEfRodu3no/bFKsmhn7iDkR40BE89BidrfQjwFkJ6MORvRFYPtwPeZt7oWvrGC
	 MYrpAn0QTCvMqckWKD5zoBF9eUJ4hXfs50Gy7/eQruCPgf90caZ3wiKqsT2IUnTwlnjxT
	 8gYn2whCEDzofypp827kDJdsERvxWmVuiYo/LpyQ94Q6pq3HQzmHwUmjg836ShzrNEipT
	 COYgLmzE0UXkujf7qx0cD+FCzaxT6ZKqGxC1QYuCg1YDq6lD9yjsL6CROq8Jqk1aHag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fAPpOXjG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5DB606A331
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 07:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5DB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fAPpOXjG
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68081eb31cfso2107789d50.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 23:49:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797666582; cv=none;
        d=google.com; s=arc-20260327;
        b=nC596lQfbAChUl1Xs+CjwAi03txRAkY6ky5cmNU4IyhtWNV2Vs9EZ7HP707MF7mkmA
         /6otcmnhg+Rm7jGm5uJdE+wPOCwvt/YccbI6Hwx7hM91flUqf6c6J/i4w+32fuAyeAsc
         m1mZUY8GgoYpczQ5mkGJHn0NPHH6/JPSg7aQuMgjV+YGlK1pkBOVluioaDKsvgIFInBJ
         gDJP5vH0daqdNsMeypaCyVF/GS2DkjUWmzikyKc1uC+ZpF4CxY1FTtA5GfkMEjQVdJof
         QVTzbX3uGMBXYYXegTOwdi8XbWfDZXsEw6eJ5GWCXsuRYPg075PSKlSxrIzDipYOci5e
         syOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        fh=yDR/MTaLyMzCcUP8J/4JR8E/bANFxGZl9Hig5CHaStM=;
        b=OIDasc1iISAPy02DwOF/tLIdDxfQzGdmWfza65SiQ263IZNTK1JU7CiAUk7orQNWDR
         ZFlq179knsi30SeCg4W00+J3ZXWSe/U1z6cvgjPNpxwKGT8dr7LuAi1RGzuGuOuFVkXu
         4C8XWM1zIdkTTdHONRD5jbcHNsnkwBF36FiR8meyMNpWSZt5QreYUB3nH1iso4Jt37kD
         e8u2k94ZUC2J6TWXfPOIuK0IUEKcVDga51fEltT4R11b8/DLvN9cBX1XesPKFKPxKqYY
         kpdavws+Q4KfFDNAOGj1FspoUzBsnOzL3nB3xy5TyH4x21s32zEwOzes95wW/sla0tII
         fLXQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666582; x=1798271382; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        b=fAPpOXjGQQSvmG3TrgA+LJJgIxAbKMzuxQy+FaLgyZgiqplAPooQQ1vkzwUq7nuLyr
         sAVMRcA0SAi6USPMxvHuENQ0HBK7M56hn/KsYJAbfXAq9q0lIedg0x292OQ7PPoDTLCC
         xyCho6pWuqJunQ4cacvD37LsE0nR0L9mOTrnQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666582; x=1798271382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        b=lCorieYL3XZWkUuRrcPHAHTlArhF9EMyw7N4wM/sR//8qChKch+goaoqseSMM+UlfW
         kdxxRl6Zpl/jo58ipXzXLqUkEQdCX4nofji8OItf28H2sHz5CizOPJtALfUv9t+nxdH0
         YsqhnHPghRSL05eO0HzEy8j/rZL6UgYfKxRwcyUxv+87LzS3viAwpBjONCKw6T0rj54H
         m6WR0gP6w3SZJUhJlIwOf/kZPS3Xunob/spPe1w9WM0nkN/sDs+JQLRfVCEE9di1GeRB
         tmkM79KeC5vXg74EsGpxrXD9ylY3+2uaCw0S3zVGTlN8tlT82oNwkfSkmhuFV1zgpMPr
         EDxw==
X-Gm-Message-State: AB4q+uHgYDfKaNISZOu+3TL/UjLdX3I+99TEpKqhuEBJM6olqFDsqf4a
	pXkcQ9/MhT2C2wFLo+AwG88Rhk7Jz4LwufIcDspov/Ctcl7y2qNrVEcRfIG3dfSXU7E9VSxO+HX
	YtdqJ8plxWD3VyDqKYDiFaV4FE97gIzz/fF/+JE+3LSUbnV5YO5EBSkUVqw==
X-Gm-Gg: AZFdTZdtJDMP6lKck3oTbezyfR44+E9SIdanZ8eKzJt5fkOpGjQm2qAHLLAHL/Slq0W
	3My7FuK5HFggsc2vmrq7llxCLctM2Ok7v/Gw6TiH+dOXrtDJ9qPGAydT1pIX9rLtRh5HCxpq5vZ
	06hr6Nh1KSVTpHUQyqXc0IGyKTEEjtcnsXUNtxr2Aye2tGgxRXz/S72+swVWVnnu6y60/69nkXp
	AptXgdahT45Vyx3BtFO6n2rqykGUL3/Xd4DGKU8TC/0HqvBnvI53t1++71wEaG0e2vCsSybOZsa
	kxQ/pTNacI5eSsjyK80z0dQKUk5qN1+upvQt8xYIr2aj0HPfwemmWTu4RWViseCnXv29svcK/27
	eS6BuUHfMRRZzpDUaGPpmsLq2uZEPjF4xzdQ50JC172plUpCpoczFoWuPzVeIwjq5ASaAxYWZls
	2W751HTx8k//svDA==
X-Received: by 2002:a05:690e:4145:b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-681d9fa4a66mr226836d50.87.1797666581836; Fri, 18 Dec 2026
 23:49:41 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com> <sashiko-outbox-278613@kernel.org>
In-Reply-To: <sashiko-outbox-278613@kernel.org>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 19 Dec 2026 08:49:31 +0100
X-Gm-Features: Aa3M54qh3lVG8i0EJ-GelqCWu_MMsFsAHrh70CZpYfcBd2jd-aEHUXJWn_Fg_yw
Message-ID: <CABGWkvq65uLMnEn0vE_EWvPFAU19ZWrCCSQo3wp=2JPcoEG0sA@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: imx8mp: etm4_probe() can still stall on etm1-etm3
>   with CPU0 idle
> - [Low] arm64: dts: imx8mp: missing Fixes trailer for commit
>   ba345b77fae7
> --
>
> commit d23336c52b83ccf80b46f1f0aede67f5a41812fd
> Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> > arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
> >
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> >
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
> >
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
> >
> > With this change the ETM driver, when enabled, still binds to the
> > nodes and its probe does not stall.
> >
> > Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.bina=
cchi@amarulasolutions.com/
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> [Severity: Low]
> This fixes a boot-stall regression introduced when arm,primecell-periphid
> was removed from the ETM nodes.  Should this include:
>
>   Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid=
 at etm nodes")

Yes, I will add it in v2.

>
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boo=
t/dts/freescale/imx8mp.dtsi
> > index bec64cbb36347..96d49defdd9b4 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
>
> [ ... ]
>
> > @@ -431,6 +432,7 @@ etm0_out_port: endpoint {
> >               etm1: etm@28540000 {
> >                       compatible =3D "arm,coresight-etm4x", "arm,primec=
ell";
> >                       reg =3D <0x28540000 0x1000>;
> > +                     arm,primecell-periphid =3D <0xbb95d>;
> >                       cpu =3D <&A53_1>;
> >                       clocks =3D <&clk IMX8MP_CLK_MAIN_AXI>;
> >                       clock-names =3D "apb_pclk";
>
> [Severity: Medium]
> Can etm4_probe() still stall on etm1 through etm3 when
> CONFIG_CORESIGHT_SOURCE_ETM4X is enabled?
>
> Setting arm,primecell-periphid skips amba_read_periphid() at AMBA bus
> registration, but the nodes keep their reg resources.  When
> coresight-etm4x binds, etm4_probe_amba() maps drvdata->base and
> etm4_probe() runs etm4_init_arch_data() on the target CPU.
>
> For etm1 through etm3, etm4_init_arch_data() runs on CPU1 through CPU3
> with local interrupts disabled and calls etm4_init_iomem_access(),
> which reads TRCDEVARCH, CORESIGHT_CIDRn(), and TRCDEVTYPE over MMIO
> without waking CPU0.
>
> If CPU0 is in cpu-pd-wait during probe (or during secondary CPU hotplug
> in etm4_probe_cpu()), those MMIO reads can still block until CPU0 wakes
> up or the watchdog resets the board, contrary to the commit message
> claim that ETM driver probe does not stall.

Yes, it can. In 200 boots with the ETM driver built in it never did,
because the probe of etm1 runs right after the one of etm0, which has
just woken CPU0 up. With a test delay of 100 ms between the two it
stalled.

I will drop that sentence from the commit message in v2. The patch
only removes the read done by the AMBA bus at boot. The dependence of
the debug registers on the power of CPU0 needs an answer from NXP.

Thanks and regards,
Dario

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218195611.30=
26387-1-dario.binacchi@amarulasolutions.com?part=3D1



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
