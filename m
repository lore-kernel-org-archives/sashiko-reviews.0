Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352184;
	b=EJXNvaCho+zhgutjP4jC7D4C80sw0iEQ6/5bnf6CP2jZsjm2OjTdDtcdtOVxvmgm7fdI
	 2KweAy6xw/4VdFIgcrAR+vkXdaVU0CuFC4ex0Fqel7w9nVlr0Upw9Tibna1yI1fDIoRlC
	 nMTDb7SAIU+meZ2q0/YtnPvFJPQntJAqi0aQRB88c1wNIDDa+t/b4iRt+W+avnAL2/nE7
	 aX0oOb6J4Jen5FkLxoy6ur7MQFuFPN0LEAJO4GYOB8DDmqGNv2LhDmzwyk/S7TRNVSiBk
	 LUO25cDkC7I5X2TEFX0mSDEMNRdmiGu5jkXHDp62upNbTNlQz+nQG6Rig1hNqyEkEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5H3MuGpHVzKcncH449jemRrt2ei+hruV+g0qEnN9Ttk=;
	b=TeGesnuBnlbry26lypvEl3rYh4daZH6fTj6ew0VMv2hkuQNXPV78krUr7eQT2H+zWV0/
	 0YOYCWZb66Oa+pS9i0pw0cpG+PAXJrraEX6H4n1oVRSSHuQQkc6LpnDVmBlnTiBbTYJ6/
	 ItSCuCBnkkjitCJDWKPyfUMaG+Dpx6VM8WrFrq1Vjyr72zRWyWgUiRcBb8lP/pEkO4dc6
	 jRwmCEwPCdjTyPtY9bMSZ7pWyISHrKlWTLlCSOx42BoTC28OQPX9ObqH07v+qrrby/nzv
	 wt/Q4vcHoXedf9WfifPZzs9CaTrZxiOZqBAnEFZMzF6/2TB2HXfJg42C5oNh4OIbtQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ac2Qrh7O;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074B3606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 02:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ac2Qrh7O
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso91685b6e.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 18:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796352183; x=1796956983; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5H3MuGpHVzKcncH449jemRrt2ei+hruV+g0qEnN9Ttk=;
        b=ac2Qrh7OmiddlZAYkdyGrH9t9KiHHF7iTCIkNeN0u4ZxoSUPg+v0YVV/fAXlSF6CZq
         nQV55gsNARylvGdjoFOJaRYC/WyUzqCuQuGwGLKf3iv1RKZ5+lboZcot1m3SNK3NYaLA
         /jULuJGYWXuI9UDuI+129hOIEtjmDyp7lVeZM7rQOrnHTIaLP1/wOI9gLod80NzhJ/fz
         4dn1HKMxN2O78MjC+N2gSVVEsMAEmU5JyTwWpkz6XfH6wsmM1M6CGUEM8IqSPXgj+Dje
         P5/oHHxLdvlrniW5CHtOzPmOff1RI0GZ+LXkrv/QXMoAbdWqjhM1OChu8rV6ErjCr5KV
         lq1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352183; x=1796956983;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5H3MuGpHVzKcncH449jemRrt2ei+hruV+g0qEnN9Ttk=;
        b=N93oiSg8QWtwyS55QzFELeoCX0zwbHrXpCOEVbF+MoBdT+jiQTnY015WoC2XztWPy3
         IMgJoXWO8Dc7Q3tMKLGmeF7ls/5Z/DCA3oQQnBaqqR6i8XqApm/I3jTdysMEYwgNKeL3
         MydrDgytvSrAZCz4vY96vZ3EXrDESrLgkb8uukbI6sUS4b43zvi3pCoyp7IODp4knqM6
         /GfeT8BY5PqoVGo8hsDmR7zc7XnPZg6zNyC9LpsrETuyIjj27OWCmA075xVDNR0Od4zb
         CSWoOu84AEkyCI9/8oQQQrQlBf/y8BIwjNaoY0fgaZI/vCrl+HDeR1rsQn0DIdj07APL
         ck0Q==
X-Gm-Message-State: APuU4Z8WroM9A7T7CfCxm6auYFZ/tDtjdLgIraaWuRQgPEKOoeMXVkWP
	s2L0DE82NkQ4EeH3c7APmC/NiZeKXsYx8euvvuY8pdeGrkrgnBrnADpO7krwS7JmyFdcVcw0NUl
	IlJ1nu55u9b0z
X-Gm-Gg: AZFdTZdCYbtIqdnEG7wdTJp/Kd28V1rGVfm4psoBnnAbk4agKyze/BUf2hbzktReLUi
	NemWz4ANtMEAs+8tV6KfFSXNRG5fnY5j1gVSOmzEvfurbWwHNcglSISXtlgc1CgGdvzWilQNo5o
	EyFlVq2ZamAsXaY1ZDfFszuGfPK1unPfvFGJl7l29D31K1am/XC/qZyJlXT9fhsUfRL39mrFSK9
	Ct66RaSO7TuTkZIde7qh1Cb3Dvh6EP3guD0frnoz//CVmgZ/bu7UiNBM2aJq9nFJzYRndRxGaDW
	2gk71/zPYw4b49+HJ6Qhl1RiHYwAddCB/xRbZP195KQKbuxdIRnP2aLtDSOlk1QUmBJ6/ijBFRc
	jnW8L3bLzJVf86T36LknmJZL3UKbf031mUHPDU5P0bLFemfQNzXNG3TrwAhcwDkGbjNNcLsYroQ
	A5HP1RJzEdMaFo+vheFQqFU7w/QsLdHaDQYz6y2QJE+Fonz0RMMg6s65AmmCMxgSl5XRaXU+9ti
	h0wrZLQKzDgbG8ezcIZqLk4SbKzrCDvlx6ujjbVWUvBhjPUtXrW6n7B28stxkRc+ognsnonuKTs
	l23ukKnPj14F2puaUnaVQTXsOYplpJ0=
