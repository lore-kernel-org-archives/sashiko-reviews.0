Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330572;
	b=1ny9dhc3m6tc9jc55LXj0wjlnJKWxU9m4R7Vw9hVRC9ZNbRQ14h4XrggYVfcPipFLAlc
	 sgf9gnRqzX+DCNeQk9h6niYEkvfJu9cuaQ5kGMcxPZWOJrfPorvaOx/fxR3GkyPNCiXc8
	 G9lB9mJ35GsQWvVbUjpIWgk5NsgHutMSCN7OkPXN24SWbsQlRXGGBEKthrtkBzeHupJq8
	 eTfBo9LcWwUx3Cg2y1sI3AtOSIRzZuo2yfu/XzTz+P4lbV/4Tc+o7YVnAdA2HYhGkyUJn
	 ivDq/hgALqNdsivtvem0W11o0ztf1s5J3j8raokeaLfw32KMoQcSOmALppvohQmZW1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
	b=qICJdjx2+9rvYtjM3WF68Zim9ILgCP0lQf+C/mCXVfGXG1nLxr9giL2145/txS1VYCqh
	 OoIhAW6cfUEPTnkzkw2AASeZOyXxe52dWa0T43Yr+JPvmsF6AM/KZNJMqKUjA+WTKAonL
	 StMsuo4f+14Xy5xy6YtyHC5S+CWoLg1Tz4oiBOVd93RPCPgPSfQRB7g2Hd4+6UeuLbR6x
	 tN8gKkbMEfkqCpV3IVOXRkgKgLHe6PedhfzBCw+EbZ6+hFulTlgRV6SBh/P1gBLZB1U0/
	 0WBAdQD3wQYZerBBWivJiMyJyBW53uR6uRwLXV9jUS2DO8o3agsFNjFYOE4a3sLqv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Udfxcc2n;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D25606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D25606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Udfxcc2n
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso5659705e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797330569; x=1797935369; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
        b=Udfxcc2n/0eh1qC055B7S58yrZ1MVQm4gyCKaFLtHfPsiFtS3DhAPJw7ALIvG6ViFi
         uw8i/CbFYcmE82c4otfilbV49ejq2w1WpIeSGGbiDkK9ns14l5nY8Lw0DBSxQJZcPXrg
         AJIsH5YTQWY/tkcl19sKfd905TPJ/+D9E6V+aVGDNaIc7o6MYFkn4QuBlaWiHINezkOp
         GUOScOFY9BKTs9G2xRIkAy7BdESKCy07b8V/dNwx25BO3R1G44Q2nWea8UNeF1YcEQ82
         22n1qjfmZQmCIDjPZsJUNIUexeEO3Vf9S2oMmA6dgLRFvCcfDklOUdMnRdJj5SoT4Ibc
         uEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330569; x=1797935369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
        b=Klvb21LRfxCZe9dfh43CChazBOrh+lfZ8rKM/s1N6Nb+6UjzZL/LwKb1qtUwE5ER0l
         yIWw60P02gomkGNz6R0CopOK8kMERr04rlajOnYZZPnjhpR7tiZxlWluO+VONzgR4SlC
         EmESs0+RMF6NWFC9bT8cWMhvvE3/YMWMwLquvhI7rispnQV9l/DLgiSx3jR3yW79EuUk
         7W+EnDKkDZurZ22hUIPEiaQyCPxCcsuVD7hseFekGel3lAjWASFl3GB7R2hgymZyUBb0
         GFhZjYbt4QhW2mmZdMCLaOGAIVgRf0YtfIM06rlrIY+wiepza2xvlPOrF9vFwHPhnEAU
         m3Gw==
X-Forwarded-Encrypted: i=1; AL+hErE+2Fb4n8BhM9hpAWjLnJ1FCKGPpwFYXYRx3LVgK9QurOm9mdoTgn8Lu9A6yIKV8aFuuW4v4QRBJCWrzkGsVTU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8/+XSlVxXu/lR1TrGmTS7pQ+IFv/A7nFk0MWCkeOMewt04/lKM
	y1+GE+JBENjf3i7Sz1inOceW3rHCKOf3wY63vyjiSDBc6dN214odsbBu7YZWOxwuKWo=
X-Gm-Gg: AZFdTZdGSabo8QgLaE3SlJtqPLjrtpUqIcov8oY6JjAH6mAz680UQfob4uElUl+I1iL
	hE6lM1w7888fZ2vcXdK3yoKi/X13x7JN4M1C+02d0KKheksglbiapPUD8bNZdwN8eGhqa4Uo0cL
	pbkPDPJqohMLKgiWwtoDKhOume6bDfYD9yEnquRmYq4m2DKaCTvGQaPl9xPbbOEYLbYP0I1qdT6
	zmx6XGdynK4SW/yv24OOjS1yIpugvMmZtfZGfUQphH6pA/0pD7sxkFVxR21n73RYk7mE/KJ13+p
	em+3WwSDYKUs86f6ACfczyFLfl2KMv+EN8WCBecu9bUXrOjswjUzBKerSYTG3tJpgxKfY40Tm0+
	/2gihd5jDi6Q7h/5U7xTWhgua1ObpO0mJkahyDA5TIiiO9Y1TeuIrIkf9vDPDaufPRhjiJLaOQR
	j1Z4VJwj+67z+KUqHYz4YzZPow9Gxt5BG3O4A5l3XPEIkS7ypJUTb1PoTv7hcRUgllzOrXVdlat
	rfxbZ6bpyWYAioUsMO6Qwh3ebnkY487rbiS439fnQ8RvRCqm5s+tH4j8cJ5RyTgeAg2YpaW8VGI
	JnMquwraeAXbNxlWB8IIphOjjDcjzO2dwn0DFI4mLGG7FPUvXeW3S09RBaSck8jSyWYfJxEB+EB
	6JIJcaD61fNsMUAncLOHYtBLnSlqwpqrCMXYf0W3I4ASk2OGysjdU5g5oe5bPJEWcu0EqfctHJU
	ASR+6AUdY0
