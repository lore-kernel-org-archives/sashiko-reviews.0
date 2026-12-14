Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281293;
	b=gg1WeSCy7T7/RlQ9TMRGBbm6KuTfuPUUhtEkvs9Xg+OvV2FYydhwiCFxUopOsi6aOgE5
	 1zjOS+uICULaUvMtec4ul8pOE8DjTmgL6Kp09VG1men3usI1J8stdpJbYip9EePa9S9NN
	 qcWdEuPsSfeEP7vzygWQVV2V11F19S5YthWqVSYytndHIleJK06FXcPWhbiV/iYXTZvLy
	 K+4IA5qLEO4hraeS1rNge4tYIHdaW4FcCzXgYeGtHCEVvQN5+K5NYL7CHDZo/ojgl6g2V
	 01iXCLEs3Ci4HsGc3X2wYg5l+LBumI4Yj2KYnpg2wB12EfUFr8dL2Ft3qE4Q/wJt+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281293;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8jKtIUniLBZkIaZZyXDYmsIKVn4KQenHCZylAfhQS9s=;
	b=NxqTIyPDKU9lNqBwfUMITXPmPblWCBPzkTKer+/d1+t696G6C3PtCquoMvbpUo/zQinb
	 AQVU21GVBwcnCQfXEJtx3wK1+XVYdRsb/eZf8evneTymBLQbSI/P1PDelXeTyhN2V+7pk
	 FDMOBJLDl0Az+HiNnCN8pYXSHGsGoX0iaIjEKTPwBQAftl1tF24ZrADUWXg8MvQiCe/E3
	 D8vyyZ1fYcCEilt2m3FejYabtHBotCfcfPlZLLyMRsYSo4Uix866So+pmk1v62QttEQYD
	 qIXsbAvkCD+/TPoMQHfj3F4KorW2HbwzkTu3z51uDTOVephV1h7WiRjqOocI1uqp23w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=PkpUUwsH;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AB2606A33C
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 20:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AB2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=PkpUUwsH
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id E02F21F955;
	Mon, 14 Dec 2026 21:48:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797281283;
	bh=8jKtIUniLBZkIaZZyXDYmsIKVn4KQenHCZylAfhQS9s=; h=From:To:Subject;
	b=PkpUUwsHcl/UDJXW9cxM2H6fM1oL/xUZFqk/cV96u1L5qmlppB07veo3ozqBJzeCM
	 KKOBiCavYG2E/LexwVJbSi01UNADQspKKRFqW/00G5wajQbaHF3kDlx9+vDx+43Nfw
	 CgsokdmbgWhRWlPAHEZtJ6386kptAt9AwS/EUQ48zzlqq7eKifks/qyKSEa0te8ImV
	 sG6Q2yMhkZGRoaz9cLgZr1Rf1wBpO74c3pfXffLibzEXxNScg+v7PpD64LHixdZn+/
	 Ar73bXjl6aFmqhe4rhvnaowScCXKuPXIb7Dr5zVhH52oC81zU2BRfV11MxUeKwKtGW
	 cfLDub8Nmd2rA==
Date: Mon, 14 Dec 2026 21:47:59 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: sashiko-reviews@lists.linux.dev
Cc: Francesco Dolcini <francesco@dolcini.it>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v1] usb: chipidea: fix race between probe and role switch
 requests
Message-ID: <20261214204759.GA26834@francesco-nb>
References: <20261214200759.6759-1-francesco@dolcini.it>
 <sashiko-outbox-269433@kernel.org>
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
In-Reply-To: <sashiko-outbox-269433@kernel.org>

On Mon, Dec 14, 2026 at 08:27:41PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] usb: chipidea: ci_hdrc_probe() tears down resources with
>   shared IRQ active
> --
> 
> commit cea0b5cc824f4af2a38d3ae634dd777619ba3a52
> Author: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> usb: chipidea: fix race between probe and role switch requests
> 
> This commit delays usb_role_switch_register() in ci_hdrc_probe() until
> after the initial role is started and the interrupt is requested, using a
> new ci->use_role_switch flag for earlier checks.
> 
> > diff --git a/drivers/usb/chipidea/core.c b/drivers/usb/chipidea/core.c
> > index 9d2e478340a97..97e5977bfda5d 100644
> > --- a/drivers/usb/chipidea/core.c
> > +++ b/drivers/usb/chipidea/core.c
> 
> [ ... ]
> 
> > @@ -1205,6 +1193,21 @@ static int ci_hdrc_probe(struct platform_device *pdev)
> >  	if (ret)
> >  		goto stop;
> >  
> > +	if (ci->use_role_switch) {
> > +		ci_role_switch.set = ci_usb_role_switch_set;
> > +		ci_role_switch.get = ci_usb_role_switch_get;
> > +		ci_role_switch.allow_userspace_control = true;
> > +		ci_role_switch.fwnode = dev_fwnode(dev);
> > +		ci_role_switch.driver_data = ci;
> > +		ci->role_switch = usb_role_switch_register(dev,
> > +							   &ci_role_switch);
> > +		if (IS_ERR(ci->role_switch)) {
> > +			ret = PTR_ERR(ci->role_switch);
> > +			ci->role_switch = NULL;
> > +			goto stop;
> > +		}
> > +	}
> > +
> >  	ret = ci_extcon_register(ci);
> >  	if (ret)
> >  		goto stop;
> > @@ -1228,7 +1231,6 @@ static int ci_hdrc_probe(struct platform_device *pdev)
> >  stop:
> >  	if (ci->role_switch)
> >  		usb_role_switch_unregister(ci->role_switch);
> > -deinit_otg:
> >  	if (ci->is_otg && ci->roles[CI_ROLE_GADGET])
> >  		ci_hdrc_otg_destroy(ci);
> >  deinit_gadget:
> 
> [Severity: Medium]
> Can ci_irq_handler() run against freed gadget endpoints and DMA pools if
> usb_role_switch_register() fails?
> 
> Moving usb_role_switch_register() after devm_request_irq() routes its
> error path (for example -ENODEV when CONFIG_USB_ROLE_SWITCH is disabled
> with a usb-role-switch DT property) to stop: while ci_irq_handler() is
> still registered as a devm-managed shared IRQ.

We have `select USB_ROLE_SWITCH` in `config USB_CHIPIDEA`

> 
> At stop:, ci_hdrc_otg_destroy() disables ci->irq, destroys ci->wq without
> clearing it, and re-enables ci->irq before returning.  Next,
> ci_hdrc_gadget_destroy() calls udc_stop(), which frees endpoints and DMA
> pools without updating ci->role, before devres frees ci->irq:
> 
> CPU0 (probe unwind)               CPU1 (<hardirq>)
> ci_hdrc_probe()
>   usb_role_switch_register() fails
>   goto stop
>   ci_hdrc_otg_destroy()
>     disable_irq(ci->irq)
>     destroy_workqueue(ci->wq)
>     enable_irq(ci->irq)
>   ci_hdrc_gadget_destroy()
>     udc_stop()
>       destroy_eps(ci)
>       dma_pool_destroy(...)
>                                   ci_irq_handler()
>                                     udc_irq()  <-- use-after-free
> 
> In OTG FSM mode, ci_irq_handler() can also queue work on the destroyed
> ci->wq, or access registers after PHY shutdown.  Calling devm_free_irq()
> before stop: on error paths after devm_request_irq() succeeds would avoid
> running the handler during probe teardown.

To me this is an existing issue on the error path, nothing this patch
specifically introduce with the re-ordering. 

Francesco

