Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966998;
	b=OgIyv7PrUSbIi3U2TbbcUxRPpNf6OHk9vY5H7SQevLHtXGJwfdCdTbaIG2pNPpmh+4dy
	 SAfpNVU2UNG7tj2Oz6BGSITD5TSbOlLSeyPk8CKU4nC1EN/NDY8CbllT/PFS2G9xrfymz
	 AUdJ65azHdODhMSUB2J0r1y7kDv4E7q5V2uhcY5FaUyRV9P6guwN5dTmNh05Rz5Ez1k3O
	 CQ5CfV9g92qOkn+yDZwjSBuwrRs3/IXCNXP3Y+BlvW3/M3epQhN8sKjqlg1ye/WUijk9E
	 TbPCYAoxB09qfl2xiMvxQt8y7+P66k4+cvFzsawOBOS0gv7XjJuDfPak1x2AUiAhMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
	b=gB2TJLntrFG+IO47/MTA9InolpZHO0UnoCFn90E6DTUV9xVty2HmMFTcCVRYzWE2axiO
	 ImjEp+izaSLZhPLjZ2DdXmYZ6FavGoWmIBhPX6X2z/aSJBkQQqz2CdLidGHYVpoSIEvml
	 GNI6q7m6JkVHLK0Cb28OGW2Ioc7iTfqAzXFx0HEuEm2xpf7AKtQedc5wTRO1J7vc+9+NO
	 x6NqBX8Y93hTN+jNJxnbIto6cuI9ZRsCiGd03Fc58a4Myk4iV6U/uE9jg/k5Rw/LumXuP
	 HxXrYfBBNWocb3lFXZFJn34pF9WqFCUtZtOhYVwjww5LlTT1Zw+Usd8O4hHmiTC3BAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0dLigXo;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ADF606A337
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 19:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ADF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0dLigXo
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f775b08c86so6168055ad.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 11:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966998; x=1798571798; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=s0dLigXoBrXf02LG+dO8E00ifuwm5DFtusOIkT6swef3wSEWTW88wAaykjWyqIz5tW
         gi9Ja4k3pFP4Tpss8NaU4H8q5I/4TXVqyPG01UHwuMIwVZGwR2f5NmNWu6TFf7JftV7E
         HfzTPDLqACVV5YEIOF9n0OuGaBKDuQe9Hqs2Ey2tdTXGjY3YloceKuxypYr20UYj7v9v
         oYW3c/KWQUWZL/O6Y6mjpLaAO9UkURP1TvPvwrkWQtv2um/4mONNEmkxqw9Rtoaf1cTg
         amCCOo83aB3eER7shq+/pKDscOQO3eRyAvZ3/k4dgPZxyQ6VIQlj/W5GiEJ15mqrcad7
         M8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966998; x=1798571798;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=ZogOCNkd9yQXe/MXlAg1FsitXhV48Iv0CxCoGWlPZQPNesJKNkDcjArFxFVyDN0Gwk
         vG4GBZZP/d6g/mH4CZBVOuLxRqcG3oNwAuV4/rGKJfXQY+g8V501kYixGmkTSR+BO2NT
         9qDxNxG9jlOF6eUvpreSFJW+tc001aG5ea8lr07PYMGgOWQ1fs2Za5+4Wno9KwVK5Hbr
         sVsS+7RbGFIRY8D2gzhkc2sLCjAnRbbRp3CrFehXxsgwINIGWVwNV4KqWPb5ny50qRIn
         HbVypxWWcC3orzQdg5fukO6OxfiErJosTK50sTzBt74b9TPmzdCqZ31q21BBOLXSLvqx
         R/AA==
X-Gm-Message-State: AB4q+uFSOfXcy5DZsrvzkXvZgN1fzwL336kY0ybC3A5AfIS/yrwwLzb+
	w3uTQS11kFcG65dMl5rZF98zWMigk+Rs1mT97ddiBVPeZrWOAb8xcmekvwRmJrwumTtTYw==