X-Received: by 2002:a05:600c:620e:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd8c2ef6b1mr29102525e9.23.1797330569274;
        Tue, 15 Dec 2026 02:29:29 -0800 (PST)
Received: from ?IPV6:2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c? (2a02-842a-aa82-f701-d0cf-8b55-c45a-2d6c.rev.sfr.net. [2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm38629615e9.4.2026.12.15.02.29.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:29:28 -0800 (PST)
Message-ID: <d09728c0-1e92-4047-90a3-a9a61ed64dad@baylibre.com>
Date: Tue, 15 Dec 2026 11:29:26 +0100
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
Subject: Re: [PATCH 09/10] hwmon: (pmbus/lm25066) Export LM5066Hx config and
 actions to debugfs
To: Guenter Roeck <linux@roeck-us.net>, sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268780@kernel.org>
 <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 19:00, Guenter Roeck wrote:
> On 12/14/26 06:53, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] hwmon: pmbus: stale coefficients and limit cache after
>>    lm5066h debugfs writes
>> - [Medium] hwmon: pmbus: writable pmbus_addr debugfs file mutates slave
>>    address
>> -- 
>>
>> commit 717936bddfc50ce3872c5a59959becf7b1ba0f92
>> Author: Julien Panis (TI) <jpanis@baylibre.com>
>>
>> hwmon: (pmbus/lm25066) Export LM5066Hx config and actions to debugfs
>>
>> This commit exports LM5066Hx manufacturer-specific configuration
>> registers, send-byte action commands, and black box block reads through
>> debugfs.
>>
>>> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
>>> index 1100d30fdcea0..59bcc9b4f2561 100644
>>> --- a/drivers/hwmon/pmbus/lm25066.c
>>> +++ b/drivers/hwmon/pmbus/lm25066.c
>>
>> [ ... ]
>>
>>> +static int lm5066h_debugfs_set_byte(void *data, u64 val)
>>> +{
>>> +    struct lm5066h_debugfs_entry *entry = data;
>>> +
>>> +    if (val > U8_MAX)
>>> +        return -EINVAL;
>>> +
>>> +    guard(pmbus_lock)(entry->client);
>>> +
>>> +    return pmbus_write_byte_data(entry->client, 0, entry->reg, val);
>>> +}
>>
>> [ ... ]
>>
>>> +/* Writing any value to an action attribute executes the command */
>>> +static int lm5066h_debugfs_exec(void *data, u64 val)
>>> +{
>>> +    struct lm5066h_debugfs_entry *entry = data;
>>> +
>>> +    guard(pmbus_lock)(entry->client);
>>> +
>>> +    return pmbus_write_byte(entry->client, 0, entry->reg);
>>> +}
>>
>> [Severity: Medium]
>> Can writing device_setup1, device_setup2, or adc_config_2, or triggering
>> restore_factory_defaults or restore_user_all, leave the driver's scaling
>> coefficients and limit cache out of sync with the chip?
>>
>> lm5066h_setup() computes the shunt-scaled direct-format current and power
>> coefficients in data->info once at probe time from those three registers.
>> Changing them via debugfs without refreshing data->info mis-scales hwmon
>> current and power reads by up to 10x and writes wrong limit thresholds.
>>
>> In addition, restore_factory_defaults and restore_user_all do not call
>> pmbus_clear_cache(), so pmbus_core keeps returning stale cached limit
>> values until they are rewritten.
>>
>> [ ... ]
>>
>>> + LM5066H_DEBUGFS_RW_BYTE("pmbus_addr", LM5066H_PMBUS_ADDR),
>>
>> [Severity: Medium]
>> Should pmbus_addr be read-only (LM5066H_DEBUGFS_RO_BYTE) instead of
>> writable?
>>
>> Writing to LM5066H_PMBUS_ADDR changes the chip's target address without
>> updating client->addr or coordinating with i2c-core, which breaks
>> subsequent driver transfers to the stale address and can collide with
>> another device on the bus.
>>
> I don't see the value of this attribute in the first place. The device
> I2C address seems obvious.
>
> Guenter

I agree.
This PMBUS_ADDR is writable through smbus and can be configured
when ADDR0/1/2 pins are open. But, as mentioned by the bot, this
generates inconsistency and potential issues that are not worth it.
This will be removed in v2 then (the address can still be configured
by hard-wiring ADDR0/1/2 pins).

Julien
