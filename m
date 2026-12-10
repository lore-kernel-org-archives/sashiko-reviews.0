Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921880;
	b=WKY1ebURA+otn3ObP9G9lYrUCW6kHqmNshHKmhrkac1HJiHTWgMYL3VAlKtwJHQcVwNG
	 h4PSLbgS3DaujyuLn/VY/4VzQznzCfLBUCDtj3a+C3h2ZBteIEvQEUifBHU9w3tC5jzNb
	 LvHGBRLiOSUYQqdPucK/67Ae+zfA05l2Y+53NN8tBfYtr9yDzfdRtX0/vKqmRqBXPKkm9
	 +zy2g9kDzm1CUtPhbBmNrQKKr7YSWQnDZXlrmXBbmi6QdVYMbVAcI1T1A/dHOaG5U7PhR
	 G2IM/FAmKsgauDBJ2PdnOwgfpgv3ZX+sV4I59qDH/IkEbicp43NG5fVJHl/s6gycw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
	b=FH82RzDKC0HX5Fby3Q2F/1npHZA4yQ6bhKLrMc+B1jerKcOFXYlUkt7BpPB6hlfOAO9R
	 v76NGaiWBrE4ZJ4W6Z8OPX04+0VcE5DaK9XkxxZoW2m+E/SPz6fQTXF9PWp5HOGZ92iMC
	 7AdhYa0V1tH+PqM13gFVaEQvoUgD/h7hCcFO3VUs+Ks2NDzftikEnCm1HA2nZSMxCxgoi
	 aKo4XbHm2zO0PgEpVkJzBA6N6D+ATt1+CKX/5didBPj3OgN455UMBO3tu8g7pVl7uPhHz
	 fYpx4L/e3bmUYam4fQkVBOTt1rHnsjvDOFfzGL7KYjPkyudaa9jmidJZyT7jFXyDvWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9rE4+Q7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B1B606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9rE4+Q7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so229125e9.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921877; x=1797526677; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
        b=T9rE4+Q7Kdp3azqhKnqk1wnEaVqNSjo0dMjkNfwgMb10FKgQii2FstWSHtTuvYbrnj
         BhGBHTB+YAb4bK4/ElDnFKQdMAIxCa8LpgN4bL8BtC3fMUuP6Id4iC8oSdk0N2kSRm1/
         OSdtzFvkYzIfTElp7PxeimbG3wEXG0uGmx271N+EJZMOrhOosjuBo6AX83wHXwzPJ/4B
         bOKoX2WnLbltz+WSowpxclrhJtJIr8eQG61un6/8ybJuvwK4dIK815IYGEag7gxPdzCo
         tw3Orj8zP24u2RaXmDnSR/+vNKterG5sxwVmrMHiSWZxhdmEg0/2wEd7Wr/9HgNmw4aO
         auKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921877; x=1797526677;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
        b=y7O51Rhcpv8yIKinBml9zm9SzJQCf61Xz+24Tec1w9WS447j4o/dWLnHK3lHmb+VJa
         EKjfdKxybgoXc51wUKVKLwkv6SytWCKm3nNWwwAHXJMG1QvYeMyF70HBdBIf3dQEccP7
         hmh5Xb+OxHvKk9Au89JuaGZhnbfJKccMtzZ85WOAl0NFcKvzP8j/88vUq7keA7lBrrVJ
         Ih8UelRypL97Pz4EvifgZ4ICGYIc8DmDz55ziNPgW76zZ8zkcWPFo9t2Txn9vyngRRZP
         ZMG8chAsLnO1tiCM4to73GeAiqi2WxMzz0KioXN+XvpdWgUY+p9+hM/14SZpwzygGb1o
         1kdA==
X-Gm-Message-State: APuU4Z/sRUEfEmEi10EVcDkymyEpF2fg0tNR9qQj3JbkUqiXjcedn1iB
	atqwByiSRMN+HU5Oe//+bme1K8VkLm2bVHgBRSDCEMJzf3Dc5B2TXrGtPzlJriPV
