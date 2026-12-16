Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431330;
	b=5RcGjV7HDk1r0s8M2VfBhJlP37a5TCrmKaDa9pZRx6pYGE5lYwHkPgBxVkW+oOeySOOo
	 kifN/9pIqyaGORHDWm10/hClJbTUDXyho5y5hqc/PB05JdfpHlRCE7taC7Xqqrla3/f0z
	 pwMO9SNkCNSRPW127OcN92Z5w5X1S8acgIBJmcuESTi1dlxOAJLmX1BtKZ9KhXHd4xMc2
	 /bfHaBSU5OHDNl5A725vLCBKp2LaYQfU25OtMae7KNZDbBXh7Lxy4XVh5gizRoRpT2wfe
	 +qhBiE2PA+9QpXiWaSWgvvxwl6vOOee/DPkOHHZF4PgsUNRyNIj7lk1aK03kZrm4eMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431330;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=TcZ37URX/+XBYV9j2dSEI0Iz76P7yVadKZt3pPxcGy4=;
	b=PZUusRRpOdHAPcgduP2wdrtoNoesNLlTqFN5cQMe7DR4E57D6Ur+3xQPygIioL1paKxM
	 kkw0X/c7h0H0iQfMniNgUzeusrP/FxpHj9cnsWcFGgQr0oEWymSYYG+oeLKiCvuY70Bw7
	 hSuoqFHTzJF+gxDGXQ6ikHDJ+ZVLiPLsc+pDJF2CnlOrJAOWhM45j+McB0eLSfoGkpV2e
	 eBCfSLZw3jtiF7iVIsZo5j+htRyHh9rAtmdCFhqRt6jrK/X5S44aOxMyBeraVtACNF6Ib
	 beUfNzzewVWViMsMGWZCmsSmcq7ICOmP/hOTE4+w3NZBak0sUg5aWhEU8jHdgoBjZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck+OjuBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79C5606A31D;
	Wed, 16 Dec 2026 14:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck+OjuBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31041F00936;
	Wed, 16 Dec 2026 14:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431329;
	bh=TcZ37URX/+XBYV9j2dSEI0Iz76P7yVadKZt3pPxcGy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ck+OjuBkR/Q52sbU/2Ulnj2c+OgIJjvQyIeNY2pX8BnpjHspy8u/kktEHkFRYW5T1
	 u7qru3fDjuhLFI3b6gn7fsySHMLSUjir+fgdcYu7hs0IZs66g9wfHAYHMu18qeYr0I
	 p1Y4Nhs2n84eQ/EIbwZGe5s8IF5nP3ksCjcvQwLW262qu0TXpeZFP1CU1oidgeWIBp
	 N6Wb8kQeFGiQ+qCuF8PBKBHUET9+Z6YSlqyX4YyTJHw7D95Y/LWUNs2EwPC4qsZv2o
	 KV86V4i1xVYQ0m+8ZfUe0WbbWOilRHqwBt9FVsGjKXXXr1Iiw43Mm8eYR/h3ZE97X3
	 /Lv1S6jGsGIsg==
Date: Wed, 16 Dec 2026 22:08:20 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: sashiko-reviews@lists.linux.dev, p.zabel@pengutronix.de
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3 2/2] reset: add Synaptics SL2610 reset controller
 support
Message-ID: <ayKbVMh0nfa9IC6y@xhacker>
References: <20261214151910.16693-1-jszhang@kernel.org>
 <20261214151910.16693-3-jszhang@kernel.org>
 <sashiko-outbox-268940@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-268940@kernel.org>

On Mon, Dec 14, 2026 at 03:57:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] reset: sl2610_reset_assert() returns -ENOTSUPP on shared
>   pulse lines
> --
> 
> commit 81e724acaaf7cf2ea4417338ad86671c0c5ee03d
> Author: Jisheng Zhang <jszhang@kernel.org>
> 
> reset: add Synaptics SL2610 reset controller support
> 
> This commit adds a reset controller driver for Synaptics SL2610 SoC and
> MCU system controllers, supporting both pulse resets and sticky
> assert/deassert resets via the parent syscon regmap.
> 
> > diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> > new file mode 100644
> > index 0000000000000..c5b65a176d5b8
> > --- /dev/null
> > +++ b/drivers/reset/reset-sl2610.c
> 
> [ ... ]
> 
> > +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> > +			       unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (!cfg->sticky)
> > +		return -ENOTSUPP;
> > +
> > +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> > +}
> > +
> > +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> > +				 unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (!cfg->sticky)
> > +		return 0;
> > +
> > +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> > +}
> 
> [Severity: Medium]
> Does returning -ENOTSUPP from sl2610_reset_assert() for non-sticky lines
> break shared reset consumers?
> 
> sl2610_reset_deassert() returns 0 for pulse lines, so acquiring a shared
> deasserted reset leaves deassert_count at 1.  __reset_control_assert()
> only treats a NULL ops->assert as a shared no-op, so here it decrements
> rstc->deassert_count to 0 and returns -ENOTSUPP without rolling it back.
> 
> For a shared consumer like dw_wdt on RST_SOC_APBWDT, dw_wdt_suspend()

SL2610 doesn't use a different IP.

> fails suspend with -ENOTSUPP, and a later suspend retry or driver unbind
> via devm_reset_control_release_deasserted() hits
> WARN_ON(atomic_read(&rstc->deassert_count) == 0).
> 
> Since ops->assert does not know whether the reset is shared, either
> __reset_control_assert() needs to treat -ENOTSUPP from ops->assert as 0

Hi Philipp,

For this issue, do you agree with below modification to reset core.c?

Thanks

--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -541,7 +541,12 @@ int reset_control_assert(struct reset_control *rstc)
                }
        }

-       return rcdev->ops->assert(rcdev, rstc->id);
+       ret = rcdev->ops->assert(rcdev, rstc->id);
+       /* Mixed controllers may lack assertion support for individual lines. */
+       if (rstc->shared && ret == -ENOTSUPP)
+               return 0;
+
+       return ret;
 }

> for shared resets, or pulse lines need a separate controller without
> ops->assert.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261214151910.16693-1-jszhang@kernel.org?part=2
