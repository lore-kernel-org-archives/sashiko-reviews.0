Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605181;
	b=g8rKTOa79CXhM537TS1GssMoUY/ASRuOprYIvkVMDueqeWQoaxNpJn+vYrDuDlNnwQs4
	 +NP1qKBIOPBHlsZK2omC/1y6EZunrCIVbZgc5aU3Ormetz9wtldmbAYVAeqiH+UY5MHeN
	 DoW8gYvlTf833vjeGm+FMclLdH5p/bGYAWcjJ1hORgpoDH8Gm04N27HSb4mlwmktFS+Pi
	 ++vgU7C2DV3XFjuXpUex62plSQIkMgpxRhWuHJlDH9BprT9QFTBQ8dr+yi1Z00yQMhzwk
	 KuUcoS+YNBATtUu2+8KWQnj9cwGvTID8uCXlJ9d10rUXd23H3pMrbfpFOUX5DDmZB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=95Ga2+AP3Ok3jKDL/foZzHLfXn2rw01AfhJO9R2RoXc=;
	b=oKU5YWy7tl8plpuOh60aKtUuHgEpajtAec8VV9iw3z/9IK9bvaXxKxsVR/ru1jhh3TZF
	 obYHyBs31uO62/9oJ8FWmhYyJNJf400amIsb8Ts6hknkvl7OPqzUbZH8wC/GyWkH0SYrf
	 X75zCAGHi9vKG4jkLi6M9xs62eQdKWApRX7H5nhuU5DYyrXGgf243F7lCFOsN0I8c9Ewq
	 zlEICfl3UH704e0VauMNvhLbx8qIs4NiVJ4c71HsV/m0jfwayEbQJ9tsx+7OKdjns4vou
	 +6v787916xwDDqJm35lAucLPyqbJBWFvCe6nrQyqSo3wnSxQPHINgqBw8OvkkNS+ehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHAHxRXw;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9836606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 00:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9836606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHAHxRXw
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1457118a91.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 16:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605180; x=1797209980; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=95Ga2+AP3Ok3jKDL/foZzHLfXn2rw01AfhJO9R2RoXc=;
        b=gHAHxRXwp1k8RZr6+LDdcx7xdUI9X1X071+H7GlhFkpjmlRoqddlUZsyZu1tItBy7i
         uZldZHYY5GlHgU534JYLYpEwqHhmaZKEeBol6crEhuI+2yn0vG1p23XGrvCgNWiSTdnG
         IYQ5KvDaC2EC51wojdrGbJQpF8ic5E+diZ2silJrk78WohNoSKgoz2yTBd1MrrgZzCvG
         j3qUS5QAvc2VSanwoMwrNBB+euRbMGjJ4iSMFkspwYoBAaMyJPWfitUqI45yt6qUELua
         /hsHl/uKU1m1i3N9wtWIEW9WeQThUQOJmC0XF2QIS1Hg5ESR7CMxybwaCCAVAOJGsw2S
         7UQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605180; x=1797209980;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=95Ga2+AP3Ok3jKDL/foZzHLfXn2rw01AfhJO9R2RoXc=;
        b=Bo4qmZSnLlKPIIKkmC4RifgHWT7Gz761K3Ws5vVc6GEKZZX6D8SMufV3xeH7XeccuV
         YqOnqIxDrHKTDlglrxaoshGmx9yRduLQk+tu5oyReM+ImLjLCyNEGxm64C4pOPAfiE5G
         9qg9CftvA27xr5rY6Y0uuBywvJB20caxzBqu4LZEFRhmG5RFhnuu4A7bceAMdTeNVfZz
         o55Q+GjzveY+jYp4r03/c5OCxPz/nkFHlbU0v9a2JbkTT84xzTs9tEIhmAPgQDnf81K8
         N/GuridSiyoHiOwfXACWNTAQmetmIZFT/B2J/gqgvy/DgaqjyEz8r4o+Z6K14+zAkutY
         nNAg==
X-Gm-Message-State: AB4q+uE62wdcNpBf6mTxoNXPisDoO1QQZKGaMsZu4/35/3xSRSC4BrOF
	XiSMzcvyZ5aBZuDfVWSDLc6vKEuAP1HsjmC3onacf4xpgK4ZH/30LU5SHk2r5Q==
