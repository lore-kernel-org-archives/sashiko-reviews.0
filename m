Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149370;
	b=0kTrZNSUQuk3dk6sSry+/tpymyo11jV+WAC7j1o/aN59GcM5MSEg8z1N9cb7+OlGzgNA
	 hDeNTYS2ldewwyCjgW3M/deVR8WiwKHGxh0/cJ+yW4ief1nm+tOrpAajeFkF1EZqz4rA0
	 OL1PuimwdO3H/PNZ5/YwppIEwNCrP2IYV1tOmza4zXC6HO6ts31F5yvtRiEoFS5PBSoLa
	 3TA3+udVuWdOjIb/XRRzPecEkzUZPNR/7HrTjpSSQISXCn9GlEraJxkmIkXRxXxmVkhwc
	 0sjyKBImsanhee+yEufkkruv7/kTWzgNUXakQBKSRFW6/74U5qdFqljxdCzgCLn9tsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+Ar8Y2hhH7n6TRogEZFqw0Whr4Y0maRHj6WteCnd0tk=;
	b=UT6VThSD7oo1uhI4HyZ4Fzd7yY+jcmUHsLV2Tr7wjYYNuCEzJwf3AgaQQqJJhkU0o0fn
	 YZ1oy3FC6fiMFDRFaMOgXZzV+8c/pujDxTA9m0QE9dkfP0FwK96J0O0oRrhzsh1oHjPL/
	 O09Mj06Rg/pw6F2mT0oFSOp6u1tW7hxunJPfobU0yoGfDRMi04euv0KADKlSvuGaoIqQe
	 DRLqAt0YJadFJiNqJkItFDqTIRDgWdnr46bSzy2mZA3jti67HOSxu7z0C3ZdN86C9uA6Y
	 FQfukN5WjFAUalIKdI4CR0O0yQogsVKg6aI9NdhbmcF+jPp9pINeIUHjpzpaV6yVFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=fS8SRFxQ;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E6F606A322
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=fS8SRFxQ
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4a76f63b243so9521110fac.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796149368; x=1796754168; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Ar8Y2hhH7n6TRogEZFqw0Whr4Y0maRHj6WteCnd0tk=;
        b=fS8SRFxQScJa/vDFZrl7RkY/PlHm2UPb72zuApond+QzLgLbERE91WG9CB0OWZu0io
         Tza0WhyFDPogOksvXAItWDchFK2BRKHIaxYoannfYBHdNw06YpqnqeVR9vb4TqpJ5tTl
         Tta/2Pe9ON9vnRtmOWrTzJjtEhMJRzzjeYFq8LVr+RvALrW5OiQ9aixTVe5bIjsWAIGn
         yKaNqfvlzu2dchHgRYHsMGaLagSDk+DQIamyU1MAFxqVLm+Yp/XZIP0oXEe7V+JzO1V0
         Wa4oKHFiDplpyeocRqn5rxCynxAezIS/Tpi2D3VG9/Vkyt10T6VycpLARTL91B3GUIjJ
         88ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149368; x=1796754168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ar8Y2hhH7n6TRogEZFqw0Whr4Y0maRHj6WteCnd0tk=;
        b=EZqlkcl4JlqBJ+iSI56BB2Gp4wkxbYodg1BKNKikKGU+nxqDR3+wj4piheWiKMtDKb
         7r8Fq4qFRQR8mgNanfmebl2XKdxe/d7cdkG0qgF3c/s3ZIu0xLunl1d29d0qeiIdnloK
         i98Z3uiLFDDpgfnRyIYTuJlaHpSj2uQndWGfudWIDIRUw6kgHqXA1gtlXeHXc+7z2WzV
         Udq+zKnrXhrWQvqXN1WRT3cuURqbJMwozvdbQhuy8qQqcxtnjJnWHXnkW84+gXw/xyvM
         4V+oO6veWdM1OhyvCWsx/OUdsRCUS7atHVLpUVdYYKCKQAjtYY8gT+JLMQ2bIdsbocM+
         sRfA==
X-Gm-Message-State: APuU4Z+R1Pn53fMflYooj53Gh1ZmEiWP3cgYBDJhto/TvmjZLxtdoGbP
	Vhj8E8tHZZXoaVvE1IiLjXnxMtP2CoX7DLRvi5vYoMfrahCmAaEOQ8Q0uwboKoIf5sd4P+zzrKT
	3lqRGLo157w==
