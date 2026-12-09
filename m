Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828079;
	b=rVtB7HXk1Ye+RW5xaXzmieCE1QtxulSvkiUJBUQaidl3eX7xqk0RB9KkBDqdioqwVQdg
	 or1PkNwViJVFG2ggWTUfHx3CxfYEROFZ/R03rcUtwdn083aKGvQ3IHbTwGcZPu8IVuGg7
	 rUC9WmSSX+EnFc2UpqQCDY74j71FB/cvGZ60rsi+XRGl8lnClhZ7JgsSYFs57IJZ1Z2vM
	 zUy2U7+nVzEU//o40tcV/6MziKxkWdMVNuR3f/MWTyLMKiiDQdHcAWJeg2CF1diknj7r3
	 bZRU9yD13+r01Kla7t15zdLYgjMKgvJggWP61p85qzw8HDdg4g+oFvioPn/qnsOheKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=ifZ8hsiWQzvv2SBYNTaEitV8xBPYG/nvoq14cOVBZd0=;
	b=edH0hmjTMuFWOL1o8KGr7MdAW6zSncVz33H8jaX4ozEoXnhQCI1Z5qaxkHugkfJL0+ol
	 f+h85SFRNuRQS2dMfsbkW5jkhvtsW8z8st2cy6+jLFqNDQ8gaMERmMv94ntb02AJcdyRM
	 wvSB5zsS+cwoT1y5fPmeJMZI+Ufpzx090k/VWl2KZEsNBREA/1i4pj5FTnwtz5tabqd6d
	 mA1JL0Mfb4CBKxgz89KklpGrnBf3s0D7SFacsIBTIjmMhSICTmvxLLDLXtqG9aHkApXX8
	 vV6LurI3AEm1aFg7e+wATwVuAVKfF8HPCS/Wwnq5Sd3EgTyYh+afptl/kHRIvBEFGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WbGk9b9B;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B226606A6AA
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B226606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WbGk9b9B
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a018493d57so61465e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828078; x=1797432878; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ifZ8hsiWQzvv2SBYNTaEitV8xBPYG/nvoq14cOVBZd0=;
        b=WbGk9b9B6dL6iBuaQzoLql9wF1ge9Cmxu/jAGwWnm1IylrUF/I2TaCmOMujtwoKY9w
         FSNQWfCwVR4/izCtEMZZ2Tl9YaXxgmfo9tjWcNJnkgCCZOGccZiZd5dgYfTqUgIj20CB
         iA9GmSYAft/Om/BKBwk/4X4iQ0/FmoHNJ7HCvvrJ8pRd/OoK1MabIWbjLAqIifmcbiDv
         zeqHAkN/nsabDgjhHyVEkiqFCEBQmt+cAIlwTjCELd/8gx4puQFvFmuRfrWJv/Z7P+TQ
         3lArvBhLhjn2jFq5TKyqHGEE86IWmheiBbVXdBMHHystxpfSZuk/cFVOeiKWDiG7k4YS
         1dxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828078; x=1797432878;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ifZ8hsiWQzvv2SBYNTaEitV8xBPYG/nvoq14cOVBZd0=;
        b=X15KO285v2eWmGk5GYwtZ0eaqGKkcI/9VyZrlYlSyAlMiDkFegGoj6HqdBD/dgS1YD
         e3uJtpsnPYKjkOJNjgWjMNZ65LwbBVRIN/ajxuGe74CFcY8pKME+0kyKDdDg5m3sZXSW
         P1k37n1NtTIZE8nLKP/ZSf/MgTNHgvJiXuXKrK+Wpm+T2/vkfpuiDXxzUl+n7lAoV5Cz
         C/3L0Dodu/i8w4Q0QgEzeC4CPmkf5r2eFiU3jq/xiV9W49rbjmyaO/r0IorZDypamOgd
         OxmZKUs/5BcK6rUSnUqXycL1j9SQzNfVzzNfl53EDIjFqTFl+pLjV96X2bPyeoFDHMpu
         iP3A==
X-Gm-Message-State: APuU4Z/EF26WLqwwsYxjfA6R/hhMJisUMC5/xVvtvISEoUqkyKux4LQb
	wf2cNCNMWxGInaaNfTiPeL80TMrjM2DpGwdjjRev5to6sRWdioNcgSXbPSeTC3adFbDoW42iLi+
	yHntYrA==
