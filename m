Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775761;
	b=hgzO3aYBDxfGYeaWqE/iMdxNCnFG68fUOA2wLL9Shut2Kn/fTaUwd+ldlaGyTFlqGNL4
	 8QHdJfG6w5OspOHWBb/nfmy8ZbhU7u9rbm8GaRTLfX0KgaCzcOS3v9CxO6/07TWZOhEZJ
	 /0/IPFulycyivcE2lRwXcGtVetO3NcqWmOQyW/1dtcW4HLJZMxm6b1R1Ppkwzgme9XQDj
	 FikNfKQN4WOI2x0S2M8Toxh8Y3g+Z+hiJhpCA6/5yA0G9rjqnhM9+DxdBqJmPJveqanRF
	 R0DA0yo9FPG8JiqpHtkx9Q0tEWVYgrn8tQrKAFJyu4wVuhkbWh5+fzJ6kAbGhVGoVKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
	b=zhXLp71ETVrk8QI9nLtY2+fKAl/X9ZfeAAr8YBMUfCuJE4RJVvmpZX2aty4FXnoE31ZB
	 qiOw/pXqT/j/ZCFdOIC+t0wfS3KUyS5sfdK9rzeqejYSHg5CeMz03zqPaneYuCdmbCeuM
	 +mAACw7XyDesCQCb0X0G2CLOKZ63H+78GIF9040O7AOq4b0Ze1/45zkn+3W5S6PmIgEkM
	 sjKQcHoslT5JRweFsAlO2LjywWFkt79e2EgtgCVRq34PwXZhTSYE8ucTh3XZLjNOuH0PC
	 51q7KhFflfQCL6uVzIZbD820JgI8689BRku5zqcPNNaTog6XxVHx/Qnlxu2aOeYZIew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3rKFH48;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0202606A332
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0202606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3rKFH48
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56074c14164so6898381cf.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 06:09:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775760; cv=none;
        d=google.com; s=arc-20260327;
        b=s+z8CAps02+X0wBfBE5xSiRGcjnBvJFWAI8HAbEC9XiNVZLJRe7ysChSfU/psOsumq
         ynCBODIJeJnYf0xkVd+7tJ3K6jR7rVzV0qW8fcF9k46036wFrzW44fyqYUWTGyPNNraw
         dy+djwkZQC3ddQ4Vl/OluQcGfyB28guH4ek9wEio/211G53iBie1xD6ZRZQJSdaM1KaO
         ysDOyDDlgN/YiUjPxrLwyNpSKwtqyx95NJA+Ucdrvyxd3yoiXmOwgjumOgmes6QYPpcP
         YWKyUQ5ERcO5DLxarjlj5XP8hF59K/lFCVCy8vedN0knoo/Kn8ZvmkMVbbVzuuQXGCiH
         Qfzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=i8wYa9Qh6FrWXJxlB7Z2Ik1GF8N6iVik0ivj2qw1imM1j5XrnK+k2hoP2J3WgqlyfQ
         0uuRwi5sbLBKqQegtukMtqMAO+5fSTKxJafoqGtLk1nFm9A9yJ5iyqvNYvfcrTxiYAAn
         BAKQyxvD9wp4tjbszhXGT8jPb0BWVvO1oryueVJ6HcL44Fd+5A4nTPAw5LCpWqmSJvl2
         zVRzEY9Xp/TfssR8bpdivsY9svi7MqFzxNRrY072bG+4r+Z5LErHKIh2FFiGvGTesxP1
         BHOEFqGCD+Ph1VnsHPf5+9YqOthqMM7+pCqAcgrH0eIUo/n7AllXu8B5zA4A8vcKBLgQ
         /oQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775760; x=1798380560; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=a3rKFH48yy+8NQl8Nea0IbRcO0oxLSwvCSLExVo9gJr3x9NFbHLza9RBe5S3LjW3A3
         SeXPNT3lCeNakEDjW8oFvZ7B/zUp5HpEtNaFog043YSwe1x/IEoPKIYdTi+SS7PuByOI
         /S11/WdqK7SacMZzuAaw6xc/nmdhFt8jcRP14HdQ8ga1odUi5qLy1TEg3cqVbKjjNuf/
         WB2iIbGR6jsRhBmd8KkDCqCU/8IsIk+zBxgapxTejdZKufE+1ec9EM/V6K6Q4xwP92Lp
         em8mzv72kuLJ02sjpT1DshGk4NwqxCW59Rn+CrisL2ln2LjzcAy7Eb/Q47ielQtm3OJE
         lpxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775760; x=1798380560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=HEaO9026Yikcqex6nXZQv8Qd6TfJAQsUQTn3ciTYyxikTAdjAHcludZ/LQ5MOFifXW
         CXmwt0G/YANQorws5fXN4m2JKjih4EfcpUZfTUZ/vdF1sKVqnW88bRZX7g4ROMsMve0B
         TMBf6Ugh0q/FcQmiSqPY7fWky15431MfOQUvtHllctvJzYGIL8gyLIVtKvFpeTiApJKe
         fBSeUWuRSYATuk2aI3Wt5Ekdo0McVKTm9U0+9rji/4aku37tet71kmx4+usIWxqmOV7T
         UraD9fOwCIfMaZH2rU6YSTxqh6R9w4UDTnU5LuhinJdIUmqD21kUh0Q3rFJyM5n+ITbA
         PawA==
