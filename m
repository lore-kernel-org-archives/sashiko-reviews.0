Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857045;
	b=NjeMiWA8MjSdkI3/GTzsrAdxMy/kLSE8A/9ujoDouel/5wiNBij7YXh0i5GIBgGF/zuT
	 JbFTPp5esh2qPpmQVX8u4CxK5CYk3vt8joAvaUy7Fj9qOK+h1ewbSNfWiEocCk+WQH+SG
	 TkUVPVQXcVLy+BshxseNQaqzWjVFDJYVhxltz83tjR/Wsg/Rli2HSG90Fy83mPepK5Zqn
	 zCT4JYDEsGES5FJddbEGKlUlNjTGWMeqU11Bpqr1OifmgxTzg2OC6u32ChJ28H+MFgvcF
	 BNW5qnIocXpiM4vDuNEJqNBNrFAtP91k36Pa9JsCKLZuUodVYZw0RVq5fxEfHDbjLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857045;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=oVlW7isj06C4YzP0Htk29Ws3RxCAuFWNIRaKJWLBImQ=;
	b=FOCowEmE42ACjGJ5IfwdYM/yD1aO2St/lHKCv/eeMIjcAlWOUueHG5Ew4qhuwcVfl+NJ
	 NjUt5ov4UsIVDA9BC5BQ/zRYbKGKTn8jRPphd51fFhvFMndvQ6Ve/vG4FYIClx9QDaI3q
	 k87OOvfvU3wANvCYOT/8qHe85xUjSENOpANXYUi53dHN1o8ZvKnQzqT4i+Vop/Wjdc9+N
	 QudfVwNTfZ2NKTrtzBkWhjTFIjJEdrs3alye4CC0QK+6Q0EYhQeIxpQDOAErmDl+gI9EG
	 7tSX3QW/aQJH2QHeFCWCjuw1HLy4ydDS+qL12oK6xrRU6B10hxzjciAgOpq59L7aCIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ND8Z1S+N;
	arc=none smtp.remote-ip=160.236.53.28
Received: from mail-m1602365328.xmail.ntesmail.com (mail-m1602365328.xmail.ntesmail.com [160.236.53.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444CD606A333;
	Mon, 21 Dec 2026 12:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ND8Z1S+N
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b305bb3;
	Mon, 21 Dec 2026 20:43:53 +0800 (GMT+08:00)
Message-ID: <965821e1-e0c3-49ac-bccb-9acf442a1d87@rock-chips.com>
Date: Mon, 21 Dec 2026 20:43:52 +0800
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
Subject: Re: [PATCH v10 5/5] arm64: dts: rockchip: add PWM nodes to RK3576 SoC
 dtsi
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-6-damon.ding@rock-chips.com>
 <sashiko-outbox-281359@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-281359@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa298a13b5f03a8kunmfc42b7ef2183fc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0NMVk9DGB1DGEgaSkNJSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ND8Z1S+NGbkQPSUoQt5H04KVbto4hooE+ix8TLFpoVjIKP7lMUi4SKGjwhsAAJ/BGK9CeJL+yzAYOf7Esv7Ft9ynG9yD+6vsHXt3QoPZlzpKTkZtqt2XKvbtXId6LVCBat48Ourkw7ts+l5BmYuO6wgUgZkHe7JQ/NTCuU16WmA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=oVlW7isj06C4YzP0Htk29Ws3RxCAuFWNIRaKJWLBImQ=;
	h=date:mime-version:subject:message-id:from;

On 12/21/2026 5:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: rockchip: RK3576 PWM rc clocks orphaned at 0 Hz
> --
> 
> commit c941963eaf1f498d6fb32a51d898f855787e2a4d
> Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> 
> arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi
> 
> This commit adds the 16 PWMv4 channel controller nodes across PWM0, PWM1,
> and PWM2 to the RK3576 SoC devicetree.
> 
>> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
>> index 9d9e9d7868a0b..aedd655b5609c 100644
>> --- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
>> +++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
>> @@ -1047,6 +1047,32 @@ uart1: serial@27310000 {
>>   			status = "disabled";
>>   		};
>>   
>> +		pwm0_2ch_0: pwm@27330000 {
>> +			compatible = "rockchip,rk3576-pwm";
>> +			reg = <0x0 0x27330000 0x0 0x1000>;
>> +			clocks = <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
>> +				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
>> +			clock-names = "pwm", "pclk", "osc", "rc";
> 
> [Severity: Medium]
> Will the rc clock source work here when CLK_PMU1PWM_RC, CLK_RC_PWM1, and
> CLK_RC_PWM2 are orphaned at 0 Hz?
> 
> In drivers/clk/rockchip/clk-rk3576.c, all three gates name clk_pvtm_clkout
> as their parent, which is not registered in the clock driver or the
> devicetree, so clk_get_rate() returns 0.
> 
> If a board sets rockchip,clk-src = "rc", rockchip_pwm_v4_set_clk_src()
> uses it as ddata->core, and rockchip_pwm_v4_round_wf_tohw() rejects every
> non-zero PWM period with -EINVAL.  rockchip_pwm_v4_read_wf() also records
> a zero rate, so active channels are reported as disabled.
> 
> Should clk_pvtm_clkout be defined or the parent of these three gates
> fixed in clk-rk3576.c before wiring them up as the rc clock input?
> 

The missing clk_pvtm_clkout parent is a pre-existing clk-rk3576.c
issue and should be fixed in a separate commit; it is out of scope
for this series.

Best regards,
Damon