X-Gm-Gg: AZFdTZcV+FfCkCpQWltl4fG7PfPmtXUCGfPVC2919FTpDPez2St7aZzkmiaolaUA7Fq
	kZ2HOoo8nX7OZHF+4bCVub4lNy8rPp+4XHf1Fw0N/5D4JOP8QcCkanw9xoAzKEz+t7E3Tg1YMNK
	TQIhMzmMeZWg9652YgJ81xwN4bcJgKzzKH4EcUfjAZZhDPeLBSTIii4IubocQ9/qfPhAGalYZ75
	/1hIUTQkNdp/+0P42AGGPPByxbHwKHd8Q485zp+XPbSl8652yqW1NBldOaIL0u45ge9D8oVBCuB
	R+QRdsO8iiaCIgP+XTKdhlqI4A1Chz525tqb6N+lIMHDBi2quB7GP5+o3M8AVhFqiFqBp80ADHS
	FQ8vsmImjjXQG4YynqA9mWyJSw4SJBTDM7LMW4xQH9MGW0mKLdnVExjoddUfSk5/6zR48eQLjsZ
	tbIgyRhB+YuYNwl5Cbqkn0v20E+ucwWUjlwThyDAZMUD+xeG4IhjUYHdDGJ50PnqpCBbZgQ+cYu
	1XRYz2So9Z932hXxzMNedo+i+h6SNG9dL5yieED9FB22vJcWcTd3djG7kbUR9MNsHa7XSgcFoKR
	8dcJUCzNs0IMyN1G65HVIPR/n1XN3ZSdkPp18U12kMucSbiTbZKhZ4JqTZnJ0gUymVXH3QesAlJ
	e4euChvYXPWmXPRY=
X-Received: by 2002:a05:600c:1d91:b0:4b6:24ca:8848 with SMTP id 5b1f17b1804b1-4bc0f775ebdmr485795e9.11.1796828077336;
        Wed, 09 Dec 2026 06:54:37 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm54199895e9.5.2026.12.09.06.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:54:36 -0800 (PST)
Date: Wed, 9 Dec 2026 14:54:33 +0000
From: Mostafa Saleh <smostafa@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH RESEND v3 2/2] dmaengine: qcom: bam_dma: Do not touch
 remote BAM in remove()
Message-ID: <axlrqSHIV-EXtZV1@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
 <20261209125839.203681-3-smostafa@google.com>
 <sashiko-outbox-258788@kernel.org>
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
In-Reply-To: <sashiko-outbox-258788@kernel.org>

On Wed, Dec 09, 2026 at 01:16:27PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: qcom: bam_dma: unchecked pm_runtime_get_sync() in
>   bam_dma_remove()
> --
> 
> commit 11ad438dfdb16977f2030eeb9345e3b2ddb284ed
> Author: Mostafa Saleh <smostafa@google.com>
> 
> dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
> 
> This commit skips clearing BAM_IRQ_SRCS_MSK_EE during bam_dma_remove()
> when the BAM is remotely controlled or powered.
> 
> > diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> > index a500e518e1497..3056fa20d29db 100644
> > --- a/drivers/dma/qcom/bam_dma.c
> > +++ b/drivers/dma/qcom/bam_dma.c
> > @@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device *pdev)
> >  	dma_async_device_unregister(&bdev->common);
> >  
> >  	pm_runtime_get_sync(&pdev->dev);
> > -	/* mask all interrupts for this execution environment */
> > -	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> > +
> > +	/*
> > +	 * Mask all interrupts for this execution environment. A remotely
> > +	 * controlled or powered BAM is left alone: it may be unclocked, and
> > +	 * the only bits this driver sets in its mask are the per channel
> > +	 * ones that bam_free_chan() cleared.
> > +	 */
> > +	if (!bdev->controlled_remotely && !bdev->powered_remotely)
> > +		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> 
> [Severity: Medium]
> Can bam_dma_remove() still write BAM_IRQ_SRCS_MSK_EE with bdev->bamclk
> disabled if pm_runtime_get_sync() fails?
> 
> When the device is runtime-suspended, bam_dma_runtime_suspend() calls
> clk_disable(bdev->bamclk).  If clk_enable() fails in
> bam_dma_runtime_resume(), pm_runtime_get_sync() returns an error with
> bdev->bamclk still disabled.
> 
> On a locally managed BAM, this still writes BAM_IRQ_SRCS_MSK_EE while
> unclocked, risking a bus stall or board reset.  Later in
> bam_dma_remove(), clk_disable_unprepare(bdev->bamclk) also underflows
> the clock enable count and triggers a warning.
> 
> Checking the return value of pm_runtime_get_sync() to gate the register
> write and calling clk_unprepare(bdev->bamclk) instead of
> clk_disable_unprepare() on failure would avoid both issues.

This is the same point on patch#1.

Thanks,
Mostafa

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209125839.203681-1-smostafa@google.com?part=2
