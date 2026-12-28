Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449045;
	b=3eNx+tEPWDY7Zpc68nxR3EUB2nXzZHqDHQvUOzWuh/dgwkhs2P5b424Jwr8SygIqqllK
	 p/PIJ/onuxbs0O/BWrkS22M2RSdFNfcK7712VKHbaW58yK+a8psWEK4+zv740USE42ttY
	 KfoEuuJ/3W9UW85OFm340ZCGh6uRSv8Ra+tuC/Dyv7SpuuR4MQcUp7iRf+5JOhI6Pzq9U
	 8M0OlJizyRBgiYdayYeO5iB2UxPsxk4iT1UAgeOPfb220iOqIiHpLM74y3BXd7hjBcOWj
	 ykhfDpTLxbUM9bDTH+KkvgZ16HRKXX4hko54a10m+bxkOvLY7NGslDvx/RiyVcNe2pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449045;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=T12aOEMuRk9vfyyZPLJT67BE0CcBq4UThqUYKldiSvo=;
	b=YvDrGs32xxxyplNsYxQACtogUooEQFZSiyxuAniI4rpeFeXziOGBqIc2eZYNzByplBx0
	 mwyNAa9Skp0S5e6zBKuXsM7JSOMogqPDOhzySXIupZ4fk9qImdp2xY6kQpfWRQlI/+Kwo
	 /24tmw2lUut2po7dc6zegsT9rO6krYjKWVL1tQMTACxBRo/SbT+cMp0DxGSGSGFXc6nNj
	 pV8XxTj//OWogRjtQ1pFWrkLynRbgDqS1GowZkIN+pa3zD1kzL0HFl/HADMAdN+GgkZHK
	 jnI71kt4NIOCDZpm/9yQSJHCcFgbHa0aosSykuZIGwgyDeJA4EYMXc0hB1+Iph7wYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=u9diEmhv;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=PUgZj4wJ;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3720606A686
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 09:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3720606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=u9diEmhv;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=PUgZj4wJ
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1798449026; bh=T12aOEMuRk9vfyyZPLJT67B
	E0CcBq4UThqUYKldiSvo=; b=u9diEmhvxkgTBztWt2Rt1Uu6Twmmw4H5fIaS04c+ExZau6MQJX
	RAlQaOtM+dOGaqNqEGqAtO7P2YEuGeSkGvCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1798449026; bh=T12aOEMuRk9vfyyZPLJT67B
	E0CcBq4UThqUYKldiSvo=; b=PUgZj4wJcf2iakDxWXOu5JpUz/2rrAnT7TqIV7pzA6vu0Xrf0/
	inqjU40NBVMN8NDQioTD+fZ6U+ifMQv6IAhYCR/aBY6GRZoQHn9bPpnUVZMVf3OBoUhnyh+HzlP
	g6FUcJldj8OPQVrMk4ij5X41zvEB+1lLh8WNRx4qF5LSAYz2BCNwmZw8QG/djEgYeVYuBn83glk
	NRXjiUuBcoFA7mg73C+am/Npm/d31jfK/xR6NbFN17ogsRKEQ2AgwFb4L6ofWDx1WWHWyX9VvCL
	KD7H1ewuZROTI6v2AhqkAO7buyyo5vL4jtK0LA1YQQ6P4Bmz6eOshtee4twZGkM2qMw==;
Message-Instance: m=1; h=sha256:BfnymhNtWVdoLYxaW4aVcN26r/Y2MBQjxMKBgDup
	n7s=:aEFtV0fonJToP4KQ0NzP1jN2E1DOkK29MMtTOKL2LOc=;
