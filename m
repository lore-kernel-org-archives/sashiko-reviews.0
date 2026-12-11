Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977115;
	b=lMdeKSQGtKgv45/wD7qEDbYH3t3ib0W3TQ+Gr0SnftGLCx+q8S38N4KsjjtyVt9rQZTx
	 dUQWNdjY9TBEVqzYqgfuzk+fZkNppPsoHdx1v2ZtVy/lEFnfNccXtmyxzVx3kYwPh4D9s
	 R/4Ytczn/cb3fsZXUPYVmQU2FdFBY2si8Eh0gBNi44ALao0nzWaeBotHaRcrnFP6O3qo/
	 bbrdMBbXUAgZln9F3GovnakO7+mCZ9f5+aHqlUI1MJNQB6d/nIvzjJ/ZFIfk0LytZGrsJ
	 YX/oQJBsSUY8246nb7KHlHPBKJBZrd+6EAeUq/vJmJ14ZB8gQmWM5Soit0YSJ/Ewa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
	b=aNeBpeOHW7NdiGSMR3C1VvxXVN1JmsOwDxQZO22mghEg0bDvFhI/H0rIHXxPDwcwSz/1
	 EJnz3KYqDOLYSXW9uTA/TBYFMS/S0pnzE/wjECvWUT5IYaXljO3YQb2Domq3Hpcj/KhBr
	 aJ5boQJxLjjA3d8y+4IEAhhP9wNdjTEeNa8IEMFALo8O2Y/IR5wcyxXy6uFQv5EOLLSHO
	 /9n6nh96hfEv+pQkDKcif+yA6wbvF9N58/p1yFdQ87DK5/RcjjQabije/MD1IKfebNHkA
	 1AhdOL0gQTEgByvJX9rnsFLbZ+Ei2ipsNbmu6eSaLkRdQeP78Mtz2wKD+DiQ64OH1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hWcEHHhE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F1A606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hWcEHHhE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so5776415e9.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796977113; x=1797581913; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
        b=hWcEHHhEKSe2IUrrCn1bF1qmUu/slDoJHYAf9HqwY1tzimR3nojA9pEJwm6/d3k9Sb
         s7AAksBv/zBGE0qvG0p752U2pnCWgKARV3BRzaY6FnwyUmsdb1dPYLDWxoGxghhfWFgn
         Kjp7H3OI/zO4JKns93ZY6c9uYzkrwlYFzHn5UaDR2FnBlKR1TYa9ffIPijazxzx0e7Ec
         2DHqKnnZ8dGeWMaU7YIL5UUpEcYUrVw1l1orl4V/ikvGPajrJ9uq+xxZZEgq/J9yN+c+
         4vfciKOTqMh3hxR9SQWrT5A1IyLjZxCqug7KakoF2Ylx1vo926zDIwfutr9kiKbQY/hZ
         jkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977113; x=1797581913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
        b=eH5a1YUTow51PKN6zPzJ21I8gtOhex5B+pwX27u7PA4Zh0X0U4po6+EVgwUjXuk7+l
         0pf/BmLcUW+9Rnn9RGbEiELwK36eAwbAYf/BqEMVgecJB6VnplPxFmeVX4SsOTOGBrFt
         dLxuoHh7QxdaZ6awjqbK5MFHibZhPMTMa59VBd33EXehu+cbwgKAEcSh1AE50MeTjBVA
         +uuCxmXH5go+W4zgNpkmu5nRvkJDmrLI7P3s0wLJAVD1vsY5hjrgvC02Tb4Fv06Ci+Kb
         XFiX2iVYmM0MyTu8rExUtgiUyBXLX5DW7ZufFUYGyJbJr97orVzW/IV8pNC3LVBkF7Sc
         Jx7w==
X-Gm-Message-State: APuU4Z+X8nxulQC/BEH3EDuRP679poWtGOG9zmxoCdOnSmYM8duiTJTF
	orvjioESn3fyD8QqvGCiEXA7yL/txubDEhE5sUOJqrrk7ACA0LbsUCOsm0onavms7z7SmC5YYZV
	1PCEefYY=
X-Gm-Gg: AZFdTZdaqI5W1s3wI7H3VPUo4YCr8u3pNLFgMiwnhM8at01fwSh2z48oAAWm2Ppo/Ud
	QEoHpMU9pEgOGoQpPNEmm4S5nzUJWY0u5gZ2vr1PZEDs4ZeDfjwLHhXw549Vzb+DCk4uZdoGcmO
	PxzurXzvljLP3QrY8T9HYeufi4Qol3OAsaYDql2pS+FbW8r/AqKJ8GCVgepW5qdKYa8U+Cjhw/5
	W+9pes2aehksOM6Nn08KBG+Up8AgzaL9qObI9l2r9AsElw9yyQ9EK6+NlfcuYsUsfQ17Mtx6rDU
	KErlWnG8ViMzrVNATEgjsBPmQUpKnY1FYB5Easxv/fZSfEE87vMo2QQMpEEJuGuRQTgiJzLx9xu
	vWrDHSJtKDouryaPAAGHVvR7FfxMFPU2QRfdZZw588bnhNPB/eL6ORcQB4PwkaVDL4hg5a1FIQB
	mhNZL6fycwvgdB22/Z3YyyNATeH7hEXT2jN9J3svqVjBClqn59++jLl2MDsgkcvBTPDnVKR6xMs
	rBhbVk2YaOB/1MrXnMMsH8V+/dy69vKbrumSnzaDtCwKSdUG9gylMTdrDRDcxjrk4m4P5pJVaA2
	wbCWj/AzsHkoMuHe5HKM4xIvt3ldXqUp7Doh00jO4FuvIumJQ1D3hKzwJW4X28BrW/e0rUZ8ZVY
	a1/1GhKVoGmToH+/haS/tOudrATEMqdIY7reMmOSlE25u4FFI4iS+552Q+A==
X-Received: by 2002:a05:600c:8b0e:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc2bf9eeb5mr13237765e9.4.1796977112643;
        Fri, 11 Dec 2026 00:18:32 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm35286815e9.5.2026.12.11.00.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:32 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:31 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
Message-ID: <axuxwt35ZKRKJM_R@macbook.tail959722.ts.net>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
 <sashiko-outbox-262834@kernel.org>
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
In-Reply-To: <sashiko-outbox-262834@kernel.org>

On Fri, Dec 11, 2026 at 08:01:32 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: amlogic: s7: split uart_b pclk update breaks
>   bisectability
> --
> 
> commit 3cfb46a062e33ea06ba24375b62bcbf0141fcbf4
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: use the real UART B pclk
> 
> This commit updates the uart_b node in the Amlogic S7 devicetree to use
> CLKID_SYS_UART_B from clkc_periphs as its pclk instead of the xtal
> placeholder.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index d692b77acd325..80ab60c0eca11 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> 
> [ ... ]
> 
> > @@ -217,7 +218,7 @@ uart_b: serial@7a000 {
> >  					     "amlogic,meson-s4-uart";
> >  				reg = <0x0 0x7a000 0x0 0x18>;
> >  				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
> > -				clocks = <&xtal>, <&xtal>, <&xtal>;
> > +				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
> >  				clock-names = "xtal", "pclk", "baud";
> >  				status = "disabled";
> >  			};
> 
> [Severity: Medium]
> Does splitting this update from commit "arm64: dts: amlogic: s7: add the
> peripherals clock controller" break bisectability on S7 boards?

It does not.

--
Carlo Caione
