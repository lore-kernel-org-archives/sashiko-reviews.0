Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211158;
	b=vAvE2Be0daVKplWZhQY8P142bD0iPrPb6LycqouXEYkuwlTCWYmQnlpplYD3wtR1DVTp
	 ev0DQC7eDsMfaYtLBUI2Euj3a/ncsqzg7QerLE0TxIkKgaNkN2g4pG5rYv20BdC7YcJKP
	 hiGl2nC0jli1x9caVag/84pbXrsmVJedC8B2446WK3cGLI6HMf6NSRdxFpys9yV5emHRI
	 ZHRtIzwKm7VrBpHn9hN4sPwpK4QEFLKiEemmmn6Df2zREkrp5nQKoCqbllT3oIu4uJJsy
	 7mTQ7OrRFlZAW/pRmZWoAsMQ1JiJ0TIwGZeMh+ciT3xYQwnAWnAMUZoYNz1VJXPuQ8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
	b=giybsS5ZXGvfGoslOLDrzXZLENuH6eUiAWwJFFMF+76MBQk5MdALrpJYWFyaqPLWcGyV
	 VMca3eT+03AnXeu7Bx/YDLSgaZvRur9mdh+7XM9uFyEPTTOwtG7pFXkTYL/p95RCLhr/S
	 cJ+vDjRyBmDmO86tfuTlceXe4PDuphXj5fclPoHuHXuwbrpqpmLXAJ+Rhi8nwx3V/qdBl
	 uF10ZJkRdas5r6QXm+xn/CIEwTyji23BQKr6LVd0M1U2olpiTU2Ht/HXMwQ/yw9/AiSfy
	 E1Wxv6JweHtgzEvoc/qkcYbehtfWOjZak/loRlMuYDoCClMSxG0+D2tbRkVmsvyKHMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tbvvppd1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248E1606A329
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 01:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248E1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tbvvppd1
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e717f7c9fso28752671cf.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 17:19:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211157; cv=none;
        d=google.com; s=arc-20260327;
        b=nLo7TKQCUUK7mm5HcUVVFcd69BuR6ROvFv4YEO3YGMy94DWQU38UucgWojtYM/7ZWF
         6wU9mdELDPBTPY6dc/Bi5MDDyZCNIn6QTzKzKQ3w5oeqnNivoPrw53kcNFyS2+vGfu/Q
         3zZUf5mGiGs31TMTQyU6nAowWkoT2zCHYCsKY98Rb2JOzM/0F6hqFa79MqNVqzAtnLge
         CWStxIJqMErQzlHKkncIAhtR417WlxT7ZeljnYsNU4Ctiuf6s/YdkUW4N67maJUdhkiQ
         bLp9UUBW/3+6L2i/LyuSM4uduZCk+yFlX4ZSinAHLhBrl57Cm3pHCqnsfOSMWKjlxaU9
         Dl/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=MnVHoJRiMSoJbNruR63Sopm/XcwPlfoxZvnBioBST7wbqC+3HzENq3i9xW21eev6wi
         N6/67dDHt5jhcl7zV1X6KUpbKR5CcbbUsIk1wcFelsgqi6MblTbESf1iCT9Y8Be2I17d
         LW2VoyNL2CPQY8nxrNdcnTQW6dhgi/c2MpMyaKNF6eXWgc/VrFOGJ9aGPXWSYV/VZB3I
         C7hOiyh1phnp0tF/RZDRVGuo9ZOEh5h4dMMPsNm8KaKHJRDlySoBF1OuMjcAp/PGm2vA
         fgmBbfNRbwcVYzNrqU7nkt2watJdpS0pekhQrXAEJFLa2ahKfkSoEXWlg5IUZdV4HayW
         anQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211157; x=1797815957; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
        b=Tbvvppd1VsUJxaeo/HBMyrjhA0pdSJvocb9KQBnPmK3wQV5Clo0NsErLxW/nWXILy9
         wAnCXPjb49k2OUE9y53wzD1g3cfSN4Pz/KYRaRrYnkveEyCeqpDBgrQsJCPYtc/LkUw+
         g9PlUqP2/qNEMydUOVOs6kQlPNeSXoicDH7q3/v2FPsqYoCfSW3NORAcmz9YPSG55uqG
         9cgRILOwyeH5vo6TjYCb6g/wge96H3IGG9dKblySEY9G7r7jbQKU5v34eYdw9smN+T9n
         CzvyStmaGYsfVNoOmzCUS+HOXcrhDFOeIDJfize2BUVy4Kthkr6WlsUve3NpxQInEj7g
         o0dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211157; x=1797815957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
        b=0IutjAGuGLv3R8T+vuYlvlgeNb8W2gQ1oBAvIzdMwwL+tlDgPZOdaUZYmrbQMY+pMt
         qCHTmZzWFbBVrRb28BrB3dUF1O5T6lM3jBSA3/lwv059T9uGI8GyJP+FPRrnmJ3mYppJ
         2J64xNK1zfZrJOzD9UtHUWvzrdSPgCjNXU273w4y3mveFdsqguY6zG2rTecHKartifZI
         Av48d0WMa7WuD09mWJ8R9Ucv/mPEZb1iH/Ylwawux7ecnWeKSsxozGNPQU4IcXcrJ/r/
         J7a3DP4KcUQlpkc3o6WeIVqna13HQTAvTOdBzFusopoIUkekRkEtyBvAbSnupcCTzAqB
         stvQ==
