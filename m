Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021566;
	b=W6BUNmnlSp+w7fdGDMmdKmMWdvF6KqUcDsIW+FBnLHqncCkhZ9Bn2B/mww/S8dyB9mYN
	 UhQ0oE95yCZTiXpjqMYV0+Ik4157Npgke9vQUynYuaopawAbPgcHMo5M9zQwpBAVVZSO0
	 Jji+yUaFc2Fy/g/h6j4p72UnIwy2kck6DNa5+QV4bQ4CO/AO5chi/pzr+ndu3Ad7yl+aD
	 o+06r32dlJpNr94VMq4P3JFM7PZP3DujOfLu4tl386oYKciUMOX6H7pie4zHXIo1kKIXE
	 ZKTwsQ9KzPnXNxbxYm+0/ei0hJvt7dSJixyXisZQlOA/BsEDY7j/C7+JYX8g0D6DjHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0ICgItP+1GyY+QC+wh1ygGn8vx+m627t3i4LHCOoDRk=;
	b=kJf8HpaGVajahqzZ8hhzoNOohfk4Kq7o1xUEycnIF3l3RAd8xf4KXxbwyEJWqjy+YzNY
	 5ZUmZaje3KaAeViaKd+tVLz3Xx0VA/RxjcxrnST5+dQ3QXa16Y8LzFtMPqguDBEbwoaJr
	 LW2i8YngeAyItB9LTU6Ue4zkOmgLXMtavC/Y4jjANisKIp29I6OLrhCyKspA0iu1rHFD/
	 lz+HCfK7eXZsE+kIFHsKlKKOKP1kogup7Bzmcllb0bHULybgBHJSuKUriMNsrckYBM9yq
	 axuHTPMuzfaRVoSd4f3tysvsxVCg4Bu2Vu7L69EkZ6pHUVusftFwpT4u4kh30knNcoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7Y8ywpTY;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04627606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 20:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04627606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7Y8ywpTY
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-483a66818edso673446fac.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797021564; x=1797626364; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ICgItP+1GyY+QC+wh1ygGn8vx+m627t3i4LHCOoDRk=;
        b=7Y8ywpTYFKVRzrTzlhS2L+N7Uxb0/Cj3HQtFDvhJoUkFro4XhnCJlVGntAwPf/8nXp
         ++uT7L+sgat5KjQxUAHxK/xkKfyz4VB+6dlvcvYxRUaFXD6gVToXc+gf0NCvRRcammsG
         deHcNvxrLwe2kZPvqwJ7X/AMIkYkXdKdWVWQgCIsHgb2z22BJbJzcXA17XOpZJtOV7V5
         Z3w4DBrunw64svqnYgc4uSg61ekE+kTv2Vn0GsOaBTwhV1rrx2pvvodVxzRy3jL3Wtqy
         3Uk8GeIXEcrBpm+sgDNCih2ujpK51EwC6zkVIEGKUYdpWYy+Om94FfGXkrZFSX5wD7CK
         wN7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021564; x=1797626364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ICgItP+1GyY+QC+wh1ygGn8vx+m627t3i4LHCOoDRk=;
        b=eiLSvNxeqBmP0HTGSWH+1zo3/Cx5AogCpyMirfJt77aXIfrUJN+XKqFbZXBQtPTQ/e
         9VkfpwGUcaoO4HtDCm+GnmWVhsB5IAgnFtNG/UzTS9dyWxeqa3yy3gTlGYL9yy2W4+qE
         /Csu31lOL3YVf8X6MEjNKXWWqHzl0T09kBoVIG0xjvBcaXgugHs/zTOJghGF409Y+akB
         yQLdDFQmI4twbPOI5/iwm+sghpSVcWeEmtaPrzHjMJNjN24StGJXjMI9LLJlPNspDFlE
         p6gdDKgmxGrHvIt+UCcYFGoXnGhbM6skOoA6CbvQhNBExTrinb3jS5AJmeg+Za7MHoru
         tg0A==
X-Gm-Message-State: AB4q+uGj6UTf9noJwuM3FWIRcaXqbSB2DFBZTqCaUs55HRzuOYj+9Va7
	ralOj76CCOKsIeXX1dSVS7MJfv3P34MdRa6V9UuuMBd8ILsjlUyTg3AJSQjqRLt/Mfwmh9J3pcs
	umQjIrao=
