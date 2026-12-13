Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175767;
	b=qe70mWK6VZ2sUmI/cDuX7cTBZmgyoDBBVvqBYn3a1ScLbqs8RjXQSiJFQVjULLMh7Vie
	 gAGDftZLomWlZgiVJsreJrEoNzkOf4S/dZQ3ETN3MIU58hZ+vZApfo9YjgZBwYBxsMyx/
	 mAhioJjvAnvNtWRdATkakOpuO5ItPJsOkjydEai3/z1mfjqlsW4lNiYjWRutI0BAz0brr
	 pS738kJVhZqL6VFajWlObng7zVvoWjM7PHn55UNuRhbHOn/6SAf3MSZh3SlLL5osYYQHw
	 nFs5YKJJbfzo6uwmmBAcegNSjFrmSiBAMlUjFDhT4CIvH/0GKUK5Hvvxb3O0EaH4nYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175767;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=v6nxmMVB4+7JFrO7JOhZhyu/QXQbEpO638foAa1cA+Q=;
	b=PJWGEQijvPRqKAFBIeo5UBdPPPf5q2qdifK4/1fpOtATNP1y7WV0MPsBjrb+NhKRGTbM
	 iPypik4/q9lN9rvyMBhMbRiY+1vilLgWXUWnaYdTs/aZvmZZKuL4LPGo96LGfKh4Zh9BU
	 iKHtwW6wSdo0nwke7GCHNTnjZvRc8i/kCowHfOFvfeas74tyGRzI4a1YnccxHFBXEVhfO
	 6dlZNXiiV6HxwjDzQsAcIxPr6YMrKfDZnlwcu1Q70zYbwyW7p7LXIG1D+JkL/ZP/tKBa8
	 jDBMGwySjdnVD6b2Ob38Piy63+5/pCThTJfKb3/VkmnKWYgoVR33SHZV6hMozZzsHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bhhj3tBc;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C36606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bhhj3tBc
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id cLlixdECF4vCDclVnxtZ0g; Sun, 13 Dec 2026 15:29:19 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id clVmxGQoWuGcDclVnxAM9I; Sun, 13 Dec 2026 15:29:19 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1eb9cf
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=R3YxSzo5gCcqbWmVjLkA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=v6nxmMVB4+7JFrO7JOhZhyu/QXQbEpO638foAa1cA+Q=; b=bhhj3tBc8tpfujLzRmVAFnJP6j
	OH5KludVcd+OrcQXLkclvOFUAS4+To0VpyUC5nTJfptpx2zxrXRcYgB+PGukG5iWHCV5w/1DRo5nk
	7qkagE3JWO7gjlUyvc7ofAwPNPgXW5uRDXYWJt8YbUFc7YFwQk0/YRyp2K6Ne4mgcICjuiEnKkMT8
	fD0lxkhRgANPi4B2HIBlJN0nB6sc583uBcJWjMpuhk+1iIm3MVb7eG6y9jDus1fb4ks9lcEM+tzsU
	XEb/k/RtWb7SjnMDG7QBbe505slYcRdJl0OmLsoiYBrBDD4F1u00MTvYy9Q0bFa/xIAVhdbVTDtvX
	3TpOoikw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46490 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xclVm-00000003EpM-2Fqh;
	Sun, 13 Dec 2026 20:59:18 +0530
Date: Sun, 13 Dec 2026 07:29:17 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: sashiko-reviews@lists.linux.dev
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v7] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <cd138ba2-f4a9-44c8-8513-5b28881116eb@roeck-us.net>
References: <SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
 <sashiko-outbox-266883@kernel.org>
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
In-Reply-To: <sashiko-outbox-266883@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xclVm-00000003EpM-2Fqh
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:46490
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBDWnDKfzvIvQPbavHzdZzaLxyZ2+57Gw0R7UKTi5/Ef9z3zy1T97W8828lfB4xw1eiA9pcoF+HXvXvxRqooah5+zrvPsjbLZfCLH0GXNiDjZFBg0zO7
 EKqudbzvZaIekQOw/gJqy+uJVBSL0NvrZccUgmnLu1ECMTllVR83yRMC9fsublAHhEBtTlbWewTtWXve/Un8fcJSLNBR6dkNSQEhC+jtHnlKwQQvo6pwMmZ1

On Sun, Dec 13, 2026 at 03:15:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: razer_pwm_driver hooks private driver.pm bypassing HID
>   PM callbacks
> --
> 
> commit 255786791ec9c61907c92ac4019a9e1f71ab8d1e
> Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> 
> hwmon: Add Razer PWM PC Fan Controller driver
> 
> This commit adds a USB HID hwmon driver for the Razer PWM PC Fan
> Controller, exposing fan RPM readings, PWM duty cycle controls, and
> debugfs attributes for firmware version and serial number.
> 
> > diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> > new file mode 100644
> > index 0000000000000..502c3b9a3da84
> > --- /dev/null
> > +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> > @@ -0,0 +1,560 @@
> 
> [ ... ]
> 
> > +static struct hid_driver razer_pwm_driver = {
> > +	.name = "razer_pwm_pc_fan_controller",
> > +	.id_table = razer_pwm_table,
> > +	.probe = razer_pwm_probe,
> > +	.remove = razer_pwm_remove,
> > +	.driver = {
> > +		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
> > +	},
> > +};
> 
> [Severity: Medium]
> Should razer_pwm_driver use struct hid_driver's public .resume and
> .reset_resume callbacks instead of hooking the private .driver.pm field?
> 
> In include/linux/hid.h, struct device_driver driver is marked private and
> HID drivers are expected to use .suspend, .resume, and .reset_resume.
> Bypassing them skips usbhid's resume and hid_post_reset() gating.
> 
> If the controller is disconnected while suspended, usb_resume() turns
> -ENODEV into 0, so device_resume() still calls razer_pwm_resume().  It
> then sends HID feature reports for each 4-wire channel to a disconnected
> device and marks cached_pwm_might_be_stale on failure.
> 
> Hooking .driver.pm also relies on hid_bus_type.pm remaining NULL, since
> device_resume() only falls back to dev->driver->pm when dev->bus->pm is
> unset; adding bus-level PM ops would silently shadow razer_pwm_resume().
> 
> Using hid_driver's .resume and .reset_resume callbacks (wrapped with
> pm_ptr()) avoids both issues, as long as razer_pwm_resume() guards
> against d->hwmon_dev not being registered yet during probe.
> 
Funny, my local Sashiko didn't tell me that. Let me pass it back into AI
to see what it comes up with.

Thanks,
Guenter
