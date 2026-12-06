Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547117;
	b=z7WBKU/sCrp0q+Yia39tFP1XqTDKbOAQKS+SGE9Z0Ihhfwg9xCxuYd/VVm4qgJCdCIeX
	 8dEZVc5LnUqoGsIK47kJrljS7WrVSDoRh7eFtvbYK2WKqd7Q5n++C5bF6A8tdF2A1obig
	 skwfhJMHvvq+t9NU3BlK2t46EygGxpWn5VSG4hAp/bw6uC82HVtySnEujZns0hiedjgD2
	 eQ+JuRhgJyazrjsizX+XDNuBJ/PmM+nQkheA06g5yWOXiRwA8VrXWkYxPyzCAoxCFcR3m
	 vGHwGu7NkSGRCMro24H2Mpi6qWriYdHa/lcWrqetW4FgnQcoWee2Ftap+OzFxbRWNaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547117;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gKnF2j0IEqeJ5+ZATL7wuC8I08qQwsbyRbIKclr+rqc=;
	b=O2AHCc1IKDtvkngJXFez6dgRONSKPoFzpNvYDa+ZfVRU3HcnvsC/kLgK3zSSmhK7X/2W
	 YIP1jv13Fy8lL8PflafXfCmA7PVxShAWdz016/0MibRfz6pn0CQxFS3Zbk7Y396GEVwlc
	 7K9rGUN4FguQC2Z6tihiAlh/B8bgE4q9dchAwW7sDEMqODy09MxX09l/HKunybaJRh+QL
	 rZ61vLblu3A8ParIh6JziyNd8gECfevB1PN+zlH6UFqrUaPgihX/4miDxVJKit4euwOZ4
	 5unnR5xnxySETtQ3QitiXaYGViKotNDSjwCcNJPeF9B5slcvig3K9qIoM9cIwTTFBTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ALHdtdtV;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B08606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ALHdtdtV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796547111; bh=gKnF2j0IEqeJ5+ZATL7wuC8I08qQwsbyRbIKclr+rqc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ALHdtdtVbOYscggWcqIt+FJc0Rnl9zBlVoz4jDfT0PohzTZRGNdAj+hCb+/U6jNzp
	 jgqVVIQ147AIQDw8iFzzL7UjEx3gfa13eALybjs4cNIfTpcyj5X4Tscnkeqg3UewpP
	 RnkMVheLDL3TNarZYMRvwzCqy+acWUDOSIHOiR8E=
Received: from [192.168.4.118] ([180.173.165.54])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id CF03103F; Sun, 06 Dec 2026 16:51:48 +0800
X-QQ-mid: xmsmtpt1796547108tm5pgkr1s
Message-ID: <tencent_D536C04255D259D70B86D4FEE9E8579FB407@qq.com>
X-QQ-XMAILINFO: ODafEzNm5ExjLLzmdmgd7fACFS36m9ynyWHNsGyMS3O5eRUZnqk5atf7Cq/fba
	 DHpV5WOC/3BO1u5oq6wfrBZDC/Zy48fVeFtTuG66AbpE2+uIuJssfuIoDPeTU6THSbNAbWK92uqB
	 7EWv80DshYaxcUvYQ2qGdCDbpCIf4Y8NYG4rr7ITlMURqHPMTCR939Jc7i/LGYXGHhNF0Ul2SRJM
	 yfoMzQhovrc+L879ec4B+k+1+eD5Jd/7oDvLZWhNWdNce40YYise0PMWNRguUmCvGHhuuAkOodXs
	 b6g0iVxbsImIQNZcpZebVIs4Qqtw3IpiL7Qun6MWmjMp0mDD9PwNA7XT8iPFBEbLp+mGzonRIjZD
	 xGDKj6GjdPTqIdDKkBHEpmelr3CG+hUzhY2pV1SopxpY8vEt3mzI1wLJhMtMhzW+WjIaQDvlvnX1
	 KJTJCm3MDSO/RTXnZxG4NhOfGo3aYds9Tg7J9RO3Uq3s3nwtDyneYRyEbD91H3KSsDJsyH24jQhI
	 Hu2R97GOJK/T6Ocr4OH5gJl66GOTs37IJK1AupyK/Fg8+9KAv88izWfcpWINZDA8+EYoMOM4i/In
	 3wJNfHXcVDpa5gKzgESzltWuimSzy9TBJS3NA7qo18HAK+SoLDrJvHKZHxLXJQOt6d2lOJ/OqsHY
	 SC4KR7+nteDcjwVxLjLjKHESNud+9hXTMQHRIXZDuLbDC5m7PzvKPt4j1UFtOH7umGpKhDjzMoZl
	 mEMsgr5oX55H9KJk7WTFx4cKf3aO06qR06GocBrrzfw7Ll9apYcjSKaQrUOQlRCepGF8XY2CQWoA
	 zx7MlRhdcKwgyU4ERD8oFIj22JHqFfhh+mEUXQetWAtBSTy0bZGfkvID7f/vW8JMR8xasaBRYUAt
	 kkEFf4jzxBhGTGAYkMWwUiddRJlWpqrU6Ci8RWVpxMDi9ub9tXhUKrqy8Dartvua0jyEq6U0y2hF
	 sQRftptYeA1ORWL/DCVu9QpEM0YovJwxBZOw2bCEsMKdQ5aBtJQbnJa6Aq73CqdgaOlvHvFSHPx2
	 h1eXcr+rl2eqwBC6vhH+18LUrdPhlg+NOgxoyr6Igv78Tf29ZqUrpwFUnS7CDFes8gu73nLg==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-OQ-MSGID: <b04e751b-49a1-4cf8-9de5-3591aa399fbd@qq.com>
Date: Sun, 6 Dec 2026 16:51:48 +0800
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
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: sashiko-reviews@lists.linux.dev, Miquel Raynal
 <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra
 <vigneshr@ti.com>, Daniel Palmer <daniel@0x0f.com>
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
 <sashiko-outbox-252051@kernel.org>
Content-Language: en-US
From: Pengji Li <wjjsn@qq.com>
In-Reply-To: <sashiko-outbox-252051@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/2026 10:13 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> [Severity: Medium]
> Should fs35nd01g_read_cache_variants include
> SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0) before
> SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP?
> 
> Unlike read_cache_variants in this file and the other SPI-NAND drivers,
> omitting opcode 0x0b forces 1-bit SPI buses to select opcode 0x03 in
> spinand_select_op_variant().
> 
> On controllers such as spi-qpic-snand, qcom_spi_supports_op() accepts
> 0x03 during probe, but qcom_spi_read_page() -> qcom_spi_cmd_mapping()
> only maps 0x0b for 1-bit cache reads and fails page reads with
> -EOPNOTSUPP.
> 

Thanks,I will fix this in v2.

Regards,
Pengji Li


