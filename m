Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605319;
	b=SDVRxAjahwiizTuEkGDRFDs3dYGaREuBcSY/pAiJBdQUPIKbJ+hpsTDpBehx9MQHobYu
	 WpADOuBs8chgETFZjVBu6lYOD+2iIGM5T0b1g60mDl5zkZtRAh6MPHTYFPFaK2PurLGit
	 2+1nb7fm/XQarhJ+TYF/j5oS+VUmOc+2CY71CRfwj8b5uozk2ILh6lO437tIYFpTVIbNg
	 uqPDg2mTPbaHdOHKZ574GGLiIyeqm/t0iIFurXYRdBfdNXzekOodnYB9MCSZq/DN5g1uw
	 yEcTJE4jt+sn8hxfPcw7SXD/YfNJFJpVnHsNmN4dMVoftGQex1eJkfyoR0iEpL4xN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=5UxMSAp7mJwX7YI+poCxawp6gNPf58Oj2DLVzhjdQyM=;
	b=tIeSSXMClFEFj56wEZjSOSUJifpZImdqjN4Hvpp5hFu6itQtOPe9CU06GqwPWQ8M8i0N
	 t98pY2A8ni6Z+IAm1uTVeRE2IDH+lKwrY0qyvMdux4dprqWsojgr7lfUJ9O3rUkZvpsEt
	 RWFW6HJRvlbJnuHsrXE+Jv/3JjwG2jbWivcO579ZW41m4bPBgUwmnhgiybi5kJnQPGwWp
	 r64ckApGJwRtj8KlcRXu6uXtiI08C6L+btgqDIJBupAemMVmXrs6oTbW8b6EEgCNf+8a1
	 /YOXp/yMx2paBUm3k9VTZ2dyP/CF5DlJHyDkAkrbvaVGyCGYEzvdNa6iV26cSlr0L/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ky6juRcE;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902F6606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ky6juRcE
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04ad2c46dso14350435ad.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 17:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605318; x=1797210118; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5UxMSAp7mJwX7YI+poCxawp6gNPf58Oj2DLVzhjdQyM=;
        b=Ky6juRcE9uAek27NHnGBKhPy7xTpqsh8GNVEjDE6KULrec6Iov8UN3oPry/RygC4Mu
         qaLVGZ2MHm+GH76u3ytfuo6TBIXkpOfwePK1AvebGRoIOeiWgZ7rxzTFIPXbxZ82x1hc
         gPvohXRfMkdDDqKPf7DjxbiKYKv2JTUfmlmgaY4RBhbrU/nokP0Fz8eZCST+PIXgPYyI
         L+b+2bo2+zAJCMF23/yhw96p6Gd6OF7S/FGmtVt9q1/9R0ClCJXZAp74V8cTZC7r8jjd
         V4GrgVIdpJCErWDKQsiednfZQFh7b6uQJLSFLQTv10GfkpfzF2slxXQwWZjyL4nLBf9c
         1hOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605318; x=1797210118;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5UxMSAp7mJwX7YI+poCxawp6gNPf58Oj2DLVzhjdQyM=;
        b=nVHBcINfXznz6ssKvw/St9ZXDEtoG/2juKHeWskfIfSd4Ff6af5tvzf/Z1/aVxidxn
         1+yMiLS6A4jteN2PV5umRTuysZ33ZOF17isJ0hb9p3pMTjo7Ie7c6bsMwsaCp+ABHz4m
         wkdxDAZfSvoetuwGQv6sReuvW6k14BGnrdfmoKMWCuXd46NBABJ52uXHGjlR5vGZgAbH
         UD2yVAScfct6ZOyOL4czYDBrqzipyElj2/ZHwiqHRR2K+0RsdNfPCIBs9DET52bsNzu8
         lYfsCVb9ffivDcHZKaqc/g0aDbYr3D2hhmej7NPqyWQsRI2/DbQn1mDiz3BSnVNiCfQG
         gzKA==