X-Received: by 2002:a05:6808:1811:b0:567:c9d6:b2b2 with SMTP id 5614622812f47-57f20806496mr638454b6e.47.1796352182945;
        Thu, 03 Dec 2026 18:43:02 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm572711b6e.7.2026.12.03.18.43.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:43:02 -0800 (PST)
Message-ID: <94d0865f-df47-463a-9f41-9acc07d4e9a6@riscstar.com>
Date: Thu, 3 Dec 2026 20:43:02 -0600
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
Subject: Re: [PATCH v5 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-5-elder@riscstar.com>
 <sashiko-outbox-248633@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-248633@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 2:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: BAR4 translation fails for TC9564
>    clock-controller@1004
> - [Medium] clk: toshiba: devm_reset_register() frees aux_data before
>    auxdev destroy
> - [Medium] clk: toshiba: devm_reset_register() leaks aux_data on
>    ida_alloc() failure
> --
> 
> commit 179c9f9b50bcdb23af6216cf3aeac69795b3017e
> Author: Alex Elder <elder@kernel.org>
> 
> arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
> 
> This commit adds a fixed 25 MHz crystal clock node and a TC9564 clock and
> reset controller node under pci-ep-bus@4 in the QCS6490 RB3Gen2 device tree.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> index 682bcbc0b466b..87035745b6720 100644
>> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> 
> [ ... ]
> 
>> @@ -969,6 +976,14 @@ pci-ep-bus@4 {
>>   					#size-cells = <1>;
>>   					/* Map 0x0-0x1fffff to BAR 4 */
>>   					ranges = <0x0  0x4 0x0 0x0  0x200000>;
>> +
>> +					clock-controller@1004 {
>> +						compatible = "toshiba,tc9564-clock";
>> +						reg = <0x1004 0x10>;
>> +						clocks = <&tc9564_xo_board>;
>> +						#clock-cells = <1>;
>> +						#reset-cells = <1>;
>> +					};
> 
> [Severity: High]
> Can address translation for clock-controller@1004 succeed with dev@0,0's
> static placeholder ranges?
> 
> During PCI enumeration, pci_setup_device() -> pci_set_of_node() binds the
> static dev@0,0 node to the PCI device.  Because pci_device_to_OF_node() is
> then already non-NULL, the final fixup of_pci_make_dev_node() returns early
> without updating dev@0,0's ranges property.

This is correct.  This is a problem that must be solved
by another series I have had out for review for several
months.

   https://lore.kernel.org/lkml/20261105212412.591931-3-elder@riscstar.com/

The series causes a PCI function's ranges property to be
updated dynamically, even if the devicetree node for the
PCI device is non-null at the start of of_pci_make_dev_node().

> When tc9564_function_probe() populates the bus, of_address_to_resource()
> translates reg = <0x1004 0x10> via the stale BAR 4 range to 0x85004, outside
> pcie1's 0x40300000 MEM window in kodiak.dtsi.  of_device_alloc() then hits
> WARN_ON(rc) and tc9564_clk_probe() fails with -EINVAL.

I no longer recall precisely what happens but this sounds
about right.  Without the series mentioned above, address
mapping done by of_address_to_resource() fails.

I think this report from Sashiko is correct (and fairly
involved), but there is a proposed fix.

> [Severity: Medium]
> In the bound clock driver from commit "clk: toshiba: introduce a TC9564
> clock driver", does devm_reset_register() in drivers/clk/clk-tc9564.c free
> aux_data and the IDA ID while the auxiliary device is still registered?

What follows are repeated reports that were already mentioned
for patch 3 in this series.

					-Alex

> 
> __devm_auxiliary_device_create() registers auxiliary_device_destroy() as a
> devres action before returning.  Registering reset_adev_free() afterwards
> means LIFO teardown frees aux_data and calls ida_free() before
> auxiliary_device_destroy() removes the device:
> 
> CPU0                                CPU1
> devres_release_all()
>    reset_adev_free()
>      ida_free(&reset_ids, adev->id)
>      kfree(aux_data)
>                                      tc9564_reset_probe()
>                                        aux_data = dev_get_platdata(dev)
>                                        aux_data->regs  <-- use-after-free
>    auxiliary_device_destroy()
> 
> Registering cleanup for aux_data and the IDA ID before creating the
> auxiliary device avoids both the use-after-free and early ID reuse.
> 
> [Severity: Medium]
> Also in drivers/clk/clk-tc9564.c:devm_reset_register(), does the ida_alloc()
> error path leak aux_data?  aux_data is allocated with kzalloc_obj() right
> before ida_alloc(), but an allocation failure returns dev_err_probe()
> without calling kfree(aux_data).
> 

