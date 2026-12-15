Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346913;
	b=X+O2wAEtCmSdqofd4ZtVd8aa4j4nhi/k7UymfAEqCHkW6kTIPYmFMEM8Y3oE8Zp8dwje
	 neBYv0r4yvgOMwC7TOKNltDpaTUPTiTOIjfDW3dGkNVAsxpW3RriNJMfv0EHuHqNTijqy
	 nAbUp5ZU60YikVhs9oraIcnRY4lgksFAu0j0oE/y85B9f+9BFxiEPlr5bwwWTKwd4rZXn
	 PmGnm0G0BZc1I8EVLnmef3sxLnK6J/5+U1QgW+KNWC7SYoylefaBORbER+J5zv/bhJs5E
	 n6BCeTULQKnNS1Ia5AoQNM+sHrl/peqpgDinycWf3wyAI6W7RQTCpqgdYjTxfJgXLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ylKa1o+jY92Z+sx9JbNaCaFMM8OAM/GQeAQ7l1pg49Y=;
	b=RxrZbhJpdsIwxtEnofRg7BoDXNpdCV98TtPeZrNKM1DJGtt0GS6crWt8Dd8nR0Wf/BT9
	 yGX93X7EIkDMBwwqAfEErApCyk7ba8A1oTZeB5QW3h8drLrtbaY8iUo5fMt/RfDU2+7f8
	 K5WSPWRIrUrO1fsCi9sY6XgU0g7Bozy0hAw8WZeHxcV9o0z8WdInqF2DTSQXOzEBLNwon
	 MODiCPP3qQ2giZo+YSQ5vu0CFmlxqqw3PgMPhM4RR/6gr3aI6CV5p00sEEFjcO8RqRrKL
	 uaFzCTuDhm7BYcSBgbyoczCTab+0c/zvbi2I8dM9+zIIcnM7BWcGKBjlE/tbFU5gZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWBA1Jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A68A606A31D;
	Tue, 15 Dec 2026 15:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWBA1Jv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7E91F01564;
	Tue, 15 Dec 2026 15:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346913;
	bh=ylKa1o+jY92Z+sx9JbNaCaFMM8OAM/GQeAQ7l1pg49Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZbWBA1Jvou3J4UkLnXL8EHtymeuukOa2fz3OR+FWanxALdWI+7IKv07DhSr0Z1qAR
	 CdTIvqENOrXM5XCvWNIT2LuO1pFCN3Ou07gsmgANgfZggO5kKdgAebr7PQIrt/zZ7Q
	 wh4tPovO5zeTFwxLyeOW8pak5UjXcY6/mOB6tNROms8LAcuv0vek4sRBCfpFchqAP7
	 qYgYRfPUmAJ242iR88bZRLshh7MKvu3cPh10m5azaJ1wuq69YNICyDiV1SEvEnqdWe
	 lBDLwmbQjAC8QFXXlt4xz3CLFORL9z7G4XqJZKwpx4oMQOfuQ8EHWMb4D1/we/88iv
	 xXytoSk9ktEkQ==
Date: Tue, 15 Dec 2026 15:01:49 +0000
From: Lee Jones <lee@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Olivier Louvignes <olivier@mgcrea.io>, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] mfd: axp20x: Add support for the AXP2101
Message-ID: <20261215150149.GD4353@kernel.org>
References: <20261205153625.21329-1-olivier@mgcrea.io>
 <20261205153625.21329-3-olivier@mgcrea.io>
 <sashiko-outbox-251722@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-251722@kernel.org>

On Sat, 05 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mfd: axp20x: axp2101_cells causes NULL deref in child supply
>   probes

Please review, explain or fix the Sashiko review(s).

If this is a set, this request includes the other patches too.

> --
> 
> commit 604a700c88e3e9ee6f1abdc0134b583430769798
> Author: Olivier Louvignes <olivier@mgcrea.io>
> 
> mfd: axp20x: Add support for the AXP2101
> 
> This commit adds AXP2101 PMIC support to the axp20x MFD core, including
> its regmap tables, interrupt chip, power-off sequence, and MFD cells for
> regulators and USB/battery power supplies.
> 
> > diff --git a/drivers/mfd/axp20x.c b/drivers/mfd/axp20x.c
> > index 4d770e7187160..96828e1e97838 100644
> > --- a/drivers/mfd/axp20x.c
> > +++ b/drivers/mfd/axp20x.c
> 
> [ ... ]
> 
> > @@ -1222,6 +1308,21 @@ static const struct mfd_cell axp813_cells[] = {
> >  	},
> >  };
> >  
> > +static const struct resource axp2101_usb_power_supply_resources[] = {
> > +	DEFINE_RES_IRQ_NAMED(AXP2101_IRQ_VBUS_PLUGIN, "VBUS_PLUGIN"),
> > +	DEFINE_RES_IRQ_NAMED(AXP2101_IRQ_VBUS_REMOVAL, "VBUS_REMOVAL"),
> > +};
> > +
> > +/* No driver handles its fuel gauge yet. */
> > +static const struct mfd_cell axp2101_cells[] = {
> > +	MFD_CELL_NAME("axp20x-regulator"),
> > +	MFD_CELL_OF("axp20x-usb-power-supply",
> > +		    axp2101_usb_power_supply_resources, NULL, 0, 0,
> > +		    "x-powers,axp2101-usb-power-supply"),
> > +	MFD_CELL_OF("axp20x-battery-power-supply",
> > +		    NULL, NULL, 0, 0, "x-powers,axp2101-battery-power-supply"),
> > +};
> 
> [Severity: High]
> Can registering these power-supply cells trigger a NULL pointer dereference
> in axp20x_usb_power_probe() and axp20x_power_probe()?
> 
> Both drivers match the cell names via platform_match()'s name fallback when
> of_driver_match_device() fails, and then dereference
> of_device_get_match_data(dev) without checking for NULL.
> 
> This triggers on an AXP2101 with interrupts at this commit, before the
> supply drivers add the AXP2101 compatibles (breaking git bisect or
> cross-tree merges).  Even after they add support, omitting either optional
> DT subnode leaves dev->of_node NULL and hits the same oops.
> 
> Adding NULL checks on of_device_get_match_data() in both probe functions
> before registering these cells would prevent the crash.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261205153625.21329-1-olivier@mgcrea.io?part=2

-- 
Lee Jones
