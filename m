Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652886;
	b=EYWx47Ryb2mvaLS+4a+S1vN4wfK55bqgI1buV5ibq7nAjixR5kb6Mt/9CVlgK1ntvILu
	 8idsDU3dk1I0nCBN4mVipAtFuei8pWkgkZj3ybfO04gYj/EYCfhZqO5RXusFOoQL4WeZ7
	 IXwP9d3WWliz8MYu+rbWJy/XMDEO3rgx3GZfuRAECubGjSxKPsdmQEElxBydK1tQVL2Tp
	 stY5BkpGcUc/JTIAmzvXyK/btsx28kNFSG5dTNssCMrglxQFyLlNGdUIqu8/fDtrkTyGm
	 Q4nfCXDqp2ab9bipOND0ZqEGbE+e4AexrGBJGriNzWrnnINxh8tGIUy9uQSOblk/oiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
	b=I9ToPvrrwD+8EulG45E/oTOYbmYSDgvGc4wGDiuk7qpyRa9pBs8ElmIgYHFPVju2gbwM
	 lR7MbtAA9pcMTAkQoL5+mSGZtMLb/TN6415ZXa0+TxoNERmBYZ454nKy1n2A+nxe9op6k
	 0q0R6pc4wfyewG4fX+DC62qlWD3jV4ZEI13ehXJWo+RxEw+sgElVtYte/KbjMX/lB5ezw
	 6tDyV9URBFa2UCrK+o9RQ0jBQox45Dz91dOAz2h1EQ87qosij14E4xLmifzuV+3HCbUsp
	 v3luYET8Ir3RPu/gUwqQyZlRm/bBytF7LgnPi6ozDjqqXTBW8ukGM6+xWOmeLNLlt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KVdwNKR/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77D3606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdwNKR/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so23049325e9.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 06:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652884; x=1797257684; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
        b=KVdwNKR/80JYkD1PqnfyTDLo93sNBL4OSDsBxizER8b2on0ZUOOKDb72BgH+xosthi
         l3XhCmoBZ2GXqD1b1o1hE/iS9AiwK8AY+zFtP/2NeIEezJo/G4uewh72SG1Oty+xQRbn
         LW8vTB8+C7L60U5s4GbaXtoXIiOZzKTmGg2EFCcAcmfBwd1Idpp2XlUI9c4/z0ufrHer
         sszvVUvOLw7s02fzsjaOdoVBlyAZwJcUQjBOV+IJZxn2z6U7IguIkIJjT1+1FENF7Dol
         Uue1PtwZbaM+hDNmhMwP1n67agXiDKICUD/9Ie31fynUh8c32rwXG4YlCovPmawLlO7Y
         0SvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652884; x=1797257684;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
        b=WNln78Escn7b99ctQoZ7tgZMiUsDIIWF0cACePOTfanEkZT3MsMe4w7nNE/UjcANF2
         B23XAGXvCsi15u74qHG9WeAq/DL5bPS/XDpnzrTP/9yMhp9k3KWHHaxDxUOVpBlL3/NC
         HICO5K4yG1cgcW07iNXha3E5pHKvpOcZ1388asjElO/o1uXzDuv5Nzgw6kSzVxMD01it
         9Ta/YTrmnT1E3A+8tUTYLiDagSJQpWMgaXvoYTcdM+Vsq2iSZH/bdQu8Ho7jZTaWlF2r
         MvJIo0AxGmQNolGdCMzKyf42G+jo3H1SxGsM/4bayEOp5xgKe6309VYWY1Kz8Gvy2lqh
         9SSQ==
X-Gm-Message-State: APuU4Z8xX8wh0U3MmBrR3G4XZptEfnV5OQHTjj8CAftUJ4eXbqEmVTTZ
	kWVfQe/uBoQ96CHCh5t3wX2CKhYDb/j98AUJqbqg8UpiN7SUTFodl3LWq+/EyQ8g
