Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827996;
	b=SQrIrJh+v2tSwNwZbhu7j0We6w6L3YQV0VBf2D/U68bdkyVlDkXqfNS8uHH355osfAM4
	 UY9eBtJBXKfAuD+szEMMRub6dZjUssLzdSBZdylo18QPTSBaMVCGgWqz+AhiWvMdCEbVX
	 ovbuBA8F52WiBjIEbN49y71PJ+s9mnOefCHdqH5uGvSnIrfCu2VIyWLMNSY5jd80HzUm7
	 9uLn6CSnPB3ScXAsHK9xoU0aajz5EEDFZ/LnyLNcR856XtB/1gr+tkMs1W1lA9TZDeAk/
	 oDoILOIah6al0/5lcObcunl9sotKDlA9FjGkedptK5xfsB0n6PaH+QRkPTxCN1YqhEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
	b=sVf7BnuXAdhJfD7qJ8AXSqOTtTAs60tAdmpR8MEkQKlixLDPDsmf4sjwOp2E3QW/K2/m
	 bZLPrc5ycckU5Dxkewm4tTst57Gabd2jvLwoFCbioXjGlf0326Zidwr6Ii2HCDR34fp0I
	 NZuXGuZJAxFswldl00NMBWna0sLJ6aXoh6JNK75PxUG7dCwilH8sAevafTNsXOhwlTyiI
	 1/M0mDIRJ/nBn6p520ffYdn2nhx8nO9p4jGsvecRKDwHJZwcAqYORwUTBjBsSV+nGco4Y
	 l7hz0jNY18/2ATHvWB+zHmHY8BOtOnsvzTTYbIBRzjdUH5bQPH9Wqmgddf49+NSBIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eLGnKXyz;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D94560A3801
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D94560A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eLGnKXyz
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-845788309b4so470617a34.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796827994; x=1797432794; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
        b=eLGnKXyz94HilvLOrUOHv3paGLrRLKlx/zQwyLwgSLGjJxT6YPXJSnqRNqTJIMDb9i
         AZRkcequXe8kfQRVT6uvictCGK8fQA1lvJd0VLMup+1hlxNHe/y/TOrlS7g2+aY10OYR
         AFuC89ANfF6D9BpGPhoaQ8Tf9mKyF9cwwLNFUbi7xN/YWUb3dMBmsmqrDzfN4IiP7SdQ
         nW6nZ0JQlBIBZThFaT4gBF2eEbNQjMeG38868Vv/2VoRBTNLLiy2yJH/FZr1B6yGzcns
         86+btNdtJkH0bDjESbaULcOi2LPOdIP+DFneOaalvyxvi/FCg6i6c2sSmtPc/JvL8IJ1
         DPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827994; x=1797432794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
        b=joti3k39f9bxcIKtJVLsLj1JMl8jJwrHGSVPJghRkcfa6JCym95UoN8iJ8JDMdYG2L
         B+xbU/Y0/+jY8RySp8Eoln6AsgrtsG8nA8XVHdNv6FE3tNd9kD7K8xkFVimlBybD9235
         BcabuoAO6Cb0EBUUr6sxqgLDPh6TN90hpPmYTaCv0w5EE/5b5JfTgt1JXOqj5WTCz8rW
         xa13k3OCyfyjvcsghZGfIAbYDMVGMFlccdfjds7RJTpcJMoPst441bJpjxn8HUIzvuAM
         ZgL29TM+EG6d/6ki2/gHL5WxMy/bVud7pmvnp+9Pn1A9+VzCaLKxKrvbtXabqeuYgRx9
         Wvow==
X-Gm-Message-State: APuU4Z/CGbHkznJqVxPLqjZhvY2uWzgKw2+MXYE0bmFu8DLfMKQbC5ZV
	seQUJng839WPTzwo7fL0NuckgRtvl1yUYoPYf6qm+GfN4nRlEUUWvUfetr24wrHng7ba4ERXD8f
	hUSUGIEg=
