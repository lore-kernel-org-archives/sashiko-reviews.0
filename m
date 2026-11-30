Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079249;
	b=CrfUFerFdGwSg+ZkP1Lk2kFVcXTcSvHiwscG5Jb/JoNk/kKouLFkBEpW6MFDRdvJRuav
	 xBHW66RV6m0Tml1NOf+bvvTC0pOWrjgErYN+HNYyoVrVHoAf7fFjtb5ST1p+Qfxey5f2J
	 9+dFJxeGqbVhJvsIEULsY17YIaJhD5si/0c05duUii+195P7eyieQcTwsvteot03mNLSv
	 jY1PL59bxjTDEA+BZYWcFs25sr5AHPtxojYGYCl8Rr/hvCG3fdf3SD/vQwxPBvpHh3cuI
	 TqJ2/d05iZxYWjbABJBaBqaaKhvWS9O87JBJ+leBd0AVPzEpPWd/+gpRX7QBDO/6Qpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079249;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=g6GqYDaE6RO/skwrV8xvs8LxGE6HUx5y+EpCUpdZ+hI=;
	b=2A+IXAWE0nC4DvbjSpE68MWuxLBYbhS8Vaj/KzInOR/Xzn1tnd+bTmGbtS4q42ow9SAi
	 BGuQcEqN9VxW1R8pkT6YcAoVUnVvA+Ah+9oIWIGeL/nAohnQpcvykQj072lRvS7FzZh+C
	 ucCOnoQj9GvNqf+FiRlQ+xDIn0L0CjIobEtO7qV41+mZI3EgTUC3zz2dizPLbjZOl7+By
	 JE8lTZykg4mMnkauIB1fkaP7ooHBvmp60L8zAxe3glx/iJdWrUGujCJXy72Thzt0eNevS
	 LMRdvU5aP53YoSOZI3SiGncGSQUX/kf3RgS8LJwjFn6JflMTtzfihX7V5EiRnUK+IKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FVcm5laK;
	arc=none smtp.remote-ip=74.125.82.97
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com [74.125.82.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1087A606A32C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 22:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1087A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FVcm5laK
Received: by mail-dl1-f97.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3332458c88.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 14:54:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079248; x=1796684048;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=g6GqYDaE6RO/skwrV8xvs8LxGE6HUx5y+EpCUpdZ+hI=;
        b=a8SmQA2UaKz3Cwl2dULczLdPZIvSnvaZBb97DWfnuBayEE85mjImtp2jMxXiaskdVw
         8DA+OR3QKu6DzV0tbsUa3gDxDN0BpzBH2LDFfJBq+9YvuoxPQlnu6nwJixv81IkYuC4k
         V4SqO3sguv6mNGsxg5d5ZWNYmWIJUtZRAhOnjdy5qlyLlp4ORfKmnSojfgOt6GmOjXmm
         OLXUJCOhn//cVVXzucA5bWod7uaUEnEvR+wObhJGiHIcqb677L07EOVusSLV3DgwTW8f
         LbjYEPNWfE++J9+4/PBF6A39C9+DCH4caj3yb80CuauA0JRo59rhUOTGPP/ibsS84aoA
         N2IA==
X-Gm-Message-State: APuU4Z/c94KNzD6RwBIEm0OBUEmmNA33iXxf5o5yhkmgKWTymLeCpDqF
	Yr0F/CHoavJXRYJsLpyiXxpUsRN+Qvc/ceGE4kEVnUnuzxw1469Ky6EV0QNv88UD4U5TA1fY6m3
	bMykf4idc9KLT/BZLDKYk04DtzYTRI4sIC3MLhH2D3AdYR8o0TRRKHAiUOVLpFwjW7lhevAtbib
	IhshhwXe1aomd1Umy2NlOKYTuatmEe10ciCxtk3tuBxociSvf6pCFRg5+rI3v0OKq/SoIya0f0Z
	p9FLs4Jf3BUB+9Q9KTgmwL41O6u
X-Gm-Gg: AZFdTZezg5VvPhMUjkjoR6XHxBNYFVdmc177n7GFv2ESoGqmgeDMDNfn5z4NM5vm1Hk
	41FEBDBQbSAuawzWrFylY4bK5ZfV4Uq7tsegaFk/Mx4x8i1NNqc9fb8qTe0yr+NdfhJ+UNcpkYG
	9v+lE9JYmx/GEuTX9vpXGrPJbJG77IS/6fEvtQd5UjYGdBl3RTT37wlqtsOfbK7YCzGnSuFyMJ0
	yiCnEpsovTfl9JwO9OMcZHeN1ndiRtU30fJ1Mto/jjGjn0+qHaImLjJk67kVHaM1OmQz8/Y7fuw
	cS7Oc2LbOix6PObPc17bkjZwupsiO7j5UuG9pfsMSzxXs3TcBypb3+AGYypPdHv7D2J6kHRQ0kK
	MJi0/V8OB93EW6WE25LmN22LSGne2eChPEnL+1hB3UitSpbMRi8d8o5QWRCkSpEIJWlsyGnjjAR
	+AhKBUCd5sSua/LlpoBN4TQZbd5rW6iTKVkMHksRi9
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id a92af1059eb24-1b556894b6emr37369682c88.14.1796079247788;
        Mon, 30 Nov 2026 14:54:07 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386d2f538besm3194439eec.14.2026.11.30.14.54.07
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:54:07 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cc3c32e15so129321601cf.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 14:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796079246; x=1796684046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g6GqYDaE6RO/skwrV8xvs8LxGE6HUx5y+EpCUpdZ+hI=;
        b=FVcm5laKAyrLM10FK2+E78jVs462m73exxkNgWV4hbvP/9sUB7QldNRHmwKKzZJYqA
         JrvVJgrdmhFCWUh2/IcHGsnRySeUXA5UyPszGZTFwjeuXeJ6zFTZX6uJUeOEpy/djNcP
         tsUeNCrVoHjP2gjkXdQOPAp2ws2fhZTxBPlLU=
X-Received: by 2002:ac8:5753:0:b0:533:2ef6:d981 with SMTP id d75a77b69052e-55d769ea762mr713516241cf.31.1796079246163;
        Mon, 30 Nov 2026 14:54:06 -0800 (PST)
X-Received: by 2002:ac8:5753:0:b0:533:2ef6:d981 with SMTP id d75a77b69052e-55d769ea762mr713515601cf.31.1796079245525;
        Mon, 30 Nov 2026 14:54:05 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0827sm307159896d6.8.2026.11.30.14.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:54:05 -0800 (PST)
Message-ID: <92df1cda-a63c-41d2-b98a-a6b2ee170fc1@broadcom.com>
Date: Mon, 30 Nov 2026 14:54:03 -0800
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
Subject: Re: [PATCH 2/2] hwmon: ina2xx: add support for TI INA236 power
 monitor
To: sashiko-reviews@lists.linux.dev
Cc: "open list:HARDWARE MONITORING" <linux-hwmon@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
 <20261130223310.2979752-3-florian.fainelli@broadcom.com>
 <sashiko-outbox-242124@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <sashiko-outbox-242124@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/30/26 14:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] hwmon: ina2xx: redundant ina236 enum and duplicate ina2xx_config
