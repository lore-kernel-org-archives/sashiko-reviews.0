Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611837;
	b=uCqvv559Wm7q60KrkwhIx95oDoXlEmIPu5TMUqEp02f1hROD7nnwozLUDOzZ+v0QL76+
	 zxpNeNk21l2zil0yS4gWjtKU/UPD1kdoJmN/OLUixRBUNENE7h/QgEj9771QwgxIlqmGl
	 w2VpYYLe6qISvvbOfJ3oYSPq/xzNcolKtjVcbsNdJ5YZJP8gitWD3bQL4juOn6fQVvO1J
	 phHvjDg+YSkwyutBYl2ZLTyfMx2ODH80AorL6UdBeEo1Dcebhz/d2T07GvO3A0Gq88E9K
	 +vRs0pDm54uemzL2/8TfmHUpI0E2mx6jmF7MOr164v/OXmGCjU+a8Ui+2hiVqhnPKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611837;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=OgXqm5wPq1xM9E28nxcQ8REV1vgIIYVStPwFE+eZ8ZI=;
	b=ZBqIx9WeZnAVGXY7BnPHbuq6AotXe6cKcHLUMjZj/cVpSUqUhaXD6++7q84Fo3aZA4BF
	 RYb1I3LikrFWmBIVFjfAGRIH2x3gJzHeakkO90OxwuIZDk+Ge/fQoqFAsJbnKRJD63GP0
	 wctTqNimf5GperW+Na7px9LY0KjjlDrJ65pxY6G+/4VFRPdS/+OjwQ3DcBbs9DD47zTsp
	 45jb+59UiDlD8bEn0TpSjm79jStstFB+Gw45H+D5TiESqBzLMsTgt1WjCzttnV/PpZq/e
	 0/xXF4xqVQgZU1c78CuWHlSvTfBg33Dgx7Wkl+FswNndGq3ENenEj/3p40lZ/SpIauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wowgmuG6;
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82CC606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 16:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wowgmuG6
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=g3oRNodl6X3ctU5CWFEQt1ffLulra9zKPdTcUIa1UiQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797611833; v=1; x=1798216633;
 b=wowgmuG6Nrn5PQJ+i+UXFxp5teoXJTfBB0cDLL6iH/+yGBd+a/+U6+lf2pts2Zt0DHTPBGBl
 x5ySzRk+ppHpSPXvxpyx+2EqjuxMG0zM3uaB29eI2jKKFOkhNHSRuZMsCdBsDsd50tMy6nWy+es
 3XFHoAAwwCe7i3dR/pFV1w3s=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f34efef238d13d50;
	Fri, 18 Dec 2026 16:37:13 +0000
X-Mizu-Trace-ID: f34efef238d13d50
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
Date: Sat, 19 Dec 2026 00:36:31 +0800
Message-Id: <DNO074IGS4R9.24Y49ET1F7WED@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 2/4] pinctrl: k230: Select GPIO mode when a line is
 requested
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-2-e12d4ad43fe9@linux.dev>
 <sashiko-outbox-273581@kernel.org>
In-Reply-To: <sashiko-outbox-273581@kernel.org>

On Thu Dec 17, 2026 at 1:13 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] pinctrl: k230: k230_pinconf_set_param() returns -EINVAL in
>   default case
> - [Medium] pinctrl: k230: non-atomic RMW in k230_pinconf_set_param()
>   races GPIO req
> - [Low] pinctrl: k230: unsynchronized k230_pins[].drv_data writes across
>   paths
> --
>
> commit 6e0692d8a05e2db8a3704b0fc70777a0a79f7da7
> Author: Ze Huang <huang.ze@linux.dev>
>
> pinctrl: k230: Select GPIO mode when a line is requested
>
> This commit adds gpio_request_enable and function_is_gpio callbacks to th=
e
> K230 pinctrl driver so gpiolib requests select mux 0 with input and outpu=
t
> buffers enabled, and returns -ENOTSUPP for PIN_CONFIG_PERSIST_STATE.
>
>> diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k2=
30.c
>> index 668bb3c4dfbdb..48e9fab6a8d7f 100644
>> --- a/drivers/pinctrl/pinctrl-k230.c
>> +++ b/drivers/pinctrl/pinctrl-k230.c
>
> [ ... ]
>
>> @@ -356,6 +357,8 @@ static int k230_pinconf_set_param(struct pinctrl_dev=
 *pctldev, unsigned int pin,
>>  		else
>>  			val &=3D ~K230_PC_SL;
>>  		break;
>> +	case PIN_CONFIG_PERSIST_STATE:
>> +		return -ENOTSUPP;
>>  	default:
>>  		return -EINVAL;
>>  	}
>
> [Severity: Medium]
> Should the default branch return -ENOTSUPP instead of special-casing only
> PIN_CONFIG_PERSIST_STATE?
>

