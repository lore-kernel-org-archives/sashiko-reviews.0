Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455368;
	b=kSL6KfQb0TjMS+PYgdwUq2xe0hvaIoVC+2r+uTlE2MR58PmOOqfXVbgdPkoWxhvrtP8a
	 IqQy6tePUzl2bDXJo3kXiBm0eT1csB2kM31xErVyBmcD7LsD2kwD21+nAUrMxwA7TzgZT
	 0ZszQ1Gl+oXRvhbNpR41F5N069R0BIPNvZBNiLkmye/sI4a3EsgI7uCayXw4RUaoJJ+wi
	 HuRA7EfFyEkMSrIZCefEgXMycqp3HMPiweeeJvlihbhVS94MsyVQCq+z3uwCBLXFSDxc4
	 GiewADAzAuo8yYOEviT4UzQnQj1pWxYJ+CTozntmog5UtjhaLs4235D/Q401tWyiMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
	b=QBy2Sf5paaaZtQeauUJBRkdop/Sb20eVJXQ4eHsYkPIn6fAstlAwY68WQHktbVww8snd
	 IwDQRwwj0QNQASNB/t+1xwq/Lu8PddnXFU8MZhxVC0i6d6bw+WsVEDHGXivOJhPkVy88h
	 NKA2iv4FMq553SYqlPRU9pYKLF0JJYGstuL7oTRJw+Fk0/HT0Hr5n62psnE+M8aYzl14f
	 RThaZJZoRCNlgqzEYghHwuQ9okjhLXb7uALtHAtO7gCuFY+CNw8cjf7MUz0S0uiYUqCGv
	 yTYOWmiJCAyDFAlkIKS5eJNO5DeeohUY+TmDfOqQrVsChwOklSX722gGLXCo3Pb6dew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yaxuDwws;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F092606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 10:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F092606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yaxuDwws
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efdb556955so2800342f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 02:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455366; x=1799060166; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
        b=yaxuDwwsWW6x8K4mqSC+SuY/IqRTQ3Q5D3XuPHVCySKmC68aGqpw3UcjVhNn2B+OKK
         kjitWDKdLwXZ5zvwaNyyggenVUFLZ5D+Rzo2G24bvv49b1ezZG9ZMXiMuzniyyX3QRwk
         PfIZNXTTW+q8eHxmEOQDlXLX9eR6aothaSNOVKRZSX6aZd1jaHwk1YmKvu4Qtp0MkaXc
         Ufa2lV0+bBuRB6n8fYAJtJy7XaB+AwmdpRtIkslT3/v8WqSII1oMD6mOfgPo29U/SEnW
         +Ml+90+nH1sNcSqD6XBtGcUIWSl9AdCkDzpErDK/ndOg0CuTSSFvZNCQ8CwYrO6CpuFJ
         kT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455366; x=1799060166;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
        b=0wFbr5qyVg61xl7SQZvooyG+CU/lQHtpQLyIhZsLrbExWEo5sxlbwTQ30ZvSRy14ja
         lW/81wvXJC4JYO+m8gNs1QKL4rfnhFgDIib3k4P/sQ2DNW/IEJeicuD3ATY8SSt4kpnC
         mcMQ62Rxx7FAUpsMGuXpz0nYF7Fn86gA6h4zootie7y5gvMDL2aFLOK6VrEc70N4LnI1
         wv2eUhnY1yiSWEeLLjD7PhFDFcH5gJ114lndrKDAXC9VtbbDAqzk+dKCGslTiYxpKoTk
         02YIUqkxBhLm5OXPPn4mWbUDPoyNn57zP+MlbXP0eLufuEf+Yt4lL1RX68hyHPtE1zRJ
         DORg==
X-Gm-Message-State: AB4q+uGsINUOFdxvdxwkphohlj4kq/POlygrof5GZPkwxyssyK0jIjrA
	iScBcVk+aqvs0kvNakKiklq0h7XAvsKFDjWqZV1Ebf/tzAED0CG1klW06ajOr+Pn1sQ8aSCwCgK
	96kD2Iy4=
