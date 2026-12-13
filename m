Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146398;
	b=gNd5NX1oyjyeWJisp/Q6FhuAkvSf6S4m8LeLezRpp5Js8SSDBT6in7RW0xTy7utc1ioJ
	 bil9GZwOldKQI8hjR7WfUaGkWIA6dJqPrhEJ5qSe0soaRP5hy9D5dGJ9pkdSZIwzuAVld
	 tfm+Fr101Z1jxL480U0Qjd372PxIyHZ7m0CRGG7t/Za/V6LMDuh3rNugDXy8XHUNBIvfo
	 BKiknQ1ZJ6+6Nv4i8cnFhumU1aMLeQC4BrKZPllMaDYrcY2LMLY8ZpoWyrx6KM1IlU/5O
	 94vqYkcqahGOuDJOBC59qwDwBWIXECU8Vuh48OrL+QstiHVctdUjHFvbf1A16KiC6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146398;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=ejMuk2vB5oGBx/XWYdbzEgOYwdDqncJu0AUXxT1v2rM=;
	b=sZIDvP+3odLDj+YYeNQh2HmZlVl/aZ5dIp8TXu6Rhvl5SXsNzi+/Jgf9SXWytvVKBkIu
	 TGOKqttLOnpphMTdb5MXjMAkqje9huJPTilIftC0BiMRBPol9zQ+JXT6HyvzuhTXhzVF8
	 2HyQcY4Pmh3x5eeMdxSPBfzWpxGG+1+go4GKmx/WVwM1m/5rCGw1WJOdOHs6+G8xHRYS+
	 z0Lo/NdlKs7cuhS6+PCc7V8dYtKe6RLh4aDruXlLCo1gvxDLTi4TlvMF+eaFJWkRoB7as
	 M2lKfTOTTe3f0+iKFyd5W4ksDKqfTdDE6zbkXUAF+ChdavTqi1iQ5f8RtEI7HrXuVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=K8AG+Zsq;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A21606A329
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 07:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A21606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=K8AG+Zsq
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id caknxgDDd4vCDcdsCxsCTy; Sun, 13 Dec 2026 07:19:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cdsCxuxm5l0cZcdsCxVHrH; Sun, 13 Dec 2026 07:19:56 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1e471c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=xNf9USuDAAAA:8 a=UqDBCz6RV6TDTroeqvoA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=ejMuk2vB5oGBx/XWYdbzEgOYwdDqncJu0AUXxT1v2rM=; b=K8AG+Zsq6w4J
	8xvaBNZwubtl94CTj1Ib1oX2tqqTvn1+LNVf/zBOYjcUkyuxldDAF4XbQN0pdIgpci0XWBhNst8lT
	+iiNx616zawaNTBWrLg3CS6xZaAdq5JkCmMtwS3AokrAn9755yN151heML3IzOnAwj6iWkcROo1rk
	RA9HB+TF1hRE1egFkF4ZeoKuIYzSlZxx/58wiyswlt/iHWmGtWaFaiA9gN1QATq1y8JSNYsOFb0FN
	54PqzYxqZiBnXgUGhtxeWPxaiVOk9vdZOOlajTP+zQt1Dho7JF7q9JBd7BWbhsjDGLXt1OqQZLXRI
	AnL/ge2H/5+gcN+zcBmUYA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47980)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcdsC-00000003RtP-01C4;
	Sun, 13 Dec 2026 12:49:56 +0530
Message-ID: <9d95628d-f55f-4fca-b302-d11076ffedb4@roeck-us.net>
Date: Sat, 12 Dec 2026 23:19:55 -0800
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
Subject: Re: [PATCH] hwmon: (surface_fan) Expose fan1_min when minimum-speed
 command is supported
To: sashiko-reviews@lists.linux.dev, Emfox Zhou <emfox@debian.org>
Cc: linux-hwmon@vger.kernel.org
References: <20261213055423.2066831-1-emfox@debian.org>
 <sashiko-outbox-266333@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-266333@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcdsC-00000003RtP-01C4
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:47980
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIPLLxmsQw3cA2dnpeV04yaSuwaEO79xsfJotCzrO2Qu2E0AbtSQMNdVbxtbTyQKT2biULVyaz9CUOaLMcYPyspRlWaWUUblww9NN04Ex3i/4eYROB7L
 vJcbHjFbm3pcdYInRv75xYaSHgewCnqmDE3X6p/G/vPo2NlCZiD0EkJoDkx/nRSfkPxDt6w9A7ABKjDK5CW2ZwIiCibQ8QidSrblR1sib3ywxVzhJR5uqnE5

