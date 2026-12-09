Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825455;
	b=sOvQqUU6GjGrAAFeTtf+1PF+TOTMzKJzmQWRFvVckSVmPZ6Hb2Ufa5rb9NbWSlsONXYd
	 zAIaCA4EP7UjYcuczJl60KfkKjEZd4NHTJkuzpXu7bVZAQO1fcmss9jo738zJ89ziB23U
	 lL06xwtnO6fXZVRVOIqChUbpNL136J7DqPgCCXN6J910UrrIyHaeUukGKYfC62Yhe7Q/3
	 1oakQusMZGsZ1mCM6G+2wJ5b++MLrsHNu9ogCIG/kWovquyKn7tzogIF5X87OQJMdWyps
	 uqIdY8op8lLm6A93qOF4gQ1jF8vMvxDTf0xTPfJnnZaa6I/relB+BfsyRwZqoip3GTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825455;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=PEGub0ZObNOdFccOfU2azD9SlXqXmm7b9p28zc6FgMw=;
	b=tdHJ/Ujf+0cT2L2GrV9/vQSEvNYq8VvvS1+z8MSclhOsgb3tGsG+oo88XE8W4bn11kxO
	 Ewaf0/5Nf+SmoudX/l0tWTIXpSHEccVD6xtDJZr/EpGaQvvMkS/XfRojljhlKH2t+BV27
	 DlEm1Un9WCkguJsGrraZo8PDJa8Wcy1rZuzyl24FTCyJUU5cAIzwTW4apFsMAkhl+39N7
	 U29gWu+LIYkd9fiCZP3TjnHej8ytmXMBP94B4jYYrciIZ+Z330UsPotSs61L7vAhFTpeV
	 5tqNLv40zAc+aPwuMENkSmTBxYMCJKewPvj9W+dQPG6rVuDwdKGfAqiwU0SbDBqSSUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PmEu9glx;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C673606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C673606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PmEu9glx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EAF511A19E5;
	Wed,  9 Dec 2026 14:10:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B7200601DE;
	Wed,  9 Dec 2026 14:10:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4680C11ED1908;
	Wed, 09 Dec 2026 15:10:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796825452; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PEGub0ZObNOdFccOfU2azD9SlXqXmm7b9p28zc6FgMw=;
	b=PmEu9glxs0aH1hDgPMrrFR7T9th30FvfpdYxppTxzFLc+nygxwY5rmEKhddXUefXEHbdSE
	jQj9PnBzYRkufMrJClz2N/5Tf5ojdUgJMoOn0Xms52zY7HqHqZzpbRSx3PLAkdrv88fKBn
	n5KdiRwMMdP+NCnbV8uOX1ZZx/MsFSfyw0DTnryafLZN8ndJKm0K4EzIFgIcfLWbRBSQn2
	chz9tA3JAfZ0Pcatuzt8X71hv7SsydrRBZr59cQ9beIjpj2B6GPcxHKot+FQ8fb6TpKzDA
	W1UIPS435ZivlgcHIvDtymVsy3T0jMtBrVXG84ZVxVebEMIITHnlyh+zAZneuA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev,  devicetree@vger.kernel.org,
  robh@kernel.org,  conor+dt@kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
In-Reply-To: <sashiko-outbox-258879@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 09 Dec 2026 14:04:28 +0000")
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
	<20261209-perso-ma35d1-upstream-dts-v3-5-ea3af72cf809@bootlin.com>
	<sashiko-outbox-258879@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:10:50 +0100
Message-ID: <87cxra35p1.fsf@bootlin.com>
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

On 09/12/2026 at 14:04:28 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: nuvoton: extraneous Fixes trailer citing driver
>   commit 691521a367cf
> --
>
> commit cf1e47760ae7b44af7e73b223e4bf1a1634303be
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
>
>> arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
>>
>> The clock controller takes its two crystal oscillator inputs from the
>> board: HXT and LXT. The LXT crystal is not described at all: add the
>> fixed clock node for it and reference both inputs from the clock
>> controller node, with their respective clock-names.
>>
>> Fixes: 691521a367cf ("clk: nuvoton: Add clock driver for ma35d1 clock co=
ntroller")
>> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tre=
e")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> [Severity: Low]
> Should the Fixes tag for 691521a367cf ("clk: nuvoton: Add clock driver for
> ma35d1 clock controller") be dropped?
>
> That commit only added the clock driver under drivers/clk/ and did not to=
uch
> any devicetree files or look up hxt/lxt by clock-names.  The devicetree f=
iles
> updated here were all introduced by b69af0984732 ("arm64: dts: nuvoton: A=
dd
> initial ma35d1 device tree"), which is already cited.

The driver was conceptually wrong about those clocks. I don't mind
whether that second Fixes needs to be dropped. I won't send a v4 just
for that. Let me know if someone want a respin.

Thanks,
Miqu=C3=A8l
