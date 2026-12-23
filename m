Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044407;
	b=A1YWqan6W9xvOtdJmHfQPONhxBQsqkAq6JuKv4bkweE/kmssXssbAPOO6SrdDZz8o2KB
	 NCLF6yOwuhHhOuf47IUQXtKLJ64KR23fsZzaHZNHbESXnAArI23mO/ZSrt/nBwXUqG4fI
	 Bpzakv3FqHMryZzMaPPixGHrdP6KpEdIokb6jLgO+gmrJuGBdGEvr2UP+Qyy8hg6xLYIM
	 PguRjdWo9dOHhKDPRpsu+AwrfFxgWkqC7KH1m1mTbCPYGhlDuribBsJZPjIa6S6Ao6pIx
	 njQi0BCPDgIAC60rbyMW5XRkCH5OByUalfP2wsEqwMZncRCwJzU5d9Os5QzPeVYheHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044407;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=tfCE0NCozwti9KO3plROWpNOBk/Ux2t47QaCpmPOSZg=;
	b=DIk+Cg4eWp/j3wf3VnUVmfP4/XwUNx0QlHREjJDkfyvsChh7ryKf+am51xK0RaZZLvxC
	 gm2wCWgNdu50QkFkJxnw+3AHsPoCQOo3pTLHHtj2cki0SWdq5I9DR1RbEeZwSVvCLAQR+
	 GigxCYc2xOYGBCmQzdDzQb//mRX3ovIj3VIv8UfCznDbjcGOsC1fU4bNg+POIbFeHKYAV
	 kYSDUn0WosLCY4a2ruKFJanTm9HsKIZWgWW3vN93Grv+X3E+Sh4e2apSnCkKwGALGmg1y
	 cKROtFH64kyyWzzv1do0WYCwER6z98eBNXkSzjFu4nITPa9tuzVV6DCBLG3oJ4sb95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncmKQP09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3482606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 16:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncmKQP09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3949D1F000DA
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 16:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044407;
	bh=tfCE0NCozwti9KO3plROWpNOBk/Ux2t47QaCpmPOSZg=;
	h=Date:From:To:In-Reply-To:References:Subject;
	b=ncmKQP09i0MD69i+W2XPnRCnfK64LPkBjzuqexnag8ua6HLEXVdFkwiIeG1MYt4P1
	 7LJB6CRXFZHjrahcwfHWQOnZ183IDfYKdMOrZ/jZv1jKyY9FviHttSVLd9HGG4i+HX
	 juD6H6LLKcuoHnWvJNjoV0TL08L/Tg2Ul+1ZRV4tQQ+DFHLCMXewWeBT1ku6wHtjzm
	 zEP6DW+bTDO9xXnX2MvKmENMb4/96isPGS/VV6JM+ymMX4djEfCXHqxEgcxcy5s0CK
	 5b5zBAaOFSqZa9MtCXonEQW5X21/rmdJ0xI4T8FiHQFDcup2o3P3PP7tFHsbJJ0kjd
	 pFjOApk3Hskew==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6B29C198004A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 11:46:45 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Wed, 23 Dec 2026 11:46:45 -0500
X-ME-Sender: <xms:9Pora58Fjjz0U3oGK4fM2fHbTEmaqz9_3Wurkorqur_I-xtP4lFLOA>
    <xme:9Pora4gSqE0b78MHmTEJRz-guni80hmlKD-xVC-tk_wwh4FYkkUI1TtvrbbmZxnb0
    zv-nXcx_1VxTtn0s1Za9sznmmvq3qkUff-4YxZdOpMGq4XdMRD9Ew>
X-ME-Proxy-Cause: dmFkZTESTzAVSgy4DZUigpSYk+9aSF9cJJ9IsleBeIDJwwvbz/B7vI+909t8MrtIBksebk
    duv2DpUQT5QSs7NVTq2wKdR8W5UPEeewUmAdAJcMVAU8bXQEI6zCz39uITvxmB7ugU/yU3
    ESeHCZx6lxNI9TAfwoVfYXDhD5Dvh7TyzmuzypT2uTuAbwLWIoGZ/+CtLra/kGX1FEBQEU
    XZiLpnkUIwGvk7gbvbBCau/C9s8EevnjRWObhqko0XrprArPWeUFRZ+W+XA5luXrIVHVuG
    tmT4LbxIwdMQBfffkP+vNTCEdks8/HZ8jnSleRqsjzgPB1R+OaNR3h4wgJjvRdBX+VXyPq
    alyd2DKJD+x5dcJLzGC9qYqQeoU5x7mrhc/F457rGJrWafSBYZ9qMNpJB/IfRIfksX24Om
    3TxBTRMybwTBOlOgaa4zlLCSalWfFFLBqNwoaqcERMK8BszbQaTZy14xoR2T020oP04+GQ
    lYL8VcSCF0RT84FPyuo41Euhnc+DcTshKy51YJTD3Rizmls1rJt0xVJD1uBwzJmbCRAjDg
    2CXK5SwkcFol/Tftm6JjUNs2WE/hV5qWCtIZL6uV+Toe4uSWCB+cwkK6LZFR86kAEs9Unr
    c4weibLtGXIs5ScACL8/d/Fa3UAYdTBRT8EMST2jj9FDIf3wxkXgNiPR1IdQ