X-Gm-Message-State: APuU4Z9HY/BADD41wUXjwogyMsZaO4hB9SeqAJtTNYpnyyN9X+9Pb9kD
	7+2YAYXvtBcnFWFVWZLG9H585F2RBxykL3ING+2AURQrGqPaPBCIdVMzrNRta4IRZaLrX/rd7K1
	MSv622u9Ih+rwk6cIXfSszNrYtuSTD6QLX8Ra
X-Gm-Gg: AZFdTZeJG6Gqv5IRy47BDAwMrbf0jBkbtd7c5L/d+ao9M/PGVQeEK5Vpm7EJATBzRI6
	f5oTVaIqMuCiAfGk3Of6/8B836dwcIG2MMv1yPu/+VhZ9bc/1I3GYDfgfZHoKuvIEpjXHjvA8jE
	S1rLQ0pgl+kqOjFlyNsNbsVB25XuZqTVohMFLMRI4nWWzO3LW+ASEXE3vHGTGOqs+ve0wfkHW2J
	YD4sv8KgBiTvJukbNW+xFHtkZUlBHjBHMvLRuRmdruUUukiIJv3hOk7NQsVWMgwed+QjEb6XVC0
	P/PZZqMhaMvjWcFBPbtbUN6xEPaacLEzNqVH1RE0kLnrLx9OlOQ6ovNDnNHEr1srM650u9gpXGu
	+s3H6vh1WfPBwQ+n4NyK3itGvrDOkA5XsFeSJisQ=
X-Received: by 2002:ac8:6101:0:b0:560:2272:5937 with SMTP id
 d75a77b69052e-56022725d42mr28395141cf.31.1797211156975; Sun, 13 Dec 2026
 17:19:16 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-3-peteryin.openbmc@gmail.com> <sashiko-outbox-263188@kernel.org>
