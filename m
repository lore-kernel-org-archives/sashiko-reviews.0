Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825860;
	b=ol9AlL/8iWgTvW08/Hw98MzBv2nt8RbTUYYNP+HW7qNRtqFsWIGWPsatRDzBSRUI+f1D
	 +DdMDFPHj1zJXUQDN0EcGTafRW9M0dF63dhaeMPwVDfT3l1a53a99svuv4w3AwK+dNa+P
	 Nu7dzzF8nTvc5uBaP6HEX6/IdPts0TYEBgb9dTTwJrVzjSDZgpMZG0LIM+WIq1Cr5l2Sy
	 tIrYr9aU/54pba2Wr8jGjURP1M/171MrUUTu0agk6+9Q4bCUdfR8ZutY8eRLvyeS3ZODc
	 4KGHVTFZJfzCSyoFDY4feJWAOtyqACf9xuAhTgg3Si55sYZyvaMMUt6GSE/merlqC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QOPwYOWkUmNwkIg7i1crwVbFsCasOYDyPLM9QURWogM=;
	b=xRTAaSOX5Q9RBk3wUCgU8YTYATeOnUX2SUJkOOijqLuRaLQNafuLPd9VhTuN76jYjB42
	 EL4iJ+xhoYvBbYEKJxZiBjL9iEg78K4dFDfLboniIMYV5uTc2se8fS4QEGrJFLHEr8Rgt
	 jo35vInrGgIKyKlaMkngcGEzPFTCjXy1n3ihz+NPUjvgT41ZTgy9CARardgKk/jUwl4dm
	 yypCA8AU43Cc18TukheDRRQO1j4Z5gERtoTPc9FBw5r5gTt9ebvB4dEQg4lAt55ka+DCi
	 ButWQ4cRP4ndMbCRZXJwqZB1r5oqvbLUof/HS2Zy+MsuMD8GWS0xoQvgxoT5g0pKEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Tmt7V4TW;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B8606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Tmt7V4TW
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57e45405af6so363227b6e.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825859; x=1797430659; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QOPwYOWkUmNwkIg7i1crwVbFsCasOYDyPLM9QURWogM=;
        b=Tmt7V4TWKN9WzSYPjahQs3WAOOWYBucO8o/Oia/rcuGUqtpanmaGaNxFf6TFQ0vdT0
         hkBu3jkglBC+w56VFfwjoOdYkMDQeeyilIXf5HaFkCQG+SevwEtj4gfhsC/iTB2A/eb6
         2PDsj2CHYXkdw02VkTpN03MukcKp95j/SPu5oaOw6pEcz6Oh6n16eTxSEvnbw194HCFz
         +P8pPOJabdERxUTp19+4LYkeXqeiRydbsojzeVFWxjsb/Aih2dGlwwb/11g5XzOYS3jI
         DtBiGOtcJRuk0b1LSk2R6ECcjkU+IRZ1UrXXiHHkgBOxrYz6O3pdgpOAMJykkqOOREtH
         Ttiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825859; x=1797430659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QOPwYOWkUmNwkIg7i1crwVbFsCasOYDyPLM9QURWogM=;
        b=kCyAUXuIquWegZLPiozZaiqz4oH+jZSNP6OJI7kxf4Nk5K4gy1M0z2eFuIVAkQM7hK
         RP7dR3Dcka0cO0eli771cLdfxUFtgQzG917M6GEOCkBcER8YkIWDAADU1UpfgoJ0LEdg
         F2CRVChmC/kTSwNq6hh1xGue0fvSbIgHwsNjh9Tu13X52wOCRkWUXyisF9/RYNN7tJ+t
         5pWZg4Y8IAPew1fhBPeCKU82muIU3HBMnF9nkYIofQsiKy24GxB7v6DbsPo54+JnPk+G
         LtA+fDELBChYlM9Ua7lRKTw9f46wQ53DF4ZfM1CpXx2cqVNV495svkzBLvnHxH+AfCoA
         Xurw==
X-Gm-Message-State: APuU4Z/HmdSajkoNFwfBg9WmpTqNxplrL1r1crGdjG02wbcb/IwMdcxd
	GJT6cKjNOMZ4q3Lm0EzAhFRthqNpNoRcbD+shD/q7htD2ErgSphviYTEb3l/h83T+DeA0fycr6j
	FaV9eoY8=