X-Gm-Message-State: AB4q+uFAIyi5UBuo9azZFGEoRZ907fvlvt7O4GY3y9/6GRD8JAdtNhu3
	A/DCn+/C7lqIP10n9HBv6e1cd/GRTwGedDIYhHj0cKqH5aTNNNjnZJI0hey+wdS4LVlpSvq3azp
	6C44+xC7AXmAqGw28LBnnW+D4n4iXZ14TrvEzwv4=
X-Gm-Gg: AZFdTZfYvopopuzwIAwtm3qv0KbVJnhO5wDxq8UH4FfWLfdRsa6QKvR878pAFVKUxeN
	IcWxpCuB3dPQIdwPECe5vsBXDew+EghadtN3KNY42QTpGtShU537S1a1FPtVlS7toeMGsr0udJ5
	KZEM6nuUn3thl4RjNp1Z13gUHqEWl/pyM1pdZe1T8iNOlNuDc4aDKxecehsZKN0sYL1H634pC7y
	r4bBryeQqwsHJA5eBuMNxdyVaa9OwdY5MNSS75XZ32sBup6TEOPuUCIkLsu0WHx4U19x61CN4y5
	IIX7bN0bdrP3pRJaaQeXV1Xv77HXe1Y3laI5B12kg7R4uIfR/CEORcuHxMwYRCWA6E7RB9KUhv1
	creKbYlTbV81chtJQMyxCmPefPtHNOUBu5szcXxSmAtybqnD/6RjbzhwTOICV8kW+ACLeFEIumD
	e7b1w34WPHFheV5+0=
X-Received: by 2002:a05:622a:4110:b0:55e:ad68:7a65 with SMTP id
 d75a77b69052e-5606a64e6d7mr76106071cf.26.1797775759771; Sun, 20 Dec 2026
 06:09:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278634@kernel.org>
In-Reply-To: <sashiko-outbox-278634@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:09:07 +0000
X-Gm-Features: Aa3M54oeGL2KPp-QOvZYolfEf4T7kmqzfU5_kUz6djH7VEdflgU_FTNUrqdbrLc
Message-ID: <CADT+UeCQ5YmyRcJps41M-3jrgCGQMBZ_+xk4QJs6uJQr4xHjtQ@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:22=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:

>
> commit 25da070a1abc57ed3b1bfea8be3c67e686876e5f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
>
> This commit adds the initial Devicetree source include file for the Renes=
as
> RZ/T2N (R9A07G076) SoC, defining the CPUs, external clocks, RSCI serial
> port, CPG, GICv3, PSCI, and ARMv8 timer nodes.
>
> > diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/bo=
ot/dts/renesas/r9a07g076.dtsi
> > new file mode 100644
> > index 0000000000000..5d09526e1ac47
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> > @@ -0,0 +1,124 @@
>
> [ ... ]
>
> > +/ {
> > +     compatible =3D "renesas,r9a07g076";
>
> [Severity: Low]
> Should "renesas,r9a07g076" be documented in
> Documentation/devicetree/bindings/soc/renesas/renesas.yaml?  Without a
> binding entry, make dtbs_check fails root-node validation for boards
> including this DTSI.

It is already queued.

>
> [ ... ]
>
> > +             sci1: serial@80005400 {
> > +                     compatible =3D "renesas,r9a07g076-rsci", "renesas=
,r9a09g077-rsci";
>
> [Severity: Low]
> Is "renesas,r9a07g076-rsci" missing from
> Documentation/devicetree/bindings/serial/renesas,rsci.yaml?  That schema
> currently pairs only "renesas,r9a09g087-rsci" with the
> "renesas,r9a09g077-rsci" fallback, so make dtbs_check fails on this node.

It is under review.

>
> [ ... ]
>
> > +     };
> > +
> > +     sciext_clk: sciextclk {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
> > +
> > +     tck_clk: tck {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
>
> [Severity: Low]

>
> Also, sciextclk is placed after soc rather than in alphabetical order
> among the root child nodes without unit addresses.

Will sort the name.

Cheers,
Biju
