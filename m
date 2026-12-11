Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985592;
	b=cw8G2QdLKWFyaKc4pg5Q3rW9VcrobKBE3gjxWwx0aKcZom/3pv2kQfEZ6cSkwsSycbGH
	 nkqBKsaFFEF1A/U5pK0DXLNT0FOPGWQzzkDbZAMZhnwUpdOFIvFyqBfytynRCwrzi/5Sg
	 dzaHJvbSBjw5ewTxyCMLHEfuiBkKdlS3rYKrptNsJogPgK4mFd6WyiBLSqNoWfsw9yHmD
	 2IBPjkJVA67tDa+fzyGSFXUeQL7s92u2rNGNEVLRgXaMHD3F5OvBSTjtzIADvecW720Lh
	 VDqMGi7cNsUSs9bTdqTUyiZNrBQcTFcVNYtQXKtkS7C/d+yE1BFazmzhBAeLRbExKjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985592;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=stQRmzg5GOqAPNvafLmUsUj9gUZPifyNXmvn3omosS8=;
	b=Z7753+2Gh+V1Qb1oCHnmqVAVN/Tpm2CxapNZbiv9lVfSOU/I+WOkcqru+Prcx7uFeFNM
	 eWgwJdglrJwhDrUZpEFSoiGBZZA504Vhnr3ahoCYrJvQwgv0DlFVMxqQwnEquwcFPZjxq
	 F2k3pphCP1blOw2Alr1+roS30EK+r2ZF9oXgaMZUM6gNS+CpND3IfAGVJKo1NLlqVy6OB
	 kTs35h7429/s9aKKmTJ9gBvOJVFZ9nf+FN5ksgpmDIVTX1188ULd1TGkhd6ETC16+Uefh
	 L+emMiDpRnObFDmLf0NLeNus9mzc0B9kS2vf+VKZTucj/PrMqfb4Ou8xddg7NItEHyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hufT4Pvb;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB95606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 10:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hufT4Pvb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6173BC000A4;
	Fri, 11 Dec 2026 10:40:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C71860223;
	Fri, 11 Dec 2026 10:39:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59E1E11ED0058;
	Fri, 11 Dec 2026 11:39:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985588; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=stQRmzg5GOqAPNvafLmUsUj9gUZPifyNXmvn3omosS8=;
	b=hufT4PvbnoM6tkcBPSO/4zxNV2IpYJDSnbzdahrMVU2dawUbCH1kt0IKB/di8w/Gsq/HWt
	UgHHLBb/xIK2E2CzrR3D0CCBRvUAZul0TzUhQOgNWsNOXDGiJqJCFfSSdHVKLHLwu7SRuE
	N+qrT+kowevHfEMGG1Nd6hh92qtiW+GYuvE4i+cnHOw03jm7DT9dq0dAlERKAIClUKfNhr
	c4kb6bjJSCuNDVcdbYy26IkZoHy4S5S3VBfW051mt2kuzhOvski26uUaOAXQcaLbfWT23y
	dXaRb/RPhNtuWC7RoKu+oMIEfi3+zSAnSz9SbEt/Br+ONOqnFjfj0PVVdEPXew==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Nuno =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,
  linux-mtd@lists.infradead.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  gregory.clement@bootlin.com,
  maxime.chevallier@bootlin.com,  thomas.richard@bootlin.com,  Cheng Ming
 Lin <linchengming884@gmail.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
In-Reply-To: <3884399f7311a308f861f66a920bc0e44b52b640.camel@bootlin.com>
	(Paul Cercueil's message of "Thu, 10 Dec 2026 17:18:40 +0100")
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
	<sashiko-outbox-260820@kernel.org>
	<3884399f7311a308f861f66a920bc0e44b52b640.camel@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 11 Dec 2026 11:39:41 +0100
Message-ID: <87ld5wnlsi.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Paul,

> This is BS.
>
> The minor revision in the SFDP table maps 1:1 to a JESD216 standard. A mi=
nor
> value of 0x6 means JESD216B.
>
> So if a chip reports a minor of 0x6, it is not spec-compliant with JESD21=
6C,
> because the JESD216C standard mandates a minor value of 0x7.
>
> Therefore a "spec-compliant JESD216C/D with sfdp_header->minor =3D=3D 0x0=
6" is not a
> thing.
>
> I believe your circuits are overheating, because the ISSI IS25WX01G is a
> JESD216E chip with a minor value of 0x09.
>
> Besides, asking me to handle it through the BFPT table is just dissing yo=
ur own
> review on the v1.

I'm happy to see that even Sashiko mixes SFDP and BFPT minors :-)

I agree this report is wrong.

Thanks,
Miqu=C3=A8l
