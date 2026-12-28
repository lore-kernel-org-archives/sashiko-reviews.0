Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455085;
	b=L6ih014r5ug2Q7xCtAGOX6dOVQiS7uOnUPcnKNLF32xcdhV6aI1k8ydBYE36oGrSx0Og
	 J0ZT+3GcEjQof+Y9g61FoFMofO67Uo6CP2GgPer0PW50Sx3dmBq3uneZPPK7lSsvw2c/a
	 nPHlW26+ILns9rj0NF60b69GLtmLpg9Cjvp1TgZjGqEhljNnM6IJULUz3IsmFPAPdlJC/
	 zQpdLzspkx/25xG5HGQHfkA0AcJ9m7ocrdGMFke/ggPOmw7WbSeoiaWEi0lnXPm+Gbhhj
	 o3V4vwczLVVi89s/yddKeVg3CiGjlORHap2WPn4wl3zqMLUem01qGBhuckiMprbMa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
	b=uwq27BcYlA2zE8/034ioMA8pIRDuxpw9CDYNZKSiNDt8hDgmk67vWEpFRbzCZuGXb54U
	 KSKSnEBDs23SHh96dU0aN7M28WPFenRjJvy4WaUOFZO2nwu6c4Ym8xr85ANNi8Y811pcP
	 2HIhb0Lb2nSALj5brmOvocPG8s93fct9K84jg85VLoUviw31wQyROIy/qodouVQdEXcPM
	 79xhaOoSQrr7Cn6J607a3ZZLEmpiRxa76MKpz4Si4n2Kl74s7XisiHEbxJ1+n+nFTNqIF
	 hb2BKQ49fxVVcIIylEG8na6+nOJsCdWbMXntoxcRYrjrOSA151t9IogUzPmdfO7KdpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zub7yuIX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E09606A683
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 10:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E09606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zub7yuIX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so35480475e9.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 02:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455083; x=1799059883; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=zub7yuIXbCL6NXxAZIbUq//P131KOLTJjdheHnFanzuSzyBFSDLjCgGRh2IlAgWklR
         sJ/5Qe6UKV6Zg9cNuXJVrB0+vBgHwQdY+yPkC/DlVUqC1zunO8VzVq/t8BbTWzmNeZt5
         99+T6Covkflwl/nekyvfXV03uE38fKc/APi62Wh69lid4bqZUJubSCw/kxr/pC8ymFvT
         UYQl7XWSSc3t8plnUCIIYPrt5rNdL3qGD2oU3UsYZez6f240zXD4W2OKIvMInCfMXQoJ
         oqTbEqHhCYUntN8qe0lnoZuhi4l9K5SleWbSb3OYnpQvMQpNZlkUTiYxuG277atgU7AS
         CNFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455083; x=1799059883;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=x3n6EnS+Rdx1yoOO6Cjavr1PWqo0fk8fhbCqKV8lnrXEfJGJOB3JS3D8mAW6gt0uaE
         B+oD4VA8Pvt74THiAS6YSAxvvlzflfMC7AbTYbKPrulk78IXymnaWSqU1TLvcw436h/4
         48xIi2BgwKQsKRe5DrCdy3b7SdCkFC2HKVoukN5cdwDoV9VfLpjGZ7kLPM+lnsmN74Gh
         TxNwGNe1gN0m/LtcySQq/f8AJIce8PL8v2vNw848aBO4f/uvHy7I2SDPu80qOjhNwFV6
         8unscp0Uhks1OfopKrL4XUqAXPa8ga7rl1AUqB5heN9CZmaxP2L1OV000eOk80dDAhMl
         IBng==
X-Gm-Message-State: AB4q+uE42rrgrgyXYjnCjOrdVYyFFu63rwlL4kzTXGZxl/PDntr9Xk8Z
	dXIClyv7LrcQOH7x/fJEcnSPbanVj5XuWzgRhI+V99U087HspSmpH5IPlc0vAdG4cSQY8PNi17F
	E8k0YUAY=
