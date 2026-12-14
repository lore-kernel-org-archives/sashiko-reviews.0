Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248415;
	b=fj+uK1kbCp0RdWEPpl3DeuemhOPVfaJK8o+FLwPxxrCNr2PdsaWtR4bmWuGuQ3nmf7W2
	 4iPGKJDOktzZ77mVUn3HqDoY9mz0ZWo/13OUpZ4BTeaRMP55Ls5bw2a3BRRAYQVPwHXdT
	 VBjedwLvY+P4X8mgZNwUFBNG8579LSQNnQcrMXyr7vU+rhjgAsh4JJi6i24V9v2h+ksbn
	 jsSWq299x/ZMJGgIdRGVZ2lM1ORajMHAx4P1o+z3lzejfq9HyG+US8fmtdF9TOd/MmGHN
	 +sUfqwn5ORJzAb29E8nd12L7AG47BJAAyNCr+JGt/GaDuqYWrTxgycYSfp6IGOOksKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248415;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=BvSIawiMIGIcxmKk9WzHj4YTddTj98KKXu7+FbEfVcA=;
	b=DTl1/CsY9I4ItwGdj5SbjIwNv9fFMTZTEoFq123zE49hDQfNhFomfoUGBzvI9zwL4iTS
	 MGGkzp2am4n+doqOcLdvKh6jHUxnzyC3+HZu40oT3FMiJ+9stmK/gzp+8/soAm96WUmZw
	 BUDb2p0VelRlyvGPgD+DPPV26vpv87x14z4oRsO4hkrJSQRc8+dZ815v4T3Q8qfzYt+lf
	 o30eWaNqFp6kPxDPFIQX3Ty99XJqvaKOrmLrJ894eHEtVZ3526uDqj79J56VcR5e/hBAx
	 1yDpPC6qT+MRrE60Tg0LHHUZOxUIUrwjdpTsjnMaFmXVvP3I61IS34JohKwexnui+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y1TumL20;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40269606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 11:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40269606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y1TumL20
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A0AB11A19FE;
	Mon, 14 Dec 2026 11:40:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6554360223;
	Mon, 14 Dec 2026 11:40:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B68F511ED2D04;
	Mon, 14 Dec 2026 12:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797248406; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BvSIawiMIGIcxmKk9WzHj4YTddTj98KKXu7+FbEfVcA=;
	b=Y1TumL20u3eLpvisdMlSVn+Q0PFw+hHJ+01ZncCw6eKSdFNWGWZGIOCsckIKuRRUAE8XZ6
	5ULacBMXTK27XkLLVZ9Qn6agAmZBYNpV8MK6Hyipa1ECOAkZfFHYejGBdH1mVX6u9tQySr
	zmvJSsLnwnTP7ynpf/HT4gKnb+L5nIsJtxEx3joZWQEH83TEzFmHLhRPnSFr21Z9qQkvVM
	Dv5EHw8Fi33qrXEkQxQL+2MfhM61dn8Es3GEFmlanRm5eCLIARtVm2bED17K2prIMkDg2l
	64FWL3//A+t9fGD0OG5rZaV8LWpwiuHRQB0zz/lp3aMB9sjOUa+BEkfRR7cp4w==
Message-ID: <bdcc04a09d9ec36481263fb7e977030278a4f027.camel@bootlin.com>
Subject: Re: [PATCH v8 1/2] dt-bindings: mailbox: add Marvell MHU
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Mon, 14 Dec 2026 12:40:02 +0100
In-Reply-To: <20261214-gainful-banana-griffin-b16afb@quoll>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
	 <sashiko-outbox-263314@kernel.org>
	 <20261214-gainful-banana-griffin-b16afb@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Le lundi 14 d=C3=A9cembre 2026 =C3=A0 11:03 +0100, Krzysztof Kozlowski a =
=C3=A9crit=C2=A0:
> On Fri, Dec 11, 2026 at 11:55:09AM +0000, sashiko-bot@kernel.org=C2=A0wro=
te:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] dt-bindings: mailbox: place device_type before reg/ranges in
> > =C2=A0 pcie@0 example
>=20
> Not worth fixing and I don't even remember the correct order... :)

That's OK, I have to send a v9 anyway.

-Paul
