Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798395407;
	b=W3JVtSnvKLIGArPHRT25kLNdmF9T1RYfBv3hLbOtQuWiX/3ZVHmb1xDTP8lZ9O9540AK
	 nT9nXQsuvXqRTS6nal7T1tErvW5nqdO4doDehWlug00d9Q04kMUAhpzRFF1Sytwc1OvN+
	 c54ogcGMrMigCvUexzLilRjyefaK8r4jPeUyaxc3mrkUXy+tB0f/N1+NJd6P8FlSCBJjz
	 jq4RvEYyja67PK6aLyudqHTUFkiHqoJAoJPxblwLfMduMCxaIbfIQ/S0bTg7qsnGZpwEd
	 OR4y6m7MOqAoc8NAbdr8ZFVPlCcUTIOk5Y6OChv3+PUdISebgVLFWbjdhwKZ+PHQCYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
	b=SjCGNlkP1gXY3IdbKkKPvnoTWhRyz/GMO+JoFbjUTO1HWp8slZ2orvUI4tACo+G8Apcg
	 kCxwx8j0dt0OXzLdZ9TP3dnSqtwuoHNiVlSeb8qHmCBPhPfwi1vBjjeO0uiC6epMKZTIh
	 CepXZ1Vhm6YoMBJDYmiLRH1IPGgq9J1yxMA4TUgZx1A+Zl6TnodK+g0QG8kSXpshxrX/v
	 9ReMdb3w+xCiKcok0YUHV1Eis5Ql7FVv8LuT25EKSdhmPY7LQONxUSHafP6XvjffPzYMc
	 x5dgXyezMq7778JJQgtqayDsiGE7G4zSocdMUUbjNv39gOb8sokfp3XSDfDxJRwIa6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxPW8lfO;
	arc=fail smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E156A606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 18:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E156A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxPW8lfO
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2267027f8f.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 10:16:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395405; cv=none;
        d=google.com; s=arc-20260327;
        b=ssmD0h4ZxrZoHsPcjYrubW4YDYD8ArlxjEBvAQjl3Gt3f3Q7pa36nwpsuNz6atetfN
         FtHUWYiVkuLzW5pWYznvET2d/uaL1uqtsCqE0aQZcnurshatYmfl3a996JGhxtV7ECgd
         9p+oY1zLFpCtAMv6dO1mOEHJIKW3gNLo9h/rPgp6bM+GG8lLkjT7BS58wgk/uWfBdRZ9
         dDwdn2Y26xeGBAAUBdApg1mgf+/yvBliy8bVfpQMYP44kmNVa5RjaEVXG5OJ4xX5qr81
         wnc42hufvk1e1MbTsGFaYvN17jbWSK/CvCwPF0Z6FUa7gis34YdQXAST9ndFL+vseH8y
         7gtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
        fh=RU8nSI2EijC2y8B6rypEW77WbkjZMPjN4LQs4UIPXKo=;
        b=klrHTe9p/omdfWhiPa23pZD6rPjkfS8+Ws57t8xYNT0eyGZhrWmeNp4Rec8gl3tgbr
         S6scJKZZO3LtVSziFSNPpY7dX1792cHc1xmIhx1lwFUXldYlIQYYaQuAKF02RQ0gVJ+V
         oSz5ZB1JgAChCNz8sY2VQkxMnOtc/6H+9mKIKp84Em5iJlI3Y573HfPsht2YZwPKMyMP
         yBRULc2RwlwrWoCDWwXN7fUqej+Nmtz2wvlRKoXK4wpjxMBq0ykuEzpmy7KHE5AVNl/p
         Pqz9PLCBJirmw7IuF16dkDjiRVPDOvqLcMb7cpr1TNAbpoIK8NGw3M/WBSnER7LUQ3jW
         uqqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395405; x=1799000205; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
        b=OxPW8lfOIS4GyssTeDlirCQ4HUyBNOEhK6KrRgZzb3KdoHxh3aRMjc9EJwMh+fvmQJ
         COzsZrzQK7a+4EzVid61xgBU9A4XE6s4qJbSAL1PxgltQcmAZOqYj2jTO2jHWha8LGG4
         awxxNhKEvR3Jf451Nd6NIXN20Ua9k8YWIIR7OU9h4hmLC87eXM7Z5NXlvd1w2iNOWl1k
         /jJuntN43NJTn3cFp0lBJL4l2k7bMwKPOsKjTSfHb6ri1CyWqVzpZFtW5tTuL8iAci/q
         uVnXQ6aeePr+aqDIpy4OuA5ArV81Pgj2CEG7MEHAR6/cVchkt7/Ko5jlRZhJjjFO++uX
         BnaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395405; x=1799000205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
        b=MgXncpWJGCxv49/LiQzQX0lWwlXaU0NoqymauZludI3yO+Ld7srV0FO3upWS5QiEPt
         4Eu0uOZhPLvvdwmvnTn+vgn5bPvCVWUevw+K0U8Kev4+zqvmziz8ranED6kl/lJ70y1u
         wmiwYZ6WwCvSISLJyv1qgyDJjnxnS42wmylkSzGZScF3auC/8I8Oeg497XGN3Trhf9qL
         +btohxklq+otY7UVMrE9mu4I5sQ7/KdrGHadUvg1CnDg6imBZQisfveb2j0gfYvNqo3f
         SYZfn6t+Pqwu+8ymamDRY1DqCO2HovKsxjVV5IXhwb9pMwK3XHIDxkAn8z1jQk/vOjc7
         I0ow==
