Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828041;
	b=Eky0loAt/b78H5wtpH5NT1LRvaxcUtYDP1VENfE0XTpPhqgvxY+FiFablv3rFMIMiDIa
	 JckbQbs55fk4XwAuYxpOUhqJwFmya/hHvkiJATPcGY98kW8zKD9F1xbQSOdhutrslH4Y5
	 0HYFADLPep05xvRYW1fpgHFWndT/OI3I+OQdBdAFlglOwZ7PC3RwxtvzzhUbDjNkSnJxg
	 xb6sUoBW+/iCfMp9UV3/CYMTaWtwZdeR9UKr+HgiEE4/xucS5D+XdEoVKEUhSnQLJiE3t
	 ab3w7edTpWwI1QnqnwSYoVETo96LcJq8PegH7hferHSQcuKrsepFWX8Aags5umeWG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=OtQbCKhpTwNuylcPEEQ0cJQoE66VZruX/JxY/U4bsB4=;
	b=RFtxNocvNxeSk51rD4m/CLWGOGJm6rOcDIJifnVH6YE7Hc+xlsFokrgsDeGVk3SMx47I
	 1MfXiCKn/SFzdv+hEZhKY/dYO/TIRX90MKuJY3iUjJyGfyD926WBsatT29CbYzKLnFMMk
	 4Wmul9ctMFNnJQEI0r7thwqYL24rvEnDH8ZyolQk59AO6EUtAyW1ZaNxb9Xc8q3+gd/Am
	 gDqMcYFY55ztzi2KPyf7kfI4ySmSf1S/YiQk5P0lm1YNg8tRrM0590vVHrK0XZZDb6HC0
	 CBz7Sr3vPA3EBuqq5M/t3Itf2gPenv8Ml7OMVFdzo7Mb+O+f4Nq+xwyqYXbwUw+UEgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FeKj0+t8;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A4E60A6F61
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A4E60A6F61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FeKj0+t8
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so51545e9.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828039; x=1797432839; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtQbCKhpTwNuylcPEEQ0cJQoE66VZruX/JxY/U4bsB4=;
        b=FeKj0+t8kktcn0RR1uaIUJwqkjv/W1K3c6nM6vnKuM8BuUEbKmoJ7BpzS/yE5XwZEZ
         rPkLKi1GFAvz1u6lpGsDf0coYAjeIYjWe7K3hB6GrYqwLL9BcRiZLbP2zDckTA/enf+T
         foSCuh/mDTJ81pZOaJZhIUnGYHTju1gDMEIhV3+pth28z/h2S2W28Q1ywoEU9KPJ59NW
         vME32uEPjCnMnf6MMH2MzMFxv9GQFdY9fATlxPuEZEAV56up2dp2V4QO+P6TmyA7D3lW
         3oUlOqIOw6xDfwNozr0VaSaFqMKxQHI94hTy4jaDlgB53bZQ5W0icS/D++38RmBeUp/g
         ZZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828039; x=1797432839;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OtQbCKhpTwNuylcPEEQ0cJQoE66VZruX/JxY/U4bsB4=;
        b=n2evfrE75sKa2LiAhu7sQ7JgIcdod1yNmNRkF/d1n4XLBi+iW8JsI7NPBHvn7Ao2Mv
         fLhY1e6mhrUB8sKIPmD5Oo/8/3tLv2jwgmXxdmcs4/7+QZ4gQbE1TFA3FUPaNUl1yJ6n
         TX4t4ESSkr7qXvMcAa+LCFvQMH4i7fMo4d9QjKTwUk5/wDGcqyFXFVJ+bogSDUy4+WSs
         i8GkoGcrBC0iwa7Ypo2L81QzAQyPe+qkonyh783X75ds8K8Efhg8KsAn0cJK2fn7XZxD
         lFGtr0fc6nNIcwwho9CfiSmj5xbH4rb2UQBJ2RZzZyjgt5jhcdXBAERDRkphcv/dzSpe
         +Nlg==
X-Gm-Message-State: APuU4Z+tumwa9ZY8atpL6PkY8sZ4AEVae8gY/EYObyoCCcSFYXUQPNBC
	7A7bCCc/VB0ARXqu+JeMQyua1V72503NRfIvBz5ToDI8Wr6P5rWcSbozHcp4IXywrT+I1NnhUgr
	2BxdZ0Q==
