Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618538;
	b=oAdOOF1q1L7NYmXo9wgeVEYFxWWn/7C5c1IAxhrVvpzvbX4/FROwxMT4QRRekvEz4eMs
	 jlywn7reK26DZGGd2/1GVFM0mwSIL1yhlvoQcn0PKpjfcDhjLPL0JgEpYnx0watfYc6sR
	 V+jEQ2hn6Qx8IfxeHGXu2DkOC5aziUQQ1YDeX+fvh3oQj1r/t+ucdtTlTxOhjnpHoGg41
	 QU2LlIbAU2WJRk9H6YysAKqJX0Jw5zR2ujqM+QZN9cG4BBWpAyDC08Hzz5rhOJgNJQNHB
	 rYxxaU7nVwbtBvJTK6Mua9Ac9Ld1Qtpc0Za6LCmxlarbYnFz9hPNL5JF5l2iAotmNHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618538;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=EE34GnLdInbDAWSY2GXZ+/y7PPIvcPaCJ+uLBhOPkME=;
	b=ROgOJgyA105YyooeUvEMpxp3uXjBtzvnINzyOz7C1Mhvfras+cAb1evZ7/r7Fq68eCXa
	 12PCNEDOLXoc914XWmKKhHdJ5XlqRKiU63Dq1CKrbwluj8QgxnWjw4jDihFCIawCqGixi
	 gHACzL9Ndm1ODC6nxSTohgdxVZ74e9MbhyhfIv4n9mXBE8ew5s9ZXytyyGK/cf2xUKIDn
	 HLTl3uVrNfg+MUuPySzWrTdQJ3ZqnHpyoqC1l/CVITGPDE5qHisdILPf3JrK8LZXooYy/
	 +cahYJCS7uUYZrTvFryDwbidrHkLyXwT6/SG2AcuWaq87UiQx80uGG+swglDc84EefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qzWnqo6l;
	arc=none smtp.remote-ip=95.215.58.214
Received: from mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAF606A333
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 18:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EAF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qzWnqo6l
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=lb6F431c4IbYrROhn6P94rmsgQfbPI1B7EMRN4TJVMA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797618536; v=1; x=1798223336;
 b=qzWnqo6leGrko3XuJdKcOjKfHOO4vNtyH88A7Kr6FPO/ce7BcGjGAokZlQM8t/8CRoTc2oOu
 rHKkSyPIF6z1VgT1YusC5Tkl2yGPpiqjr8x8o07GAAtkVEiEwR7bfukFjdSschLw9rH55xH7dCQ
 Dj5j891+q2rwRp43wBlY6eI0=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 77d6a07203e428db;
	Fri, 18 Dec 2026 18:28:56 +0000
X-Mizu-Trace-ID: 77d6a07203e428db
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
Date: Sat, 19 Dec 2026 02:28:12 +0800
Message-Id: <DNO2KMRIEQLP.3QE7OJQPOYWHR@linux.dev>
To: "Conor Dooley" <conor@kernel.org>, "Ze Huang" <huang.ze@linux.dev>
Cc: <sashiko-reviews@lists.linux.dev>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 3/4] riscv: dts: canaan: Add GPIO controllers for
 K230
From: "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
 <sashiko-outbox-273577@kernel.org> <DNO07NW9HB6E.3NMNNEM2WLND1@linux.dev>
 <20261218-ferocity-boxcar-c5f2c38ed41f@spud>
In-Reply-To: <20261218-ferocity-boxcar-c5f2c38ed41f@spud>

On Sat Dec 19, 2026 at 2:25 AM CST, Conor Dooley wrote:
> On Sat, Dec 19, 2026 at 12:37:13AM +0800, Ze Huang wrote:
>> On Thu Dec 17, 2026 at 1:12 AM CST, sashiko-bot wrote:
>> > Thank you for your contribution! Sashiko AI review found 2 potential
>> > issues to consider:
>> > - [Medium] riscv: dts: canaan: omit RST_GPIO_DB reset in K230 gpio0 an=
d
>> >   gpio1
>> > - [Low] riscv: dts: canaan: gpio0 and gpio1 placed out of unit-address
>> >   order
>> > --
>> >
>> > commit a3f36fc468895deacb7f114590b68cc89220b5cd
>> > Author: Ze Huang <huang.ze@linux.dev>
>> >
>> > riscv: dts: canaan: Add GPIO controllers for K230
>> >
>> > This commit adds the gpio0 and gpio1 DesignWare APB GPIO controller no=
des
>> > to the Canaan K230 SoC devicetree, mapping their 32 lines each to the
>> > pinctrl controller via gpio-ranges.
>> >
>> >> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/d=
ts/canaan/k230.dtsi
>> >> index 6dcb628a960b0..86929ad3c5286 100644
>> >> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> >> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> >> @@ -109,6 +109,118 @@ sysclk: clock-controller@91102000 {
>> >>  			#clock-cells =3D <1>;
>> >>  		};
>> >> =20
>> >> +		gpio0: gpio@9140b000 {
>> >> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
>> >> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
>> >> +			#address-cells =3D <1>;
>> >> +			#size-cells =3D <0>;
>> >> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
>> >> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
>> >> +			clock-names =3D "bus", "db";
>> >> +			resets =3D <&rst RST_GPIO_APB>;
>> >
>> > [Severity: Medium]
>> > Should gpio0 and gpio1 also specify RST_GPIO_DB alongside RST_GPIO_APB=
?
>> >
>> > Both nodes wire K230_LS_GPIO_DEBOUNCE_RATE and gpio-dwapb exposes
>> > hardware debounce in dwapb_gpio_set_debounce(), while reset-k230.c
>> > defines RST_GPIO_DB as a separate reset line from RST_GPIO_APB.
>> >
>> > Nothing in the kernel deasserts RST_GPIO_DB.  If a bootloader or kexec
>> > leaves it asserted, debounced GPIO inputs and interrupts remain held i=
n
>> > reset even though PIN_CONFIG_INPUT_DEBOUNCE succeeds.
>> >
>> > The v1 discussion noted that hardware reset defaults deassert
>> > gpio_db_resetn, though that does not guarantee its state across
>> > bootloader or kexec transitions and leaves the devicetree incomplete.
>> >
>> > Supporting both resets requires raising resets maxItems in
>> > Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and
>> > switching dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared
>> > reset array.
>>=20
>> As discussed in v1, I'd leave RST_GPIO_DB out of this series. The K230
>> TRM says the debounce reset is deasserted at hardware reset, and I
>> didn't find any code that changes it in the public CanMV-K230 boot
>> firmware sources I checked.
>
> Probably worth at least noting it somewhere, maybe under the --- line if
> you consider it not worth committing, so that sashiko isn't complaining
> on every iteration about this.
>=20

Thank you Conor, I'll note.