X-Gm-Gg: AZFdTZfR4bgwoYjwrtPn1cWzp9B6shZGlmvZi4xtzDT0sijLAkdeQbFPCSJuJFW4kwv
	ZtXRMAq/TovGM/hAK+khDQJ5YLz4IFU83mfZku+CrXPxk2tswVPJqUOZuvxpFrPYRTiBKjj5XQl
	OmbnEDs0tc2rGnNU8hpN87eyDtRp7ZspCgvM5sNViROs0TCX/r60DKaIXdjEg9qAMU4gqH/1Xh6
	cz/d6hMH5ICwKbUQgKxsIeB0xPEe/OE1jiD8c7Hm4yUpwULEkSlRo+HviK8l1cMFhxEK2Napr02
	+OnMlyXC38fd6mm3FNqWMYn7O3x9AS7V+80oXbJrIJOKW3X5ALtbC6E5pmWYc30OYsxm+aTuEFW
	V6pnkL/iJdTGQv9+JvLygZ3rDgXt8uny/+uqHFKDL72CZY86wYPu2TR9acIxPsJB6PBn+NDelmQ
	gBU+7+qdu4SwCsEjiusKvowfiU/LRMjG4N8YMSECJrkKeQYhRllQRLXA298r24tikY3dHKWiIvD
	x2MhpnZPZxojFrxhcl4BLBVyN/IA4IyGJtEdYPBM15MQcvq7LZuKnvH5a/aJSxkOBQKQVkMP+WO
	pHP+2n0kAxfSa1lmb8JzQ9jaXjmG4p5vo0HTPybTpwCwlsqHBrBqOZdhvTWTUN6X3oRbUk99Dhs
	w9HiC
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr284838865e9.18.1798455083205;
        Mon, 28 Dec 2026 02:51:23 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm722133815e9.0.2026.12.28.02.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:51:22 -0800 (PST)
Date: Mon, 28 Dec 2026 11:51:18 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
Message-ID: <azI_JgUpNsJhPkEb@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
 <sashiko-outbox-290226@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290226@kernel.org>

On Mon, Dec 28, 2026 at 10:30:27AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] pinctrl: spmi-mpp: pmic_mpp_config_set() output-disable drives
>   OUTPUT
> - [Low] pinctrl: spmi-mpp: missing PIN_CONFIG_OUTPUT_ENABLE in
>   pmic_mpp_config_get()
> --
> 
> commit d67827d4c2615e021c9988ab0aa77801ebcd34ce
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Make direction changes exclusive
> 
> This commit updates pmic_mpp_direction_input() and
> pmic_mpp_direction_output() to disable the opposite direction when
> switching GPIO direction, and adds PIN_CONFIG_OUTPUT_ENABLE handling to
> pmic_mpp_config_set().
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index b429957c2ce99..e91fe10db9b31 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  		case PIN_CONFIG_INPUT_ENABLE:
> >  			pad->input_enabled = arg ? true : false;
> >  			break;
> > +		case PIN_CONFIG_OUTPUT_ENABLE:
> > +			pad->output_enabled = arg ? true : false;
> > +			break;
> >  		case PIN_CONFIG_LEVEL:
> >  			pad->output_enabled = true;
> >  			pad->out_value = arg;
> 
> [Severity: Low]
> What happens if a pinconf caller passes PIN_CONFIG_OUTPUT_ENABLE with
> arg 0 (such as output-disable) when pad->input_enabled is false?
> 

This cannot really happen in practice because the DT bindings do not
allow it. It's only for internal use here.

> Because pmic_mpp_config_set() is the public pin_config_group_set
> callback, this now succeeds instead of returning -EINVAL and sets
> pad->output_enabled = false with pad->is_enabled = true.  In
> pmic_mpp_write_mode_ctl(), when both input_enabled and output_enabled
> are false, the else branch still programs PMIC_MPP_MODE_DIGITAL_OUTPUT
> (or PMIC_MPP_MODE_ANALOG_OUTPUT), so hardware actively drives the pin
> while pmic_mpp_config_dbg_show() reports it as an input.
> 
> Handling (!pad->input_enabled && !pad->output_enabled) in
> pmic_mpp_write_mode_ctl() or keeping the direction change in an internal
> helper would avoid exposing that mismatched state.
> 
> [Severity: Low]
> Should pmic_mpp_config_get() also handle PIN_CONFIG_OUTPUT_ENABLE to
> match pmic_mpp_config_set()?
> 
> Because pmic_mpp_pinconf_ops.is_generic is true, debugfs pinconf-groups
> queries PIN_CONFIG_OUTPUT_ENABLE through pin_config_group_get(), which
> falls through to -EINVAL and omits the output enabled state.  Matching
> the PIN_CONFIG_INPUT_ENABLE case in pmic_mpp_config_get() would keep
> get/set symmetric.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=2

Anyway, I added the following fixup locally for v2 that should fix
those.

Thanks,
Stephan

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 4611b95bdedf..ac30c0552f92 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -379,6 +379,11 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pctldev,
 			return -EINVAL;
 		arg = 1;
 		break;
+	case PIN_CONFIG_OUTPUT_ENABLE:
+		if (!pad->output_enabled)
+			return -EINVAL;
+		arg = 1;
+		break;
 	case PIN_CONFIG_LEVEL:
 		arg = pad->out_value;
 		break;
@@ -494,6 +499,13 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		}
 	}
 
+	/*
+	 * Neither direction would be enabled, which the mode encoder turns
+	 * into digital output. Reject it before any register is written.
+	 */
+	if (!pad->input_enabled && !pad->output_enabled)
+		return -EINVAL;
+
 	val = pad->power_source << PMIC_MPP_REG_VIN_SHIFT;
 
 	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_DIG_VIN_CTL, val);
