Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079675;
	b=rcGzSkIzFs8W3n8kmL5bHaiiPcMW7nfN+W/fDxeoNUk+jq5FwbUGu5P4R61I7evkL9tl
	 bwfVMiA7nCyg8/7aTeFN6oJJpyYh1JYbWjieC7BuHwASDp8cgvGKZqPvwU2GUf9HyKBno
	 Y20CWpN8vZgnC1NZUNx/aacZQD/ifmiU4Zwd0gX1Sd4phUoQjSwRZQW38c+NPheVSb3QO
	 Byu0cAk4GwE/OmpbZ3+rqaJDnwhOwqhhjFZy/mbSXbnvFMdklS2Vp6qF4yZuqFoUG4cxm
	 lLeYXqQ6dH+XfJjm2B+sYEkRuh5xSJ683i175C0Z5FK8WQ55Mmwu+uSwmP5f13PCu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079675;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=AAR5hK6B5EIB15UuDh4hYc03sUAYwY+SjJaw7VHN/Uc=;
	b=qHTePolTszEOCsWMIIhtZIzyYpWyEgTgZARZJDHG8keF/GVLjWqzARh1UW6G/7B9qSh4
	 G41PlM5XCSICRRsDmrNXxRFVE7/fpMFeKJIX1spR4HHq88pcBnZCBP7BUpcCbT4aUYoF8
	 xst9v8j+p8wIYUNLhsu7aV6nsbNiBTHy52G64wi0L7EJms2u0BWPHzm/eTtdt2iHAKD7U
	 q3vXodkiour5jCSFg8MVEAQZtfgHUC8mkwS3/+xuDTnNXsfsOYsONdoGyhx2HaL86HRZP
	 HHymBaMXW8W+MlK7fPkyE1nu/b5R18cA65++0y1unS9NaUUetVn6gR8wka21nVxtq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VmTsJg1Q;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E687606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 23:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E687606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VmTsJg1Q
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3866a784546so15618593eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 15:01:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079674; x=1796684474;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AAR5hK6B5EIB15UuDh4hYc03sUAYwY+SjJaw7VHN/Uc=;
        b=hCzdeZJMTSRskj8wh1DxMcp2GNRlm7HVQzadhavOPBaBcKrLh85SgHeFXaSxJ6KTEn
         JbnEmdQ8mrBMOJIGf9TNQLsGq+BoN3JN9EX5MLdC3aoFeKoGYksYNVDYaNsa8uCsMeIJ
         rLjBvNrao+QZuf2pSWS3j1+QfUE0Xt9EAjeCBsn0vFGKY4CtYJSZS3tFS0DRZIrrA4IZ
         XwQbqkK3uOB9XI3E/fqlhVVqke9BfMUVJHbZ5Wt7cm635OFGA0W5Qq1ARz6RAUxvToGB
         w4m5LYHsenUSkRyWux2BosXCpLrvG/H1gLZRPRxIU5FFrju0lTLQ0HQbNBJ8CCm+R5qa
         b4Pw==
X-Gm-Message-State: APuU4Z81npYdgtlJbu5TjIxozXmUvESkDqf3Zjbdb+arowpq0cHVRM2k
	eloxVtmmnk3m7DvvrbvekBHsib7zLfxF3xi9LnmUUWZsDVVYbJ1vpiONpzGrmiaR2uJlH04khjx
	DvFT/F2uMyqUPF+CDqpUXavfsHGhWCp9Eyhn07g5mzAIze9F3yJy8LQGcdudWOBY2+bX95GimqK
	EqW5DrVsQ1GvHMrbsJeZYIbfGLrPbY4gut8vRItQn/ajPmKwikdGOIFkjXzKSTJgguMyI2FZ5lL
	E4DytYK5mpEZ0e1KRdCTt5PtxT3
