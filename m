Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977141;
	b=er+SDGzW8hb5n+RanfFEOfiTvG89ceT7vWL8qH7mQd8Tm78Xj0vi+1Ivu/X22bbfK9r8
	 CzGRXIso3H7d9oWs37HZoYzF30DA8OQADe10KhZIUwVr25pK950oAFxoWu/8gMvX3TpTj
	 c1h0wnX60WZQZoBFYqeIZZ2m1zZoln87jHkgl3pek8FR9AooT0pvY9dhZj8xSUpdoyys1
	 CLe726iPpFgnBiy3RNoSNJE8EpNf/FUAR7IveEKd4Nr25ARI3ZucRLEUgcxbDMrHqjAKy
	 qkCT/jgr3CgN05ZaJ/zKYh+e97pMjnGQKjGz/GQO3HVQ/Tcp1rN+KaE5nPcHCb7CGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
	b=z7SCTypMtTQcwK4AVLcx7itf2aN14y1XM84xpDwfrCcBENRAd6yvD0kBw8vJ9dX71SAc
	 ETcyGW5/ribLyIV4FW1Jgb71J+4YOOViBEJy/m5Bgy7ic5Xcy9HkdXvExzRIc25P0F5DI
	 bSl5K435I3CgijTVL/Ekg7LUnhGOti+hWIlcX+XaQfoFLyd5GiNp8iAlr15FmTA35AAyH
	 j4QK8cpKHfb0S/lKyYte7nHJPddaoGHH4yAdxGL1OBaKszu4SY8UQoHQOEXRMpIC+ha2C
	 Zh38chk7uJ0czoVRUNddqaArIKKLtyTVdjDrmh60h4d8qDlY48oy7Cd2s7czC/8qLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MGCODiT9;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF03606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF03606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MGCODiT9
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4075825e9.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796977140; x=1797581940; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
        b=MGCODiT9P5Izubmx+ZcIr2n7p86icIfHXPb5nh6XiHHdBceO1jH+T10r4kGqnk3//r
         i5qUkc1dFTDbSrEvm2GUjEymVsyPFIlFcyLDR7kiBErnX1TI1j+lDISNfbG6r3TL4yeP
         DztNEFCwv7vJUFT+r6loHMwFML9AA0+N8qjKhHxBTOW3z9HCHT0kebN4t6YcAWWRaZ0G
         D5GfeT0VG5fZ4EtyC1AgOiyIPuUYdJxb5sgYkRJzAM8A7qs1wshhH0kF+RJC4XCOOpuz
         ldVnVSEqx3Zcxi4/SezJvYlFs9f91CudXDzQdn2CfiX1vleniHT0NsflIY5Dy5waXWct
         QH6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977140; x=1797581940;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
        b=rYZmu8TRua9fV6cs3BgY0hB66n/A3AkYjwiZrkwoosQ8+pU1BRsz5lWeaEh5oe0su4
         9RdtOM5UKRhHNZKibO8D9xi1Eq2JBG4CNWkuu0T3FR0kU3OPtb83E4//ABzIMLfxsiIN
         6r5yjw+pbMMoJZVnzlH6vZOQ40cGE4etO5jgOdQe1rnujLzcPXJyo7n0ABG8NXggXWkW
         pKYhdcLZCdT5IUwgaIip1ABeclcC1gvxsAne1hNSF2hvooCbfmKHYTZvJskf5885NzlD
         lfUIYmLdlxqiAUwBzQXHR76qeJx9bUSp/aEbnO0V1/6KORn9eR2ivIZRjsaTQHrCphrS
         20zw==
X-Gm-Message-State: APuU4Z+Tbq2Nn9xO8LQe5QMqy4xFN0hjiD7fSSvb4gwMVFcdSdVfORLD
	TBZIsGyzl0aLFo9szbGBNg0x+LvDg+Y1F5KgHSvR8G08IClDyzBX2zxkujyISALMNPbjr0l57GD
	YZTu9I7c=
X-Gm-Gg: AZFdTZc5ZFh+ekDC7KRfn9hSYQD65ZD7NMcATP4v8vKGJy6iRMTlbVPM1YriHijOWxW
	1D3T4FPXmLNOa1hTiCgovOq7S5janGoMsNoSuMOWjcIHZD3ARu6GnswJCx+3NM3SJ77MHomWkIE
	dgBxNxvFYfWxjo/PGuLY5CZBTDumkm06xu0hWqSfipfw65Av1+EWLnI+By23/SkgbC2aEZ8jd87
	lTgnbD+vDymCI31XEKIpGvZt+BvsUTVKKtUEyXtPrUtYAejYu2S4SchrEpXPOzUQ+jU4FT92y8c
	krgAvpZ7ZOaHXdp3sj/ZG0aP3hH+IZS1JTr1cmFW1OEk+y9jeeZpj1AlYXaNAaa4PNQeUsbDsct
	b897X4buYeQCy5nVePg0He5jdowINRX1yfLlvMHHXdDTuuAfQN6dWDX/BiHV10ueLvu1Wslu7mz
	1Ngz3OUzbP0UUXr62t3362qL9GvfKPT0PFXbcaIty5tDMQ0WoCFLYTI+9iJMw99Tje5Npw/femd
	rBrYYZoPgqtG8NClxyJGrGLYKEgjN/ZeXIBJToGCTTSicHPqu4IyDhLF0qEbp3sdz/qtDnaD9Gc
	B5XY2lA75vsf5belNvAG7CSlM8vmRx21CYuKksbqmw4P9OBE5ZKdyp/ETgAgjdnsHqfL7AL847w
	sumQVetgO5pOTcHa/UhcZ5tN1ftCmQ541ddpV
X-Received: by 2002:a05:600c:3b07:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc27b6b49amr30460375e9.13.1796977139865;
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm28334755e9.7.2026.12.11.00.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:58 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Message-ID: <axux3p3acAvbbucK@macbook.tail959722.ts.net>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
 <sashiko-outbox-262838@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-262838@kernel.org>

On Fri, Dec 11, 2026 at 08:05:11 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: amlogic: s7: adding clkc_periphs leaves uart_b
>   pclk unclaimed
> --
> 
> commit 6b26a8f7abf64c34323dc327ac104196c960645e
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: add the peripherals clock controller
> 
> This commit adds the clkc_periphs peripherals clock controller node to
> the Amlogic S7 base devicetree.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index 79bfa03ced9d8..d692b77acd325 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > @@ -162,6 +162,40 @@ apb: bus@fe000000 {
> >  			#size-cells = <2>;
> >  			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
> >  
> > +			clkc_periphs: clock-controller@0 {
> > +				compatible = "amlogic,s7-peripherals-clkc";
> > +				reg = <0x0 0x0 0x0 0x49c>;
> > +				#clock-cells = <1>;
> 
> [Severity: Medium]
> Does adding clkc_periphs without switching uart_b to its real pclk break
> boot and git bisect on Amlogic S7 boards?

it does not.

--
Carlo Caione