OK. I'll return -ENOTSUPP from the default branch and drop the
special case for PIN_CONFIG_PERSIST_STATE.

> gpio-dwapb forwards configs through gpiochip_generic_config() into
> k230_pinconf_set_param().  gpiolib helpers like
> gpio_set_config_with_argument_optional() check for -ENOTSUPP to fall back=
 or
> ignore unsupported configs, so returning -EINVAL breaks those paths.
>
> [ ... ]
>
>> +static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
>> +				    struct pinctrl_gpio_range *range,
>> +				    unsigned int pin)
>> +{
>> +	struct k230_pinctrl *info =3D pinctrl_dev_get_drvdata(pctldev);
>> +	int ret;
>> +
>> +	/* Select GPIO and let the GPIO controller drive direction. */
>> +	ret =3D regmap_update_bits(info->regmap_base, pin * 4,
>> +				 K230_PC_SEL | K230_PC_IE | K230_PC_OE,
>> +				 (K230_MUX_GPIO << K230_SHIFT_SEL) |
>> +				 K230_PC_IE | K230_PC_OE);
>
> [Severity: Medium]
> Can a concurrent k230_pinconf_set_param() overwrite the K230_PC_SEL,
> K230_PC_IE, and K230_PC_OE bits set here?
>
> With k230_function_is_gpio(), a GPIO-muxed pin can be requested via gpiol=
ib
> while pinctrl_select_state() configures it.  pinconf_apply_setting() runs
> without pctldev->mutex, and k230_pinconf_set_param() does a separate
> regmap_read() and regmap_write():
>
> CPU0                                  CPU1
> pinctrl_select_state()
>   ...
>   k230_pinconf_set_param()
>     regmap_read(..., &val)
>                                       pinctrl_gpio_request()
>                                         k230_gpio_request_enable()
>                                           regmap_update_bits(...)
>     regmap_write(..., val)            <-- clobbers SEL/IE/OE
>
> That leaves the GPIO pin misconfigured.  Converting
> k230_pinconf_set_param() to regmap_update_bits() closes the window.

Yes, there might be concurrent problems for k230_pinconf_set_param and
k230_gpio_request_enable. I can change pinconf set to regmap_update in
another patch.

>
>> +	if (!ret)
>> +		k230_pins[pin].drv_data =3D NULL;
>
> [Severity: Low]
> Is this write to k230_pins[pin].drv_data racing with k230_set_mux()?
>
> k230_gpio_request_enable() holds pctldev->mutex, whereas
> pinctrl_commit_state() -> pinmux_enable_setting() calls k230_set_mux()
> without it.  With k230_function_is_gpio(), both paths can run concurrentl=
y
> on the same GPIO-muxed pin.
>
> The unsynchronized writes to k230_pins[pin].drv_data race with each other
> and with the plain read in k230_pinctrl_pin_dbg_show(), causing a KCSAN
> data race and potentially leaving a stale group pointer in debugfs output=
.

Yes. Clearing drv_data adds another writer. The debugfs label shows
the last group selected by k230_set_mux(), not the current hardware
mux. Rather than add locking for the label, I'll restore the v1 GPIO
request callback and leave drv_data untouched.
