Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207596;
	b=cU/D2glVA2HtQNNgXr7i/R9evYHUkvS/aL75l65ryNHHpi0PYaZbzsVPMcj6sYQ7u64b
	 I4rGynejpp+W1xCTcd9NkP8dOAeGtHpED+K5/W0IhbDoCt3oh3oMre4YkVf1nf/8pc4R4
	 9rnVYXGwev4Ym+1cF5JMIa7yaUQWe/3ta22zcPomdvIBMVsaGU36EMkzpTcynzBNce6fZ
	 bfXYQoFMgLNyLH2Tvmo6pppT5RdXfzxT5nVhbyHCDxIVU5dWntkCShLvNtmSWu0pb0/9s
	 NhNYJ2ZLqsE/7MIVPX47Dlgf0wHhHJVmu3o5zTctdnO3LCH/LUeXlqnmNeL77DDvCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8nZ3GWiviff2M2vy02kscZl7JkkLG76BOUaAI558B9U=;
	b=1z7R2KL7Md0OSyGVNKy0fJMPekw+B4PXhRPvJX6x7Hlx+oYnswOO/ytK9loO9/JNRTaf
	 uINTsqSO+wYZFTfFnkPYRPK2+1cLZJbCmA9+W6b/OMEo8dikz9hlhHveQOtVJ0vm5hggb
	 qXez4II9RYGu3g1HkQohl3qT7sYbXgi9EVp5DaanrcPS04UrkKrZewzbTo27qFEepKuNT
	 UQz2xmZcUJbc1i/Udwzc9cncHD3BemkBuiZ2C3mZ7MUuMIz2ymFTqc1c8xTzh6xw5alt3
	 lRF9wjU+WfFoD+N8BJbipr/m6pA5vNnXAmkVxy+IXpP8lqoqRaWEzgShAe8lE5FkkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETuzSzBV;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C06606A32C
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 10:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C06606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETuzSzBV
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c523e545e45so47547366b.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 02:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207595; x=1796812395; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8nZ3GWiviff2M2vy02kscZl7JkkLG76BOUaAI558B9U=;
        b=ETuzSzBVWDD29bHiYJuenR62wPKWa3XaYpMyy2XYbgukSf937vqfvIvPzniwk0KWz5
         UPvmqBOpUKgInzqAzAPtxvzJrbi09DT7lYffTZOVLBEkGHPi/jm/pGa21z2LSap9j5i1
         3FgGg4G9mgdOm+re14/ClyG1X2SD2nql47Gr8MKibYq5nD7XSrogEhIlpBO8uzPQSWKA
         2RdFtkaJG0oUIFCCNGMWA5CeObkGM8J+9h9mnfM4ODISlnCqa0PkgcMuDENDXF9o9Fjl
         FaXLU7qkSc/P+/vQpP3pluskNSSyHiBl205w7pdJjwoU4RvDtXPnNuM+Vcq7BkuLbMuK
         5gkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207595; x=1796812395;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nZ3GWiviff2M2vy02kscZl7JkkLG76BOUaAI558B9U=;
        b=kNqoWiOnUt2E+mvKEjBvSi5xb3yhMEWDjVFgPS+if8KzVAEAd7rbsUqKNO6qWI8mdx
         aEJeY7tbUW5IjBl/SgmQItuJw4wywz7v2c9rkVdPGWkBT7EB4SrxgJyJZYpyOn51PRpH
         FmhnTLWWGv0qvtmuVtobl3rWFRsKFnioH1e0Qf6p+Iq/ChluELgaSLhTAdo5hBzyE8ph
         ztkbHCS8tVFCK6rTMs0qGLfWtJkFwiiOHWML/5XElwShTj9w/l19mH0StzJvoJzeKqUH
         9ae/p67uH3Jm8KQgXJD8xZye022bGadnehfEf3LHC1kdd66xOybF7XRaNQI6WhppLoYE
         r87w==
X-Gm-Message-State: APuU4Z9G2e5s67cy36bm5Z5tzVgfQyWorhncpicRfSj4qRzaYYPJGlNp
	0Ce/9M14FU+Y0+95JX46xEeKRwKAdJ0exK5u3UPNGqdIacmyoBnhGdUs9zLz8Na8