X-Gm-Gg: AZFdTZdeaj50GKlr24WAHBvt3eKR/l/BqXSEBHdl5abWkPbJjX9kNSxXtjf3vgJDofA
	3bJZGvAgB01WuylIzA1bEl2agP4uIytYzCZ4bzaNqq8n3h74h2KweSd0J5zmueT5B4eT+/UXlb9
	eoayzAB0vzkFpFF0Zgx5CYO3v1LnOK8A9o80YPOrJm8T+CjNJh6rVj/viMJev6jfrdFwJ3TCIaK
	mhgEbNtA2lXc2FUzephyqqP53Zd/tSvlQKSwLsVdPyT0Q+VptA551nYkM8Nkb6CI2A0iX99euEP
	4bsWSp5NyHnUnw4qeLL3DIyJG8kPvR5SGsDyMqRrcOqocLK38QA/EFvUcvKM9AJzoxmzj+NxbQz
	YwSMxLR3Y2GuX2qNXrx67s0dDtOihzYx65iS1H8nWz0mfq+1Yqi0r4xz+t/aiNY+MMKA8yUbF5E
	Iu66kLPr9BL7OVSOwYTQq0Pl4pn/mUGGApyEsmuN5GSRkKbrExFl7iiz7jodtqA9qZA3dESif+e
	6y+pD+ILnXLSZqfofplatQIw/QlWt+NhpyMfUkrn+JyQjn75WKmr6xqtTilh0Kk44jlcKqgSGfO
	11LHzAwtj5AcbxozozlbycJNS8TUkn/BWWJKyzGqrYDWPtr0iGJ7SENpv9cypWs=
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr25451565ad.20.1797966997544;
        Tue, 22 Dec 2026 11:16:37 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm8912724b3a.51.2026.12.22.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:16:36 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org
Subject:
 Re: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's dwc2
 controller
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
 <sashiko-outbox-283381@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartgitm1HOIRTqRcTwntn8BrA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:01:50 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Should usb@1500000 include a SoC-specific compatible (such as
> "zte,zx297520v3-usb") before the generic "snps,dwc2" fallback?
> 
> Per Documentation/devicetree/bindings/writing-bindings.rst, SoC devices
> should use a SoC-specific compatible before any fallback.  With only
> "snps,dwc2", future kernels cannot match zx297520v3-specific quirks in
> dwc2_of_match_table without breaking DTB backwards compatibility.

I have no particular opinion either way. Having a zte,zx297520v3-usb 
compatible for quirks possibly discovered in the future sounds like a 
reasonable precaution.

Is the DTB backwards compatiblity concern true though? An old DTB that uses 
only "snps,dwc2" would not get a device specific quirk, but it would work just 
as well as it does before the hardware quirk was discovered and implemented, 
right?

I guess Sashiko is right re "writing-bindings.rst".
> - DO use a SoC-specific compatible for all SoC devices, followed by a
>   fallback if appropriate. SoC-specific compatibles are also preferred for
>   the fallbacks.

So I'll put a SoC-specific compatible in place in v3.

> [Severity: Low]
> Should usb@1500000 carry a phandle label and status = "disabled" here,
> with enablement and dr_mode = "peripheral" moved to the board dts?

I prefer to not add a phandle and extra enablement until I run across a board 
that does not have a working USB port or otherwise needs a custom 
implementation. It'd add extra code without a clear need that can be added 
later (the DTSI/DTS split and per-board enablement aren't ABI as I understand 
it). That's not a strong opinion though so I can implement Sashiko's 
suggestion if maintainers prefer it that way.
--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqzHobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi4TsQAJgyRPyVAK4AmpH0l+4E
RRBsnpPxGQEyA1+iUEmUDfSd8lYXIF8Lzsvc4sARO0dXPZ8IgTNtEVwMGnJt0EHd
jJAtAtvF4P/sLOI6Ba2JtFjzy4WBi24u5cxCPTS4j7qVZ+sc94joT6ifxLt6X/+p
Lv+PMsCFuEP0Ad0+X45bB12vTlW2JK2vvEBjfExUoXPTyI7HrTVakqesDDT18DaH
POFRe7KP1vcrGTlowt0xo8DuNvHm4vZqsNdFVE/KopTs8ztXVrtPWt9n7AER4oJ8
R2uooS5fktzYJZEzKsbsrKrebceYGfqAYdJGeVWcAaFGHE0GjcVbKZPnWJAA6t27
7g5lZAmN4KzdKO9nJOEcYBSimMq6DsmAhKHo32msy9WI7aQ7gZtWPXNm2k7w8GCZ
MO5cSlypDJOaNPRufpbA1cfLX2ttiZ4K0q+H19SjU1XbiiWlNickfM+HtqLCI4Ms
q15hVka6ZgU81gLInHQoRDlR/Svbh4XsGrLi0ts6NzKwc62VwjBrT9B3qi4T4zzk
o8NCZyvdzHRIw4J+DF2/K6J+IRbDR1BPFDRVoE1DQ7wp4eOSQyt76rpoBCQy9FLo
1VvScFD+gWfoQDe769HndOg8PnZziU/NMx+x1uc8KkzZAXNI49MRkz79AAfwl6Na
MmT2+VRACVplZinFgjtMNbyO
=hMba
-----END PGP SIGNATURE-----

--nextPartgitm1HOIRTqRcTwntn8BrA--



