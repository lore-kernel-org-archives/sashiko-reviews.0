Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177280;
	b=A/jEHBTDo19KaNkRzYX1bfGVWgIbhHBi9G2ZoVqGNb2jLsHnkd9+avyNMBnrLGE7thaF
	 PUxuLk1Vqazi3eh5QLYsAUEbe+m4AV9hTV9SQimdsCH/vp7wH0W2rw5nWzkdUlTfgBvog
	 Mi+nt+3fK1HI68DxPDEJ7Y1849nNXeps20pbEDIrj68/F4NaDJOqHDHSFnScu0tEswDEh
	 LAIo2Wg0nYH4KXqkGV6as0Mp3WQZ92l5/2pAi3GGoL31dgwQWEYp7tiq3tvz+nScClT0K
	 QC+gTux4YqWS5JJF0XebqYFSWGUMJdsia7XwGP6D/8fEE+rVJIvYo3/sEDdepP8DKNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177280;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Xg3vcFagW4WrzrLnDKq/uTwEcWUYuidclSlmvUrKR+g=;
	b=gs0juGG7bM49f5+SLiHnhFGF1puNNNQzfVds8NeO6G3uZek8NNrTU48J4tgGguFQburL
	 D9AXrm867LoyLzek0XnWHF8lxI/ujNRUo5ZevhFAEwf3YLnaOQfTNy9TPNZoWPIydGLj1
	 IDDnZ7Qr/2/1ob7l0p11PayZ8hMAYysWyaTxUNnK7N23VtYPz9L/g1WFFWhwT3gjYZGVx
	 iAEyghMtj65zjbfsMssOLeUl1IKVMnVmhf6Vn/iIkUtrRnTWSvtnbWU/4jNepC9mCloaj
	 R5euF0yNtPUeKrUb6C31TXfguyZW5QhOtdP7Jij1v9bHrdQwAmdnj1emTAnK4kZimlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0n2WAwhg;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5260D606A329
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5260D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0n2WAwhg
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id ciFIxgcXTVK9UcluJxfOET; Sun, 13 Dec 2026 15:54:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cluJxuthF4QrncluJxMbxj; Sun, 13 Dec 2026 15:54:39 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1ebfbf
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=el5pCIkQwqwnh6aEr18A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Xg3vcFagW4WrzrLnDKq/uTwEcWUYuidclSlmvUrKR+g=; b=0n2WAwhgWBD0llxctgcrEzrLEa
	YyEQ80D4uZ5rJNK3N2ARLLrp2a7EIbIDRtigqPa5uT3NGmcIPStEGGLVwTAjMmvchSsA2Bt332hIx
	Q2dxmoIiTt+YVF2wTjPakc6kiSnkEKdXZmFS1nK07MD0d+KxGivbo377ORzkwWr+dGpv103jZpZm8
	zKlAcsVOYNcr/8eDVTuWf6IRtYjyxEDJvIlWrSA3NVg4yVWFqmWDscAenowC/Q8ioreWnttb0TR9H
	vhBlwIUCdXBfdhHHdAPYXmGrDAHQtCDV9XsRPiLhSTZiZbQYLNi15L6C8OTS/wWQwLCoKS26ATTqZ
	JznY1sbA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55498 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcluI-00000003RUh-3Slt;
	Sun, 13 Dec 2026 21:24:38 +0530
Date: Sun, 13 Dec 2026 07:54:38 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <e8385d12-1144-4331-8052-5a0df72e0b4b@roeck-us.net>
References: <4fb18a33-6a0b-43cc-8752-e7361b9dcc6f@roeck-us.net>
 <SN1PR12MB2528D7B5ED9D68D0FD57EAEFA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
In-Reply-To: <SN1PR12MB2528D7B5ED9D68D0FD57EAEFA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcluI-00000003RUh-3Slt
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:55498
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJ8Cwll/FZTeNt3BZ/g98W+l0bNUd4u5WZnAn9yMUlws19ylbodQI/v/DJyG9uPR/UG5RbRHncmDUFbcCILZ8pbZ9BLFPUlFN29v8LQY2M4aCqzMpS39
 NSQKeKco8TFQgocf4yzh32V7d6SjZfz7mgbX+U2oPlXAY4sIoM1Nd7gJP1CJQGp15ndfM5cgbyb0RlzVbVASaWt31XdPJqzmbbnePu7dhR0N4Lg+Max+Xs8f

On Sun, Dec 13, 2026 at 09:07:18AM -0600, Victor Chernyakin wrote:
> > See below patch, to apply on top of v5. At least according to Gemini,
> > turns out the fix was quite simple. Please test, and feel free to append
> > to v5 and send as v7.
> > 
> > ---
> >  drivers/hwmon/razer_pwm_pc_fan_controller.c | 18 ++++++++----------
> >  1 file changed, 8 insertions(+), 10 deletions(-)
> > 
> > diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> > index 3bfc58beea01..502c3b9a3da8 100644
> > --- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
> > +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> > @@ -24,6 +24,7 @@
> >  #include <linux/hwmon.h>
> >  #include <linux/jiffies.h>
> >  #include <linux/module.h>
> > +#include <linux/pm.h>
> >  #include <linux/usb.h>
> >  
> >  #define RAZER_PWM_CHANNEL_COUNT		8
> > @@ -420,11 +421,6 @@ static const struct hwmon_chip_info razer_pwm_chip_info = {
> >  	.info = razer_pwm_hwmon_info,
> >  };
> >  
> > -static int razer_pwm_suspend(struct hid_device *hdev, pm_message_t message)
> > -{
> > -	return 0;
> > -}
> > -
> >  static void __razer_pwm_resume(struct razer_pwm_dev *d)
> >  {
> >  	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
> > @@ -433,9 +429,9 @@ static void __razer_pwm_resume(struct razer_pwm_dev *d)
> >  	}
> >  }
> >  
> > -static int razer_pwm_resume(struct hid_device *hdev)
> > +static int razer_pwm_resume(struct device *dev)
> >  {
> > -	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > +	struct razer_pwm_dev *d = dev_get_drvdata(dev);
> >  
> >  	guard(hwmon_lock)(d->hwmon_dev);
> >  
> > @@ -444,6 +440,8 @@ static int razer_pwm_resume(struct hid_device *hdev)
> >  	return 0;
> >  }
> >  
> > +static DEFINE_SIMPLE_DEV_PM_OPS(razer_pwm_pm_ops, NULL, razer_pwm_resume);
> > +
> >  static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
> >  {
> >  	struct usb_interface *intf;
> > @@ -538,9 +536,9 @@ static struct hid_driver razer_pwm_driver = {
> >  	.id_table = razer_pwm_table,
> >  	.probe = razer_pwm_probe,
> >  	.remove = razer_pwm_remove,
> > -	.suspend = pm_ptr(razer_pwm_suspend),
> > -	.resume = pm_ptr(razer_pwm_resume),
> > -	.reset_resume = pm_ptr(razer_pwm_resume),
> > +	.driver = {
> > +		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
> > +	},
> >  };
> 
> This solution is a bit questionable, since hid_driver's .driver member is
> documented as private in hid.h. However, I tried it, it does the right
> thing as far as I can tell, so... let's see if it passes Sashiko
> at least? Sent as v7.
> 

Sashiko (public) found the same problem. Sashiko (private) didn't. Odd.
Let's see what Gemini has to say about it. I'll also re-run my private
Sashiko instance on v7, just out of curiosity.

Guenter

