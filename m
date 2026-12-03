Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304556;
	b=CBKykhxFnbDMKoPBIgNPxBZZUuvtcgm9LXW5X9VkT9gf+QU60gaKE/BP/dXdQr4OkARs
	 OJrPe3engLeLIKnvmEWl6+QY4W7PIr0/Ioa52ZwRr8sjZckYIY1yynl7tecPJQL4LQmkr
	 AAiqUi8TctCDAe1gVUWTOwg6T4XnSmV7aIyY8JREHYL8iOv1wcs0gdJAxOE119G//rBLB
	 GgyypOlKuKkTwnqgycivkK+jcgnQkjBKzjg3u2kVciAdH4eDN8iWFtzQ812AbZpsAY5cF
	 CW9XIDUd2AnG4e4Rcyav9raq4j6eQr5+FPpiZOgRKTjtT8eKny0Ia0YfWNeYnLCTPnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fcMSNJQuqcELuK8hZvigyH/TihrJ5YI1GqKXftZi3kg=;
	b=Wt5ywF/8QWM/3j0o9EeW6FT9GBMVbHjnSXQORj5FtvHYCiMtKLDRLGvRbDbfR+CCS8hk
	 +J1/d/iQOhV6B9HcW2tBsYzqaNd1XG7zHeVyep8i788bXBKad60z15lUH5R8xVA9s06vY
	 0KqlNqZpsFlL8TprzR0DmRJ80d487mBjxUaKzcZVxrk5dMqGLoeXVXGLoVFYX8xuL7iH/
	 qYbzz0KImfBg1CnK1HfdhUtd8fnpVLND7TSz81Y0Di60EngzZ9CBexxWdmV3eNGBbmVM1
	 y3KXgaNxYHE9UJ9pAHw/OTrDw5WYCDEdDoZoNq1lzV9yFsku5oVVnhkVgfLxKUtDCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KNCPK1Jc;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BDE606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 13:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BDE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KNCPK1Jc
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2415650f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 05:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796304554; x=1796909354; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fcMSNJQuqcELuK8hZvigyH/TihrJ5YI1GqKXftZi3kg=;
        b=KNCPK1Jc9fe22q1jQAYepAiAdtq7GGRZSOwCiJE5eM11joHXM8Ag9CUyw6xSEBx2V5
         gEw4hohZO1w78mWJdZBFBy0kjSlQ48a3Wu33167q7Hdg8bd70LqhD4kQoyqc5FV05MkI
         zIIS3h06tU7nAtfIAy32ok/CmFrkSrq5r4yJW/MM9or7a2lrYqQQRTiDDbj1Ba6tLg+A
         MY89nc29mL0dqUUWa/OYV9N7geLn60LYCDhTL9FJku4SgMejtKYJAj5dnF9GVrxb7aAG
         64zdzCqQNSqvCjrCJJ9HpA2uAmEsbryBDv02WL1uSrBThOSWYqORbrfCR4GzZFlRTHFg
         iNdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304554; x=1796909354;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcMSNJQuqcELuK8hZvigyH/TihrJ5YI1GqKXftZi3kg=;
        b=wYGrM50YJN2FheBQyJvq54q36LHFrHVBP9X4b2XfoMJOG4AbllX6nEhN5t2DK+na6L
         3rNFLtJ5uER6D/FlnYp9zSBHuTAStZRxsnqFhQzxzj7ETCqxY+H7kANI9hHX8tEUYQ2p
         50OCvgydiHJbvyOhfSO/ssXjr5TxHvJkRfsd222f9qTtjJg4lGvjiDAWojuzdLi57LrV
         PqFutcanrHfGkS1EU6SZWEExWrIUZ43gS2A/9yh7vfwjZiwwmFuDtuvUF/+9kcfnlN8q
         Fpjtvy6O9b6F+XVUs8KIcqoEnyaRUYt7zz40abYfBBbowsfDc4zGei9zBLAD4T1uUVBe
         PdkQ==
X-Gm-Message-State: APuU4Z9dMPDjSqCjE02GMwtbHizVVW5fUPETBGrCK8viqA4UYaoetEQx
	fom8H7eAqCv+88EGtQ3t5jDeHDkSUSEtFTuE85YXr1eD7Y/57I0EG85+2PYz8Ftl7P0=
X-Gm-Gg: AZFdTZepVXqVj9Uul3qHWTsRCTevBbdtUf7KVe2/6mQgBkM1zLMDHZhHtTBbXlL2XmZ
	O1bz9xfdJtVQC82GC+z5gGhuqBaD9lOE5gG9yqlnLjZ38iBgM1FpZCI0/2KWYzaQUrAUxv3Ix0X
	lusw1V2fsYYbBVk9FcjuwQCCt83t11ubx/kpK+oDOW1MKlVZcNdhPZInLExEgn+e/IcuqMwBXpb
	GnN7NJXl3ZpwIqlRpnUwsQz8WGM30PvyRx9BIF/yTbUMTACeFTK0qUUgKJ21wnwuLzyVKaQRzI2
	+XrXN3LECyQolYv6YwQFQoEF7QXIoN1BqwNB2/QMggo4wgpLanh/r64S/SzBjuNa/M0WNNKp6zQ
	w4wJP87146/usGs7vTHYPQfxqNaDwy6OdnVtn/XOml4LtUujmfKiwSNf0bPVV//zsCp0MqHixed
	yY0bbc/4k44HbeCNHnYr3BcM/37U1z+57gXmqYMWw+I3M9kgfrUZ+tQjaNJEglwQBVECZg3jHea
	JKdITM4sDOxAfbTNHlppdxQS3c7NXbto50I4lRCF1EQ/UA3f7HDagrVXgZ3XgVmSIvH5yBECHVt
	I4Ke1VAX70q2LzUFZAQG9aYbBB5TTH5N5OztzhTfqM029eBp
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4c7d3ec3d4dmr21543481f8f.7.1796304553834;
        Thu, 03 Dec 2026 05:29:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ceabeb4c7esm6368635f8f.18.2026.12.03.05.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:29:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