X-Gm-Gg: AZFdTZeZE0zsPKwSwL/Cs4LT64i2An7l2SKFqZ9Cd2eE++QUkKiYhK204gxXYD77TXy
	hphYBYPUzQEKYCE4GZZNEbmKD2k4QCIRPqnQXIA5wuNU+pOcvnM7jDZKCwthtHtOyP96rP3HJPD
	DGYDAlCOoO7JPCzQAzWGd+ZcSo341NIGWBZegNo9ts5Nh/p1nKVA/CuGgHXn08oTlEbX9/HOx92
	j4AVih6IgW+8Cq4N1EtcJOQ3JxlPGfI0g8JOU6sjGUTe2GjLGNWnktqk1Ia0jAUvklNsS5vpnwL
	IWCXmHT5wwlDrcK6K0+4pgkFoDHoSe5uj4L8vkx99KvpLdQ+9zOLEl5lfy5McE546qSSB0zs/NJ
	LPKNJL/N/sEAvuB7hS2bU2lsv/3sJgz+nNTvpSLJsUoHO19UPYAym3I1fN+U8sEMuoY6/E3fz/S
	QnhePWvR4r6X2KWfunXujNQfu7sLWUigx+QLcf0Ui4iQxzv6KOkAu6+JBqGQK1m4iGiy2KHVp7H
	T+OIKyOEvlLU06kLG2hswZVdvI2YQbuPrklVveY4OGe1D5DtO78nPIHb5g6KiyaWgMMHKQaW6Ec
	QQf+ZDc05Lk3GES+yy3wlLj/G09/h+ExbYKmwKw19RC6dtTHHvZoUIUJmOHkIfpLmNGDDsqFBRR
	O6RUF8VjbGGuMEZg=
X-Received: by 2002:a05:600c:4ed3:b0:4bb:eafc:eb90 with SMTP id 5b1f17b1804b1-4bc0fa79740mr570715e9.31.1796828039247;
        Wed, 09 Dec 2026 06:53:59 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm42138885e9.8.2026.12.09.06.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:53:54 +0000
From: Mostafa Saleh <smostafa@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH RESEND v3 1/2] dmaengine: qcom: bam_dma: Take a PM ref at
 remove()
Message-ID: <axlrgkjf44ml9r3v@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
 <20261209125839.203681-2-smostafa@google.com>
 <sashiko-outbox-258785@kernel.org>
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
In-Reply-To: <sashiko-outbox-258785@kernel.org>

On Wed, Dec 09, 2026 at 01:15:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: qcom: bam_dma: unchecked pm_runtime_get_sync() in
>   bam_dma_remove()
> --
> 
> commit 668f5aeec37bd56eca20c25c516d78f43941a9a5
> Author: Mostafa Saleh <smostafa@google.com>
> 
> dmaengine: qcom: bam_dma: Take a PM ref at remove()
> 
> This commit replaces pm_runtime_dont_use_autosuspend() and
> pm_runtime_force_suspend() in bam_dma_remove() with pm_runtime_get_sync()
> around interrupt masking and channel teardown, then disables runtime PM
> and releases the reference before calling clk_disable_unprepare().
> 
> > diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> > index e62e411dc8f8b..a500e518e1497 100644
> > --- a/drivers/dma/qcom/bam_dma.c
> > +++ b/drivers/dma/qcom/bam_dma.c
> > @@ -1403,12 +1403,10 @@ static void bam_dma_remove(struct platform_device *pdev)
> >  	struct bam_device *bdev = platform_get_drvdata(pdev);
> >  	u32 i;
> >  
> > -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> > -	pm_runtime_force_suspend(&pdev->dev);
> > -
> >  	of_dma_controller_free(pdev->dev.of_node);
> >  	dma_async_device_unregister(&bdev->common);
> >  
> > +	pm_runtime_get_sync(&pdev->dev);
> >  	/* mask all interrupts for this execution environment */
> >  	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> >  
> > @@ -1428,6 +1426,8 @@ static void bam_dma_remove(struct platform_device *pdev)
> >  
> >  	tasklet_kill(&bdev->task);
> >  
> > +	pm_runtime_disable(&pdev->dev);
> > +	pm_runtime_put_noidle(&pdev->dev);
> >  	clk_disable_unprepare(bdev->bamclk);
> >  }
> 
> [Severity: Medium]
> Should the return value of pm_runtime_get_sync() be checked here?
> 
> If the device is runtime-suspended and resume fails (for example,
> clk_enable() fails in bam_dma_runtime_resume()), bdev->bamclk stays
> disabled while bam_dma_remove() still writes BAM_IRQ_SRCS_MSK_EE and
> terminates the channels, which can hang the bus or reset the board.
> 
> In that case, the unconditional clk_disable_unprepare(bdev->bamclk) at the
> end also triggers an already-disabled warning in clk_core_disable().
> 
> Skipping the register writes when pm_runtime_get_sync() fails and calling
> clk_unprepare() instead of clk_disable_unprepare() if the device remained
> suspended would avoid both issues while still freeing the IRQ, tasklets,
> and DMA allocations.

This is not a regression, before this patch remove() always wrote the
register with the clock off, and a failed resume now behaves the same
way. Checking the result is more robust though.
I can add that and send v4.

Thanks,
Mostafa


> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209125839.203681-1-smostafa@google.com?part=1