X-Gm-Message-State: AB4q+uHIRtN/w1d/ayRdUfahNbsBYN716gi0CXXEkOYGgrEEdBzZWuwO
	pO1genGM/plbcFHcP3LhAHKiWNm6uyuq0ZMfZxLr1gzel4lJfBFkbsgOoKwqzCNr
X-Gm-Gg: AZFdTZefg6tUqeMpfEIb5byNefGpH6ORD8VwbvFh5geSz/rZ6UWssDe4jHXGQ6xAY9R
	h2QyljEYYyIJxvtgk+fa9/ZbdkhbvBjLHWUMbK9/oohkTdaW6GhMAhK7xuHalNPlN+PjorGaa46
	BZ/rRK/fTxsai6mT8y/P2M32d6ITo4a3tBEghmuf15KxCGPb5i0Doi43BIO0udzSOvpNrNq/Esg
	qgc09pdzGFhLzRyC22eGfDi/fsJxcZmLCV/AX6K1yU9KIJZvA1HGUx+kmcAlzPKThHHhun/5FIa
	o+Iys33ccFyi15W8hPUdlrEvWSE9VpqrWFU6ubHMhJsvVPbUJc2+VMQGFu8jZ2FZPZwIMQCJQtP
	bQQl5WZ3MwuoH6G6bZOA3PIX/Cdb9lgYwNm/L77+Gkrbc+gqCgsP4MkobIW06mPqL+4Q3uiXvmm
	6cuv786Id+LbQVbbBjzgSzTsL3vVJ7MEzSDMPnGetEcJOYJescLJv7kxx1TAajMIyqrvEu+8aFO
	3py9TwTbn3s3JOd98XQApuImOn6MlI10A+IjVSp6mHH+eH4dS8h3Fu+eaPLM+CTJc2jdtPIseau
	oK/VgWrx8dWvk3SZvqAHT8KvtA==
X-Received: by 2002:a17:903:11c3:b0:2e9:64b9:a333 with SMTP id d9443c01a7336-2f1ba12d6f0mr93234865ad.19.1796605317660;
        Sun, 06 Dec 2026 17:01:57 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ec40sm40483865ad.72.2026.12.06.17.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:01:57 -0800 (PST)
Date: Mon, 7 Dec 2026 09:01:47 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: sashiko-reviews@lists.linux.dev, Inochi Amaoto <inochiama@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 3/3] usb: dwc2: Add USB DRD support on CV1800 series
 SoC
Message-ID: <axYFMrwrmCa-61PB@inochi.infowork>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-4-inochiama@gmail.com>
 <sashiko-outbox-208425@kernel.org>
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
In-Reply-To: <sashiko-outbox-208425@kernel.org>

