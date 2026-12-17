Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514655;
	b=0QMu/ak9NNgb0Y7uG+L/2kTmTY9WyORxWYu/KBcm6O11AzL2PjwqWC58nwIRFWzMgZsD
	 gvltcXhOCwi/DcL7xGjVTiVD992SkFRTeAMXv7CxWbJpfEpnLEB7kbBPiqF2CkMzpY67Q
	 3jykccuNvIv72PGEqZD/7+x0hDa+GzXhRFZpBjkssLtuKoClI80OyIWJ4L6RD4F0Gg03a
	 hIAJB/OWV6QwLMPcSKzdf9GjUK3/eYIl1HEfTLYDVa3zg74ckWcgfjEZV24dmkvGch2cm
	 WcOdiXhq0XINs72F4FygxK/oppN0Ian3zuMUAKAc6Tqn6oZoi54jWKohq567N3OUUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514655;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VfYZwZi8SjwVG6P8CzergN5Ua9iQfdt76eEzFS8DekY=;
	b=k4636vhsc5Y04/hr3LDnhRoZ6ps1VJr0BL1Xt7mkK4mYOBAX1cUVFJYBP655JHDDmXgT
	 l4414yb/8GKGc6XJnzRqGT81aFMHDibAopkStgfWex3CZ+/ivw1u7qv+rPlpaFjGfOZz+
	 FcQ1ATCb5TAWjhMcEb9N4qBgXFzgHKUav1WJ+MlLgrQ04Bl3xC5k5tA5gGa6YdvBwAU3A
	 RvRZmN7vVNu+pCWpXEzW8CVr3Dq+YNBa2LVlKD/8aaHQJKUnaXm9fCgK2a3WL1fYYbN9V
	 iG2DUOtrlFpX2yo6qv059owZYZ8TRAptkqaZL+3kHsM7If5s6vHQcN+0rcgL3kERnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=i0Aval5W;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bOpeqbtg;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1447F606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1447F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=i0Aval5W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bOpeqbtg
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id CB95E138070E
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:37:33 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 08:37:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797514651;
	 x=1797518251; bh=VfYZwZi8SjwVG6P8CzergN5Ua9iQfdt76eEzFS8DekY=; b=
	i0Aval5WfLaqVDwthNDKD41/NBFRnpw+ICSJfma1fgQ3TLsR/yBpADyenm3UXbL2
	IgVJ84luyNMcgoQ/QpfJdz8BU5TIb2pVQZn6A+nq9YQixgxm/+f8yRsiNZ5pEftp
	9ONQMeL7pntBEintZOrqsEoEcekoTttPnSLz0UuRTwzJJBfnoXXK6lbv3H292pIs
	MPFJ4pHOCT2zGS92DuViV1KMB5BxAKr0y1IKWqo4PyBNUi/BqvPBPjUiC7Wu4SVS
	RpB4Q8Dqfat79q2wGOmDH9qmPVUBu0CHwLiz5pAEorxmdQmCBqX0iC++5pZHKHJm
	GJ09RlyP1dIwzOa+uq3tvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797514651; x=
	1797518251; bh=VfYZwZi8SjwVG6P8CzergN5Ua9iQfdt76eEzFS8DekY=; b=b
	Opeqbtgn//XYXgKlhc4+RJZxXslNmpBkJiLe6QkhUy9eciOMigtRKxKzFbpDZ2Yv
	5Apl1nmlsItvdva13YgBmsSO0eTbXd21lwOUf1+mx/r/Y/erY2iAtsPUydEBgn9g
	SEjCPQO79SSs+L6nNBAYx/G4uXuuDyLMWmzMfNSklO0G1TgD01JSDPsgwY+xOkqA
	MAiBY4uz5actOVpdKd58unKaBs5GV3jzvBfpzM3vdjN5IQgHHlsmqsPpbNY5Mz7B
	OP5Xx56im3qb6ibTAH1laES32pjwRySB5a4gzf0W7VsrfZrEwH9mwuUeeQ774AyV
	3wuY4WPao0sXj4hqcjyUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797514651; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:ivFRuh6B9QA7bEZWtwOjidthqoWN8j7Tu36dDNyUpqbVxoK
	WlL6pF6nF0BzfhfIipA646axzeCPZ50On9F5TzuVTnUFSjP87KvtMwYJgrwMCbP7
	saPk8GP/kkMbZQX0/Xy0Y0Uzkd53tA01nKy6NnfuPrEY+TmqHcVbjjn8w1LaHUiM
	s5/VrTAPiDe8MiOzQL9PBDwbV1/Mo5d8QdbrxzOhvyZvM6/9+bSEbQLp0e6HZ6gX
	WDwjKXue1Fn46yhpUhnXOMXrZvOiTEQ2LfgyZvsv6UNOy6e+rVXJuEbZ2PVGja4T
	ZLl9Gxiu5EE/IKfzaubYwHd1rGa3GLg2nYYOqoA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+YfaBGDq5JbjwxJ1ZZRkttKKeRdl8z03gmmBrnVmoo0=:5aLsNmztDSYPLIupBDFQgPqXJYewnvAaPsp7SG74wIo=;