X-Gm-Message-State: AB4q+uGlPX7DybpgLZz5uU5iVkEb+7+DeHZKkZS2YjuGLBlgt8dHF0FV
	TmdfR79w2nyMwqa/fTp4ZORIzlGgs4r9hf4e2zoMr7tPjrvgL2gjQt1kiX2ivY4bCsJYvFrDVc/
	LXgbR80rOlujXMP97UIfUPwdj6W5mP8y+exsM
X-Gm-Gg: AZFdTZd0ly9Qa98oIEgkV9YI1nQ7S4XiHDmJYZWOB4kjkMAbQ8GuIeO6nCfcgzIPQB3
	vO8I31u4n6Yaj6gp60QXeLLl3F1cN85HfdSg2+VkomNpC5cHANtDC8wpmRr8Cx5gCBzY9ORiTsd
	/Atmv4+HtC3sh0MknTL0WdIZmuyQJchXgMFlKPrHHWhq6Cl6jxdYFQfg597fUV0scE9BtvVZjd7
	mOYQM9QmPGCzwHua5fntnKOU875xXJJ4SWf98rai1v2px9yjg3JOw5VvIhESSWnJOKWDzZO9MPB
	XYYuAL7ZkccjpryyBV1W/4CVqt8DJgAyqf8tdlRx/tpC3EIGjl2KtFFhzKydpXAvAXapkL0PU6K
	9V+xcXzPk4ubD7xtS/F/tc5/UyL+GThFMN7SfXSgyzjhom7cjMmq5gcnlr4eNVnhMLHojRuXD/+
	8uhCSxJlSmYoa2PXZNn7ETzZwoNj2Wybjc4Uf83F4aSrN+iErerbkBLD1m31pzjO2So0dqKprqL
	Asasjpeq8lxzWbwwh77Cb+K7y7C6ToguXBgo1LX4A==
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id
 ffacd0b85a97d-4effe8b8d6bmr30588334f8f.37.1798395405186; Sun, 27 Dec 2026
 10:16:45 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-8-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-286620@kernel.org>
In-Reply-To: <sashiko-outbox-286620@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Sun, 27 Dec 2026 18:16:18 +0000
X-Gm-Features: Aa3M54psOfxBbRGc-uZAh7yRH86IJ-QyfhAGpzx10sfoGRtt-t2G4kQBPUWPkLQ
Message-ID: <CA+V-a8vrpeBZtD952UAKba_HnX2GHyf0BAzAFZXd2F8Fmqrdkg@mail.gmail.com>
Subject: Re: [PATCH 7/7] arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 23, 2026 at 10:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: P11_0 conflict between ethsw reset and
>   LCDC overlays
> --
>
> commit e755099002f89721feb0a919b4d2072935078e65
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch
>
> This commit adds a shared Ethernet switch configuration for the RZ/T2H
> and RZ/N2H EVKs and includes it in the ETHSS mode 0-5 overlays and the
> default mode 6 DTS.
>
> > diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi b/arc=
h/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
> > new file mode 100644
> > index 0000000000000..371c71f02540c
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
>
> [ ... ]
>
> > +&ethsw {
>
> [ ... ]
>
> > +     status =3D "okay";
> > +
> > +     mdio {
> > +             clock-frequency =3D <2500000>;
> > +             #address-cells =3D <1>;
> > +             #size-cells =3D <0>;
> > +             reset-gpios =3D <&pinctrl RZT2H_GPIO(11, 0) GPIO_ACTIVE_L=
OW>;
>
> [Severity: High]
> Does claiming P11_0 here conflict with the LCDC overlays?
>
> rzt2h-n2h-evk-ethss-mode6.dtsi includes this file, enabling ethsw in the
> default RZ/T2H and RZ/N2H EVK DTBs.  Both r9a09g077m44-evk-cn15-lcdc.dtso
> and r9a09g087m44-evk-cn20-lcdc.dtso apply on top of those DTBs and mux
> P11_0 as LCDC_DATG0 via du_pins in rzt2h-n2h-evk-du-adv7513.dtsi.
>
> Because rzt2h_pinctrl_pmxops sets strict =3D true, pin_request() fails wi=
th
> -EINVAL for whichever of du or ethsw probes second, regressing both LCDC
> overlay DTBs.  Should both LCDC overlays disable ethsw (and its gmac0
> conduit and switch ports), as they already do for other conflicting nodes=
?
>
Agreed, I will disable the switch and gmac0 in the overlay.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.16=
9970-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