DKIM2-Signature: i=1; m=1; t=1798449026; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+,PGxp
	bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:10Hhs+rlnzuybUIA4ET22QMKDQHXa9rWt9ipPO8XG3QHitSXU+XihE98b5cK
	cokMMGCplqesa26pf1GfcFBVBQ==|v2-mldsa44-20261206:mldsa44:tdqfEJOoQEPE4s9v
	N/D5SkmZHdKmBKrNtRWmobCo0ez+1syLzYmLAISm0JFABIZpbtr7llidejk27XHfuMFhDsya
	btJfMXHfXMxAktvG0ooQSNwlHCOSvvto279coOf1dTLv0RVXM7CHvJBXD/f438pQ6VM0DFfa
	58TLRb4WdTsEOlwd2A5szGjqVMAQ5AbWo5huMe16bwtnhB02ZbOxBjudOc/POwpmkQ1jukM0
	fEdtKIT65BviWGANMetQXdh6ZOux7UVFyjtktw79yp5A03/kd8PGblKoEkvAB/rU7cE6z+ut
	4z+Efg31mNK/Vq4l/F6hue0nGk/ogh9L79hsIbxKKF16jv1AkRZNvQi2XltwzJ/qCzifBdrO
	AhEx7Wc1n2lQgoYeypHM5EoHauRPmTX40+oDbOtv4i773UjgxY0mR1aQHK9km8iLxu8h7WKu
	78bg5DUZiTDR3UfYes/1/Co5n8t7S2kHGtU7gQ2eY1tjbbeI3C8X7xru8das8g2nVCEsWwQQ
	iFpZzW3bHInAISXPgRUhEI8VJWO5MIIQJLlvYHhFsdAYCsyUHJPodCG2ApSyGF5Ut5OU2jnI
	aJy6FVGuSSLYHubIgpJTMyoGWUG5RN8+56n+aih5Sya1wo4Sot7G4U9affjXFeFGFH9XPPqR
	1yoIhaPYEN0PxwsG7x0r4c7HclrPmP8ICDooS1ZXwVGIHgmMIM8oL2kESaLNst7+QvE3qlpK
	gJ9RyRUJrRerRcZdbLClLEiTAyiy+KrIy2zQW7QFOt58B7Hain9jPDob6KfgghKXnSeg9LCQ
	BSztcBjVeZDUl01usWIR9+MUt/tEEK2ZVxXVeyxh7lbv8BClFfW0LGxN5bcN4iKh5tjJA24A
	9KMpPTfITiEjaWlQV2qf6aHqhJiwtPUNp7QmfdDXHF8hRSGafZ4dIHALD3/IOIlg2vFC43wW
	c0MUUIumZpCYRtfjqifL2SYDyB4yoD+wRj7MY0lTYG/M46jCk6ja2XZveqQDo8ImCjOqx58V
	jDPj78bNGwmtJbB4FFvFflaGAodEKFD/+GlSVjCKYB+OApnVj2ElSREuY2reGLBCWVg+00HI
	CfNRFnIWPhbbRiZG7w1+nphlRtfJQDXVIgNLC0i9y6wNwmZxG0g97ROoO9d9sl0qFCx4qHQq
	qnkcEYSofKe0Ep1spKbf8XBBoJJ6u3+AkrEC7PGlYFORGB8JLLJ0UFj40WyWk/1jNeUeYsu2
	GHqnnbklo1598I01spbr6lBMVnzQGJfGQNg7Sc7uUtEzsVOVTjsVP3MDA0iXSHYLlZQH8NeO
	G2w1k12YvQpuVBUMuLt/TYRU5crDVGToS0Y5xLG6r7Am1kx6olZgUOorDc56bgG7zqno7pJq
	xOpBM3riynnBbXFeJJ3lXzoQBh2cIbQvj/wH+VmLKNZyXQAh0c3OEJeooyFePW2QYnFO2+C1
	KntWTyKa9XDcuFC/VcqscHuO1i1/sSHPUZYiQiHMqPBP0WhheTEteu7rysLT1xDWpABI+2lI
	KkuTb8sQPNJd1lCRrb8xwV/ehAwqI6nVVNN7ntyqVxqy881kdu6dooQ0tCrSIt7HtFe6kIfU
	TpkizGZ8R2htuju7r9mCmWn7thNf+5+WuNDcmSaWOaAcPbfqb/CvwmRCvdLTcI2M4yzkugbX
	aT0HXNtUGlhp8a+rSSNZ1DTr30s/rBEzYYvaeCzEy4pi7rW2g0PGEqJpHlR4HMftf+3cbNOk
	vsJqt/B/dXx/m3D1mc5ab9ZGpmDCgi/DLgsJIpKftuMK5DrDdYzqcsCrv5Qu6Mw0lYZKF4IV
	xuk/kE1NOakUHg0l9yafBDO/Dpicn7KElRoD12PzjIx/veWIwaOWL6osw2InnxxtyWZODZnL
	AZy9uulXgHezG9drjmjuKaYehYpe/+53DcxH4ClLGzNCldJGaxCA5brN4CTuB43zTd7jcMEJ
	8PiG+Hyk0MmeP0boUBPdZI4FlOoxY4zt9EC0bOLwOs+ESCiG89Vt4vQjQyV/iv9tP7gkm1W0
	93INELXhGKKrWMasYr494qAOkuO2FrRLVLcK0GTJI+VFLhrO8KSglmWjcQDJhS3tIy7URTEN
	/FJNoQePAgmlyHYr0xayIXZ9VifEmvnVE2Nqu5r0qiiMOYkdBA6H1LIdRjMacA7WIQmsccKw
	mO3tqcaK/eegt23q8XWVkD3/E99sF/Rrw1Uc/MF00+36Aa3B63AHRY6tbBg3GhQfHkiysDX6
	5pEoLqEgl07oLwyO+efqd/MlGHEnJU6k1hIkOAFrBOKDfrkRVZOeiMxw/ZMV/DeQgyrJBd8g
	BsGLNvYpfgH8gZiykLs54R7cvofBDO7A0BkEmG8WS118q6t59JR55AgrmIYfDrpy00KchA3y
	mrotLBHcSyKWfD4AnbiAs9YzMGUXS22A8sObr+HlpjXFoLolfLq/WPct57jYs07Kvgyt0dG4
	m9rfh84O0pikMh5yHvnrHcvljMfo7I1eTyA/jjLXLAxEMNitwGfkGA+89d7MrPImDwyBW6OX
	HQbUeu/dDWsg3G6NTiZRdbLxdqJXJDsOFbsHLoAlb3eDqkOSz5MaWoM/Y5+4GzSKCQ9X8XzT
	Bc4lNmmgiEaGBGO1BH4fte7ozNikRcaUY8+kerYNFrsWswU9cG6rp4F66PF0IrDHLg4xp7sl
	8kOaFb6kuesnuKcLnEyO8APP9SsO3NdL4QLwEZ34KVuQiRj5WfMMyZHw5R3IvS4yatng0cga
	xCQGmD8YxCAO0+xR4ypTmHaHxvS7H9wcexv5wgs+dOcef4+lOp37t9p67DlCzsQBkKCWOkGt
	WdMFeY0OspT8P/5UM21csRrHq3QjqSGcIzKkuDchiJl1ZeP2+aWblqUmuRNzEcQAxXjgcM9h
	R1M2NNWeccA0wfAw1yNnBXMlp9fyOblNZK/ogpWdkXV63kXHWxTJ+H8R84JvMngtn6FjRRg9
	kZuNK9z34c6GRAyTYN9mQl90Js5AA6O8WwJFBmJUlKrUPnU+LtaleLoWzPqrtuT2u6uijsQW
	dL8EETJHpUPqsknjWR/rggJ7PLw0GrnHuXyq/JAIMfG5+9JBFJvNQteu/hz0Q97UCRPkmNxP
	ECgkTlNeeHmE1Ojr/A0wUF5fcHZ9qKrq7QIFDhYbLzC4vsPi5vAEDBAUIT5NW3mFh46zvMvu
	AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAsXJDQ=|v2-rsa-20261206:rsa-sha256:
	NDxBlcMjt+vudUA872F1uu5HEfLaUk9n7EUVYzYkoXbAScexgXZdBObfUdQdWNpy0BPRC1Pk
	QBRVKg0O421mONlg6XULHSUVRCeRieY1Od08buznmaulwMn4CyLlag3JbeUB8AHx21pErC54
	XaqtiHmiGw1HiXEz5nxb9jR7yedPEaJwPZI10yLLiSQLdggkmoorji8j80mi3J5Xc91HcyhC
	nl5PRbv3wf3RDryOYGUkXORbQdi4R98tl5QbBCqOWhDFUHLnrOIGyi2Pfc1o0CzeguFk0Htg
	3dlgovcxSwMGTd3D/erGeUkXgSHse8gRuLLGS/ZS0lF97Yj/ejTTsg==;