In-Reply-To: <sashiko-outbox-263188@kernel.org>
From: Peter Yin <peteryin.openbmc@gmail.com>
Date: Mon, 14 Dec 2026 09:19:05 +0800
X-Gm-Features: Aa3M54qLcTlOHaaO9ND4Jw62IvbgCZpM4UDtnCYrs3JThVetQoDLxT4EU6L2klM
Message-ID: <CAPSyxFRUp7j6EYKj9Q4-mVUcMEjJsaAvyeUrac6B3SeWszxsGg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8811=E6=97=A5=E9=
=80=B1=E4=BA=94 =E4=B8=8B=E5=8D=886:57=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] ARM: dts: aspeed: i2c1..i2c15 use clock-frequency instead of
>   bus-frequency
> - [Medium] ARM: dts: aspeed: i2c4 mctp@18 lacks mctp-controller on bus
>   or muxes
> - [Medium] ARM: dts: aspeed: mac2 rmii3 pinmux conflicts with GPIOC0 and
>   GPIOD3
> - [Low] ARM: dts: aspeed: standby-power-regulator uses deprecated
>   non-generic name
> --
>
> commit 43ccfd439058afd4ef61093ce0d6639ce2f1393a
> Author: Peter Yin <peteryin.openbmc@gmail.com>
>
> ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC
>
> This commit adds the AST2600-based device tree for the Facebook Baliislan=
d
> BMC and registers it in the Aspeed DTS Makefile.
>
> > diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dt=
s b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> > new file mode 100644
> > index 0000000000000..98a21271e3f73
> > --- /dev/null
> > +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> > @@ -0,0 +1,1232 @@
>
> [ ... ]
>
> > +     standby_power_regulator: standby-power-regulator {
> > +             compatible =3D "regulator-fixed";
> > +             regulator-name =3D "standby_power";
>
> [Severity: Low]
> Should this node use a generic regulator-* name such as
> regulator-1v8-standby instead of standby-power-regulator?
>
> Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
> non-generic node names as deprecated in favor of the regulator-* pattern.
>
> [ ... ]
>
> > +&mac2 {
> > +     status =3D "okay";
> > +     phy-mode =3D "rmii";
> > +     use-ncsi;
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&pinctrl_rmii3_default>;
> > +};
>
> [ ... ]
>
> > +     /*C0-C7*/
> > +             "SGPIO_I2C_MUX_SEL-O",
> > +             "", "", "", "", "", "", "",
> > +
> > +     /*D0-D7*/
> > +             "", "", "",
> > +             "UART1_MUX_SEL-O",
>
> [Severity: Medium]
> Does pinctrl_rmii3_default conflict with GPIOC0 and GPIOD3 on &gpio0?
>
> In drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c, the RMII3 group claims H24
> (GPIOC0) and E26 (GPIOD3), and aspeed_g6_pinmux_ops sets .strict =3D true=
.
> Once &mac2 probes, any GPIO request for SGPIO_I2C_MUX_SEL-O or
> UART1_MUX_SEL-O fails with -EINVAL in pin_request().
>
> Switching &mac2 to pinctrl_ncsi3_default avoids claiming H24 for NC-SI,
> and the E26/GPIOD3 conflict with RMII3RXER also needs to be resolved to
> match the board wiring.
>
> [ ... ]
>
> > +/* I2C2 */
> > +&i2c1 {
> > +     status =3D "okay";
> > +     clock-frequency =3D <400000>;
> > +     multi-master;
>
> [Severity: Medium]
> Should &i2c1 through &i2c15 set bus-frequency instead of clock-frequency?
>
> aspeed_i2c_probe_bus() in drivers/i2c/busses/i2c-aspeed.c only reads
> bus-frequency and ignores clock-frequency, so all 15 buses remain at the
> 100 kHz bus-frequency inherited from aspeed-g6.dtsi instead of running at
> 400 kHz.
>
> [ ... ]
>
> > +/* I2C5, MCIO Buses */
> > +&i2c4 {
> > +     status =3D "okay";
> > +     clock-frequency =3D <400000>;
> > +     multi-master;
> > +
> > +     mctp@18 {
> > +             compatible =3D "mctp-i2c-controller";
> > +             reg =3D <(0x18 | I2C_OWN_SLAVE_ADDRESS)>;
> > +     };
>
> [Severity: Medium]
> Is mctp-controller missing from &i2c4 or its subordinate mux buses?
>
> In drivers/net/mctp/mctp-i2c.c, mctp_i2c_adapter_match() requires the
> mctp-controller property on each OF-backed I2C adapter before
> mctp_i2c_add_netdev() attaches a netdev.  Without it on &i2c4 or any of
> its mux child buses, no mctpi2c network devices are created for mctp@18.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211102821.18=
74867-1-peteryin.openbmc@gmail.com?part=3D2

Thanks, I'll address this in v2.
