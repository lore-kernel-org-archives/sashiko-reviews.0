Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432010;
	b=ExOPTZI0ztg4VRD9M4vKDK4lK4op30TTfw2YFexTI4uloTbLSqiydyJYlaCCbHlK2x04
	 XBNaI2B4RycUgf3LTLVhCnL6FCAQsqmjKPvM9e3OtpDE/SUNk8ZoyeEwLOqVSoWUgCeKn
	 SjzT+hJqq2K1nLZkTnUf3J0vfo9QH8368pb2XmVkQLxQpPsHcnrPurMFTqCFiQE6/xcFq
	 LbbQEXU2PnAhM8Du1Vm8H9+jBCTuWn2upIYLOaUQcwai3e9Hzh6A4qvs6zFuFsI8nB1Hm
	 a3Ujv+fYomxRSzBlRMD+1Qpho9+ICbYXpnnhXzL81S6ypdB9ZwCE3aOhUhPt/GSxzjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FzJsnSe4Okax05mrY5nrnO52WIooUPZw2D+AiPT+CyQ=;
	b=hNwe0WSeoLsYu26h0wa0nCnoWa4hsjqlIFreRwsd0mpQ+BLG0L8tIbm1oCEwZ/VjLlTh
	 s90rvueM3SNnZhVX2y2I1x1WhUHDCFVnZiVkf4hbLUD8aZRlEPmyL6Hbt8S2WKqjD9L5O
	 rK1dse5NYPi6+tQ85pLQylrch98iNG83KgyAyl2iJkGltvVqxcw2MCpXxBJxETb9nf8Vi
	 +8QNmVjMCk7YjXWbqBYjelDeBrk2GMHi/y3BOtbXSN3KnjFzHylMFwE7rtDbzj2VOL3jw
	 s31f+l213jY9jHpn1lkdVtKOp8ltw+ZZraW/MLduWJvBgkjmCA3eViaJD0q1QQwKgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1PLkSKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23206606A321;
	Wed, 16 Dec 2026 14:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1PLkSKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67AF71F00936;
	Wed, 16 Dec 2026 14:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432009;
	bh=FzJsnSe4Okax05mrY5nrnO52WIooUPZw2D+AiPT+CyQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M1PLkSKOtnFWMCWPM9RiYnhVhEYfKRKeCdEMYkC183bUFmivtPYz0dRvHcdQmNH0t
	 IxUTPrZJO7qNAWNVh04k+yq/AUzk1O0p36Ws4Z8DSVHjyPPLMdjeHtSntC30lyJ3lI
	 djtv5VjuQqKgjXKOOKjIgy+921nGhjZuqdg96CdmupbCrkiQUujYlY9HdBT5YjVdYc
	 SHlo8xjHAdGDKaQqezE2tILdm0pkrjzszywMDGHHrdDZEo7IlnHPu08hcul19TTAls
	 ljzNhwObuMoOHhmp4LxYpvgWNZlERqWiPqS0oqkQyKVM+AOJOzqpKKN224GEkfYKev
	 utGgZ3W72AooQ==
Date: Wed, 16 Dec 2026 22:19:40 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: sashiko-reviews@lists.linux.dev, p.zabel@pengutronix.de
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3 2/2] reset: add Synaptics SL2610 reset controller
 support
Message-ID: <ayKd_PS_XUNwTsNe@xhacker>
References: <20261214151910.16693-1-jszhang@kernel.org>
 <20261214151910.16693-3-jszhang@kernel.org>
 <sashiko-outbox-268940@kernel.org>
 <ayKbVMh0nfa9IC6y@xhacker>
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
In-Reply-To: <ayKbVMh0nfa9IC6y@xhacker>

On Wed, Dec 16, 2026 at 10:08:20PM +0800, Jisheng Zhang wrote:
> On Mon, Dec 14, 2026 at 03:57:30PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] reset: sl2610_reset_assert() returns -ENOTSUPP on shared
> >   pulse lines
> > --
> > 
> > commit 81e724acaaf7cf2ea4417338ad86671c0c5ee03d
> > Author: Jisheng Zhang <jszhang@kernel.org>
> > 
> > reset: add Synaptics SL2610 reset controller support
> > 
> > This commit adds a reset controller driver for Synaptics SL2610 SoC and
> > MCU system controllers, supporting both pulse resets and sticky
> > assert/deassert resets via the parent syscon regmap.
> > 
> > > diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> > > new file mode 100644
> > > index 0000000000000..c5b65a176d5b8
> > > --- /dev/null
> > > +++ b/drivers/reset/reset-sl2610.c
> > 
> > [ ... ]
> > 
> > > +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> > > +			       unsigned long id)
> > > +{
> > > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > > +
> > > +	if (!cfg->sticky)
> > > +		return -ENOTSUPP;
> > > +
> > > +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> > > +}
> > > +
> > > +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> > > +				 unsigned long id)
> > > +{
> > > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > > +
> > > +	if (!cfg->sticky)
> > > +		return 0;
> > > +
> > > +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> > > +}
> > 
> > [Severity: Medium]
> > Does returning -ENOTSUPP from sl2610_reset_assert() for non-sticky lines
> > break shared reset consumers?
> > 
> > sl2610_reset_deassert() returns 0 for pulse lines, so acquiring a shared
> > deasserted reset leaves deassert_count at 1.  __reset_control_assert()
> > only treats a NULL ops->assert as a shared no-op, so here it decrements
> > rstc->deassert_count to 0 and returns -ENOTSUPP without rolling it back.
> > 
> > For a shared consumer like dw_wdt on RST_SOC_APBWDT, dw_wdt_suspend()
> 
> SL2610 doesn't use a different IP.

typo: 
SL2610 doesn't use the dw wdt IP.

> 
> > fails suspend with -ENOTSUPP, and a later suspend retry or driver unbind
> > via devm_reset_control_release_deasserted() hits
> > WARN_ON(atomic_read(&rstc->deassert_count) == 0).
> > 
> > Since ops->assert does not know whether the reset is shared, either
> > __reset_control_assert() needs to treat -ENOTSUPP from ops->assert as 0
> 
> Hi Philipp,
> 
> For this issue, do you agree with below modification to reset core.c?
> 
> Thanks
> 
> --- a/drivers/reset/core.c
> +++ b/drivers/reset/core.c
> @@ -541,7 +541,12 @@ int reset_control_assert(struct reset_control *rstc)
>                 }
>         }
> 
> -       return rcdev->ops->assert(rcdev, rstc->id);
> +       ret = rcdev->ops->assert(rcdev, rstc->id);
> +       /* Mixed controllers may lack assertion support for individual lines. */
> +       if (rstc->shared && ret == -ENOTSUPP)
> +               return 0;
> +
> +       return ret;
>  }
> 
> > for shared resets, or pulse lines need a separate controller without
> > ops->assert.
> > 
> > -- 
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261214151910.16693-1-jszhang@kernel.org?part=2
