Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642387;
	b=0qLGsnznE5e9otVhkAb7udcb3bUOr2Sv3woxWJbg23SDRiV/K7ni6HhFNLr6tuxsuAyY
	 HKzf315ADS41l8M+FpldoB9wFk3kJ9badOfjGXLcuWwpXXvbsbzgHAd83SSI9LpoaSlCO
	 NMc+BFIssZfpvcu0HzpjFVK98fX859j49dK0UANGp3ts3IoQ7JibO1XToX8vcDCDVcNMy
	 LKUAngRH91r5dhqRBTgIuEh3nIelDGSxs464YvR8DAx7Zhj8Y+ZWKVsuFi9jAKxh8kNT5
	 B+R4iaQPBXxZsqQq36Bd+rKLprcz+Med7su2VMF6k/2W1L+vbfG6CQhQ9+VLXjIllGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642387;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=q5LFGRpnpGt2Kcm3XY+VQ2W8k+PMf648tHfQmSqEYhQ=;
	b=A7nblCFbHsvxai+cPikdZlaljxnZyOV0Q6PHsTrer3IG7YUu7+8CWfEbspOTt53wa9PW
	 37ZOupN42AKJ+Qyj/5fWuRnQTRsaBk7P3H3JItTeR0gC5CHIrXGPapiKI4uyKLSDl0Tzq
	 yvrBsChP3hvh7MUZLtuCQLWuZ2K4JSLOANV9ZKPb3twwp+lAlXnnNb9VtZjjgkeG9sYwF
	 qlhra9ZhXdUskQazCuFXWf7Lb2lD0SClaJcCzWwJTyhFoKWjXz7MeF4i/qn3i/wFvM8ON
	 cPklNW0eIA5Mm2PWiI+lye8sQA0l6sNaZ3sKTdXMZMx+VKkXh9LkkzjTK0NPci4KCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bq7FDmQv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84AA606A697
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84AA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bq7FDmQv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E354D1A1CB9;
	Wed, 30 Dec 2026 14:53:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5464604C9;
	Wed, 30 Dec 2026 14:53:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1CC5F11550051;
	Wed, 30 Dec 2026 15:52:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798642379; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=q5LFGRpnpGt2Kcm3XY+VQ2W8k+PMf648tHfQmSqEYhQ=;
	b=bq7FDmQvLcnXgszn5Z4mObQ7nmzL7mdXpFDUU6HVTUiLz+Bo6h5H1i8VCbs8FGW+KPnGka
	utFxN1BCo/H2vs9FaIP34+QMlimUuWBF4h7Bk0fY6EBEEGzg2B5vYaZgPE2yrX0k+Q9xMo
	jKKy+LGNxAEV4HpLI/RTLV0b/7LzpXlTTNzTyMOKF+lddGb40s+9Lbv6CokRoLZQixotgu
	iuDiCKTnU46DQeYhCgenAOjWjYt+rM2YbnjNNq/3XqV+ZoRqF7snENGnvtCAOOKdH1nuhY
	itfBCCHlzjltmTgp8WUBCzY03JUZ3na85VkhTn3rgPrXgHeHNnWYc+FENvroMg==
Message-ID: <e1ce00bf-34e5-4203-99bc-96e6424479be@bootlin.com>
Date: Wed, 30 Dec 2026 15:52:55 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: Register configfs last in vkms_init()
To: sashiko-reviews@lists.linux.dev, Hwangyu Choi <asdsxc@nate.com>
Cc: dri-devel@lists.freedesktop.org
References: <20261227115308.1432-1-asdsxc@nate.com>
 <sashiko-outbox-289565@kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-289565@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 27/12/2026 à 13:03, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/vkms: vkms_init() exposes DRM/fbdev devices before
>    configfs registration
> --
> 
> commit fed21146b91be8e4b9a3c0b4df86e7d08ad4ab22
> Author: Hwangyu Choi <asdsxc@nate.com>
> 
> drm/vkms: Register configfs last in vkms_init()
> 
> This commit moves vkms_configfs_register() to the end of vkms_init() so
> that configfs is only registered after creating the default VKMS device,
> tearing down the default device if configfs registration fails.
> 
>> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
>> index f851cef4ffa68..dcee3d482ef8a 100644
>> --- a/drivers/gpu/drm/vkms/vkms_drv.c
>> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> 
> [ ... ]
> 
>> @@ -235,14 +231,27 @@ static int __init vkms_init(void)
>>   		return PTR_ERR(config);
>>   
>>   	ret = vkms_create(config);
>> -	if (ret) {
>> -		vkms_config_destroy(config);
>> -		return ret;
>> -	}
>> +	if (ret)
>> +		goto out_config;
>> +
>> +	/*
>> +	 * Register configfs last. Once it is registered, userspace can create
>> +	 * devices that hold module references, and a failed init cannot
>> +	 * remove them.
>> +	 */
>> +	ret = vkms_configfs_register();
>> +	if (ret)
>> +		goto out_destroy;
>>   
>>   	default_config = config;
>>   
>>   	return 0;
>> +
>> +out_destroy:
>> +	vkms_destroy(config);
>> +out_config:
>> +	vkms_config_destroy(config);
>> +	return ret;
>>   }
> 
> [Severity: Medium]
> Can calling vkms_create() before vkms_configfs_register() cause a
> use-after-free of the module and vkms_config if configfs registration
> fails?
> 
> vkms_create() publishes /dev/dri/cardX via drm_dev_register() while
> vkms_init() is still in MODULE_STATE_COMING.  Because module_is_live()
> is true in that state, userspace can open the device and take a module
> reference via drm_stub_open() before vkms_configfs_register() runs.
> 
> CPU0                              CPU1
> do_init_module()
>    vkms_init()
>      vkms_create(config)
>        drm_dev_register()
>                                    open("/dev/dri/cardX")
>                                      drm_stub_open()
>                                        fops_get(vkms_driver_fops)
>      vkms_configfs_register()
>        /* fails */
>      vkms_destroy(config)
>      vkms_config_destroy(config)
>    free_module(mod)
>                                    ioctl() / close()
>                                      vkms_driver_fops  <-- use-after-free
> 
> On a failed init, do_init_module() drops only its own module reference
> and calls free_module() without waiting for open file descriptors.  Any
> later ioctl or close on that fd then dereferences freed module memory;
> /dev/fbX registered by drm_client_setup() has the same problem.
> 
> Even with the pending module-loader patch that waits for module
> references, an open fd keeps insmod blocked.  Because vkms_destroy()
> uses drm_dev_unregister() rather than drm_dev_unplug(), an ioctl on the
> open fd can also reach vkms_connector_detect() and use freed config.
> 

This is maybe an issue, but this patch is already an improvement of the 
situation.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

