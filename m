Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120607;
	b=tpXQVK4OdGwDz/oBhAr+QVnXqjbYOkpHa3v3R17C1ISNr2dKGouki4/Y25WbyyVNXNdJ
	 1M8emgEFEpQAnQJFoD2gHuzPQj8VM5zOOZ1vEOpAO3jAQie0gFv0IJ+ITyeXNWlfhHpwz
	 LkCKiHplW9s2eeb0uP6gtV7dHMA4hNBcWNyoxtsfMHx++lLxLUAIGIM253T/NvHWEdixW
	 CTT9byG7OcIZ0EopSCTtcvOcKb01W1OOUvGaPpXI5JM3j8wbLq9S8Lle7uTCQEYPrV0F1
	 l0lNYW7EneYPSGcu4PdRR7eguu7A9oDY+g7JcFIvioZkgDr9IK6BRIqE68jxnRsRK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120607;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OawoDf/PmeQqD7eY6FHyAcjhR+a4c60gyt7IY5Vf1tg=;
	b=d6AXalCQcQr/SKawYR89iykWFXkoEG9cW0AG7r7ru+PrV2qGO1pra0hAssQUzaqQmSZQ
	 zb+KkJv/WZlJw8W0jR1f/aIzDAEv6tOrUeRI3PL1DEuo6QI2b7yEsG/g1wxRHh8ua8SX8
	 y41cxKpT5incfAQ2Ar4UYxvSiKXS3/GYf//bhRQURPhbZTRj/FGa217l7SQ4r6ssVz3TR
	 K4yPbl76ahlouvj4J7+GEeMdwEN8qHcHgicl/k901RooSvqMboRlhuVZjQ7YNbMDjxscM
	 MfDVJp10tV8Sirn7xWWnfboSGEY1+dMhw9hYq0VQRs3TPAfNCpBCTJ1xIX4feJyCiWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9D91606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 10:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 351FE2457D1;
	Tue,  1 Dec 2026 11:23:25 +0100 (CET)
Date: Tue, 1 Dec 2026 11:23:24 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v4 3/7] KVM: SVM: Implement GET_AP_APIC_IDS NAE event
Message-ID: <aw6fSqxiKNIQkG0w@8bytes.org>
References: <20261201094525.1240736-1-joro@8bytes.org>
 <20261201094525.1240736-4-joro@8bytes.org>
 <sashiko-outbox-243025@kernel.org>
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
In-Reply-To: <sashiko-outbox-243025@kernel.org>

On Tue, Dec 01, 2026 at 10:00:56AM +0000, sashiko-bot@kernel.org wrote:
> > +		if (signal_pending(current))
> > +			return -EINTR;
> > +		cond_resched();
> 
> [Severity: High]
> Does returning -EINTR here leave the SVM_VMGEXIT_GET_APIC_IDS event
> uncompleted while telling the guest it succeeded?
> 
> Before dispatching to sev_snp_get_apic_ids(), sev_handle_vmgexit() clears
> ghcb->save.valid_bitmap in sev_es_sync_from_ghcb() and presets the GHCB
> return code to success via svm_vmgexit_success(svm, 0).  Hardware has
> already advanced the guest RIP past VMGEXIT, and no
> vcpu->arch.complete_userspace_io callback is installed when returning
> -EINTR.  On the next KVM_RUN, svm_prepare_switch_to_guest() syncs the
> preset success status back to the GHCB and resumes the guest past VMGEXIT
> without ever writing the APIC ID descriptor to guest memory.

Agreed, this hunk is over-cautious and can be trimmed down to the
cond_resched().

-Joerg