X-Gm-Gg: AZFdTZe1MVLM0MkiqVg7iZCl0awqIApxGNNJy0Ent1ta1K0cltKFQ0jpTzpnnUpM1ZW
	CBWAEhCLDVHEjWm7+QiQShUIwfeiDiF8DX/ovvhg3zwptFPdLjz+zSStbc2j6RAwUbWieHjxmg9
	KOmOMKJFqTNtzYrQYKGHi98lP+tFtCjg9kluI3QrnlhxMWDnf4QedcaRxILGr4DIp9kYYLgEjsV
	yH6HUMoEErRPawsajEUpxZpf8ZuX+3u9Vk+fUC830HPKujh8kOk40uq92GMStbJef36ZqYzPFy3
	cc9HBLvoWXeV2TlV2+KoAq3o6ISIfpXCHzvkko2+sagDOuvWIWzfvv7uOB0Xco/qymDS/IKKjJC
	s67D3G7P3GsIzOu1K8aNKBpuqwNMx2FaoUn5k/st6aoPEz9hRMz116bosKABWXpcP1zpYRJZ5yW
	Qp+R5AIUkvTbev4wAcyk3lprM5MgjtJ7aB5fbKMX0WsgWCGFgvF5CuChj/OT+64PisgH078QW6d
	JPCsoUTd4lQF44gd03+CDfk4XDDtOW5ZiiHwGqUg9/yU7qJBM1NDo+QeUt5vEmGuWmfS8B7BBrH
	QFZyOxIkpAs1pI75x1VgpezQVUa4GHE=
X-Received: by 2002:a05:6808:250f:b0:564:57c3:2b28 with SMTP id 5614622812f47-57a095fcf70mr28618633b6e.8.1796149368549;
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm28434673b6e.13.2026.12.01.10.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Message-ID: <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
Date: Tue, 1 Dec 2026 12:22:47 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-243673@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] clk: tc9564: conflicting OF clock providers registered on
>    same DT node
> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
>    reset_dev_release()
> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
>    COMMON_CLK_TC9564
> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
>    multi-instance
> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
>    header
> --

Summary of what's explained further below is that all of
these are legitimate issues that I will address in the
next version of the series.  The first one will take a
little more work to resolve.

					-Alex

> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
> Author: Alex Elder <elder@kernel.org>
> 
> clk: toshiba: introduce a TC9564 clock driver
> 
> This commit adds a platform driver for the Toshiba TC9564 SoC clock
> controller and registers an auxiliary device for the SoC reset controller.
> 
>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>> index 6bfa2c8fffe1b..a3d89c55f17a5 100644
>> --- a/drivers/clk/Kconfig
>> +++ b/drivers/clk/Kconfig
>> @@ -185,6 +185,14 @@ config COMMON_CLK_CDCE706
>>   	help
>>   	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>>   
>> +config COMMON_CLK_TC9564
>> +	tristate "Toshiba TC9564 clock support"
>> +	help
>> +	  This enables support for the clock controller embedded in the
>> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
>> +	  reset device, which is represented as an auxiliary device created
>> +	  by the clock controller driver.
> 
> [Severity: Medium]
> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
> auxiliary_device_init() and auxiliary_device_add(), which are only built
> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
> references when no other enabled driver selects AUXILIARY_BUS.

This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
for exactly this reason.

I ran COMPILE_TEST builds on a bunch of architectures, but never
saw this problem.  It looks like this already gets enabled on all
the architectures that allow this to build (arm64, arm, riscv,
loongarch, arc, mips).

Anyway, I will add this select statement for version 5.

>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 0000000000000..ec72a0207fd87
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
>> @@ -0,0 +1,401 @@
> [ ... ]
>> +#include <linux/platform_device.h>
>> +#include <linux/reset-controller.h>
>> +#include <linux/slab.h>
> [ ... ]
>> +struct tc9564_clock {
>> +	void __iomem *ioaddr;	/* Mapped clock/reset registers */
>> +	spinlock_t lock;	/* Protects reset register updates */
>> +	struct clk_hw *pll_hw;
>> +	struct clk_hw_onecell_data *fixed_data;
>> +	struct clk_hw_onecell_data *gate_data;
>> +};
> 
> [Severity: Low]
> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
> be unused leftovers from splitting out the reset driver, and
> clock->gate_data is only written in gate_clock_setup() and never read.

Yes the lock and reset-controller include were detritus that
should have been removed when the reset driver was separated
into its own file.  I'll fix this.

It's also true that there's no need to store the gate_data
pointer.  It gets cleaned up by devm_of_clk_release_provider()
and we don't need it once the provider is added.  I will drop
this field from this structure.