X-Gm-Gg: AZFdTZelZFZNuZS94JokBu32PviUPkAFWhc0hLKZE9IpW/APnd7iqbEGQ3sQFiaj/VH
	me+wLvGNl7DShjVlITiXuhHZ0IGPmqbepJrhFSkaNF/XwRpJrBmH8EnoqiXLXl1rHD7Bm56L/lw
	K8jFW6jdyDqSiKYPTwpgA88CqIQ5iituOJpTaPdVpy/oLVbY0VZIpfXSZ8IdqafPhm0ni1/zf0z
	4YZPTV6vMBA96hLeelD5XWaBSmJ6/7Vyu4o/kp7IHM3FCZL9jrCVX4ET865VYh/So+jjtgEo5o6
	1FNYcLGBJ81bMIryhKCvLleUlI//DX45yAz+ScI0JYioAQEBPviQXh/Yvq+YSTNbd6ncloqIMed
	82yz2Dq+3hakVR7UtBXFb22VLSvj3mZTSIRKPXkiEbnpLX3YsqjdOvA/+RFDH91iAYolB/fp4vm
	YVBA1wHQ3X0qg6m+EIHnuIWO1NMRrzM4DI3rzb38zsdK3KN2ES9mSuZGRIG/0M8ci2bq6Ae6Bjy
	pMj802uXXp4tBEc4IxE88YqoIrZvcVq/01uJr+ijdFo9Ekf433iZ2oh6GnXeCrovtfiaB48KfXy
	HLBebfDsihtBFadQYCgNsjoImWcrgiFQuIYjbNzKok90AWeL0KcPS89NNhyQkRgHkdkuEGJrOU+
	4NhJka3b2vyhFEpJ+LWuGoralTH+P
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr91728825e9.5.1796921877044;
        Thu, 10 Dec 2026 08:57:57 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2728498dsm1833555e9.15.2026.12.10.08.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:57:56 -0800 (PST)
Date: Thu, 10 Dec 2026 17:57:55 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: imx8m{m,p}-verdin: Add camera
 connector nexus
Message-ID: <ztvxjg2kyrrt3igtotouch3nrubbdtqz4dvbz6irkdpvg72km6@m3q6v4dwidpe>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-2-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261578@kernel.org>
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
In-Reply-To: <sashiko-outbox-261578@kernel.org>

On Thu, Dec 10, 2026 at 04:16:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: camera-connector-0 breaks fw_devlink GPIO supplier
>   resolution
> --
> 
> commit 0abee0ad8aca800f34f61fd609e1dbfa7d013330
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
> 
> This commit adds a camera-connector-0 GPIO nexus node to the Verdin
> i.MX8MM and i.MX8MP carrier board device trees, along with labels for
> each module's CSI_1 receiver, capture engine, and I2C_4_CSI bus.
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > index 3d0b149681310..a09e8e8b178b7 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > +++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > @@ -4,6 +4,23 @@
> >   */
> >  
> >  / {
> > +	verdin_csi_1_connector: camera-connector-0 {
> > +		compatible = "toradex,camera-connector";
> > +		#gpio-cells = <2>;
> > +		/*
> > +		 * CAM_1_CON_RST       (pin 11) - Verdin GPIO_5_CSI (SODIMM 216)
> > +		 * CAM_1_CON_PWRDWN    (pin 22) - Verdin GPIO_6_CSI (SODIMM 218)
> > +		 * CAM_1_CON_IC_DETECT (pin 23) - Verdin GPIO_7_CSI (SODIMM 220)
> > +		 * CAM_1_CON_PWRCTRL   (pin 24) - Verdin GPIO_8_CSI (SODIMM 222)
> > +		 */
> > +		gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
> > +			   <1 0 &gpio1 11 GPIO_ACTIVE_HIGH>,
> > +			   <2 0 &gpio1 8 GPIO_ACTIVE_HIGH>,
> > +			   <3 0 &gpio1 9 GPIO_ACTIVE_HIGH>;
> > +		gpio-map-mask = <0xffffffff 0x0>;
> > +		gpio-map-pass-thru = <0x0 0xffffffff>;
> > +	};
> 
> [Severity: High]
> Does adding camera-connector-0 with a compatible string break fw_devlink
> supplier resolution for GPIO consumers referencing verdin_csi_1_connector
> (here and in the other seven carrier dtsi files)?
> 
> Because toradex,camera-connector is not in of_skipped_node_table,
> of_platform_default_populate() instantiates a platform_device for
> camera-connector-0 that never binds to a driver.
> 
> In drivers/of/property.c, parse_gpio(), parse_gpios(), and
> parse_gpio_compat() call of_parse_phandle_with_args() instead of
> of_parse_phandle_with_args_map(), so fw_devlink links consumers to the
> unbound camera-connector-0 device rather than gpio1 or gpio4.
> 
> With default fw_devlink=rpm and CONFIG_MODULES=y,
> device_links_check_suppliers() defers overlay consumers with -EPROBE_DEFER
> until deferred_probe_timeout expires (10 seconds by default, or never if
> set to 0), and no supplier link is created to the real GPIO controller.
> 

See my reply on patch 1, should be fine.

> Similarly, gpio_shared_of_scan() in drivers/gpio/gpiolib-shared.c calls
> of_parse_phandle_with_args() and skips targets without a gpio-controller
> property, so shared GPIOs routed through this nexus are ignored.
> 
> Core OF fw_devlink GPIO parsing and gpio_shared_of_scan() should resolve
> gpio-map via of_parse_phandle_with_args_map() before consumers use
> verdin_csi_1_connector.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=2

Regarding the gpiolib stuff, here Sashiko did find a gap that a
follow-up might want to address.

We're not affected, because we don't share the GPIO routed through the
nexus, but if people do start doing that,this gap needs to be closed.

Kind regards,
Ernest