X-Gm-Gg: AZFdTZf6LmVZsbovemROoeEbrhZ8O0OAgz05eTSbhczDdV1AEzABAYDYl1E0AlUxdJJ
	YFWK3iEElXPueQufK1msP7WQdYoxNlZqCnoOebf/6VEmhMn62AGU9S8lvmn29Eb8VRYMUdd9yU1
	AaWueRH6cCaOwJ7aulbn23qsJmxAVvb6tQ7uZPQUsq1jzsc5PCuzMvmfcZxTgiXG9yo90Ha6CKr
	fwKY7N1hmjSKIzRqCmu3iKFLuHqnKvd8QdCg7OGV3Gpg1XVEr1k14O6dF1AyTpFOrxxJskXxz4s
	bC2l88d39iRwNTwLhm6zclSjh6Y1dKw0uc9WzeLAeTmP8SiD1bo69XSsUNvz3MmkCVKp+YOjubX
	vXD4IpvHPZgh2rwLbdPFAyUhYDcQAJvCdiBi+bGQmSW6Co9eaEBbWFQ+A5cN2PAJwiq9PYlVCmT
	g9X8yQShnKvrAeB9CTBWwQ8EO+sKxyYC7bPd15ap1e8F1u2XdeM/8xdpQhdPz2HsFPlnLkNB3rp
	cz5pL95m6vl1D85ESZOIzgzWeLEl5ssvzpDZWChPKjhXl3ofMZk/DEGbp+4cTlNyw7FxSWW4sMK
	uv8FzAyas3lAf6tegVbS5R37Jw==
X-Received: by 2002:a17:90b:2d03:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b5e06bdfbfmr8019792a91.43.1796605179985;
        Sun, 06 Dec 2026 16:59:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm12733614a91.7.2026.12.06.16.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:59:39 -0800 (PST)
Date: Mon, 7 Dec 2026 08:59:30 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: sashiko-reviews@lists.linux.dev, Inochi Amaoto <inochiama@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 2/3] usb: dwc2: drd: Sync the generic PHY mode with
 role requests
Message-ID: <axYD7DybUyZwWu-q@inochi.infowork>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-3-inochiama@gmail.com>
 <sashiko-outbox-208429@kernel.org>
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
In-Reply-To: <sashiko-outbox-208429@kernel.org>