X-Gm-Gg: AZFdTZfCZ1FMsUs+8YvDlaVcGw9kqq2rsRNlLKWBPTqLwe4NQKjG1OayxsS9gIUMW60
	4IMNlGEU94LqBDO/XwflPV1CYBTtA6BNGV6fjhjJvuYvwN5HV+W66JN1bq3XAbQ7OaOJN9UAknA
	f1/2cbDvSbnCcC/u9sAwLIuxsWWGIcsGr58Hty9dGMDV7ELwBT59IdRXOJPHpdaOIDBEnoheDcH
	FYgBUUS/SWXq1TZhq14tKyI5FmdMEwOgRU/2j6jpNpiL6MQaEyp65xRFLMIrafbriLWS5kSSE3z
	MfbXELvToihgmLoybYjg0pUu0tBLxDUqTouW1MglTU6fIMWcOGmbzjux/k4Jbx8XNiPGCCO92Tj
	EdNfNfO7nEN+M+0AvIyQTLIcI870AXdKdHRJ3zdyDcb67ckV5JdpkngFN7mRgIuLpNTB4CIBmny
	MfpeWnAlsXyZVWJm2u9xiWxR7BAX+c235tuCMdPdufDoTj9O57pQp5taov5ftX8HEvnRehSjNhF
	CNBtFOjFGzZY5IKTA2CKrVNVHPqSBlgs8Sv9ewEQQXf+qlhd8KF/GcwMPpua1tbAbBe2gsU801Q
	/0BKKuQPY8Qh6pJdt69gY4p/WQeWZHvAB4FZqLYqBhbih8j4
X-Received: by 2002:a17:906:7944:b0:c41:8e21:4d58 with SMTP id a640c23a62f3a-c513a41edc0mr3173017166b.5.1796207594497;
        Wed, 02 Dec 2026 02:33:14 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1341867366b.31.2026.12.02.02.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:33:13 -0800 (PST)
Date: Wed, 2 Dec 2026 11:33:12 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 3/4] PCI: qcom: Recalibrate the PHY on temperature drift
Message-ID: <aw_wt6OJdKN1Q5P_@hekasnap.home.hekalab.eu>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-3-b93a9feae156@oss.qualcomm.com>
 <sashiko-outbox-233155@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-233155@kernel.org>

On Wed, Nov 25, 2026 at 10:45:08 +0000, sashiko-bot@kernel.org wrote:
...
> > +			ret = pcie_set_target_speed(port, PCIE_SPEED_2_5GT, true);
> > +			if (ret)
> > +				dev_err(dev, "Failed to step down the link speed: %d\n", ret);
> > +
> > +			/*
> > +			 * The device below may not be able to train to the
> > +			 * original Target Link Speed, which is reported as
> > +			 * -EAGAIN even though the speed was restored.
> > +			 */
> > +			ret = pcie_set_target_speed(port, speed, true);
> > +			if (ret && ret != -EAGAIN)
> > +				dev_err(dev, "Failed to restore the link speed: %d\n", ret);
> > +		}
> > +
> > +		/*
> > +		 * Update the reference temperature of every zone and not just
> > +		 * of the one that drifted, so all of them measure their next
> > +		 * drift from the same point in time.
> > +		 */
> > +		ret = qcom_pcie_recalib_update_ref_temp(pcie);
> > +		if (ret)
> > +			dev_err(dev, "Failed to update the reference temperature: %d\n", ret);
> > +	}
>
> [Severity: Medium]
> If stepping down to 2.5 GT/s fails in pcie_retrain_link() after
> pcie_bwctrl_change_speed() has written 2.5 GT/s to PCI_EXP_LNKCTL2_TLS, can
> PCI_EXP_LNKCTL2_TLS be left stuck at 2.5 GT/s?
>
> When the step-down retrain fails, port->subordinate->cur_bus_speed remains at
> the original speed, so the subsequent restore call hits the early return in
> pcie_set_target_speed():
>
> drivers/pci/pcie/bwctrl.c:pcie_set_target_speed() {
>     ...
> 	if (bus && bus->cur_bus_speed == speed_req)
> 		return 0;
>     ...
> }
>
> That skips writing the original target speed back to PCI_EXP_LNKCTL2, leaving
> TLS at 2.5 GT/s so future recalibrations are skipped and any later retrain
> drops the link to 2.5 GT/s.  Also, qcom_pcie_recalib_update_ref_temp() runs
> even when pcie_set_target_speed() fails, advancing zone->ref as if
> recalibration succeeded.
>

That is what I see on the ASUS Zenbook A16 (Glymur).
A temperature-triggered recalibration leaves the NVMe at Gen1.

As far as I can tell, this is caused by pcie_retrain_link() returning
before the hardware asserts the LT bit.

Instrumenting pcie_set_target_speed() to log requested speed, bus->cur_bus_speed,
LNKSTA and LNKCTL2 at the start of the function and before returning shows:
        setspeed: req=0x14 bus->cur_bus_speed=0x18 LNKSTA=0x3045 LNKCTL2=0x0005
        setspeed: ret=-11 bus->cur_bus_speed=0x18 LNKSTA=0x3845 LNKCTL2=0x0001
        Failed to step down the link speed: -11
        setspeed: req=0x18 bus->cur_bus_speed=0x18 LNKSTA=0x3845 LNKCTL2=0x0001
        setspeed: skipping retrain

Gen5 restoration seems to be skipped due to bus->cur_bus_speed still indicating Gen5.

Adding usleep_range(1000, 2000) before the second pcie_wait_for_link_status() call
resolves the issue, although that hardly seems like a robust solution.

Regards,
Troels