X-Gm-Gg: AZFdTZduMVUL7QNz+Yrd8wD0Bsg6ruR3nV0uTVMQplpXeWC78SD4O9/Lz0aI1ObiKUE
	ZuckHwP/celj9Nsu6wHjTdjgjN3xkyJoyh/pezCuWLNVJv+xOgzk8bFI3txRCnSpNqHMdQn/UCp
	QPK/uNxePsDCCheadzkMhgO3y1TtVHZ7pJuytGN6bI7HUSCxbZkOuXk6Pi6NvfJWHqzbySB/gS3
	B1rP6tVVEYXTO4eE/JBTnXDvdqjlMqKnGH0+FDiOTzm87KukAYFTOkYijXDfwACoTt+Dxkd67uW
	LBfMy4meaI69aHH1zufo3JL4xEJ6ihjDP4BdyL/Uj6wWFf9X3fzA+tCX8/4kAnbkMugCvVVgr9a
	0rftdqF08G0Di644QutEvN2N37bXfekybvITxj2qyXwulBD+yiOA2RZgsOVtceDMe64b6NV/BLa
	lwYR/t+YetqyCZCmRPppXnT79EXyzlSixWMpXrIQunQxRPlDNlMPbI2Ieu9lQyV2jWOMHQnhL1w
	quD+Ti4vhFZZIawSS6GEvhSBS4BZ4QHlhiKhX8ydYbEXGCebktSpxz7AJRNgN4gXTM5ctOxRvkp
	lT63BSi0PBaX+XfAS5wMGk7xqRYvhg8xTbInqldnxs3LZk/Py9Ay04ZEs9iKVgTsXuV85tB8BEA
	zA5sS8SKKVGaKmfstb3YcnKAqg2BsQgydky5bEx4BHndWKQaW
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr224888115e9.7.1796652884093;
        Mon, 07 Dec 2026 06:14:44 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm19537689f8f.4.2026.12.07.06.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:14:43 -0800 (PST)
Date: Mon, 7 Dec 2026 15:14:42 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: dts: imx8mp-verdin: Add Toradex Capacitive
 Touch Display 10.1" DSI
Message-ID: <mqsxp5k324qrb2tto2hj2ztupnmp3rbvij3rvdtfbrzm7b66s6@hy7cmbke3any>
References: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
 <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-2-2b083c472ba6@toradex.com>
 <sashiko-outbox-254011@kernel.org>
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
In-Reply-To: <sashiko-outbox-254011@kernel.org>

On Mon, Dec 07, 2026 at 12:24:47PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: imx8mp-verdin: missing CTRL_SLEEP_MOCI# supply in
>   DSI overlay
> --
> 
> commit f078f92e289e33d6a7daccdf76bdf7aea8efb69a
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI
> 
> This commit adds a device tree overlay for the Toradex 10.1" Capacitive
> Touch Display on the Verdin DSI_1 interface and combines it with the
> Dahlia carrier board device trees for WiFi and non-WiFi SoM variants.
> 
> Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-dsi
> Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
> > new file mode 100644
> > index 0000000000000..93eac76a06a79
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
> 
> [ ... ]
> 
> > +&i2c2 {
> > +	#address-cells = <1>;
> > +	#size-cells = <0>;
> > +
> > +	status = "okay";
> > +
> > +	bridge@2c {
> > +		compatible = "ti,sn65dsi83";
> > +		reg = <0x2c>;
> > +		pinctrl-names = "default";
> > +		pinctrl-0 = <&pinctrl_gpio_10_dsi>;
> > +		/* Verdin GPIO_10_DSI (SODIMM 21) */
> > +		enable-gpios = <&gpio4 28 GPIO_ACTIVE_HIGH>;
> > +		vcc-supply = <&reg_1p8v>;
> 
> [Severity: Medium]
> Can switched carrier power be cut to the display on Dahlia because no
> node in this overlay holds a regulator on gpio4 29 (CTRL_SLEEP_MOCI#)?
> 
> bridge@2c uses reg_1p8v, backlight_pwm3 uses reg_3p3v, and
> panel-lvds-bridge has no power-supply.  Neither reg_1p8v nor reg_3p3v
> controls gpio4 29, and imx8mp-verdin-dahlia.dtsi disables
> reg_force_sleep_moci, leaving only reg_pcie and reg_usb_hub on that GPIO.
> 
> Without a PCIe card, imx_pcie_host_exit() disables reg_pcie.  If
> onboard_usb_dev is not loaded before regulator_late_cleanup() disables
> reg_usb_hub, gpio4 29's enable count drops to zero and CTRL_SLEEP_MOCI#
> goes low, cutting power to the bridge, panel, backlight, and touchscreen.
> 
> Defining a DSI_1_PWR_EN regulator-fixed node on gpio4 29 and wiring
> bridge@2c vcc-supply (and panel-lvds-bridge power-supply) to it, matching
> imx8mp-verdin-dsi-to-hdmi.dtso, keeps the rail enabled on Dahlia.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com?part=2

Unlike the DSI to HDMI adapter, the Verdin DSI Display Adapter used with
this display does not connect DSI_1_PWR_EN, and its power rails are not
switched by it. There is thus no need to define a regulator for it.

Ernest
