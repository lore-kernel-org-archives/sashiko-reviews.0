Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410960;
	b=p5/yTmzHX4wjIMwvTMSHv/n1LfOIB0Rfyadqy1NHXDLjcC9qC9SXqakZzykAJMUN3anx
	 1XmMa44XqHXh4LZq9UO28as8BDRPxUdqsuMMDzB4X9fyz9wf3eZgfJU0ZXqv0y83LT4vk
	 zkAFNpN8ffIenC8KVCx2Y7jPF17e0oZweQ146bMgyQy2m/dEnK3J0wgoJePvQmgzz8sQY
	 XeJ9M8U1g0O51i1t9ofP7c+P7NAHiGXwSmncHm0g354tnmgFMJWZU/56hhHUrsN2Idkzg
	 +NTufC+pCv8VBnecpa90cLgcsdzBm63FoRWZRRHHMOYuMm9FK66sso7bC08C1wwI29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410960;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=K4wjSQCiqzuUZJ4rXS0ipzLXqzalhnmkwz93DpGFbQw=;
	b=eXZ3Pn9v1u6sMzR/HD6e7J5v6Fql60sxOVg99fTt5wSRyu+XUO6uoJ1KoOz1PGAnw4o2
	 bBIDBTeDErG0mbiqlPCOrOlonJE1TRqeG01Aq3K/MBW7+8MXbGnL2K3XsJbt5IHi+Qvim
	 AjDKE9R21h0G+98SWn8ueVnU7EQRJQ7e6MA7I3fEBoD3hk5yZVpysKoC8PR2STaSXd47b
	 fhiYvVpU1X1WYl/ZFBCrljXNXbVQ9azbR6IjuLFn4G0VlN/sQT/05uEm1uPJUHfS58+Z5
	 itA/4HpN2wtH+SzZiP2gqOeE7AIu9ujYxxGVTcziUZ/hpOZbL0S2eI+bvCMmF7Kj09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PuZ15ybZ;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB801606A68B
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 19:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB801606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PuZ15ybZ
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ZTnNxpjAGV16IZYYIxSfFt; Fri, 04 Dec 2026 19:02:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZYYAxhnP8ZHbuZYYAxA1zs; Fri, 04 Dec 2026 19:02:31 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b130e4e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=0LcyDxv2uaREWsaxZHMA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=K4wjSQCiqzuUZJ4rXS0ipzLXqzalhnmkwz93DpGFbQw=; b=PuZ15ybZHORy
	8a1CFXVBXpoCf6h2aPpr/eX6oYx/AILs1kikl7jF702rnlVnOVYVN/kVOkZWLn9fY22AYeeor3Nvx
	igsLyc0dukJrdm+W6gy8KQTUtYcbXzioF0KScAWCpJBiiroVfvYrsNeNj9IXw0WgfGndMhbwV5nSg
	CVaccGBkb8KWpwwG2JkCLpGE1HtSqg1G+SsMN2glsBdlpwBD+v5+uyMvJiqokCSxwcQirVR9PpUnE
	f7rtiCboBC/VEgn7ruTiUHr/wItYR2a/UUesXJDo9oSOyHSCL+FWUZDqYMU2XYpmcnIULMOsn58z0
	FOE3IhJsqunCTruupkCr/Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56330)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZYYA-00000002ylY-1dHP;
	Sat, 05 Dec 2026 00:32:30 +0530
Message-ID: <70e6cb7a-6df5-42a3-9117-38162f54eea7@roeck-us.net>
Date: Fri, 4 Dec 2026 11:02:29 -0800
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
Subject: Re: [PATCH] hwmon: (it87) Lock the device while reading the
 temperature sensor type
To: sashiko-reviews@lists.linux.dev,
 Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: linux-hwmon@vger.kernel.org
References: <20261204184447.1685572-1-praneethb2002@gmail.com>
 <sashiko-outbox-250475@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-250475@kernel.org>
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
X-Exim-ID: 1xZYYA-00000002ylY-1dHP
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:56330
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJDTrz5XBuVXQmjpbJZ25JCHBJuubnAzXw3CtzQAZzeHp2Oj/a+3fQgJjnI/b/b9+AjTvEksGCdqd9qB+I9LnSzIg/R598/b4BUzI4fbR+LtLa/S2Ll6
 RJLZtfcKL5z47dUtR3an2VkKTHW+VQh2ecRuFCy25LlheGQ/155mq099h9y1cKM62+7nQi6ukAcqjOXQzVtiQ864Jy+THg/VFc4w0+09djNtPTKYDRrFokfM

On 12/4/26 10:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: (it87) redundant it87_update_device() in show_temp_type()
> --
> 
> commit 1ff8697a4a76a81f49f4fdc1383612abf09626c6
> Author: Praneeth Balasubramanian <praneethb2002@gmail.com>
> 
> hwmon: (it87) Lock the device while reading the temperature sensor type
> 
> This commit acquires it87_lock() around get_temp_type() in show_temp_type()
> so direct chip register reads are serialized with other accesses and run
> with SMBus disabled.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index fa4fcd5f685f9..210927a50cd8f 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
>> @@ -1411,11 +1411,18 @@ static ssize_t show_temp_type(struct device *dev, struct device_attribute *attr,
>>   {
>>   	struct sensor_device_attribute *sensor_attr = to_sensor_dev_attr(attr);
>>   	struct it87_data *data = it87_update_device(dev);
>> +	int type, err;
>>   
>>   	if (IS_ERR(data))
>>   		return PTR_ERR(data);
>>   
>> -	return sprintf(buf, "%d\n", get_temp_type(data, sensor_attr->index));
>> +	err = it87_lock(data);
>> +	if (err)
>> +		return err;
>> +	type = get_temp_type(data, sensor_attr->index);
>> +	it87_unlock(data);
>> +
>> +	return sprintf(buf, "%d\n", type);
>>   }
> 
> [Severity: Low]
> Does show_temp_type() still need to call it87_update_device()?
> 
> get_temp_type() reads the hardware registers directly and does not use
> any cached fields from it87_update_device().  Keeping it takes
> data->update_lock twice on every read and, when the cache is stale, does
> an unused full-chip refresh and an extra smbus_disable()/smbus_enable().
> 
> Using dev_get_drvdata(dev) directly, as set_temp_type() does, avoids the
> redundant refresh and lock round-trip.
> 
Agreed.

Guenter