X-ME-Sender: <xms:mOUja7fgQBlO6XMaYVCg9Cv_XaTkQxQtthWBmxT9Mq5esSznotS_dA>
    <xme:mOUja8DrxsAhi87-DPPegfIkHgl54sfoozSOBG-esFcZxp76HOl9Cvjkvby_iWOc0
    Nux40AlhBESePeLHAH79OVay4sjOrutGoumwRlxnyGYmF6fkNXhSnti>
X-ME-Proxy-Cause: dmFkZTGKrmqedlJOnAfZUzO4iW+OHfe2NjbO9jEW5X/knvmzbLNeHhkEf/RqRedEtwcQG1
    dIQmclLVSLHYTTI0T52/t1z1vW7ymJGC7z5yKbPMFIhy8rx+8OVyjIcwnODmY3anm66Hto
    6nhzr5gecxTCzfp8XYX3VSyaZ1o5lr6DIQ7EcxAa4bH0ved/90v4IW2iDMMOrvuNPJQ9SZ
    Cyjfu+2p3orvqy3F2a7eefkxZlgI+xpAD9abNZKgpzwEKC6xqDkY9GBn2dmgotz8xtvQAj
    w7rEIPxMD1Y1mFwrIvgQ+chzX/yDX7Ic2AfV/dw1mbZR7/xcTGjX96HMUOaEuH3TeHb1Qg
    MIQMpIHDS01FoJ542QEsVQ7pnUwWweuM2yZHL6A6FsBkD21YaYrWm9WFEEGqR3uojK7x0a
    t52I78fuUSpBnPinQ7pogLHmJIfBDLfSFqWHg2GNnpAwS8f4cDzFSUTK2OWzzGtSrGRF5d
    7MPRRLh49LrRlBXnaTpB+LzU3Lt6Agaj3fz8LhdtMJePOjA/Y4tBZ5cuRs6rnhgcISwyq+
    DJ678SOLxFmZ2Hy8wr68qB85IzNNLmeh1W7k0vy+aMvut87gon/8Xtj/YI5vdNlo1DeN12
    y00E1xI4StWkn0wHa2uEabIkiGaLivmyQq0Q+QlzqvyM9CKBbiJ0sbNUlYUQ
X-ME-Proxy: <xmx:muUjay4VPx8nfAqDkNPIWKaIf5wQj5xBs52DAvjzDgg2-AqlC3OayQ>
    <xmx:muUjaw0O2HKF1Ps_IcZoWlGnHALvygwr9NWWeuQq989OsvjaIJgXKg>
    <xmx:muUja1vZGb6SFNPR6m1G_OjLpOFKQdvr9U_dZ5fOcg6KpvZLePNFcQ>
    <xmx:muUja-4Dz4VpXjgnvVv5DUNdDnQPS4V84dcfAzyrnMSOo4ANVxpKUA>
    <xmx:m-Uja33q3QMYcB_fXRsdoueIZciXEKaPDBnZO9ew6PqLVN7Lfe2vOq_N>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5A6E8F8009C; Thu, 17 Dec 2026 08:37:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: APN8NE9fMq4R
