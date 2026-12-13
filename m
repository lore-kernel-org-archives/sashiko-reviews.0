Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.160.73.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195673;
	b=YvE7VaDm8OI3hcnxiZXlPbwrog9CNsgByqd4cXemaG2VBbivbszvaR/3Cm/IllzJX7rB
	 jPW1NJs2bmnEOJkOd8ItFXQjuu12eMg/ReOaDgFXPyTINg9wJgJJ3URvCtq2bx6f1OoXc
	 pUqWShqwvrZ0d36fq9UtJ+2SqTaf4QIocyxKzARpnVHZaXfrYCxNqF37805J5Jvo9TlQh
	 mh4qleCOb/K6HgEMePI6FLijsbp/Y0srBhhSfaUsbk7LejF4Tyno/ql+cY0oJF79QfJ8G
	 ZPMclEl2nJ56zm/eS4pml5cmqs/OpjJ9qKbpjhTjy3L78qkeeYdKllvnkLvPVdBHOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195673;
	h=DMARC-Filter:Received:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=f4C7zJpkqK3pPbLl9yDewcPwQBYid2iu17MMsnC7f84=;
	b=jHMWswYcQvqFF79o5mh7lPm9sY80Ucd2IebaTnKCM50fu+BsB/Ge5tYIAyHFf0lm+6Im
	 rq3jsahi1+F+mDa4mYRSowTSRrNix8A76OJk6YhLH4mIXxmuGqwt3EZhqJD2Z32qOFHI9
	 csJao2WLPls+6mey/wGkTcVEVEGsG08kKgsvOJ8Y3eR3PLi8cruj8OC99vTK1s+HiqXBm
	 C4LPKcVnUnvf01VtkbkgU/lYyZQq0zI9A+QiUb1wSAWEjVLp3882eoGNNrYKU/4G5K1Z4
	 q+eD3gKF4bluutQEUJwKiUhABncMOTozLygez0izAvXiirMSw7TERg0QrUrUyuUrlaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blala.de;
	spf=pass smtp.mailfrom=blala.de;
	arc=none smtp.remote-ip=213.160.73.65