Date: Thu, 03 Dec 2026 14:29:11 +0100
Message-Id: <179630455194.3767986.11607648073194181268.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6440; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=c/Aji0G5kmpbfPvcYemDsBumQrjY1D81mN/IPYFjVL8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCeSv0O79kbWqrv3flyR6bF0FaQjdPJ8zbqvyDRY619
 G7trx2tHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhI/0NGhuWFn66J3zWYL9yY
 +rPI9PyXUivblp+JCwJSmGvefVQ5upPhJ6PB/duXzj8W8b//Re/dwyt/WF/VHWqes1Nl7p49Gbu
 53zIDAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 5 potential
> > issues to consider:
> > - [Medium] clk: tc9564: conflicting OF clock providers registered on
> >    same DT node
> > - [Medium] clk: tc9564: premature kfree() of reset_aux outside
> >    reset_dev_release()
> > - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
> >    COMMON_CLK_TC9564
> > - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
> >    multi-instance
> > - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
> >    header
> > --
> 
> Summary of what's explained further below is that all of
> these are legitimate issues that I will address in the
> next version of the series.  The first one will take a
> little more work to resolve.
> 
> 					-Alex
> 
> > commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
> > Author: Alex Elder <elder@kernel.org>
> > 
> > clk: toshiba: introduce a TC9564 clock driver
> > 
> > This commit adds a platform driver for the Toshiba TC9564 SoC clock
> > controller and registers an auxiliary device for the SoC reset controller.
> > 
> > 
> > [Severity: Medium]
> > Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
> > auxiliary_device_init() and auxiliary_device_add(), which are only built
> > when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
> > references when no other enabled driver selects AUXILIARY_BUS.
> 
> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
> for exactly this reason.
> 
> I ran COMPILE_TEST builds on a bunch of architectures, but never
> saw this problem.  It looks like this already gets enabled on all
> the architectures that allow this to build (arm64, arm, riscv,
> loongarch, arc, mips).
> 
> Anyway, I will add this select statement for version 5.
> 
> >> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> > [ ... ]
> > [ ... ]
> > 
> > [Severity: Low]
> > This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
> > be unused leftovers from splitting out the reset driver, and
> > clock->gate_data is only written in gate_clock_setup() and never read.
> 
> Yes the lock and reset-controller include were detritus that
> should have been removed when the reset driver was separated
> into its own file.  I'll fix this.
> 
> It's also true that there's no need to store the gate_data
> pointer.  It gets cleaned up by devm_of_clk_release_provider()
> and we don't need it once the provider is added.  I will drop
> this field from this structure.
> 
> > [ ... ]
> > 
> > [ ... ]
> > [ ... ]
> > 
> > [Severity: Medium]
> > Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
> > 
> > Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
> > and gate_clock_setup() registers three OF clock providers on the same
> > dev->of_node.  Because the PLL and fixed-factor clocks are wired as
> > internal parents via clk_hw pointers and the DT binding only exports the
> > gate clocks, the extra providers mark the DT node initialized and run
> > of_clk_set_defaults() before the gate clocks exist.  Also, in
> > of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
> > gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
> > instead of -EINVAL.
> 
> OK this was something I obviously didn't understand.  I followed
> the suggestion of setting up multiple hardware providers on the
> same device, and now Jerome's "That would means have a 2 cells
> controller" makes a little more sense to me.
> 
> I'm going to have to look further into this and reconsider how
> to implement these different types of clocks.

You've registered 3 providers here on a single node but all you
can do in dt is <&clk N> and this will basically return a clock from the
first provider that does not error out.

Even 2 cells is way too complex for the job as I previously pointed out.
1 cell is more that enough. If you don't want the provider to expose
all the clocks, you are free do to so (though this is type
of filtering is rarely correct in the long run)

> 
> >> +
> > 
> > [Severity: Low]
> > Will hardcoding adev->id = 0 fail when a system has more than one TC9564
> > instance?  A second instance registers the same
> > "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
> > auxiliary_device_add() with -EEXIST.
> 
> I mistakenly thought that this would be unique, because
> each TC9564 instance would have a distinct clock device.
> 
> I'll add an IDA to assign a unique ID value for each
> created reset device.
> 
> > [Severity: Medium]
> > Can freeing reset_aux right after auxiliary_device_uninit(adev) in
> > devm_reset_setup() and reset_adev_remove() cause a use-after-free on
> > adev->dev?
> > 
> > Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
> > device whose memory must be freed in its release callback.  If another
> > reference to adev->dev is still held when auxiliary_device_uninit() calls
> > put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
> > kfree() frees reset_aux before reset_dev_release() runs.  Moving
> > kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
> > and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
> 
> The adev pointer refers to a part of the reset_aux structure
> (which also contains data not touched after the auxiliary driver
> probes).  The lifetime of the reset_aux structure is therefore
> the same as the lifetime of the auxiliary device.
> 
> The auxiliary device structure won't be touched again once
> its release callback has been called, so the device lifetime
> ends after that.  That means the reset_aux lifetime should
> end at that point as well.
> 
> The comments above auxiliary_device_init() explain that
> memory cleanup is expected to be handled in the release
> callback.
> 
> So this is a correct observation, and the fix will be:
> - Do not call kfree(reset_aux) here.
> - Do not call that kfree() in reset_adev_remove()
> - Instead have reset_dev_release() call that kfree().

IDA or not, please use the helpers provided by the aux bus.

-- 
Jerome