Message-ID: <1e152e5a-b9ec-4130-92f1-ff4417605e6b@mainlining.org>
Date: Mon, 28 Dec 2026 12:10:25 +0300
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
Subject: Re: [PATCH 1/3] arch: export arch_dma_prep_coherent
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
 <20261227-qcom-iommu-dma-for-ipa2-v1-1-43b3a124f7bd@mainlining.org>
 <sashiko-outbox-289607@kernel.org>
Content-Language: ru-RU, en-US
From: Nickolay Goppen <setotau@mainlining.org>
In-Reply-To: <sashiko-outbox-289607@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


27.12.2026 17:52, sashiko-bot@kernel.org пишет:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dma-mapping: exporting internal arch_dma_prep_coherent()
>    violates DMA API
Dropped this patch entirely and it won't appear in the next respin
> - [Medium] arch: missing EXPORT_SYMBOL_GPL(arch_dma_prep_coherent) on
>    m68k, sh, xtensa
> - [Low] arch: missing linux/export.h include in files exporting
>    arch_dma_prep_coherent
> --
>
> commit edacc766ca3cb27a277cfcf6f39822a1a92dcb7f
> Author: Nickolay Goppen <setotau@mainlining.org>
>
> arch: export arch_dma_prep_coherent
>
> This commit adds EXPORT_SYMBOL_GPL(arch_dma_prep_coherent) to eight
> architecture DMA implementations under arch/*/mm/.
>
>> ipa.ko calls arch_dma_prep_coherent() for non-coherent DMA pages,
>> but the symbol was not exported, so modpost fails for modular
>> drivers, so add an export for this symbol.
> [Severity: Medium]
> Should arch_dma_prep_coherent() be exported to loadable modules at all?
>
> Neither drivers/net/ipa/ nor any other in-tree module calls
> arch_dma_prep_coherent(); all current callers are built-in DMA core or
> architecture code.  The function is declared in include/linux/dma-map-ops.h,
> which is internal to DMA mapping implementations and not meant for drivers
> that should use the public DMA API instead.
>
> Exposing it to drivers is also unsafe across architectures: it compiles to a
> silent no-op on non-coherent architectures that do not select
> CONFIG_ARCH_HAS_DMA_PREP_COHERENT (such as 32-bit ARM), zeroes the buffer
> with memset() on C-SKY, and only cleans without invalidating on arm64.
>
>> diff --git a/arch/arc/mm/dma.c b/arch/arc/mm/dma.c
>> index 9b9adb02b4c5a..c728b5b886439 100644
>> --- a/arch/arc/mm/dma.c
>> +++ b/arch/arc/mm/dma.c
>> @@ -29,6 +29,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
>>   	 */
>>   	dma_cache_wback_inv(page_to_phys(page), size);
>>   }
>> +EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
>>   
>>   /*
>>    * Cache operations depending on function and direction argument, inspired by
> [Severity: Low]
> None of the eight modified files directly include linux/export.h, relying on
> transitive headers and triggering W=2 scripts/misc-check warnings across all
> of them (seven newly introduced, plus an existing one in
> arch/riscv/mm/dma-noncoherent.c).
>
> [ ... ]
>
>> diff --git a/arch/riscv/mm/dma-noncoherent.c b/arch/riscv/mm/dma-noncoherent.c
>> index a1ec2d71d1c92..d5d658e51611b 100644
>> --- a/arch/riscv/mm/dma-noncoherent.c
>> +++ b/arch/riscv/mm/dma-noncoherent.c
>> @@ -127,6 +127,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
>>   
>>   	ALT_CMO_OP(FLUSH, flush_addr, size, riscv_cbom_block_size);
>>   }
>> +EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
>>   
>>   void arch_setup_dma_ops(struct device *dev, bool coherent)
>>   {
> [Severity: Medium]
> If arch_dma_prep_coherent() is exported, won't modular builds still fail
> modpost on m68k, sh, and xtensa?
>
> Those three architectures also select CONFIG_ARCH_HAS_DMA_PREP_COHERENT and
> define arch_dma_prep_coherent() under arch/*/kernel/
> (arch/m68k/kernel/dma.c, arch/sh/kernel/dma-coherent.c, and
> arch/xtensa/kernel/pci-dma.c).
>
> Because those files are omitted, a modular caller such as ipa.ko built under
> COMPILE_TEST on any of those architectures will fail with an undefined
> symbol error.
>
-- 
Best regards,
Nickolay

