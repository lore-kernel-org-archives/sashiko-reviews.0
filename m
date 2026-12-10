Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921947;
	b=0Y15TQadtw46PXJsD7LuvQrfUy/tBFLJrrodvCo2g1JSD7rTbtUmfeGwxpwg1POOBFiV
	 TmOBWYCC5Ce7Ye7hJu0AUPNzJAQ61M5C1b5prRLB8bPMQ/lA2Lw0fdVuSyBSTOQ0BW/en
	 4ECsWg+Kqdg7SGpaWE7kR+6hvdkS0TSioy3R821/uf8ZqP2NZ2FGziepp5pbneT5yiKSk
	 xnZfV3tJGiGlisX/simJ2BE2BdkyNCYLdoJoPJX3XdDVjQV4RUjNmPapu7oi8cvtTVON3
	 UQxCgBI+qPmU/qa2IEnos7fq829qmUC9kBrZTisJ+wL/iMt2Hx/0Rs9tynjuSK2iioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
	b=pMAHbgqeNt/ecC6HWrdPbiVEUytF+XGa+BTjpT4uf9ss5ifdyq0SsLR8NVwkZXBpKvTY
	 qchVabLPw6Cm33eNALFyIcmHAWkXaFt0WEB93pChDMt+iT7F7cdX7PUJZ+SrN/o40taek
	 +ib9k9ocx706qJEjxSJciq0QebC1CwKT0e4wHW5kU7nMu0VHW6DIRQspLqfrFvDf7wyp0
	 93822wrspHnnslAIDzg7PBoT6swJTA90I/RirqTmBB0pAE7DghXz/MNdboJNLPZlY7vPz
	 vZMpM+yvJkFukWZ7miSJnhaSY8qcusYESNQsFpLsWZUN6k4aegp8yqJvIQ5oJnW256w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOkILcHE;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6C1606A330
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6C1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOkILcHE
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so796134f8f.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921945; x=1797526745; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
        b=uOkILcHEh9A5qJF9eh8ScOFCdY9hed0UzmQKAPZqLCMMuwdmfEzpg6ZJVK6lgzfeUk
         oorHONTI7jopzjuZzEd0yd7XZHYToqBxawa4tT5bRWaolicjJRfZPFX5+VHzuxo3KV43
         1SddKK6hak+roYErY+dKkCyT5XA+FHPKcgH5u+JnbIDdPXzVdXegb8Qtm5CVrT3INomG
         CmfixZPQ4ZBLExnUnSfzV2flMNuH/2KdfGngfyxg8J/uDtvn/wb3PwUWNlq6vC1vSAmy
         7+OiwHG8+rv6O7MXNF1s1zytsXfcvy9noH5dYdAzCwR8BuGVsOSi+5bRvQhaZ27RxEj8
         pGCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921945; x=1797526745;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
        b=nQXlUR05VFUXknSvDR3Hzx0jBPlZAOF3jR1j8DZGTgjkbhXfVJAMowaYTf+ttKuJih
         7dKLeZrg9AVtqUNpC1gvf4N2xD8Y727Mi6nUq/KRyljbgUEBZUc2y5FIoViZcpLWbo5f
         5Dwap3o55krbfG7lJNvpkA595PBeIj56kajaG1VGIFyzj21ViqcTJSY0aeomvtPShEj8
         fVjWLHyqHecD0BzILJ72nLd4/SYoKJNk0k13hQjpVGZ/bOSKE4WJNXjLny/Ox/Cc6m7C
         d26JQ8t8wQ6gREdS/6Z4Abf3KmqjcoQxDS6fnGJZsJrq2tdIWeKOpU22Z5DsX/Txq3il
         0OKg==
X-Gm-Message-State: AB4q+uE9sPHK3vw3Ns+HfuhU4K050+KpmuD7oWAE86EQNWEGk75yrlHA
	ke2Jux2AvJfOOMfxX5hc0u1rBSbx+dEbu+aSPqUkjPKVwmZmB0Wkr3BLPRvcDa0j
X-Gm-Gg: AZFdTZc1L+tBnVh1bk+ghuh/FSYsSbsepWpbA4zoirVpDkj/gGYhVu+kwiWpIHSWo0+
	9g6iJLvIg2ilGcOaz2M7EAtV5klGKVqtq6mthN3kBgINU4Y0FYqNMrvBtczqNn8Q+XT2kgEY0LY
	kkvE3KQDmPWNliLM1/gTPR7kTpmev1qZxuIQFXnX8wNSReHTTYDUWOb9LeX/9IZ/z/WYZO/NgXb
	ou6LMfPMUq8e5I1cS08EtZbVwayBYpI8SEe4l9S18NMYUNmINQu3QvlWcgMjV0bd7Mq9ptmMfnU
	tXD6dpC7dv3+leQoUxuV45vuAKYjNFy7edUQrMbZEctUBO5GT/DirXwbA9yFtsi/1KDRQHPtnre
	U77ysbMMDoaHBP/B7jfbjCp7W8x6Voq17nvLuIu1uyfaEwbQujmmO7g1hH850s/1yogx97Dv78B
	fLwgsNdZBiF2yOm4ojmeLCE+hJq39XLeB2CbId+wOeBeJ5FN12wVTNRW1UhLoSZ8uXVWIuZdYWC
	Ay02pf1D8TZG+ZUDt3vEV3ea/SxUfitmS302MTyc/jof8n9KBUeabo7Qk22UYYXEWWVy7p+wUDz
	eW9I4Hom05pENL6REKoQN5Jc7KWGxj5F6ATjXRwyNxCGJXoTPS6MYSBPN9uLjsW7xseMod2Hpnc
	aw5EDObNzWFG6meNQvDTh+L+e3pZ9
