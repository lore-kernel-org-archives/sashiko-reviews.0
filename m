Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887522;
	b=IM5gl1GpGlVoFiyjdEfIGvxmkcQ6nsHVyDrEUFvnNHJHsi2be69TpU3as8yWpFkGZdba
	 LLjB4xKnZcLKBgsGnnn9Qu4ISaRpo439TMoseqn3/hpQ4sKBpCOBL+Ny71j2t1F9+IYVm
	 2UuH+lzF41Ghd0fACqn+QteqRzduB921hZIPz+0L2f6WqBCOyTw5WYK1jago0rv/SsrM7
	 IV6pS+CcjaFd5v+GLAnl6A+SO6eOb4QI18v12b/Vi8NYWitOoy1mQ8DLigzENaKKt/fJI
	 +MoVo9tLoTUFK9X89MgqOsd1E8GBC/9G2TBcrm1juhQJKG6EpBjQkGYiyfG/HHtBJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887522;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=X0GVUfB/8nK9EUOaNu+UfJM4LuDqZQ3aQNb58vE04Q4=;
	b=xdor8P5Ol6HRGqD/ky/roXboApKloPo8iJY9dgBqkmynE32c+WxIfGSaG2M/5/YD53Vz
	 HbeRT7PcPcalK6HRJYP+xbAC3TltUnDyq/M75VcD2Mdxm1aNOGexfXX9k8din2qZozH2f
	 MUjp0dp4Jr5I7K8wGn5+LopDpsMAKqO6Pw9Ea9dsGVDJ8xk88NbA0TJspqEYypmZbU2L/
	 pNBmrwICw5zTBnBpd//tTna6qq5tJAp1nkRi+D8X9LSvyVyyr6av2VjOrd0QerUhhoV3l
	 s3qJ/K2onRrKy1p31b06SSgfd9jBCNV5gUUO71D33YCoUeARy+RkcmzSXmvxSi8vqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WfHYcu/+";
	arc=none smtp.remote-ip=91.218.175.127
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90626606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 07:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90626606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WfHYcu/+
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=TTYs/FG7Ek0cKF/xOo+p8YZhL2HgLLzcHtUBR7blVCQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887519; v=1; x=1797492319;
 b=WfHYcu/+yDVvY4YPKjU2hE1VnQ0EcUiExzErqZE/mPW+gU7vHusVm4JymFDWkX5S7DrlDO1P
 8ZnKWzw4WzUKL8cCTrq8ijYnIF1f28cWuxXV4iPQzscCUKM4qqOl7ocC9Rdb+w5fC81U3Tocj+t
 uit6UsJ3VQbe4dD/f/XkNKT8=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5fadfc8bab7ea928;
	Thu, 10 Dec 2026 07:25:19 +0000
X-Mizu-Trace-ID: 5fadfc8bab7ea928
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
Date: Thu, 10 Dec 2026 15:25:15 +0800
Message-Id: <DNGVGOVVPYPY.FME10EOYLJX2@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
 <sashiko-outbox-257329@kernel.org>
In-Reply-To: <sashiko-outbox-257329@kernel.org>

On Wed Dec 9, 2026 at 3:29 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv: dts: canaan: gpio db clock uses upstream gate instead
>   of leaf rate
> - [Medium] riscv: dts: canaan: gpio0 and gpio1 omit debounce reset
>   RST_GPIO_DB
> --
>
> commit cfaa5265e08bbc9d20fe1dc44e675d9394442e30
> Author: Ze Huang <huang.ze@linux.dev>
>
> riscv: dts: canaan: add GPIO controllers for K230
>
> This commit adds the gpio0 and gpio1 Synopsys DesignWare APB GPIO control=
ler
> nodes to k230.dtsi, each with 32 lines, interrupt mappings, and gpio-rang=
es
> referencing pinctrl.
>
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/=
canaan/k230.dtsi
>> index 6dcb628a960b0..d797f3a90921b 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells =3D <1>;
>>  		};
>> =20
>> +		gpio0: gpio@9140b000 {
>> +			compatible =3D "snps,dw-apb-gpio";
>> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
>> +			#address-cells =3D <1>;
>> +			#size-cells =3D <0>;
>> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
>> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_GATE>;
>> +			clock-names =3D "bus", "db";
>
> [Severity: Medium]
> Should the db clock on gpio0 (and gpio1 below) reference
> K230_LS_GPIO_DEBOUNCE_RATE instead of K230_LS_GPIO_DEBOUNCE_GATE?
>
> In drivers/clk/clk-k230.c, ls_gpio_debounce_gate is the upstream gate fee=
ding
> the ls_gpio_debounce_rate divider.  Binding to the gate causes clk_get_ra=
te()
> to report the undivided 24 MHz osc24m clock and prevents clk_set_rate() o=
r
> assigned-clock-rates from configuring the debounce divider.
>
> Using K230_LS_GPIO_DEBOUNCE_RATE still enables its parent gate through th=
e
> clock framework while matching how the sibling UART nodes reference their
> leaf _RATE clocks.

I will switch db clock to K230_LS_GPIO_DEBOUNCE_RATE in next version.

>
>> +			resets =3D <&rst RST_GPIO_APB>;
>
> [Severity: Medium]
> Should gpio0 (and gpio1 below) also describe the RST_GPIO_DB reset line?
>
> drivers/reset/reset-k230.c defines a separate RST_GPIO_DB reset for the G=
PIO
> debounce domain alongside RST_GPIO_APB, and nothing else in the tree
> deasserts it.  If firmware or reset defaults leave RST_GPIO_DB asserted,
> hardware debounce configured through dwapb_gpio_set_debounce() will not w=
ork.
>
> Note that wiring both resets will also require relaxing resets maxItems i=
n
> Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and switchin=
g
> dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared reset array.

I would prefer to leave RST_GPIO_DB out of this series.

According to the K230 TRM, gpio_db_resetn (LOSYS_RST_CTL bit 18) has a
reset value of 1. The debounce domain is already deasserted by the
hardware reset default and does not rely on firmware to deassert it
during boot. The downstream K230 SDK does not manage this reset from the
GPIO driver either.

Explicitly managing RST_GPIO_DB would require extending the generic
DW APB GPIO binding and converting gpio-dwapb to use a shared reset
array. If runtime management of this reset is later found to be
necessary, it can be added in a separate follow-up.