>    entry
> - [Low] hwmon: ina2xx: missing INA236 in Documentation/hwmon/ina2xx.rst
>    and Kconfig
> --
> 
> commit 351424d3ad21da9a6be43b706bb618d413e818b0
> Author: Yuval Raviv <yuval.raviv@broadcom.com>
> 
> hwmon: ina2xx: add support for TI INA236 power monitor
> 
> This commit adds support for the Texas Instruments INA236 power monitor to
> the ina2xx driver by adding an enum value, configuration table entry, and
> I2C and OF match table entries.
> 
>> diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
>> index 19b35f3bf3a3c..3cacf07f805d5 100644
>> --- a/drivers/hwmon/ina2xx.c
>> +++ b/drivers/hwmon/ina2xx.c
>> @@ -126,6 +126,7 @@ enum ina2xx_ids {
>>   	ina226,
>>   	ina232,
>>   	ina234,
>> +	ina236,
>>   	ina260,
>>   	sy24655
>>   };
>> @@ -225,6 +226,21 @@ static const struct ina2xx_config ina2xx_config[] = {
>>   		.current_shift = 0,
>>   		.has_update_interval = true,
>>   	},
>> +	[ina236] = {
>> +		/* same electrical characteristics as ina232 */
>> +		.config_default = INA226_CONFIG_DEFAULT,
>> +		.calibration_value = 2048,
>> +		.shunt_div = 400,
>> +		.shunt_voltage_shift = 0,
>> +		.bus_voltage_shift = 0,
>> +		.bus_voltage_lsb = 1600,
>> +		.power_lsb_factor = 32,
>> +		.has_alerts = true,
>> +		.has_ishunt = false,
>> +		.has_power_average = false,
>> +		.current_shift = 0,
>> +		.has_update_interval = true,
>> +	},
>>   	[ina260] = {
>>   		.config_default = INA260_CONFIG_DEFAULT,
>>   		.shunt_div = 400,
> 
> [Severity: Low]
> Since INA236 uses the exact same configuration as INA232 and no code path
> in the driver distinguishes between them, could the ina236 entries in
> ina2xx_id[] and ina2xx_of_match[] point directly to ina232 instead of
> adding a separate enum value and duplicating ina2xx_config[ina232]?  Other
> compatible chips in this driver (ina220 using ina219, and ina230/ina231
> using ina226) share the existing enum ID directly.

Yes, will do.

> 
>> @@ -1140,6 +1156,7 @@ static const struct i2c_device_id ina2xx_id[] = {
>>   	{ .name = "ina231", .driver_data = ina226 },
>>   	{ .name = "ina232", .driver_data = ina232 },
>>   	{ .name = "ina234", .driver_data = ina234 },
>> +	{ .name = "ina236", .driver_data = ina236 },
>>   	{ .name = "ina260", .driver_data = ina260 },
>>   	{ .name = "sy24655", .driver_data = sy24655 },
>>   	{ }
> 
> [Severity: Low]
> Should Documentation/hwmon/ina2xx.rst and the SENSORS_INA2XX help text in
> drivers/hwmon/Kconfig also be updated to list INA236 among the supported
> chips, per Documentation/hwmon/submitting-patches.rst?

Yes both ina2xx.rst and Kconfig should be amended to include support for 
the INA236. In fact, INA232 is not documented consistently everywhere so 
I will start with a patch adding the missing entry and then add INA236 
on top.
-- 
Florian