On 12/12/26 22:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] hwmon: (surface_fan) cached min_rpm desyncs across PM and
>    module reload
> - [Low] hwmon: (surface_fan) Kconfig help text contradicts new fan1_min
>    control

Sashiko has a point. Please fix.

Thanks,
Guenter

> --
> 
> commit 93821cd5cf1f63ce2b288514bf07ab14ddffdb78
> Author: Emfox Zhou <emfox@debian.org>
> 
> hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
> 
> This commit exposes a writable fan1_min hwmon attribute using the SSAM
> FAN 0x0b command when the device advertises the has_fan_min property, and
> updates Documentation/hwmon/surface_fan.rst accordingly.
> 
>> diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
>> index aafb4ac92e6c6..82fbbdc9e37dc 100644
>> --- a/drivers/hwmon/surface_fan.c
>> +++ b/drivers/hwmon/surface_fan.c
>> @@ -18,15 +18,40 @@ SSAM_DEFINE_SYNC_REQUEST_CL_R(__ssam_fan_rpm_get, __le16, {
>>   	.command_id      = 0x01,
>>   });
>>   
>> +SSAM_DEFINE_SYNC_REQUEST_CL_W(__ssam_fan_min_rpm_set, __le16, {
>> +	.target_category = SSAM_SSH_TC_FAN,
>> +	.command_id      = 0x0b,
>> +});
>> +
>> +struct surface_fan {
>> +	struct ssam_device *sdev;
>> +	u16 min_rpm;
>> +	bool has_fan_min;
>> +};
>> +
>>   static int surface_fan_hwmon_read(struct device *dev,
>>   				  enum hwmon_sensor_types type, u32 attr,
>>   				  int channel, long *val)
>>   {
>> -	struct ssam_device *sdev = dev_get_drvdata(dev);
>> +	struct surface_fan *fan = dev_get_drvdata(dev);
>>   	int ret;
>>   	__le16 value;
>>   
>> -	ret = __ssam_fan_rpm_get(sdev, &value);
>> +	if (type != hwmon_fan)
>> +		return -EOPNOTSUPP;
>> +
>> +	if (channel != 0)
>> +		return -EOPNOTSUPP;
>> +
>> +	if (attr != hwmon_fan_input && attr != hwmon_fan_min)
>> +		return -EOPNOTSUPP;
>> +
>> +	if (attr == hwmon_fan_min) {
>> +		*val = fan->min_rpm;
>> +		return 0;
>> +	}
> 
> [Severity: Medium]
> Can fan->min_rpm fall out of sync with the EC across hibernation or
> driver reload?
> 
> surface_fan_hwmon_read() always returns the cached fan->min_rpm, which
> surface_fan_probe() zero-initializes, and surface_fan registers neither
> .driver.pm nor .remove callbacks.
> 
> Across hibernation, the Surface EC loses volatile runtime configuration
> (as noted in ssam_serial_hub_pm_poweroff()), so after restore fan1_min
> still reports the old floor while the EC has reset to default.  Reloading
> surface_fan instead leaves the old EC floor active while fan1_min reads 0.
> 
> Saving drvdata on sdev and adding .driver.pm callbacks to restore
> fan->min_rpm (synchronized with hwmon_lock()) plus a .remove callback or
> devm action to reset the EC floor to 0 on unbind would keep them in sync.
> 
> [ ... ]
> 
>> +static int surface_fan_hwmon_write(struct device *dev,
>> +				   enum hwmon_sensor_types type, u32 attr,
>> +				   int channel, long val)
>> +{
>> +	struct surface_fan *fan = dev_get_drvdata(dev);
>> +	__le16 value;
>> +	int ret;
>> +
>> +	if (type != hwmon_fan || channel != 0 || attr != hwmon_fan_min)
>> +		return -EOPNOTSUPP;
>> +
>> +	if (!fan->has_fan_min)
>> +		return -EOPNOTSUPP;
>> +
>> +	if (val < 0 || val > U16_MAX)
>> +		return -EINVAL;
>> +
>> +	value = cpu_to_le16((u16)val);
>> +	ret = __ssam_fan_min_rpm_set(fan->sdev, &value);
>> +	if (!ret)
>> +		fan->min_rpm = val;
>> +	return ret;
>> +}
> 
> [Severity: Low]
> Should the SENSORS_SURFACE_FAN help text in drivers/hwmon/Kconfig also be
> updated?
> 
> It currently states that the driver does not provide control over the fan
> and merely provides monitoring, which contradicts the new fan1_min
> control attribute and Documentation/hwmon/submitting-patches.rst asks for
> Kconfig to be kept up to date when adding functionality.
> 