X-Gm-Gg: AZFdTZecl1MJchq1QZpZaqR7J+zw+htdMJy+MHcsTuwM94vW+Hegkowqpsq4eI57fLJ
	Tt5LLiio0S1F32zLC9BUesoZ+KYrXY1h/yC+Kolq/SLZ5hqN3hDXZtiVVcqp1APEvmW0TuHvbXQ
	+YdJW459lZlGp2DzrVMUp9RWQYBAdHDKSTa45EgITuFsXCqDP7ku4h3SjycwmI7ou8UGKx/ps5R
	AFsrFxTGhMvloNJiBWH0SQUrG9R2PPrDzxFAlXEZtrYWosOe7vxNVyFm4gqaMvOjqb60ytj6GA3
	/GpcVZDYo6j/V92jaY1K4uVzIyFMgdXH6N/8n8wjAe/oFqRWDqoLEUkJq43UbO6mhiz1EgsxhOJ
	rZttgQPxhTxsiJ273/aEVUwbDbGt5LjTYm2wyiY+cN/plLDQCbDAQDH9AQnvNyQKRV1i0GyjSry
	pkOHcq/YH3/RyB5BrwFs5dgnYgw18OXVuRvLBBhGwKTWFH47R1ZeT5+jnqqG2IAFVKUT1zZJ9Qi
	BLbbVAhqzthdfRzkUlRewHRq+lLvX3nhTT9VyInLVsLCu6ae4An6DCixW5CsM9CqLpqrvT8z2G1
	7nqs6VA0NUZDh2Uh2ay1E8lqLHFjcUv9STAaJ340r3TmRZE1i4HoxT4=
X-Received: by 2002:a05:6870:7d8e:b0:4b6:5fc:70ce with SMTP id 586e51a60fabf-4fac65f2ac5mr3393041fac.53.1797021563703;
        Fri, 11 Dec 2026 12:39:23 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade79b7f6sm2825021fac.11.2026.12.11.12.39.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:39:23 -0800 (PST)
Message-ID: <5a0bccfa-cfa0-49c4-b25f-682d4081ca5d@riscstar.com>
Date: Fri, 11 Dec 2026 14:39:22 -0600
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
Subject: Re: [PATCH v3 2/2] irqchip: introduce TC9564 SoC MSIGEN support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Thomas Gleixner <tglx@kernel.org>
References: <20261211165256.3050979-1-elder@riscstar.com>
 <20261211165256.3050979-3-elder@riscstar.com>
 <sashiko-outbox-264100@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-264100@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 11:20 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] irqchip: tc9564-msigen: missing irq_set_affinity for SMP demux
>    redirection
> - [High] irqchip: tc9564-msigen: dev_is_pf() check rejects normal PCI
>    functions
> - [Medium] irqchip: tc9564-msigen: Kconfig depends on promptless
>    GENERIC_IRQ_CHIP
> - [Medium] irqchip: tc9564-msigen: devm_kasprintf() uses wrong device,
>    leaking name
> - [Medium] irqchip: tc9564-msigen: missing IRQ_LEVEL flag for
>    level-triggered IRQs
> - [Medium] irqchip: tc9564: MSI mask latch not cleared in
>    tc9564_msigen_irq_chip_init()
> - [Low] irqchip: tc9564_msigen_irq_handler() ignores demux result and
>    status width
> - [Low] irqchip: missing PCI_POSSIBLE_ERROR() check in
>    tc9564_msigen_irq_handler()

Short summary on these is that the Kconfig issue is known, and
I'll defer addressing it for now.  The other suggestions are
all pretty reasonable; while not all seem strictly necessary,
I have no objection to them, so I'm going to implement them
for an upcoming version 4 of this series.