X-ME-Proxy: <xmx:9fora-tUAJSUEI_I0yuKwJmSQPQKN0smnmjCPVZAFMZnVipQdGMM1A>
    <xmx:9forazbLiMv60UuY_UFkTezbacmuQDZwLYEY8Z-lUsvsbxVjKM2ZaA>
    <xmx:9fora2r_vVpBGUvsGxgxyWTPS0D6Vmrcj4a44jEXab7s20UVseWSNg>
    <xmx:9foraw_pwXmvXyshafuXuyJNmVbZhrJ9s8qoX_o2bx5SJ-Fj8Kr31A>
    <xmx:9fora9--xvms3Xhy9ip2c_smj25ArOTnuy2TEUzt9DzSNLBvJEYl9_d2>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C069E2F8005A; Wed, 23 Dec 2026 11:46:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AUxa7zyt6ZhB
Date: Wed, 23 Dec 2026 17:46:24 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev
Message-Id: <ea02d586-ae8e-46a3-8d95-aac638e11d6f@app.fastmail.com>
In-Reply-To: <sashiko-outbox-286117@kernel.org>
References: <20261223122627.22960-1-kaloz@kernel.org>
 <sashiko-outbox-286117@kernel.org>
Subject: Re: [PATCH] mmc: cavium: Do not enable eMMC DDR mode on OCTEON
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 23, 2026, at 13:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mmc: cavium: disabling DDR52 on all OCTEON SoCs halves eMMC
>   throughput
> --
>
> commit c618ace775566a359e7b7e8485cfe54feb4004cc
> Author: Imre Kaloz <kaloz@kernel.org>
>
> mmc: cavium: Do not enable eMMC DDR mode on OCTEON
>
> This commit stops setting MMC_CAP_3_3V_DDR unconditionally in
> cvm_mmc_of_slot_probe() when CONFIG_CAVIUM_OCTEON_SOC is enabled, leaving
> DDR mode off on OCTEON unless the device tree specifies mmc-ddr-3_3v.
>
>> diff --git a/drivers/mmc/host/cavium.c b/drivers/mmc/host/cavium.c
>> index 37a88f2a0c86f..e5490da2db10d 100644
>> --- a/drivers/mmc/host/cavium.c
>> +++ b/drivers/mmc/host/cavium.c
>> @@ -1034,7 +1034,14 @@ int cvm_mmc_of_slot_probe(struct device *dev, struct cvm_mmc_host *host)
>>  	 * Disable bounce buffers for max_segs = 1
>>  	 */
>>  	mmc->caps |= MMC_CAP_MMC_HIGHSPEED | MMC_CAP_SD_HIGHSPEED |
>> -		     MMC_CAP_CMD23 | MMC_CAP_POWER_OFF_CARD | MMC_CAP_3_3V_DDR;
>> +		     MMC_CAP_CMD23 | MMC_CAP_POWER_OFF_CARD;
>> +
>> +	/*
>> +	 * DDR52 returns corrupt data on CN7020. Leave DDR off on OCTEON
>> +	 * unless the DT sets mmc-ddr-3_3v.
>> +	 */
>> +	if (!IS_ENABLED(CONFIG_CAVIUM_OCTEON_SOC))
>> +		mmc->caps |= MMC_CAP_3_3V_DDR;
>
> [Severity: Medium]
> Does gating MMC_CAP_3_3V_DDR on CONFIG_CAVIUM_OCTEON_SOC halve peak eMMC
> throughput on unaffected OCTEON SoCs?

No. Cavium's SDK limits the eMMC DDR clock on every OCTEON board, not
only on one model, so DDR there never ran faster than SDR at 52 MHz.
The patch follows that. Boards whose device tree has mmc-ddr-3_3v
still get DDR.

> Unlike Cavium's 3.10 SDK, mainline cvm_mmc_set_ios() runs DDR52 at the
> full clock up to 52 MHz without halving it.  Boards with device trees
> that omit mmc-ddr-3_3v will fall back to SDR HS52, cutting peak eMMC
> bus bandwidth in half.

Correct, cavium.c does not halve the clock for DDR52, and that is the
reason for the patch: with the full clock the CN7020 returns corrupt
DMA reads in DDR52. The commit message sentence about the SDK
describes what the SDK does, not mainline.

> Since cavium-octeon.c already checks OCTEON_IS_MODEL(OCTEON_CN70XX) at
> runtime, could this workaround be scoped to CN70XX instead of all OCTEON
> SoCs?

The SDK applies the limit across OCTEON, so the gate on
CONFIG_CAVIUM_OCTEON_SOC matches it and I would keep it as is.
ThunderX is not affected, since CONFIG_CAVIUM_OCTEON_SOC is never set
on arm64.


Thanks,
Imre