X-Gm-Gg: AZFdTZcnRZ+MmT+2PODsOl3lAfKNQ4/VlSbfbPHiPuMFy7IUotfbhXHBbhkaZfV4DkK
	z0E4BACowQYPPT0GjBUuA+CzMovlEApcHDsmv8NDK5UYBUjtC7em1AFlUB29OUkiEmBcLHPUh7+
	wkkrkiiZyLthJyz9CwHgv4UeZHMlawxlkLL2+UGb9XKuRnGQDmCGpgqs4HPtOIIW0ZNcblE38fK
	yI1oodjNSuw8O7ZHLJtPfVRXy+v08rE8keu5F118d2Y6JMiLEXhe8+s5Gpl7/r5Q3+gfikIyotH
	FfS0eVaWP2+vPvPWFeHiNfsVRiOPsCxXk/EQKiGD3j7AodWCUcQ8G+unkPOPZpwv/zKO02rhc0l
	xxuCSfmCGuXKLZor5e4q9hoWz9kjNHYcbbxC8oLhbUQ2Ukd57xeJdXiLKxf+VWy5LKZzHFVzduj
	p0dNCCbONwGao8FpBCnsaEFRHM8Muz/Xgx0SDUVb1Uv8KA8UhP+IHDzcKU2F/nVGCeIR3HWALY/
	HN4lRHWo8v038Psp010ndKqFwO7Mu/hHaIFr3NBV7kAlTzGjKM1l+7inWYc7AzsJIKyAftcLTJN
	nyS7hAjQzvxvxBDUYx5DTY0FZAz+SRM=
X-Received: by 2002:a05:6808:50a5:b0:4c4:9f7e:92ce with SMTP id 5614622812f47-57f93d9df0bmr2578272b6e.38.1796825859498;
        Wed, 09 Dec 2026 06:17:39 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95b42b31sm1699725b6e.0.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:39 -0800 (PST)
Message-ID: <9fda8573-e928-4d6b-ac45-52bc427c65d3@riscstar.com>
Date: Wed, 9 Dec 2026 08:17:38 -0600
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
Subject: Re: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209132001.1163105-1-elder@riscstar.com>
 <20261209132001.1163105-5-elder@riscstar.com>
 <sashiko-outbox-258809@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258809@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 7:30 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: BAR4 translation fails for TC9564
>    clock-controller@1004
> - [High] clk: toshiba: uninitialized adev passed to
>    devm_add_action_or_reset()
> - [Medium] clk: toshiba: parent clk reference leak on rate mismatch in
>    pll_register()
> --
> 
> commit 71aa52800f2c08068f27365fca805867db36286b
> Author: Alex Elder <elder@kernel.org>
> 
> arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
> 
> This commit adds the TC9564 clock and reset controller node under
> pci-ep-bus@4 along with its 25 MHz fixed-clock crystal source on QCS6490
> RB3Gen2.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> index 6cdaf5d235461..dc62fc487645d 100644
>> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> 
> [ ... ]
> 
>> @@ -979,6 +986,14 @@ pci-ep-bus@4 {
>>   					#size-cells = <1>;
>>   					/* Map 0x0-0x1fffff to BAR 4 */
>>   					ranges = <0x0  0x4 0x0 0x0  0x200000>;
>> +
>> +					clock-controller@1004 {
>> +						compatible = "toshiba,tc9564-clock";
> 
> [Severity: High]
> Does tc9564_reset_auxdev_create() in drivers/clk/clk-tc9564.c (from commit
> "clk: toshiba: introduce a TC9564 clock driver") pass an uninitialized adev
> pointer to devm_add_action_or_reset()?
> 
> drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
> 	...
> 	ret = devm_add_action_or_reset(dev, reset_adev_id_free, adev);
> 	if (ret)
> 		return ret;
> 
> 	adev = __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
> 					      TC9564_RESET_DEV_NAME,
> 					      aux_data, id);
> 	...
> }
> 
> When reset_adev_id_free() runs on probe failure or device unbind, it reads
> adev->id from stack garbage and crashes while leaking the IDA id.
> 
> Even if adev were initialized, devres runs in LIFO order so
> auxiliary_device_destroy() frees adev before reset_adev_id_free() runs,
> causing a use-after-free.  Passing id directly as (void *)(unsigned long)id
> avoids both problems.

Yes, this is a problem, and I will fix it by passing the
allocated id, cast to a void pointer.

>> +						reg = <0x1004 0x10>;
> 
> [Severity: High]
> Can reg = <0x1004 0x10> translate into a valid MMIO resource without dynamic
> updates to dev@0,0's ranges?
> 
> Because dev@0,0 is a static DT node, of_pci_make_dev_node() returns early
> and leaves the placeholder BAR 4 range (0x84000) unmodified.  Translating
> 0x1004 yields 0x85004, which is below pcie1's 0x40300000 MMIO window in
> kodiak.dtsi, so of_bus_default_map() returns OF_BAD_ADDR.
> 
> As a result, of_address_count() returns 0 and tc9564_clk_probe() fails in
> devm_platform_ioremap_resource() with -EINVAL on every boot until the
> prerequisite PCI DT ranges update series is merged.
> 
>> +						clocks = <&tc9564_xo_board>;
> 
> [Severity: Medium]
> Does pll_register() in drivers/clk/clk-tc9564.c leak the parent clock
> reference when the oscillator rate is not 25 MHz?
> 
> After acquiring parent via of_clk_get(), pll_register() returns
> ERR_PTR(-EINVAL) on a rate mismatch before reaching clk_put(parent).

Yes it does.  I will get the rate, put the clock, and then check
the rate instead.

Patch 4 has two duplicate reports, and a third report that was
expected (related to dynamically generating a ranges property
for the pci-ep-bus).

I'm going to post v7 momentarily, hoping to avoid anyone
wasting time on v6.


					-Alex