> --
> 
> commit cf0dbbbbc28990977443a3c6511de4c66db014ac
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> irqchip: introduce TC9564 SoC MSIGEN support
> 
> This commit adds an irqchip platform driver for the MSIGEN interrupt
> aggregator in the Toshiba TC9564 SoC, which aggregates internal wired
> interrupts and signals them to the host as PCI MSIs.
> 
>> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
>> index 2ac43c21170e1..6f639ff37d680 100644
>> --- a/drivers/irqchip/Kconfig
>> +++ b/drivers/irqchip/Kconfig
>> @@ -880,4 +880,15 @@ config IRQCHIP_XILINX_SMMU_CSR
>>   	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
>>   	  interrupts.
>>   
>> +# Selecting GENERIC_IRQ_CHIP for irq_generic_chip_ops leads to a recursive
>> +# dependency, so we depend on it here instead.
>> +config TC9564_MSIGEN
>> +	tristate "Toshiba TC9564 MSI distributor"
>> +	depends on GENERIC_IRQ_CHIP
>> +	depends on PCI_MSI
> 
> [Severity: Medium]
> Does depending on GENERIC_IRQ_CHIP make TC9564_MSIGEN unselectable when no
> unrelated driver enables it?

This is an issue that gets reported each time I send this.  I
would prefer to *select* GENERIC_IRQ_CHI)P, but doing so leads
to a recursive dependency.

     error: recursive dependency detected!
         symbol GENERIC_IRQ_CHIP is selected by TC9564_MSIGEN
         symbol TC9564_MSIGEN is implied by TC9564_PCI
         symbol TC9564_PCI depends on PCI_DYNAMIC_OF_NODES
         symbol PCI_DYNAMIC_OF_NODES depends on OF_IRQ
         symbol OF_IRQ depends on IRQ_DOMAIN
         symbol IRQ_DOMAIN is selected by GENERIC_IRQ_CHIP

> GENERIC_IRQ_CHIP is a promptless internal symbol in kernel/irq/Kconfig meant
> to be selected by irqchip drivers.  On configs where nothing else selects it,
> TC9564_MSIGEN stays hidden and TC9564_PCI's imply TC9564_MSIGEN becomes a
> no-op.
> 
> Dropping imply TC9564_MSIGEN from TC9564_PCI and using select GENERIC_IRQ_CHIP
> with default TC9564_PCI here breaks the Kconfig cycle while still enabling the
> driver whenever TC9564_PCI is enabled.

There are other Kconfig options that will eventually be implied
here (COMMON_CLK_TC9564 and DWMAC_TC9564), or perhaps they'll be
set up to have default value TC9564_PCI.  For now I'm going to
leave this as-is, and hope to do all of them the same way.