X-Gm-Gg: AZFdTZdpmW7yBO9CKdeF/l126xyYQILtg05N8tHgcn2o7A/Tad/2I+ZwSb/vD8DOtIw
	tu3Ou3i1z2y2C7FUhtLsOqGs94NVGxTCPzyCuqoadKlrD3jupOzyfu004whzVpHzcWoKhfuNgrA
	Q7tKeRg2rBA8cp1yqmr6tUkn2T34pCNwpAcpwNpKS4lH9CZQWGspSeFYCCamtXQnn+wDANtqEH8
	0n63nNpQCDrU6wevZ616FtcijjjeIYht0qlrfRZc2dSyaqD9A0OVm4YBiW4DNvG1EDBOXmn+OEn
	sS2LAfxqIJzy5WSRh7lYC6sOqB4jjsGiHeQtqRLDP8eQp+cjwcN9MZLp/soYASoXmutKQhLN3DD
	zpljDzJtcEo+HgUudOHu0jTkufkiejECzaTAtOIuk4kOuoLwQGygIe6c9b5Ndn9CoUIwPgZMLML
	2kuKGxscKNW4W3W0D9KcHfMoOiL77w+utms8nfl4aE0Mw=
X-Received: by 2002:a05:7301:787:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-386c6f9b68cmr19354600eec.16.1796079673677;
        Mon, 30 Nov 2026 15:01:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3856466a037sm5658587eec.1.2026.11.30.15.01.12
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:01:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ece5510b79so7197047e0c.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 15:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796079672; x=1796684472; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAR5hK6B5EIB15UuDh4hYc03sUAYwY+SjJaw7VHN/Uc=;
        b=VmTsJg1QHudyqK87PyyWTkN3wxzGdoJriP2LYjlYs5DsF3u3Dr59CKUo2c6BoztRyu
         Yq8Cd1O61KSaaPc5VhbmyWu9B//MMKsMT/CkJxtqVpoW0uX6WdHJawDi/nKjCqSxixGi
         PNOGmm2NvW5MXiGTxyHp9wRQsWENZnD69p4gY=
X-Received: by 2002:a05:6122:e1aa:b0:5ea:e052:2ef0 with SMTP id 71dfb90a1353d-5ee8af38c92mr22582178e0c.9.1796079671739;
        Mon, 30 Nov 2026 15:01:11 -0800 (PST)
X-Received: by 2002:a05:6122:e1aa:b0:5ea:e052:2ef0 with SMTP id 71dfb90a1353d-5ee8af38c92mr22582048e0c.9.1796079670793;
        Mon, 30 Nov 2026 15:01:10 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796288sm304600666d6.6.2026.11.30.15.01.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:01:09 -0800 (PST)
Message-ID: <d3cdec66-1275-4cac-b494-20186de100cf@broadcom.com>
Date: Mon, 30 Nov 2026 15:01:07 -0800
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
Subject: Re: [PATCH] mtd: nand: spi: fmsh: add FM25S01 support
To: sashiko-reviews@lists.linux.dev, linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
 David Regan <david.regan@broadcom.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Aleksandr Mineev <sanderrrs@gmail.com>, Ziyang Huang <hzyitc@outlook.com>