X-Gm-Gg: AZFdTZfiKCfaNZX3thjMpq9qHFJYq8R24qaFmpmz9ejgtcqXHHjXYrVoyvRhrVOooir
	acJnyMmKAkLqhaaGrJeysecnm7qamzEn1eqQX6Y3XefgjvB55NVGNtf9jmk/QkCu+McVoPOWyJ3
	lXa8iPOlCwdRgFhBWUnslQq9EHq+xIq8Ihw8EPEaEGhaK5SkUCqlx4Apevw5qUcoLF/nYE0usLH
	B9oCSLtye2W+W5e7iQrLE6/6S6danA2zAwDlyY8kaRyJNv6bb63+dCjS9t2UbNYVoftebpa5CHe
	EHIJzNocYUNtb4LFSShb9ktDNAx1qkSKrRB8LZjl2xxHReqFoeS8V1mbSjQbHpw9CV+LfdWn/JV
	MAqX/Enj2tLpY9IELT2DSq2w0IZq8lJmpYNdmob/1Wacno0H3qUDq2CjIZ4/TFSAscwa3Xul5+g
	ynaRjCdY1Kv2q0nOPvdo9pQkW76+eToYAqD+pw5aKaWKVopngBeFYbyMuctdV2zxh0CHcJhlbd0
	/XbwjRQdSVM2x32fNEpLUxLv67b2LPdXY8sc7OQ4xcBt6jcGKa3uzm9i8aTKNxSdLvMuWb622Sl
	bnjA7PaktwJ8FOctYfIHE9Xd+j0fRD44a6JBFX7NilM1Gbbqr0Ofti6lHHg=
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr332208365e9.6.1798455365968;
        Mon, 28 Dec 2026 02:56:05 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm687494795e9.9.2026.12.28.02.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:56:05 -0800 (PST)
Date: Mon, 28 Dec 2026 11:56:03 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 4/9] pinctrl: qcom: spmi-mpp: Don't cache new config
 until it is applied
Message-ID: <azJAQ1HKVrLDufm6@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
 <sashiko-outbox-290224@kernel.org>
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
In-Reply-To: <sashiko-outbox-290224@kernel.org>

On Mon, Dec 28, 2026 at 10:29:10AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pinctrl: qcom: spmi-mpp: unlocked whole-pad RMW races in
>   pmic_mpp_config_set()
> - [Low] pinctrl: qcom: spmi-mpp: mid-sequence write failure desyncs pad
>   cache
> --
> 
> commit 3427966c725a2db281d9ed06f89cba8e03f09821
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied
> 
> This commit changes pmic_mpp_config_set() to modify a local copy of
> struct pmic_mpp_pad and write it back to the cached pad only after all
> register writes succeed.
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index 98bc53f472c4d..bf13689ce77f5 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -406,12 +406,14 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  			       unsigned long *configs, unsigned nconfs)
> >  {
> >  	struct pmic_mpp_state *state = pinctrl_dev_get_drvdata(pctldev);
> > -	struct pmic_mpp_pad *pad;
> > +	struct pmic_mpp_pad *old, *pad, cpy;
> >  	unsigned param, arg;
> >  	unsigned int val;
> >  	int i, ret;
> >  
> > -	pad = pctldev->desc->pins[pin].drv_data;
> > +	old = pctldev->desc->pins[pin].drv_data;
> > +	cpy = *old;
> > +	pad = &cpy;
> >  
> >  	/* Make it possible to enable the pin, by not setting high impedance */
> >  	pad->is_enabled = true;
> > @@ -514,7 +516,12 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  
> >  	val = pad->is_enabled << PMIC_MPP_REG_MASTER_EN_SHIFT;
> >  
> > -	return pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> > +	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> > +	if (ret < 0)
> > +		return ret;
> 
> [Severity: Low]
> Can a mid-sequence register write failure leave *old out of sync with
> hardware?
> 
> By the time pmic_mpp_config_set() writes PMIC_MPP_REG_EN_CTL, up to six
> earlier register writes (including PMIC_MPP_REG_MODE_CTL) have already
> taken effect.  Returning early leaves *old stale, so pmic_mpp_get() and
> pmic_mpp_set_mux() act on outdated fields until another call succeeds.
> 
> Updating the corresponding fields in *old right after each register write
> succeeds, once parameter validation on cpy finishes, would keep the cache
> consistent on partial write failures too.
> 
> > +
> > +	*old = cpy;
> > +	return 0;
> >  }
> 
> [Severity: Medium]
> Can this unlocked copy-and-writeback clobber concurrent updates to other
> fields of *old?
> 
> struct pmic_mpp_pad has no lock, and pinctrl_commit_state() invokes
> pmic_mpp_config_set() and pmic_mpp_set_mux() without holding
> pctldev->mutex:
> 
> CPU0                                CPU1
> pmic_mpp_config_set()
>   cpy = *old (PMIC_MPP_DIGITAL)
>   pmic_mpp_write(...)
>                                     pmic_mpp_set_mux()
>                                       old->function = PMIC_MPP_ANALOG
>                                       pmic_mpp_write_mode_ctl(...)
>   *old = cpy  <-- clobbers old->function
> 
> Previously pmic_mpp_config_set() never wrote old->function, so this
> whole-struct overwrite is a regression.  An IRQ-context pmic_mpp_set()
> (allowed since chip.can_sleep is false) can also lose out_value updates,
> and *old = cpy creates a multi-word data race with pmic_mpp_get().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=4

Both of these seem correct in principle, but not really straightforward
to fix from within the MPP driver. I just aligned the SPMI MPP driver
with the SPMI GPIO driver here, so I would leave this as-is for now. Or
we can skip this commit if you prefer, either way works for me.

Thanks,
Stephan