On Wed, Nov 11, 2026 at 06:18:28AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] usb: dwc2: BVALOVAL cleared in host mode in
>   dwc2_ovr_init()/dwc2_ovr_avalid()
> --
> 
> commit 5b3a06c8f6671fc6eef64472919667bd9e08400a
> Author: Inochi Amaoto <inochiama@gmail.com>
> 
> usb: dwc2: Add USB DRD support on CV1800 series SoC
> 
> This commit adds a force_bvalid_in_host quirk parameter and enables it on
> CV1800 series SoCs so that GOTGCTL_BVALOVAL remains set in host mode to
> avoid a persistent Session End Detected interrupt storm.
> 
> > diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
> > index 3dc194657e821..3df63c0b88d80 100644
> > --- a/drivers/usb/dwc2/drd.c
> > +++ b/drivers/usb/dwc2/drd.c
> > @@ -28,10 +28,13 @@ static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
> >  	gotgctl = dwc2_readl(hsotg, GOTGCTL);
> >  	dwc2_ovr_gotgctl(gotgctl);
> >  	gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
> > -	if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
> > +	if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST) {
> >  		gotgctl |= GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL;
> > -	else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL)
> > +		if (hsotg->params.force_bvalid_in_host)
> > +			gotgctl |= GOTGCTL_BVALOVAL;
> > +	} else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL) {
> >  		gotgctl |= GOTGCTL_BVALOVAL | GOTGCTL_VBVALOVAL;
> > +	}
> >  	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> >  
> >  	spin_unlock_irqrestore(&hsotg->lock, flags);
> > @@ -45,18 +48,26 @@ static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
> >  	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
> >  
> >  	/* Check if A-Session is already in the right state */
> > -	if ((valid && (gotgctl & GOTGCTL_ASESVLD)) ||
> > +	if ((valid && (gotgctl & GOTGCTL_ASESVLD) &&
> > +	     (!hsotg->params.force_bvalid_in_host ||
> > +	      (dwc2_is_host_mode(hsotg) && (gotgctl & GOTGCTL_BVALOVAL) &&
> > +	       (gotgctl & GOTGCTL_AVALOVAL)))) ||
> >  	    (!valid && !(gotgctl & GOTGCTL_ASESVLD)))
> >  		return -EALREADY;
> >  
> >  	/* Always enable overrides to handle the resume case */
> >  	dwc2_ovr_gotgctl(gotgctl);
> >  
> > -	gotgctl &= ~GOTGCTL_BVALOVAL;
> > -	if (valid)
> > +	if (valid) {
> >  		gotgctl |= GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL;
> > -	else
> > -		gotgctl &= ~(GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
> > +		if (hsotg->params.force_bvalid_in_host)
> > +			gotgctl |= GOTGCTL_BVALOVAL;
> > +		else
> > +			gotgctl &= ~GOTGCTL_BVALOVAL;
> > +	} else {
> > +		gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL |
> > +			     GOTGCTL_VBVALOVAL);
> > +	}
> >  	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> >  
> >  	return 0;
> 
> [Severity: High]
> Can dwc2_ovr_avalid(hsotg, false) and dwc2_ovr_init() still clear
> GOTGCTL_BVALOVAL while the controller is in host mode, triggering the
> GOTGINT_SES_END_DET interrupt storm this patch aims to prevent?
> 
> When switching from USB_ROLE_HOST to USB_ROLE_NONE, dwc2_drd_role_sw_set()
> calls dwc2_ovr_avalid(hsotg, false) and drops hsotg->lock before
> dwc2_force_mode() switches the controller out of host mode:
> 
> drivers/usb/dwc2/drd.c:dwc2_drd_role_sw_set() {
> 	...
> 		} else {
> 			dwc2_ovr_avalid(hsotg, false);
> 		}
> 	}
> 
> 	spin_unlock_irqrestore(&hsotg->lock, flags);
> 
> 	if (!already && hsotg->dr_mode == USB_DR_MODE_OTG)
> 		/* This will raise a Connector ID Status Change Interrupt */
> 		dwc2_force_mode(hsotg, role == USB_ROLE_HOST);
> }
> 
> Because dwc2_ovr_avalid(hsotg, false) clears GOTGCTL_BVALOVAL while the
> controller is still in host mode, interrupts are re-enabled at
> spin_unlock_irqrestore() before dwc2_force_mode() switches to device mode
> (and if dr_mode is USB_DR_MODE_HOST, dwc2_force_mode() is not called at
> all).
> 
> Similarly, dwc2_ovr_init() forces host mode at the end of the function
> whenever hsotg->dr_mode == USB_DR_MODE_HOST or hsotg->role_sw_default_mode
> == USB_DR_MODE_HOST, but only sets GOTGCTL_BVALOVAL when
> role_sw_default_mode == USB_DR_MODE_HOST. If dr_mode is USB_DR_MODE_HOST
> and role_sw_default_mode is not, dwc2_ovr_init() enters host mode with
> GOTGCTL_BVALOVAL cleared.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261111055628.183891-1-inochiama@gmail.com?part=3

Yes, that's true. It should also be handled for exiting the host mode.

Regards,
Inochi
