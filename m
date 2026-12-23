Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060799;
	b=Fe5TTk2KOpFuquopZyrBkdCPTPwyHiaVj0OdKA4j+pnalV+I+RivDQMA34VIIfA0OEtU
	 lVf/WXcJmx6TCGO2ErvCYyrpHpTXkuITi5ud+raPqI8h9Jntja83Q9uHUpPyCoM7VUtDA
	 6whP4tRp9P8EbSUC3oDQcXBp2krNkz+KBa+QioW9cx9BOAC9djV3LKoB/0rvfgfp9amNY
	 kmulTnVTy/QojeJ0XgYRZwD+JAMazI0M20cecJENVYfSLAJOfm35/MELlqGMGCfMCxY6C
	 beTiw8zjof+1/imG5EbYEIXSBkFOa8KDvQc+tNZNfOuQTaGNRl2m/52FCh9MgWkpqPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060799;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=VXSxIWOg8w2pmH8FHwtyercSv6IwzoOlz+64p1CL9iU=;
	b=wso3VAWvVyax7tHuhHVI/JKRP9iA8Pd1d7uX+UfOSZrzL23+VjVBTNsR2Vb2BnWQztWm
	 GhZtpqKz9Ik9iG5qpUXmtCjA6kMInCvtth54uaP4dGxmXbafbTi1fErXKMkASZkZNSw7R
	 gAirAicXWIA5xgQIdvrKJuKa5O7bBXs69jj+3RmW8OGW1gTq4igJIhtGOfkjpk4cVsRdD
	 G6F60KKNSqysNFp158tGXptvyLqIiALYUHhemR8P01H/RwPXIxjmr1ddgBEbSG6Pk0Cht
	 VpUpobXxGuA4RFbNloqpIkUcwXQvaf9UYH8hg3QvndRLUOwlvhUHEdcc3wAIsIWh3IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=fupgoTqA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE2A606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 21:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=fupgoTqA
ARC-Seal: i=1; a=rsa-sha256; t=1798060796; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nLzpF/msPR/uSNUsNuHSv38Ww9VJIZJ9yj5Rf2F2mGypzm7z2A1OIA8J8Gkyk55J8uapKyVIam3wF9Ozp69O7rRl8a4xfBxHP4zkxESF+k6vYqZsptuG7hIzPV5TD4L8LamRBwVA2SUJERBDTKVyV8Qx1B9wP8rPWKnvQPftz/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798060796; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VXSxIWOg8w2pmH8FHwtyercSv6IwzoOlz+64p1CL9iU=; 
	b=ncWHMbmo2ANGYo/fkFGGIjPhPAst0RGmRhFHYuEfRmU9aWKS7LWgHjLSzHo5mYHEhkr48luJEwYvMJZGt2W/ksr7rTe4ul4CcUfCqnNg8q5wiyor7CWhuyB0O+XztZsSdz47wDdYrTxvGgtsl25U0A24rqeO8NSgSBh8ioUJKuw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=fupgoTqAIawVdkXB4zvMZTPQWa38ZvetEQUOQQW7bL+aLkeKr69qRjA8aHemyANQcaoaCGW7qoc9VK1PYI5m2GAx+fxy0JTEkxODdEJQR8B1zjlkNOkseuld1bRjDgZupQJdtzowQAm9+XGo/vAqa+YCcHJxQRL+eDcE8zxfEJE=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=VXSxIWOg8w2pmH8FHwtyercSv6IwzoOlz+64p1CL9iU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17980607942805.199975085020583;
	Wed, 23 Dec 2026 13:19:54 -0800 (PST)
Message-ID: <ce4c58dd-c991-495a-9d17-a7efd32a0186@bmak.me>
Date: Wed, 23 Dec 2026 13:19:53 -0800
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
Subject: Re: [PATCH v3 4/9] hwmon: (it87) Fix in5 and in6 limits on IT8696E
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261223202922.1968227-1-brian@bmak.me>
 <20261223202922.1968227-5-brian@bmak.me> <sashiko-outbox-286585@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286585@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 12:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] hwmon: (it87) it87_update_device() reads unknown IT8696E in5/in6
>    min regs
> - [Low] hwmon: (it87) it87_check_limit_regs() reads VIN_MAX when
>    high_max is 0xff
> --
> 
> commit c35079b65e1cf6c61d14549ffe2abe02a8d2f721
> Author: Brian Mak <brian@bmak.me>
> 
> hwmon: (it87) Fix in5 and in6 limits on IT8696E
> 
> This commit caps the in5 and in6 high voltage limits to 0x7f (1.524 V) and
> hides their low-limit attributes on the IT8696E to avoid spurious alarms.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index 8201241ebbe3a..2f570fda3be94 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
>> @@ -787,6 +787,27 @@ static u8 in_to_reg(const struct it87_data *data, int nr, unsigned long val)
>>   	return DIV_ROUND_CLOSEST(val * 10, lsb);
>>   }
> 
> [ ... ]
> 
>> +/*
>> + * On IT8696E, the low limits of in5 and in6 have no effect, and it is not known
>> + * what the registers are used for.
>> + */
>> +static bool in_has_low_limit(const struct it87_data *data, int nr)
>> +{
>> +	return !(data->type == it8696 && (nr == 5 || nr == 6));
>> +}
> 
> [Severity: Low]
> Should it87_update_device() also guard its read of IT87_REG_VIN_MIN(i)
> with in_has_low_limit()?
> 
> On IT8696E, it87_update_device() still reads registers 0x3b and 0x3d into
> unused data->in[5][1] and data->in[6][1] slots on every refresh cycle.
> Since the purpose of those registers is unknown, polling them wastes port
> I/O and risks unintended hardware side effects.

Same comment as v2:

I think this is fine as-is. The cached values don't get used anyway, and
I see no reason to complicate the logic further for this.

> [ ... ]
> 
>> @@ -3548,18 +3577,27 @@ static int __init it87_find(int sioaddr, unsigned short *address,
> 
> [ ... ]
> 
>>   static void it87_check_limit_regs(struct it87_data *data)
>>   {
>> -	int i, reg;
>> +	int i, reg, high_max;
>>   
>>   	for (i = 0; i < NUM_VIN_LIMIT; i++) {
>> -		reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
>> -		if (reg == 0xff)
>> -			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
>> +		if (in_has_low_limit(data, i)) {
>> +			reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
>> +			if (reg == 0xff)
>> +				it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
>> +		}
>> +
>> +		high_max = in_high_limit_max(data, i);
>> +		reg = it87_read_value(data, IT87_REG_VIN_MAX(i));
>> +		if (reg > high_max)
>> +			it87_write_value(data, IT87_REG_VIN_MAX(i), high_max);
>>   	}
> 
> [Severity: Low]
> Should this skip reading IT87_REG_VIN_MAX(i) when high_max is 0xff?
> 
> it87_read_value() returns an 8-bit value, so reg > 0xff is never true.
> Every other chip now does 8 extra port I/O reads on probe and resume,
> including on unpopulated channels on chips like IT8603E, only to discard
> the result.  Guarding the read with if (high_max < 0xff) avoids this.

This should be harmless, so I'll leave it as-is, unless there's 
something else that necessitates a v4.

Thanks,
Brian
