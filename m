Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461250;
	b=B5nAtQhZnElhhlWoR2342/wFam/UKwB4uXl2Fk0WhxZ90kbbt0yPidHgU1ljiOv3/rmw
	 PtypQ9tjzKSKykHMx11kceEpMSECewfBVDgTg9jwh4OxbCni66FYb8LQBNh2otIWCn1wx
	 1sIyEmQPzuAI7V8OG7vOBgQD9Ov47D9BHOtue0Nw/dUBK4voFavSMDoIw5Ny3WAyExQnR
	 fco2eWvw8Vu/ijeM38F4JXySY7UMvsZpkvAVgNomowkGpXLN60WEiLSjAlvWBOR2fSmWZ
	 9d7CUcoJPqhBo8Bln9RK3fHAP9OZm0Jto0jmCCDbdt/fidVa2kYxqVGwnTub6Kt40sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461250;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=d5eMLg2sBxt8s8ANvLKfYCq8xI2Gc4CYOlzGQkcg1h0=;
	b=SGHLslTrUAtUZIllWCxpb2SopfzibjlAJWXIFY8L08RHmxFe8p689wRQHSPq5QwVQwIB
	 KjvIuhpffmU0W07pHac475ffN+NDxTLR1IEXW6M1hWVxlZtYrU3+fwFg4fiqyUr1bjPNc
	 er9179/bZKSjsNOdfRPuzWI4BQJf3AysLQxi2yLuAZnRWe+EWT6xvMUHyKfMqL/RVrGjg
	 E5PtnmQObYHNqHKF6AdzKXoX1aHW36T8OHXel5xqGEswKlpGWv9eb6QYYGreB+8LmXv92
	 +qh1oK0fo5rZmBAR4DRccMzxZzR6zM4CzOgRwiBlqxFDpjlp0ZJ/0YlBs8to8S/WBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=DX8lRHhV;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76629606A69B
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 12:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76629606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=DX8lRHhV
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 238E020B7168;
	Mon, 28 Dec 2026 04:34:03 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 238E020B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798461245;
	bh=d5eMLg2sBxt8s8ANvLKfYCq8xI2Gc4CYOlzGQkcg1h0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DX8lRHhVFO4t3+XhaHyF3Fv3MYFM0n4ZkxYuE5flvAzQ7Su5LxcOkM7LXXUdV5MHy
	 hR6KVgEjc6gj85SedeCjmy5YVLyfzQatcn4P8A5eSE7U3y5aO+lpQzfqeORZIEVPGO
	 EexVTwPTwCj9X1ZIXdz1pZr1e9lR0pI+JGaayoXs=
Message-ID: <4bd054a9-a90d-4f5d-8961-f4f83ec2ed8a@linux.microsoft.com>
Date: Mon, 28 Dec 2026 18:04:10 +0530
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
Subject: Re: [PATCH] arm64: dts: xilinx: Route Versal NET SMMU interrupts via
 the CSR
To: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
References: <20261228115812.1124767-1-ptsm@linux.microsoft.com>
 <sashiko-outbox-290350@kernel.org>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-290350@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 28-12-2026 17:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: xilinx: smmu_irq_csr dependency breaks default
>    arm64 SMMU boot
> --
> 
> commit 2a3481ef1b1cbbbbaecc9d83a73d244c1e7a761c
> Author: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> 
> arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR
> 
> This commit adds the Versal NET SMMU CSR interrupt controller node and
> reparents the SMMUv3 eventq, gerror, and priq interrupts through it
> instead of using the combined GIC SPI directly.
> 
>> diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
>> index 09717d120f018..adf86fd3f2561 100644
>> --- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
>> +++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
> 
> [ ... ]
> 
>> @@ -1000,13 +1003,25 @@ serial1: serial@f1930000 {
>>   			clock-names = "uartclk", "apb_pclk";
>>   		};
>>   
>> +		/* CSR interrupt controller: one GIC SPI in, demuxed children out */
>> +		smmu_irq_csr: interrupt-controller@eca10000 {
>> +			compatible = "xlnx,versal-net-smmu-csr";
>> +			reg = <0 0xeca10000 0 0x1000>;
>> +			interrupt-controller;
>> +			#interrupt-cells = <1>;		/* single cell = child ID */
>> +			interrupt-parent = <&gic>;
>> +			interrupts = <GIC_SPI 169 IRQ_TYPE_LEVEL_HIGH>;
>> +		};
>> +
>>   		smmu: iommu@ec000000 {
>>   			compatible = "arm,smmu-v3";
>>   			status = "disabled";
>>   			reg = <0 0xec000000 0 0x40000>;
>>   			#iommu-cells = <1>;
>> -			interrupt-names = "combined";
>> -			interrupts = <0 169 4>;
>> +			/* Route SMMUv3 interrupts through the CSR instead of straight to GIC */
>> +			interrupt-parent = <&smmu_irq_csr>;
>> +			interrupt-names = "eventq", "gerror", "priq";
>> +			interrupts = <0>, <2>, <3>;
>>   			dma-coherent;
>>   		};
> 
> [Severity: High]
> Does reparenting smmu interrupts to smmu_irq_csr break boot on arm64
> defconfig and existing ARCH_ZYNQMP kernels?
> 
> CONFIG_IRQCHIP_XILINX_SMMU_CSR in drivers/irqchip/Kconfig has no default,
> is not selected by ARCH_ZYNQMP, and is not enabled in
> arch/arm64/configs/defconfig (which enables CONFIG_ARCH_ZYNQMP and
> CONFIG_ARM_SMMU_V3).
> 
> Without that driver, smmu_irq_csr has no irq_domain and fw_devlink stalls
> probing of smmu and its IOMMU consumers (gem1, ospi, and sdhci1 on
> versal-net-vn-x-b2197-01-revA.dts) until deferred_probe_timeout expires.
> 
> Once arm_smmu_device_probe() runs, platform_get_irq_byname_optional()
> returns -EPROBE_DEFER and is ignored, leaving SMMUv3 with no wired
> eventq, gerror, or priq interrupts.
> 
> Should CONFIG_IRQCHIP_XILINX_SMMU_CSR default to ARCH_ZYNQMP (or be
> enabled in arch/arm64/configs/defconfig) before routing smmu interrupts
> through smmu_irq_csr?
> 

Yes, true. I will send v2.