References: <20261130224944.1690846-1-florian.fainelli@broadcom.com>
 <sashiko-outbox-242151@kernel.org>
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
In-Reply-To: <sashiko-outbox-242151@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/30/26 14:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mtd: spinand: fmsh: fm25s01_ooblayout duplicates
>    fm25g01b_ooblayout
> --
> 
> commit 01eac4352ba75888872f9ede79d4df0245a7723e
> Author: David Regan <david.regan@broadcom.com>
> 
> mtd: nand: spi: fmsh: add FM25S01 support
> 
> This commit adds SPI NAND support for the FudanMicro FM25S01 flash chip,
> including its OOB layout callbacks and device table entry.
> 
>> diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
>> index 6352e9c9e502f..2bf73e6dfb7a6 100644
>> --- a/drivers/mtd/nand/spi/fmsh.c
>> +++ b/drivers/mtd/nand/spi/fmsh.c
>> @@ -112,6 +112,31 @@ static int fm25g01b_ecc_get_status(struct spinand_device *spinand,
>>   	return -EINVAL;
>>   }
>>   
>> +static int fm25s01_ooblayout_ecc(struct mtd_info *mtd, int section,
>> +				 struct mtd_oob_region *region)
>> +{
>> +	if (section)
>> +		return -ERANGE;
>> +
>> +	region->offset = 64;
>> +	region->length = 64;
>> +
>> +	return 0;
>> +}
>> +
>> +static int fm25s01_ooblayout_free(struct mtd_info *mtd, int section,
>> +				  struct mtd_oob_region *region)
>> +{
>> +	if (section)
>> +		return -ERANGE;
>> +
>> +	/* reserve 2 bytes for the BBM */
>> +	region->offset = 2;
>> +	region->length = 62;
>> +
>> +	return 0;
>> +}
>> +
>>   static int fm25s01a_ooblayout_ecc(struct mtd_info *mtd, int section,
>>   				  struct mtd_oob_region *region)
>>   {
>> @@ -185,6 +210,11 @@ static const struct mtd_ooblayout_ops fm25g01b_ooblayout = {
>>   	.free = fm25g01b_ooblayout_free,
>>   };
>>   
>> +static const struct mtd_ooblayout_ops fm25s01_ooblayout = {
>> +	.ecc = fm25s01_ooblayout_ecc,
>> +	.free = fm25s01_ooblayout_free,
>> +};
>> +
>>   static const struct mtd_ooblayout_ops fm25s01a_ooblayout = {
>>   	.ecc = fm25s01a_ooblayout_ecc,
>>   	.free = fm25s01a_ooblayout_free,
>> @@ -216,6 +246,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
>>   		     SPINAND_HAS_QE_BIT,
>>   		     SPINAND_ECCINFO(&fm25g01b_ooblayout,
>>   				     fm25g01b_ecc_get_status)),
>> +	SPINAND_INFO("FM25S01",
>> +		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xa1),
>> +		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
>> +		     NAND_ECCREQ(1, 512),
>> +		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
>> +					      &write_cache_variants,
>> +					      &update_cache_variants),
>> +		     0,
>> +		     SPINAND_ECCINFO(&fm25s01_ooblayout, NULL)),
>>   	SPINAND_INFO("FM25S01A",
>>   		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
>>   		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
> 
> [Severity: Low]
> Can FM25S01 reuse fm25g01b_ooblayout instead of defining
> fm25s01_ooblayout_ecc(), fm25s01_ooblayout_free(), and fm25s01_ooblayout?
> fm25g01b_ooblayout_ecc() and fm25g01b_ooblayout_free() in this file
> already implement the same 64/64 OOB split with 2 bytes reserved for the
> BBM, and FM25G02B already shares fm25g01b_ooblayout.
> 
> Also, the commit message describes FM25S01 as a lower-density sibling of
> FM25S01A with the same memory geometry, whereas both parts have the same
> 1 Gbit (128 MiB) main array capacity and FM25S01 has a larger 128-byte OOB
> size per page in NAND_MEMORG than FM25S01A's 64 bytes.
> 

Both points are valid and will be addressed in the next revision:

- FM25S01 now uses fm25g01b_ooblayout directly. The 64/64 OOB split with 
2 bytes reserved for the BBM is identical, so the new 
fm25s01_ooblayout_ecc(), fm25s01_ooblayout_free() and fm25s01_ooblayout 
definitions are dropped.

- The commit message no longer describes FM25S01 as a "lower-density" 
sibling with the "same memory geometry". It now says the array 
organization (1 Gbit), cache variants and ECC requirement match 
FM25S01A, that the OOB is 128 bytes per page instead of 64, and that the 
ECC layout is the same as FM25G01B.
-- 
Florian