On Wed, Nov 11, 2026 at 06:20:15AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] usb: dwc2: drd: wrong PHY mode for USB_DR_MODE_HOST on
>   USB_ROLE_NONE
> - [Medium] usb: dwc2: drd: phy_set_mode() called while PHY is exited in
>   dwc2_drd_role_sw_set()
> --
> 
> commit 2436b9203ac01c46908592e593c8d76d66df4918
> Author: Inochi Amaoto <inochiama@gmail.com>
> 
> usb: dwc2: drd: Sync the generic PHY mode with role requests
> 
> This commit updates dwc2_drd_init(), dwc2_drd_role_sw_set(), and
> dwc2_drd_resume() to synchronize the generic PHY mode with the requested
> or default USB role.
> 
> > diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
> > index 1ad8fa3f862a1..3dc194657e821 100644
> > --- a/drivers/usb/dwc2/drd.c
> > +++ b/drivers/usb/dwc2/drd.c
> [ ... ]
> > @@ -111,14 +113,11 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
> >  	 * mode and sessions. It is the case if cable is plugged at boot.
> >  	 */
> >  	if (!hsotg->ll_hw_enabled && hsotg->clk) {
> > -		int ret = clk_prepare_enable(hsotg->clk);
> > -
> > +		ret = clk_prepare_enable(hsotg->clk);
> >  		if (ret)
> >  			return ret;
> >  	}
> >  
> > -	spin_lock_irqsave(&hsotg->lock, flags);
> > -
> >  	if (role == USB_ROLE_NONE) {
> >  		/* default operation mode when usb role is USB_ROLE_NONE */
> >  		if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
> > @@ -127,6 +126,13 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
> >  			role = USB_ROLE_DEVICE;
> >  	}
> >  
> > +	ret = phy_set_mode(hsotg->phy, role == USB_ROLE_HOST ?
> > +				PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
> > +	if (ret)
> > +		goto out_clk;
> 
> [Severity: Medium]
> Can this call phy_set_mode() while hsotg->phy is powered off and exited?
> 
> In USB_DR_MODE_PERIPHERAL, dwc2_driver_probe() and dwc2_hsotg_udc_stop()
> call dwc2_lowlevel_hw_disable(), which runs phy_power_off() and phy_exit()
> and clears hsotg->ll_hw_enabled.  When dwc2_drd_role_sw_set() runs before
> udc_start (for example when a cable is plugged in at boot), only
> hsotg->clk is enabled while hsotg->phy remains uninitialized.
> 
> phy_set_mode_ext() invokes phy->ops->set_mode() without checking
> phy->init_count, so PHY drivers that gate clocks or assert resets in
> phy_exit() (such as phy-meson-gxl-usb2 or phy-ingenic-usb) will perform
> unclocked register accesses.  When dwc2_hsotg_udc_start() later calls
> dwc2_lowlevel_hw_enable(), phy_init() also resets the PHY without
> re-applying the mode.
>

That's true. The phy_set_mode() could be called when the phy is powered
off in some corner cases. It seems like I have to improve the PHY and PM
lifetime management of the DWC2. According to other drivers like dwc3
and cdns3. The driver should hold this reference by itself.
 
> [ ... ]
> 
> > @@ -160,26 +166,40 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
> [ ... ]
> >  int dwc2_drd_init(struct dwc2_hsotg *hsotg)
> >  {
> >  	struct usb_role_switch_desc role_sw_desc = {0};
> >  	struct usb_role_switch *role_sw;
> > +	bool is_host;
> >  	int ret;
> >  
> >  	if (!device_property_read_bool(hsotg->dev, "usb-role-switch"))
> >  		return 0;
> >  
> >  	hsotg->role_sw_default_mode = usb_get_role_switch_default_mode(hsotg->dev);
> > +
> > +	if (hsotg->role_sw_default_mode != USB_DR_MODE_UNKNOWN)
> > +		is_host = hsotg->role_sw_default_mode == USB_DR_MODE_HOST;
> > +	else
> > +		is_host = hsotg->dr_mode == USB_DR_MODE_HOST;
> > +
> > +	ret = phy_set_mode(hsotg->phy,
> > +			   is_host ? PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
> > +	if (ret)
> > +		return dev_err_probe(hsotg->dev, ret,
> > +				     "failed to set default PHY mode\n");
> [ ... ]
> > @@ -230,6 +251,11 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
> >  				role = USB_ROLE_DEVICE;
> >  		}
> >  
> > +		ret = phy_set_mode(hsotg->phy, role == USB_ROLE_HOST ?
> > +				   PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
> > +		if (ret)
> > +			return ret;
> 
> [Severity: Medium]
> Does this switch hsotg->phy to PHY_MODE_USB_DEVICE on USB_ROLE_NONE when
> hsotg->dr_mode is USB_DR_MODE_HOST and role_sw_default_mode is
> USB_DR_MODE_UNKNOWN?
> 
> When role is USB_ROLE_NONE and role-switch-default-mode is not set, role
> stays USB_ROLE_NONE so that A-session valid overrides are not asserted.
> Both dwc2_drd_role_sw_set() and dwc2_drd_resume() then pass
> PHY_MODE_USB_DEVICE to phy_set_mode() even when hsotg->dr_mode is
> USB_DR_MODE_HOST, leaving the PHY in device mode while the controller stays
> in host mode.
> 
> In addition, if hsotg->dr_mode is USB_DR_MODE_HOST while
> role_sw_default_mode is USB_DR_MODE_PERIPHERAL, dwc2_drd_init() sets
> is_host to false and configures PHY_MODE_USB_DEVICE, whereas
> dwc2_ovr_init() forces the controller into host mode:
> 
> drivers/usb/dwc2/drd.c:dwc2_ovr_init() {
> 	...
> 	dwc2_force_mode(hsotg, (hsotg->dr_mode == USB_DR_MODE_HOST) ||
> 				(hsotg->role_sw_default_mode == USB_DR_MODE_HOST));
> }
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261111055628.183891-1-inochiama@gmail.com?part=2

This is the same problem as the previos one.

Regards,
Inochi