Date: Thu, 17 Dec 2026 14:37:07 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
 "Rob Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org, sashiko-reviews@lists.linux.dev
Message-Id: <7d82402e-1b29-4155-9bc8-22334b3a3b7b@app.fastmail.com>
In-Reply-To: 
 <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
 <sashiko-outbox-251754@kernel.org>
 <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Biju,

On Sat, Dec 5, 2026, at 19:34, Biju Das wrote:
> On Sat, Dec 5, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] dt-bindings: serial: RZ/T2N compatible rationale contradic=
ts
>>   RZ/T2H schema
>> --
>>
>> commit 6726688cff01b759b63a07dc6671eeb693fb433f
>> Author: Biju Das <biju.das.jz@bp.renesas.com>
>>
>> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>>
>> This commit adds the renesas,r9a07g076-rsci compatible string for the
>> Renesas RZ/T2N SoC to the RSCI serial binding and applies the existing
>> RZ/T2H property constraints to it.
>>
>> > diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.=
yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
>> > index 85ebb3056066f..4fc9a7b0a9e89 100644
>> > --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
>> > +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
>> > @@ -14,6 +14,7 @@ properties:
>> >    compatible:
>> >      oneOf:
>> >        - enum:
>> > +          - renesas,r9a07g076-rsci # RZ/T2N
>> >            - renesas,r9a08g046-rsci # RZ/G3L
>> >            - renesas,r9a09g047-rsci # RZ/G3E
>> >            - renesas,r9a09g077-rsci # RZ/T2H
>> > @@ -102,7 +103,9 @@ allOf:
>> >        properties:
>> >          compatible:
>> >            contains:
>> > -            const: renesas,r9a09g077-rsci
>> > +            enum:
>> > +              - renesas,r9a07g076-rsci
>> > +              - renesas,r9a09g077-rsci
>> >      then:
>> >        properties:
>> >          interrupts:
>>
>> [Severity: Medium]
>> Should renesas,r9a07g076-rsci declare renesas,r9a09g077-rsci as a fal=
lback
>> compatible like renesas,r9a09g087-rsci (RZ/N2H), or are RZ/T2N's clock
>> differences missing from the schema?
>>
>> The commit message justifies a standalone compatible by claiming SCK =
on

I believe SCK should be PCLKSCIn?

>> RZ/T2N is fed by a CPG mux rather than a fixed bus clock as on RZ/T2H.
>> In fact, RZ/T2H already defines operation, bus, and optional external=
 sck,

... to avoid confusion with the external clock input SCKn?

>> with r9a09g077-cpg.c driving sci0fck from CLK_SCI0ASYNC and bus from =
PCLKM.
>>
>> Meanwhile, this allOf block applies the exact same interrupts, clocks,
>> clock-names, and resets constraints to RZ/T2N as to RZ/T2H.  The foll=
ow-up
>> commit "serial: sh-sci: Add support for RZ/T2N RSCI" also binds
>> renesas,r9a07g076-rsci directly to of_rsci_rzt2h_data with no clock c=
hanges.
>>
>> Because Devicetree bindings define a permanent ABI, omitting a fallba=
ck
>> breaks compatibility with existing RZ/T2H drivers if only the upstrea=
m CPG
>> mux differs.  If RZ/T2N instead has distinct RSCI clock inputs or IP
>> differences, the schema should constrain them and the changelog expla=
in why.
>
> RZ/T2H hardware manual does not mention about External clk connected t=
o CPG.
>
> From the clk frequency driver needs to distinguish External serial clk
> for RZ/T2N
> and program the  serial register. Currently the driver does not suppor=
t external
> clock as we don't have a board with external serial clk to validate
> the  feature.

SCK0 is available on P09_2, and SCK1 becomes available on P04_4 if
you disable eMMC and NAND first (SW7-7 and SW7-8), so you can feed an
external clock to these clock inputs?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