Received: from vs81.iboxed.net (vs10.datenmanufaktur-hosting.net [213.160.73.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85AA606A31D;
	Sun, 13 Dec 2026 21:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blala.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blala.de
Received: from blala.de (localhost [127.0.0.1])
	by vs81.iboxed.net (8.18.1/8.18.1/Debian-6) with ESMTP id 6BDL19bd014577;
	Sun, 13 Dec 2026 21:01:09 GMT
Received: from localhost (akurz@localhost)
	by blala.de (8.18.1/8.18.1/Submit) with ESMTP id 6BDL18N2014574;
	Sun, 13 Dec 2026 21:01:09 GMT
Date: Sun, 13 Dec 2026 21:01:08 +0000 (UTC)
From: Alexander Kurz <akurz@blala.de>
To: sashiko-reviews@lists.linux.dev
cc: mfd@lists.linux.dev, lee@kernel.org
Subject: Re: [PATCH] mfd: mc13xxx: Use devm_mfd_add_devices and
 devm_regmap_add_irq_chip
In-Reply-To: <sashiko-outbox-266040@kernel.org>
Message-ID: <4faa2727-f13e-a299-5947-a1c96aee2c54@blala.de>
References: <20261212213241.3895-1-akurz@blala.de> <sashiko-outbox-266040@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="-1967535590-821768379-1797195669=:14517"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---1967535590-821768379-1797195669=:14517
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Hi,
thanks for pointing out the serious issues with my submission
and sorry for not seeing the problems related to breaking the
synchronous call of mfd_remove_devices().
I would therefore like to drop this patch.
Regards, Alexander Kurz

On Sat, 12 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mfd: devm_mfd_add_devices() breaks parent-owned
>   mc13xxx_irq_free() on unbind
> - [Medium] mfd: mc13xxx_common_exit() destroys mutex before child
>   devices are removed
> - [Medium] mfd: stack UAF in mc13xxx_adc_do_conversion() during parent
>   devres teardown
> --
> 
> commit 122f7baecbce374de193efb78e9de29a62ef6681
> Author: Alexander Kurz <akurz@blala.de>
> 
> mfd: mc13xxx: Use devm_mfd_add_devices and devm_regmap_add_irq_chip
> 
> This commit converts mc13xxx to use devm_mfd_add_devices() and
> devm_regmap_add_irq_chip(), removing the explicit mfd_remove_devices()
> and regmap_del_irq_chip() calls from mc13xxx_common_exit().
> 
> > diff --git a/drivers/mfd/mc13xxx-core.c b/drivers/mfd/mc13xxx-core.c
> > index 786eab3b2d03c..015522b14d077 100644
> > --- a/drivers/mfd/mc13xxx-core.c
> > +++ b/drivers/mfd/mc13xxx-core.c
> > @@ -381,7 +381,7 @@ static int mc13xxx_add_subdevice_pdata(struct mc13xxx *mc13xxx,
> >  	if (!cell.name)
> >  		return -ENOMEM;
> >  
> > -	return mfd_add_devices(mc13xxx->dev, -1, &cell, 1, NULL, 0,
> > +	return devm_mfd_add_devices(mc13xxx->dev, -1, &cell, 1, NULL, 0,
> >  			       regmap_irq_get_domain(mc13xxx->irq_data));
> >  }
> 
> [Severity: High]
> Does switching to devm_mfd_add_devices() break mc13xxx_irq_free() and
> leave child IRQ handlers armed after child private data is freed?
> 
> mc13xxx_irq_request() and mc13xxx_irq_free() attach and release child
> IRQs via devm on the parent mc13xxx->dev.  With devm_mfd_add_devices(),
> devres_release_all() detaches all parent devres entries before
> devm_mfd_dev_release() runs child .remove() callbacks.
> 
> When mc13783_pwrbutton_remove() calls mc13xxx_irq_free(), devm_free_irq()
> hits WARN_ON() with -ENOENT and skips free_irq().  Because
> devm_mfd_add_devices() probes synchronous children before registering
> devm_mfd_dev_release, LIFO teardown runs child removal before
> devm_irq_release().
> 
> mc13783_pwrbutton_remove() then calls kfree(priv) while button_irq() is
> still armed with priv, causing a heap use-after-free if an interrupt
> arrives before devm_irq_release() runs.
> 
> [ ... ]
> 
> > @@ -502,8 +503,6 @@ void mc13xxx_common_exit(struct device *dev)
> >  {
> >  	struct mc13xxx *mc13xxx = dev_get_drvdata(dev);
> >  
> > -	mfd_remove_devices(dev);
> > -	regmap_del_irq_chip(mc13xxx->irq, mc13xxx->irq_data);
> >  	mutex_destroy(&mc13xxx->lock);
> >  }
> >  EXPORT_SYMBOL_GPL(mc13xxx_common_exit);
> 
> [Severity: Medium]
> Can mc13xxx_common_exit() destroy mc13xxx->lock while MFD child devices
> are still using it?
> 
> __device_release_driver() runs mc13xxx_common_exit() before
> devres_release_all() invokes mfd_remove_devices().  Child teardown paths
> like mc13783_pwrbutton_remove() then call mc13xxx_lock() on the destroyed
> mutex, triggering DEBUG_LOCKS_WARN_ON under CONFIG_DEBUG_MUTEXES.
> 
> [Severity: Medium]
> Can removing the synchronous mfd_remove_devices() call cause a stack
> use-after-free in mc13xxx_adc_do_conversion() on unbind?
> 
> mc13xxx_adc_do_conversion() allocates adcdone_data on the stack,
> registers MC13XXX_IRQ_ADCDONE via mc13xxx_irq_request() on the parent
> device with &adcdone_data as dev_id, and sleeps in
> wait_for_completion_interruptible_timeout().
> 
> Previously, mc13xxx_common_exit() ran mfd_remove_devices() before
> devres_release_all(), so mc13783_adc_remove() drained active hwmon sysfs
> readers before parent devres teardown began.  Now an in-flight conversion
> can race with parent unbind:
> 
> CPU0                              CPU1
> ----                              ----
>                                   mc13783_adc_read()
>                                     mc13xxx_adc_do_conversion()
>                                       mc13xxx_irq_request(..., &adcdone_data)
>                                       wait_for_completion_...()
> devres_release_all(mc13xxx->dev)
>   remove_nodes()
>                                       /* woken by signal or timeout */
>                                       mc13xxx_irq_free() -> -ENOENT
>                                       return  /* pops adcdone_data */
>                                   <irq thread>
>                                     mc13xxx_handler_adcdone()
>                                       complete_all(&adcdone_data->done)
>                                         <-- stack use-after-free
>   release_nodes()
>     devm_irq_release()
> 
> If the wait wakes up after remove_nodes() empties mc13xxx->dev's devres
> list and before release_nodes() frees the IRQ, mc13xxx_irq_free() skips
> free_irq() and mc13xxx_adc_do_conversion() returns with the handler still
> armed, allowing mc13xxx_handler_adcdone() to corrupt freed stack memory.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212213241.3895-1-akurz@blala.de?part=1
> 
---1967535590-821768379-1797195669=:14517--