X-Gm-Gg: AZFdTZcomYmm/51FK3umCLgWz6+vs97/bic2vIAL7wANdxIMggUTZhq38R96rzBdFc6
	pfgdeYtHr5citMggJLWob7tFwQ8xfgxxuaL8CstWe7toey1pSQsRJHUqX95tgnIpCqP5xxXJLdQ
	2yW6mM+X64GoHySiGKSPmEng/H/AkNq9ye2pAK+eag7DwrNteO77N0IYsuH7aodKC/TZBn727lD
	FW5oOk3FbhbuLWtEleoyJHNt98xLV+xfcH7lBH0llcdn3PnhCSqNWCk7b/Hhadi6w5xZ06gsfBJ
	i5M92doF2r4OrPXlGphL3IZNZIKEyFyvd7auRhDLWa0d1ZQt8W2IgvIYuhtjC3Ta5YAkVhpjk60
	Qa6vgToOtlOA/PJPu9Z79WF1HQEVsCE1Yv777dNHVK/hrvvTD3fO75b99Vd536ve8DoBB1DpmOL
	5lIQYMY+yME0TNbZOQPLeyU4DVj24LR5OBDav1shcimBwfJPo9LWFjB+6zDrZNuR7aa6fx0JSMw
	mK3YpetdiRJ58mJI/18r6pXaQdn7VFT19xOLfQUUh2U3Bt/E2+pWWEEZnQ24ka5n3N8+VIR3vEr
	aG6x81aUnlHa98NsA5FAdbR1uz6GER4=
X-Received: by 2002:a05:6830:7199:b0:862:acfe:9281 with SMTP id 46e09a7af769-8643c4d2ee8mr2214602a34.15.1796827994068;
        Wed, 09 Dec 2026 06:53:14 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2454330a34.22.2026.12.09.06.53.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:13 -0800 (PST)
Message-ID: <85098e37-bc7c-4823-b879-d6373397caa8@riscstar.com>
Date: Wed, 9 Dec 2026 08:53:13 -0600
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
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
 <sashiko-outbox-258918@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258918@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 8:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: BAR4 translation fails for TC9564
>    clock-controller@1004

The above is a known and expected problem, fixed by this series:
   https://lore.kernel.org/lkml/20261105212412.591931-1-elder@riscstar.com/

> - [High] clk: toshiba: direct int/pointer casts break 64-bit builds in
>    clk-tc9564

This is simply repeating the issue reported in patch 3.

					-Alex

> 
> commit f2fd9e33ccfab50083de967ab8bd2f4f555a73f7
> Author: Alex Elder <elder@kernel.org>
> 
> arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
> 
> This commit adds the TC9564 clock and reset controller node under
> pci-ep-bus@4 along with its fixed 25 MHz crystal clock node on the
> QCS6490 RB3 Gen2 board.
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
> Does the driver for this node fail to build on 64-bit architectures such
> as arm64?
> 
> In commit "clk: toshiba: introduce a TC9564 clock driver",
> drivers/clk/clk-tc9564.c casts directly between 32-bit int and 64-bit
> void *:
> 
> drivers/clk/clk-tc9564.c:reset_adev_id_free() {
> 	unsigned int id = (unsigned int)data;
> }
> 
> drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
> 	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> }
> 
> On 64-bit builds these trigger -Wpointer-to-int-cast and
> -Wint-to-pointer-cast warnings, which become build errors under
> CONFIG_WERROR=y.  Casting through unsigned long or uintptr_t avoids the
> warnings.
> 
>> +						reg = <0x1004 0x10>;
>> +						clocks = <&tc9564_xo_board>;
>> +						#clock-cells = <1>;
>> +						#reset-cells = <1>;
>> +					};
> 
> [Severity: High]
> Can clock-controller@1004 translate its reg property when dev@0,0 is
> already a static DT node?
> 
> dev@0,0 defines placeholder ranges mapping BAR 4 to 0x84000.  Because
> pci_set_of_node() binds this static node during enumeration, the Toshiba
> 0x0220 fixup of_pci_make_dev_node() sees pci_device_to_OF_node(pdev) is
> already set and returns without calling of_pci_prop_ranges().
> 
> When tc9564_function_probe() calls of_platform_default_populate(), 0x1004
> translates through that stale range to 0x85004, below pcie1's 0x40300000
> MEM window in kodiak.dtsi.  of_bus_default_map() returns OF_BAD_ADDR, so
> tc9564_clk_probe() fails in devm_platform_ioremap_resource() with -EINVAL.
> 