X-Received: by 2002:a05:6000:993:b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4e04737d7f0mr11191037f8f.15.1796921944987;
        Thu, 10 Dec 2026 08:59:04 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b21aeeabsm2548938f8f.33.2026.12.10.08.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:59:04 -0800 (PST)
Date: Thu, 10 Dec 2026 17:59:03 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: imx8m{m,p}-verdin: Add shared OV5640
 overlays
Message-ID: <crk5xrzrhez4hsbq7rig342drke5cwlf7iqewpk5tf5oak3li7@3m7hbsooglh5>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-3-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261573@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-261573@kernel.org>

On Thu, Dec 10, 2026 at 04:15:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: imx8m-verdin: fw_devlink blocks probe on
>   camera-connector-0
> - [Low] arm64: dts: imx8m-verdin: non-generic fixed-clock node name
>   ov5640-xclk
> --
> 
> commit 7a611fbbd12af6b9678230a75b02b8213e8ac5f6
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
> 
> This commit adds shared Verdin iMX8M Mini and iMX8M Plus devicetree
> overlays for the 27 MHz and 24 MHz Toradex OV5640 CSI camera modules,
> using the CSI_1 connector nexus and media labels, and wires them into
> the freescale Makefile.
> 
> Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
> Link: https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
> 
> [ ... ]
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> > new file mode 100644
> > index 0000000000000..1234245f96aa4
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> > @@ -0,0 +1,71 @@
> 
> [ ... ]
> 
> > +&{/} {
> > +	clk_ov5640_osc: ov5640-xclk {
> > +		compatible = "fixed-clock";
> > +		#clock-cells = <0>;
> > +	};
> 
> [Severity: Low]
> Should this fixed-clock node use a generic name such as clock-camera
> instead of ov5640-xclk?
> 
> Documentation/devicetree/bindings/clock/fixed-clock.yaml expects
> fixed-clock node names to match ^clock-([0-9]+|[a-z0-9-]+)$ and marks
> other names as deprecated.  Using clock-camera also aligns with generic
> devicetree node naming and regulator-camera right below.
> 

Clearly need to improve my local setup to catch this.. I can fix this
naming in a v5. My classical dtbs_check missed it but it is indeed
deprecated.

> > +
> > +	reg_ov5640: regulator-camera {
> > +		compatible = "regulator-fixed";
> > +		/* CAM_1_CON_PWRCTRL, pin 24 */
> > +		gpios = <&verdin_csi_1_connector 3 GPIO_ACTIVE_HIGH>;
> > +		enable-active-high;
> > +		regulator-name = "V_CSI";
> > +		startup-delay-us = <5000>;
> > +	};
> > +};
> 
> [ ... ]
> 
> > +	camera@3c {
> > +		compatible = "ovti,ov5640";
> > +		reg = <0x3c>;
> 
> [ ... ]
> 
> > +		/* CAM_1_CON_PWRDWN, pin 22 */
> > +		powerdown-gpios = <&verdin_csi_1_connector 1 GPIO_ACTIVE_HIGH>;
> > +		/* CAM_1_CON_RST, pin 11 */
> > +		reset-gpios = <&verdin_csi_1_connector 0 GPIO_ACTIVE_LOW>;
> 
> [Severity: High]
> Will referencing verdin_csi_1_connector in these GPIO properties cause
> fw_devlink to defer or block probing of reg_ov5640 and camera@3c?
> 
> camera-connector-0 has compatible = "toradex,camera-connector" and is not
> in of_skipped_node_table, so of_platform_bus_create() instantiates a
> platform device for it that never binds to a driver.
> 
> Unlike gpiolib, fw_devlink does not traverse gpio-map: parse_gpio_compat()
> and parse_gpios() -> parse_suffix_prop_cells() in drivers/of/property.c
> call of_parse_phandle_with_args() instead of
> of_parse_phandle_with_args_map().
> 
> As a result, reg_ov5640 and camera@3c get blocking supplier links to
> camera-connector-0 instead of the underlying GPIO controllers.  With
> default fw_devlink=rpm, device_links_check_suppliers() defers both devices
> until deferred_probe_timeout expires (or indefinitely with -1).
> 
> If either device is added after fw_devlink_drivers_done(), such as via a
> late module load or dynamic overlay, the link is never relaxed and probing
> is permanently blocked.  Even after a timeout on static boot, fw_devlink
> still lacks ordering links to the real GPIO controllers.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3
