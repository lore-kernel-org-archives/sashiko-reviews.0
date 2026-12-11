Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003550;
	b=YwVmaiLeOmS/ZnHuEUQ9Q96nPBMFe3088cKTQ50P3SkjBxqQ4cr4l7CJsBS2vdSWwm5S
	 TdbID96H58jE3A5ePwrNRuGR/r/7pDYmSw7LIRr3MxZ/75BeC5Fmw3kZVyb9tdI7y+42d
	 l5yYkL+vEGvS+MdLoCjh2WXjfwcUIXhQz7BMraZQqjZLKJR9/klTTJMC0pVLSW1aYnZI1
	 fggTSCw/AHgWxkQvtCYDuWBSUAvViVG8uWruiZDiLVz8HFf8yxUyUuIRBY2a+GrRxGom1
	 aG6tU3odDfL73drq8phzI1zr2jzGTG4sQNiWHThtOsCjPwKPGfOgoAtwRsr35JYyZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003550;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TkzN4FZ5GmBsR2GwbU8fmY1mdWEI/TIamI/zhguvtCc=;
	b=5IDHa8chOeYhIkM3IzK1+CDzglYMhYr6tVHEe5qhxn4YKa2+ZVvBOfFRWq3n6ivLBfix
	 673RZN889bAc6gaisxmVNEyfsWjdTX0vJJ0ylkHuJwuDh8ok3hlZH0E7nhy8IjihrJD4N
	 xLufFGWNVdiLiX3fyc7aHShmilKlx57vOtzqIjuvZ6zeK27V3fykH4w3dvMMctMTByLQ2
	 GP5bhzzRYNbCTCaF3sHYbQoxYu3d36ZAFGvmLUbNXDVHL9JX1y/2sH8+lO1TJhUwpxHTT
	 nlmCwK0VRYDaAuHku0Y2U/ofygCKASRBg6P9bKHNQTGCu4+R1JrndiHlgu+Dk63XQ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=exd3BLJv;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13573606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13573606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=exd3BLJv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=TkzN
	4FZ5GmBsR2GwbU8fmY1mdWEI/TIamI/zhguvtCc=; b=exd3BLJv06S9CdoU1m5r
	/UeR/CR6E1UKtHWeNr/XYGLES8jC1p5F0ucd5E4Nl10AEOG8XdzFv2SHixXJHsK3
	ZE/Q4bvv2O8xup02XasQl+DBElj8RtnQfFim6nwSguj06izD/aysVEDhJuWRrV5l
	JvAb/goCMXcbMQxXKkl4cl0tPMUZrqY9ItaNG2siUCQbQymp9auqNWxw0DMLMlY9
	Cpw7gO3+OSOE3S/uLjAg/hIP4eLjz7d3Zt7dqnM0N1OMhHFjR43bjTyiI+wpuklu
	FT6urFQwpFmDGRRljzQPkV2i6GHiXGNMqpqPhwtL+r/JVpLSghwbvfAI817mQU/b
	Dw==
Received: (qmail 1495140 invoked from network); 11 Dec 2026 16:39:04 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 16:39:04 +0100
X-UD-Smtp-Session: l3s3148p1@bUPufV1iHM0ujnvP
Date: Fri, 11 Dec 2026 16:39:04 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: sashiko-reviews@lists.linux.dev
Cc: Biju Das <biju.das.au@gmail.com>, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
Message-ID: <axwZGOaBVOhq2iGc@shikoro>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
 <20261211-sdhi_hs400-v5-2-d885ad14bdf6@bp.renesas.com>
 <sashiko-outbox-263839@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-263839@kernel.org>

On Fri, Dec 11, 2026 at 03:37:04PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mmc: renesas_sdhi: duplicate unused TMPPORT2 macros in
>   renesas_sdhi_core.c
> --
> 
> commit 58b63c602ec5d0fef64970532ed11a3172f24b64
> Author: Biju Das <biju.das.jz@bp.renesas.com>
> 
> mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
> 
> This commit makes the tmpport2 bitmask configurable per SoC via platform
> and OF data so R-Car and RZ/G3L can use different HS400 bit definitions.
> 
> > diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
> > index 4f8ed1d8efeec..a1e79cc847a34 100644
> > --- a/drivers/mmc/host/renesas_sdhi.h
> > +++ b/drivers/mmc/host/renesas_sdhi.h
> > @@ -25,6 +25,8 @@ struct renesas_sdhi_scc {
> >  #define SDHI_CLK_MASK_DEFAULT		0x80000080ULL
> >  #define SDHI_MAX_DIVIDER_DEFAULT	512
> >  #define SDHI_SD_CLK_CTL_DIV1		0xff
> > +#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
> > +#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
> >  
> >  struct renesas_sdhi_of_data {
> >  	unsigned long tmio_flags;
> 
> [ ... ]
> 
> > diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
> > index 17ac01ff5e82f..05ea1bb0dc6de 100644
> > --- a/drivers/mmc/host/renesas_sdhi_core.c
> > +++ b/drivers/mmc/host/renesas_sdhi_core.c
> > @@ -333,7 +333,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
> >  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
> >  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
> >  
> > -#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
> > +#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
> >  #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
> >  
> >  #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
> 
> [Severity: Low]
> Can SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL and
> SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN be removed from renesas_sdhi_core.c?
> 
> renesas_sdhi_core.c already includes renesas_sdhi.h, where both macros
> are now defined, and neither is used in this file anymore.  Keeping both
> copies risks a redefinition warning or divergence if one changes later.

I saw the same but I'd rather remove it from the header.