> [ ... ]
> 
>> diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564-msigen.c
>> new file mode 100644
>> index 0000000000000..07ef7eccb4d4b
>> --- /dev/null
>> +++ b/drivers/irqchip/irq-tc9564-msigen.c
> 
> [ ... ]
> 
>> +static int tc9564_msigen_irq_chip_init(struct irq_chip_generic *gc)
>> +{
>> +	struct tc9564_msigen *msigen = gc->domain->host_data;
>> +
>> +	gc->reg_base = msigen->ioaddr;
>> +	gc->chip_types[0].regs.mask = MSIGEN_MSI_OUT_EN_OFFSET;
>> +	gc->chip_types[0].chip.irq_mask = irq_gc_mask_clr_bit;
>> +	gc->chip_types[0].chip.irq_unmask = irq_gc_mask_set_bit;
>> +#ifdef CONFIG_SMP
>> +	gc->chip_types[0].chip.irq_pre_redirect = tc9564_irq_pre_redirect;
>> +#endif
> 
> [Severity: High]
> Should tc9564_msigen_irq_chip_init() also set
> gc->chip_types[0].chip.irq_set_affinity = irq_chip_redirect_set_affinity
> under CONFIG_SMP?

Possibly.  I asked Thomas whether that was what I should do, and he
has not responded yet, so I left this unset for now.

> Without irq_set_affinity, __irq_can_set_affinity() returns false, leaving
> effective_affinity empty and desc->redirect.target_cpu at 0.  On kernels with
> CONFIG_GENERIC_IRQ_EFFECTIVE_AFF_MASK, demux_redirect_remote() then fails
> cpumask_test_cpu() on every interrupt and bounces all child IRQs to CPU 0 via
> irq_work_queue_on().

For the time being, this is almost certainly OK.

Nevertheless, I'll do what is suggested, and if it's wrong someone
can correct me on it in the next version of the series.

> If CPU 0 is taken offline via CPU hotplug, migrate_one_irq() skips these IRQs
> because irq_set_affinity is NULL; the next interrupt masks the line in
> tc9564_irq_pre_redirect(), triggers WARN_ON_ONCE(cpu_is_offline(cpu)) in
> irq_work_queue_on(), and leaves the child IRQ permanently masked.
> 
>> +	/* Disable all interrupts */
>> +	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should tc9564_msigen_irq_chip_init() also clear any pre-existing latched MSI
> mask via MSIGEN_MSI_MASK_CLR_OFFSET after disabling MSIGEN_MSI_OUT_EN_OFFSET?

That's a good idea.  I'll add that.

     /* Disable all interrupts */
     irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
     writel(MSI_MASK_VALUE, msigen->ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);


> Because probe uses devm_reset_control_get_shared_deasserted(), MSIGEN is not
> guaranteed to start from a hardware reset across kexec, kdump, or unbind and
> rebind while another consumer holds the shared reset deasserted.  During
> removal, irq_domain_remove() also calls domain->exit (freeing the MSI) before
> irq_chip_exit clears MSIGEN_MSI_OUT_EN_OFFSET, allowing a late MSI to latch
> the hardware mask.
> 
> If the mask latch is already set at probe time, MSIGEN will never emit an MSI
> to invoke tc9564_msigen_irq_handler(), stalling all child interrupts.
> 
> [ ... ]
> 
>> +static irqreturn_t tc9564_msigen_irq_handler(int irq, void *dev_id)
>> +{
>> +	struct tc9564_msigen *msigen = dev_id;
>> +	void __iomem *ioaddr = msigen->ioaddr;
>> +	struct irq_domain *irq_domain;
>> +	unsigned long status;
>> +	unsigned long hwirq;
>> +
>> +	irq_domain = msigen->irq_domain;
>> +
>> +	status = readl(ioaddr + MSIGEN_INT_STS_OFFSET);
> 
> [Severity: Low]
> Should this readl() check for a PCIe error response using
> PCI_POSSIBLE_ERROR()?

That's an interesting point.   Although we're using an MMIO
interface, it is going through PCI.

This suggests that we should be providing versions of
irq_chip_generic->reg_readl and ->reg_writel that does
these checks.

I'm not sure what we can do if such an error occurs, but
we can at least report it.

> If a PCIe link-down or surprise removal happens while an MSI is in flight,
> readl() returns 0xffffffff.  Without checking a u32 readback with
> PCI_POSSIBLE_ERROR() (rather than unsigned long status, which widens the
> comparison on 64-bit), the handler spuriously dispatches all 25 child hwirqs
> against an unreachable BAR and returns IRQ_HANDLED instead of IRQ_NONE.

Despite what's said above, the hardware we are targeting is
fixed.  Nothing will be removed within the TC9564 chip, and
the TC9564 chip itself is soldered onto a board that connects
to the AP.

What's described above could happen, but I think it's unlikely.

>> +	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
>> +		generic_handle_demux_domain_irq(irq_domain, hwirq);
>> +
>> +	/*
>> +	 * Signal EOI to MSIGEN.  If any interrupts are still asserted
>> +	 * then this will cause the MSI to be regenerated.  This needs
>> +	 * to be done even if no bits were set in the INT_STS register.
>> +	 */
>> +	writel(MSI_MASK_VALUE, ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
>> +
>> +	return status ? IRQ_HANDLED : IRQ_NONE;
>> +}
> 
> [Severity: Low]
> Can tc9564_msigen_irq_handler() return IRQ_HANDLED when no child interrupt
> was actually dispatched?
> 
> status holds all 32 bits of MSIGEN_INT_STS_OFFSET while the loop only inspects
> bits 0..MSIGEN_HWIRQ_COUNT-1 and discards the boolean return value of
> generic_handle_demux_domain_irq().  If only an unmapped, reserved, or upper
> status bit is set, returning IRQ_HANDLED bypasses note_interrupt() spurious
> interrupt accounting so a stuck unhandled MSI line will not be disabled.
> 
> Tracking whether any generic_handle_demux_domain_irq() call returned true and
> returning IRQ_HANDLED only then would fix this.

I guess I did not expect any non-valid bits to be set in the status
mask.  However the suggested fix is pretty simple and avoids the
(unlikely) possibility.  So I'll check the value returned from
generic_handle_demux_domain_irq(), and will return IRQ_HANDLED
only if at least one of those calls returned true.

>> +static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
>> +{
>> +	struct tc9564_msigen *msigen = irq_domain->host_data;
>> +	struct pci_dev *pdev = msigen->pdev;
>> +	char *name;
>> +	int ret;
>> +
>> +	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, "msigen-%s", pci_name(pdev));
> 
> [Severity: Medium]
> Does devm_kasprintf(&pdev->dev, ...) attach the name allocation to the
> ancestor PCI device instead of the MSIGEN platform device?
> 
> msigen->pdev is bound to tc9564-pci and outlives the platform driver across
> failed pci_alloc_irq_vectors()/request_irq() calls or platform driver unbind
> and rebind, leaking the formatted string on &msigen->pdev->dev until the PCI
> function itself is unbound.  Allocating on the platform device before
> devm_irq_domain_instantiate() (so free_irq() runs before the buffer is freed)
> avoids the leak.

Yes, that makes more sense.  I will save a copy of the platform device
(or its embedded device structure) in the tc9564_msigen structure, and
will use that rather than the ancestor PCI device when allocating the
interrupt name.

In addition, I'll rename pci_dev symbols to be "pci_dev", to distinguish
them more obviously from platform_device symbols, which will be "pdev".


> [ ... ]
> 
>> +static struct pci_dev *tc9564_msigen_find_pci_dev(struct device *dev)
>> +{
>> +	struct device *ancestor;
>> +
>> +	for (ancestor = dev->parent; ancestor; ancestor = ancestor->parent) {
>> +		if (dev_is_pci(ancestor)) {
>> +			/* We currently only support physical functions */
>> +			if (!dev_is_pf(ancestor))
>> +				return ERR_PTR(-EINVAL);
>> +
>> +			return to_pci_dev(ancestor);
>> +		}
>> +	}
> 
> [Severity: High]
> Does !dev_is_pf(ancestor) reject normal physical PCI functions when SR-IOV is
> not enabled?
> 
> dev_is_pf() tests to_pci_dev(d)->is_physfn, which is only set by sriov_init()
> when CONFIG_PCI_IOV is enabled and SR-IOV initialization succeeds.  When
> CONFIG_PCI_IOV is disabled or the function does not expose SR-IOV, both
> is_physfn and is_virtfn are 0, so tc9564_msigen_probe() fails with -EINVAL.
> 
> Checking to_pci_dev(ancestor)->is_virtfn rejects virtual functions without
> breaking physical functions.

OK, good suggestion.  I'll revise how this check is done.

> 
>> +static int tc9564_msigen_probe(struct platform_device *pdev)
>> +{
>> +	struct irq_domain_chip_generic_info dgc_info = {
>> +		.name		= "tc9564-msigen",
>> +		.handler	= handle_level_irq,
>> +		.irqs_per_chip	= MSIGEN_HWIRQ_COUNT,
>> +		.num_ct		= 1,
>> +		.init		= tc9564_msigen_irq_chip_init,
>> +		.exit		= tc9564_msigen_irq_chip_exit,
>> +	};
> 
> [Severity: Medium]
> Should dgc_info set .irq_flags_to_set = IRQ_LEVEL | IRQ_NOPROBE for these
> level-triggered interrupts?
> 
> Because the DT binding specifies #interrupt-cells = <1>,
> irq_domain_xlate_onetwocell() produces IRQ_TYPE_NONE, and this chip has no
> irq_set_type callback.  Without IRQ_LEVEL in irq_flags_to_set,
> irq_settings_is_level(desc) stays false, so check_irq_resend() software-resends
> re-enabled interrupts as if they were edge-triggered and /proc/interrupts
> misreports them as Edge.
Setting IRQ_LEVEL makes these show up as Level rather than Edge
interrupts in /proc/interrupts.

I don't really see what the effect (other than annotation) of the
IRQ_NOPROBE flag is, but it's used for chained IRQ handlers, and
I suppose it can't be probed by autoprobing, so I'll set that
flag too.

					-Alex
