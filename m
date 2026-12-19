Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673210;
	b=IEu67mLevgsd3BjrtXcrcOEV0S7jjDj5Kfty0QKlhIigVYZScLZA6FgroWuYAKGPSMLa
	 HI4/9QD6zKEEjZpnlCgPxSV5D3rp6qrF8HL1faJiOXlm4rqz4oO8YqU/a11SWUrGiF9iX
	 wxXGU5HPKvWt9C8XyXtSt+7KqTlsIYMQsc1mFaD5xe/+KCz8+3XBE4/DpC7ZAFLsbA0yS
	 j5Tm12RBRNVKoJNLF4ZyYknysN+NBv6JfZAxiFxO5q+qYvLWEqSEmpmI2I3aNqcBp0Dtj
	 M52cai169RKJ1BfWZ/plA6UqHcmOrUU0qFW53+//QdMiLoSg/QiiqKd4fQiIJwSZl6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=PMBPth8ez/nGK4MIqzZlyjnyoPlzzJo0ChYnOyrg9Nk=;
	b=2mJ2z5NgZ4c7h87ddhdqrO0k1c6QQy01Q6lQnduazyxg4xHASo0jUVjZK/dUmYKVAB9E
	 1ZIMENY97xKXdvrOnGERArDqQTKjS9bF4QJ9oNQRTcPALlxqbnqRM/k/luTTPXREVNl+Q
	 +eGuQ9ItZGQU4q/miHLVuVwxOU+giGwBNLN9l5KTAoWl1x3s5SnafUbbp0V57rz1nEEVR
	 JOMrHFRyOqBkOvMPDUBp3+cIeeYIHnUVIcYX06ZL1LQL3Dx1kpZhEMdjPrSuvuyWcF7I7
	 HgOi37oviXcxXOGzwTQU4n0l5c2xkp3ylte1hHSO/INggvqwvNvqPnL3w4lfZRKIzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fvOZ9YT8;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3338606A681;
	Sat, 19 Dec 2026 09:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3338606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fvOZ9YT8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797673209; x=1829209209;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=PMBPth8ez/nGK4MIqzZlyjnyoPlzzJo0ChYnOyrg9Nk=;
  b=fvOZ9YT8EmGSntEsVga3oloMec/Uje3DpFwmAUm5ZNuZmIopKI4w0sOM
   1/3oCj2w1AECWwZ5z7ipsxzN4d8tOQs6gxGvLhjZB+UJhGZveb9K+6OJ3
   YIlBsBw7lNsxqCa4/0ZqxkutLNVTQULQ4g5Uc8LcO2qpjbyWTMS74abod
   q0vWx/hC8RDQ1HC77SCQtx90K50lg/jKUa6NX3McVP3AI8NlnJ5JSeRC9
   5OzZ7SrLlOOXyC7mKfMRWgN4Dq9PF2TUw/MMwxJd2kX8Clol1Nqm6yloS
   y2vunZPnbYjjhvoYNt9bb0hXM7NNtC1l1oQkrC6sV4RkqFl4a0Q38lwfD
   w==;
X-CSE-ConnectionGUID: 9+gfuVFWSwy10wBWPd194w==
X-CSE-MsgGUID: tHzVC46tQdGzMhZK3HMl0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6835196"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6835196"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 01:40:08 -0800
X-CSE-ConnectionGUID: bF7Sl0o6RdekshJXjD5+6Q==
X-CSE-MsgGUID: 9HHqTTSsR26vXYR0nY3N7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18316610"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 01:40:07 -0800
Date: Sat, 19 Dec 2026 11:40:04 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayZQ9K4Vc3PDN3Ml@ashevche-desk.local>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-279244@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-279244@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 08:58:09AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:

TL;DR: Sashiko is right, but the whole point of this patch is to address
the user experience big regression (touchpad stopped properly working).
Also note, that the same functionality used to be hidden in idma64 driver
until it get fixed (that's how the reported regression was found). So
no, not a bit I want to change in this patch, it should go as is for now.
Maybe in the future we will get a better solution and then we may address
most if not all of these issues.

...

> - [High] mfd: intel-lpss: permanent dummy IRQ_HANDLED handler disables
>   storm protection

Unfortunately yes, but we have no better solution here. This was exactly
the case before the reported regression. In this sense this patch functionally
does the same as it was before.

> - [Medium] mfd: intel-lpss: missing IRQF_COND_SUSPEND in dummy IRQ
>   handler registration

Why?! The IRQ handler registered for idma64 has exactly IRQF_SHARED and nothing
else.

> - [Medium] mfd: intel-lpss: dummy IRQ handler force-threads on every
>   shared IRQ

Yes, that's the bill we pay to eliminate the reported regression.

> - [Low] mfd: intel-lpss: unconditional FW_WARN logged for all LPSS I2C
>   controllers

Yes, and this is the point of the change as well — to inform user of possible
FW issues.

...

> [Severity: High]
> Can unconditionally returning IRQ_HANDLED from a permanent dummy handler
> defeat spurious-IRQ storm protection on every Intel LPSS I2C IRQ line?
> 
> intel_lpss_probe() registers this handler via devm_request_irq() for every
> LPSS_DEV_I2C controller with no platform gating or teardown.  Because
> note_interrupt() only increments desc->irqs_unhandled on IRQ_NONE,
> irq_disable() can never trigger on that line.

That's the purpose of this change.

> If a level-triggered Direct IRQ pad stays asserted (for instance when the
> consumer driver is absent or unbound), EOI immediately re-triggers the IRQ
> in an infinite loop, pinning a CPU in hard-IRQ context and risking
> livelock.
> 
> Quiescing the Direct IRQ pad in pinctrl/ACPI where PADCFG0_GPIROUTIOXAPIC
> is managed, or scoping the workaround to affected platforms with a bounded
> lifetime, would avoid disabling storm protection.

Yes, but it makes no sense as it will *not* address the reported regression.

...

> [Severity: Medium]
> Should this pass IRQF_SHARED | IRQF_COND_SUSPEND?
> 
> If the IO-APIC IRQ line is shared with an IRQF_NO_SUSPEND handler,
> irq_pm_install_action() triggers WARN_ON_ONCE() when another action lacks
> IRQF_NO_SUSPEND and IRQF_COND_SUSPEND.  i2c_dw_probe() already sets
> IRQF_COND_SUSPEND here, and the dummy handler touches no device state.

And idma64 doesn't do that, so, if this is a real scenario, it will be already
reported long time ago.

...

> [Severity: Medium]
> Does registering this handler without IRQF_NO_THREAD add an extra forced
> threaded IRQ wakeup to every shared interrupt under CONFIG_PREEMPT_RT or
> threadirqs?
> 
> irq_setup_forced_threading() converts the dummy action into a permanent
> SCHED_FIFO kthread with IRQF_ONESHOT for every LPSS I2C controller.  Every
> interrupt on the shared IO-APIC line then wakes that kthread and keeps the
> line masked in desc->threads_oneshot until irq_finalize_oneshot() runs.
> 
> Adding IRQF_NO_THREAD is not a drop-in fix either: the dummy action
> registers first without IRQF_ONESHOT, so forced-threaded idma64 and
> i2c-designware would fail __setup_irq() with -EBUSY on the IRQF_ONESHOT
> mismatch.  Scoping or releasing the dummy handler avoids this regression.

Yes, it avoids this regression in order to open the reported, user-visible one.

...

> [Severity: Low]
> Should FW_WARN be omitted here since no firmware bug has been detected?
> 
> Because intel_lpss_probe() calls this unconditionally for every LPSS I2C
> controller, healthy systems log multiple "[Firmware Warn]:" lines at boot,
> which triggers false positives in log scanners such as fwts.  Dropping
> FW_WARN or using dev_dbg() would avoid spurious firmware warnings.

I prefer not to do that. The list of the reported platforms spans over a few
SoCs and dozen of different platforms. The info message is crafted exactly in
a way to make user pay attention, but it's deliberately lowered to info level.

-- 
With Best Regards,
Andy Shevchenko


