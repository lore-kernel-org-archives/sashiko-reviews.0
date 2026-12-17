Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525382;
	b=ue3GdkgVPjNNrvBTAFz9avwN4bAnv2zL2kddaCts7MejPNeuBUCyUX9E7/a90fFijQA9
	 HrZMD8oq5cRQP75FTdd1AKLaPABYgyWIAnZS+hqrTUQfmlKRWlXG21ZPr7VEphogYZx8b
	 idtE47r9memPa0u4nkimb1ytfahbRVFu1PfjC/S6XW6qQpnLhIyylyA4mIIYqOUB7EU8r
	 2b9utkpRPjk9TiF6m4PfUjT2te3jKY6l/K7M8t71TIXGCrnZIuYqB0kIvCzmgthWenFKK
	 RobnugpZFOfCxxl5a9epxvNcuq8EYcqGUwTsengaGg2+7kk7EbxicUrHg3qiti5lXIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525382;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=h8TzqmNnf+u2LKFJJXXQtUN/cv1EZLd6Z5HQpwMztqw=;
	b=VD07eATOyCdTiRt467IWB4DoKu2HCmjaqbvvBzO9Vt4Qr0YkgwuHktGdgrPKBrEW8de5
	 TbQBoPwoSgOZDPhxU6rBdAl+cqbY5ahjELPf1UD+nzloSLj0kH1HOPDoMYM2kvAToPJRS
	 aOURAs+VR5U9hxCdCyKic9KS6beUYaEw5emtKg4ufU6L8bXhKLS5ETLsxi5XE3T8eQJ7P
	 A2+AKPOVOgM1bEtzhZ6Px8h01as8RMDslb4i2AhiLLcnsa8rkR9Wb4CTau/ckuW3ttYMn
	 jIBC1sOjJ3Jaof6YH0ayhIudEDHRcRCY4WnstejDQiJV07b8VVBtyAV0rEdXeXAORjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AH1HFVRZ;
	arc=none smtp.remote-ip=91.218.175.141
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E501606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 16:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E501606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AH1HFVRZ
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=noWHeSNKGxwVh3J9Ek/nfEzkHrzSnwPA2oNDGdpBtZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797525379; v=1; x=1798130179;
 b=AH1HFVRZphl5OwQFVKACCb68TViLqYk6WVaMohBATyY5I3Be8RI0i0q8vLzEeMAb0Q+cA6ex
 6elAZwDiQim31lIdvE+rxPLQES1Wx6cDgpn0GyCIWvsJRCzGgcpjkrlSqLn++0jZe54B6X1m9bx
 D1r95IGirUX+iU3WUyFEH7Fw=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 43e9ee7edc57dc6d;
	Thu, 17 Dec 2026 16:36:19 +0000
X-Mizu-Trace-ID: 43e9ee7edc57dc6d
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 00:35:40 +0800
Message-Id: <DNN5JXKYN2F2.1UT4BZ38XW2H5@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev> <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev> <sashiko-outbox-273571@kernel.org>
In-Reply-To: <sashiko-outbox-273571@kernel.org>

On Thu Dec 17, 2026 at 1:10 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: pinctrl: requiring clocks breaks K230 DT ABI
>   compatibility
> - [Low] dt-bindings: pinctrl: Fixes tag predates canaan,k230-clk.h
>   header
> --
>
> commit 3fa2da2e8188f6ae70f3903a698d033849b71c28
> Author: Ze Huang <huang.ze@linux.dev>
>
>> dt-bindings: pinctrl: canaan,k230: Require the APB clock
>>
>> The K230 IOMUX registers cannot be accessed with the APB clock gated.
>> Require the clock in the binding so DTs describe the hardware
>> dependency.
>>
>> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 =
SoC")
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>
> [Severity: Low]
> Should the Fixes tag pointing to 561f3e9d21a1 ("dt-bindings: pinctrl: Add
> support for canaan,k230 SoC") be dropped?
>

I'd keep the Fixes tag. It points to the binding that omitted the APB
clock. A backport would also need the clock binding header introduced
by 44730eac1778.

> The updated example includes dt-bindings/clock/canaan,k230-clk.h and
> K230_SYSCTL_IOMUX_APB_GATE, added in 44730eac1778 ("dt-bindings: clock: A=
dd
> Canaan K230 clock controller").  Backporting this patch to trees without
> that commit will fail make dt_binding_check on the missing header.
>
>> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinct=
rl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yam=
l
>> index 0b462eb6dfe16..ffc3a8e148b67 100644
>> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>
> [ ... ]
>
>> @@ -103,14 +107,18 @@ patternProperties:
>>  required:
>>    - compatible
>>    - reg
>> +  - clocks
>
> [Severity: Medium]
> Does adding clocks to required break DT ABI compatibility for existing K2=
30
> DTBs?
>

Older DTBs without clocks will fail validation against the updated
schema. The driver still accepts a missing clock specifier.

As discussed in v1, the APB clock is required for IOMUX register access.
I'd keep it required in the binding.

Thanks,
Ze

> The canaan,k230-pinctrl binding has been published since 561f3e9d21a1
> ("dt-bindings: pinctrl: Add support for canaan,k230 SoC") without clocks,
> and pinctrl@91105000 in arch/riscv/boot/dts/canaan/k230.dtsi omits clocks=
 at
> this commit, causing make dtbs_check to fail.
>
> Later in this series, commit "riscv: dts: canaan: Supply the K230 IOMUX A=
PB
> clock" updates k230.dtsi and commit "pinctrl: k230: Enable the IOMUX APB
> clock" uses devm_clk_get_optional_enabled() for older DTBs, but deployed
> DTBs remain invalid against this schema.
>
> Keeping clocks optional under properties would preserve backwards
> compatibility and avoid breaking make dtbs_check if binding and DTS patch=
es
> merge separately.