> 
> [ ... ]
> 
>> +/* Initialize the PLL (parent is the input oscillator); called from probe */
>> +static int pll_setup(struct device *dev)
>> +{
>> +	const char *name __free(kfree) = clock_name_alloc(dev, "pll");
>> +	struct tc9564_clock *clock = dev_get_drvdata(dev);
>> +	struct clk_hw *hw;
>> +	int ret;
>> +
>> +	if (!name)
>> +		return -ENOMEM;
>> +
>> +	hw = devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
>> +	if (IS_ERR(hw))
>> +		return dev_err_probe(dev, PTR_ERR(hw),
>> +				     "failed to register pll\n");
>> +
>> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to add pll provider\n");
>> +
>> +	clock->pll_hw = hw;
>> +
>> +	return 0;
>> +}
>> +
>> +/* Initialize the fixed rate clocks (PLL is parent); called from probe */
>> +static int fixed_clock_setup(struct device *dev)
>> +{
> [ ... ]
>> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>> +					  fixed_data);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to add fixed clock provider\n");
>> +
>> +	clock->fixed_data = fixed_data;
>> +
>> +	return 0;
>> +}
>> +
>> +/* Initialize the gate clocks; called from probe */
>> +static int gate_clock_setup(struct device *dev)
>> +{
> [ ... ]
>> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>> +					  gate_data);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to add gate clock provider\n");
>> +
>> +	clock->gate_data = gate_data;
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
> 
> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
> and gate_clock_setup() registers three OF clock providers on the same
> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
> internal parents via clk_hw pointers and the DT binding only exports the
> gate clocks, the extra providers mark the DT node initialized and run
> of_clk_set_defaults() before the gate clocks exist.  Also, in
> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
> instead of -EINVAL.

OK this was something I obviously didn't understand.  I followed
the suggestion of setting up multiple hardware providers on the
same device, and now Jerome's "That would means have a 2 cells
controller" makes a little more sense to me.

I'm going to have to look further into this and reconsider how
to implement these different types of clocks.

>> +
>> +
>> +static void reset_dev_release(struct device *dev)
>> +{
>> +	of_node_put(dev->of_node);
>> +}
>> +
>> +static struct reset_aux *adev_to_reset_aux(struct auxiliary_device *adev)
>> +{
>> +	return container_of(adev, struct reset_aux, adev);
>> +}
>> +
>> +static void reset_adev_remove(void *data)
>> +{
>> +	struct auxiliary_device *adev = data;
>> +
>> +	auxiliary_device_delete(adev);
>> +	auxiliary_device_uninit(adev);
>> +	kfree(adev_to_reset_aux(adev));
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device */
>> +static int devm_reset_setup(struct device *dev)
>> +{
>> +	struct tc9564_clock *clock = dev_get_drvdata(dev);
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	struct reset_aux *reset_aux;
>> +	int ret;
>> +
>> +	reset_aux = kzalloc_obj(*reset_aux);
>> +	if (!reset_aux)
>> +		return -ENOMEM;
>> +	adev = &reset_aux->adev;
>> +
>> +	aux_data = &reset_aux->aux_data;
>> +	aux_data->reg = clock->ioaddr;
>> +
>> +	adev->id = 0;
>> +	adev->name = TC9564_RESET_DEV_NAME;
> 
> [Severity: Low]
> Will hardcoding adev->id = 0 fail when a system has more than one TC9564
> instance?  A second instance registers the same
> "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
> auxiliary_device_add() with -EEXIST.

I mistakenly thought that this would be unique, because
each TC9564 instance would have a distinct clock device.

I'll add an IDA to assign a unique ID value for each
created reset device.

> 
>> +	adev->dev.parent = dev;
>> +	adev->dev.platform_data = aux_data;
>> +	adev->dev.release = reset_dev_release;
>> +	device_set_of_node_from_dev(&adev->dev, dev);
>> +
>> +	ret = auxiliary_device_init(adev);
>> +	if (ret) {
>> +		of_node_put(adev->dev.of_node);
>> +		kfree(reset_aux);
>> +		return ret;
>> +	}
>> +
>> +	ret = auxiliary_device_add(adev);
>> +	if (ret) {
>> +		auxiliary_device_uninit(adev);
>> +		kfree(reset_aux);
>> +
>> +		return ret;
>> +	}
> 
> [Severity: Medium]
> Can freeing reset_aux right after auxiliary_device_uninit(adev) in
> devm_reset_setup() and reset_adev_remove() cause a use-after-free on
> adev->dev?
> 
> Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
> device whose memory must be freed in its release callback.  If another
> reference to adev->dev is still held when auxiliary_device_uninit() calls
> put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
> kfree() frees reset_aux before reset_dev_release() runs.  Moving
> kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
> and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
The adev pointer refers to a part of the reset_aux structure
(which also contains data not touched after the auxiliary driver
probes).  The lifetime of the reset_aux structure is therefore
the same as the lifetime of the auxiliary device.

The auxiliary device structure won't be touched again once
its release callback has been called, so the device lifetime
ends after that.  That means the reset_aux lifetime should
end at that point as well.

The comments above auxiliary_device_init() explain that
memory cleanup is expected to be handled in the release
callback.

So this is a correct observation, and the fix will be:
- Do not call kfree(reset_aux) here.
- Do not call that kfree() in reset_adev_remove()
- Instead have reset_dev_release() call that kfree().
