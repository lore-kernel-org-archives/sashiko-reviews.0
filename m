Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.212.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820166;
	b=ObEeintqRgcudo5MUEdGvBT6otw6cLu+BmeUyWlbZGQSzzzBL1+I0jgNWd+inESemWGS
	 3rQFq7m+h6XkI07o7zUmMScvMe9oK41zJxraFb/QrSWQ7zXW2zw/XzrX5CDYU8BVEG+ci
	 OGfG+VoauQj0xXdREHbzFs9kgc0B+zoWrzJX6tN9GIwFCBLkvsXnaxD0Gq2vHAowDxP5J
	 dNc6vgjWlqSLB0oq6fkX24F7tx/pDtdh+/a1DQotLb5Saky600owkmETafbLsi9dC5K+9
	 R/fROPs8avPK4AiQjOP4blnWznIF0b0l42Dcnw+QJFfknUQ1/Iu+aQ9Ptpw6vdtZ10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820166;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=x5A6qIMJCk4A+ELHUYQQv0Zp8QigpEUoX+f7Y9gn2ic=;
	b=jjod+uD1ldCi9Dgm+oZSCbS3YsuJopW401RPvaxXD8DJ8gpgtzV8sz1v+OqZRVXv7vrK
	 x0rHJMluPYjTsjertDUwyG+LEj4URUvr/gUUEtcqxpjBs0kue/556LLKDaolnXLYJ3r4a
	 b47eInGwiSfTxoG3cvj+CRy5C1b/jf9MbjE6t3xa7QO35GxDFQaueyFu1OQwSfLtNEhuT
	 0xf+IdSuE0/pmE1V3hsbPI4Ksg7dXqZKvtZiEmkRMhQoym73VjCfx7Ho3FNngqpPf/sPM
	 2zLwhIfTymEf1CFOaSQ4e+qzZMHRS903oDz48t9bq59lABrjLeOif9Fuwkt3OtwES+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ravnborg.org;
	spf=none smtp.mailfrom=ravnborg.org;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=rsa-sha256 header.s=rsa2 header.b="AT15r/Kz";
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=ed25519-sha256 header.s=ed2 header.b=2WPlu70b;
	arc=none smtp.remote-ip=46.30.212.11
Received: from mailrelay-egress18.pub.mailoutpod3-cph3.one.com (mailrelay-egress18.pub.mailoutpod3-cph3.one.com [46.30.212.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1589A606A684
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 16:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1589A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ravnborg.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ravnborg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ravnborg.org header.i=@ravnborg.org header.a=rsa-sha256 header.s=rsa2 header.b=AT15r/Kz;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=ed25519-sha256 header.s=ed2 header.b=2WPlu70b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798820162; x=1799424962;
	d=ravnborg.org; s=rsa2;
	h=in-reply-to:content-type:mime-version:references:message-id:subject:cc:to:
	 from:date:from;
	bh=x5A6qIMJCk4A+ELHUYQQv0Zp8QigpEUoX+f7Y9gn2ic=;
	b=AT15r/KzpTMScXmccysVN0hduNGEALgvMimqiXM0VBpJiPLdWNNrLzyRxrcL4ipVm/WDaO25g84+j
	 dq0Boc8ioTDoJ2p1CgSa+hwC/Jpk/PZP/HNDfdXaIywNWmoj0VLx6vLTW3ym9xM2CGJ8M2FdZKr8Y5
	 RMpW9c/DL7oy+VEcoklr1kBQ+zMnOJMDDBW/xlJK7eTbDXGUSAgKFFzQsz5550obXDTGDD7sppvQH7
	 JZWysjr1tDBg5DxHaPrKuNDrloBXkKGf2scVsKqobTrGbdQDB1idFZoy+Un+Jdw6DHq8GCPrLCvu2u
	 B973V9N4UtwDu4StPxVfJkzQOqTOLlA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798820162; x=1799424962;
	d=ravnborg.org; s=ed2;
	h=in-reply-to:content-type:mime-version:references:message-id:subject:cc:to:
	 from:date:from;
	bh=x5A6qIMJCk4A+ELHUYQQv0Zp8QigpEUoX+f7Y9gn2ic=;
	b=2WPlu70bkRprig0uQddYmDkeh+CVCRJsJ3u7KakdrK17BK2h5G6PejzLDWUvV4UZMGNQI1+ifwGYy
	 sFV6IQqCQ==
X-HalOne-ID: a22780f8-05fe-11f2-a456-ef77cf593507
Received: from ravnborg.org (unknown [2a00:fd01:81e9:6100:1db9:99a:b12f:1a57])
	by mailrelay2.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id a22780f8-05fe-11f2-a456-ef77cf593507;
	Fri, 01 Jan 2027 16:16:02 +0000 (UTC)
Date: Fri, 1 Jan 2027 17:16:01 +0100
From: Sam Ravnborg <sam@ravnborg.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/etnaviv: flush the texture TLB on MMUv1
Message-ID: <20270101161601.GA527605@ravnborg.org>
References: <20270101134641.GA383686@ravnborg.org>
 <sashiko-outbox-294762@kernel.org>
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
In-Reply-To: <sashiko-outbox-294762@kernel.org>

Hi Sashiko
 
> [Severity: High]
> Is it safe to write VIVS_MC_MMU_TX_PAGE_TABLE via MMIO in
> etnaviv_buffer_queue() while earlier jobs are still executing on the GPU?

Tested this with a patch that wrote 100 times to the register, and
counted how often the texture was busy.
Did this with a full dEQP run.

Everything looked good.

My LLM said:
                                     GC2000 r5108   GC880 r5106
  wrong textures without the patch   53 of 6391     12 of 8406
  wrong textures with the patch       0 of 12926     0 of 16395
  wrong textures, 100 writes per job  0 of 6386      0 of 8788
  writes with a busy texture unit     56901          115680

No GPU hangs and no MMU faults. 3259 dEQP tests with 100 writes per job
gave the same result as without the extra writes.


> Triggering an asynchronous TX TLB invalidation over MMIO while an earlier
> job's texture unit is active risks translation faults or hangs on untested
> MMUv1 revisions (etnaviv_gpu_enable_mlcg() disables TX clock gating on
> GC2000 r5108, while most other MMUv1 GPUs leave it enabled).

GC880 does not disable TX clock gating, at here is was OK.
I also tested on a GC860 r4621, and no new hangs here.
I have no other MMUv1 available to test with, this is the data point I
can give.


> Even when the hardware tolerates the mid-flight write, flushing at CPU
> enqueue time causes mid-render TX TLB misses on the running job and allows
> it to refill stale TX TLB entries before job N begins.

This is what my LLM said:
I do not think this can happen. The mappings for job N are in the page
table before the job is queued, and writel() makes sure they are visible
before the register is written. So what is loaded after the write is
up to date. Mappings used by a running job are not changed.


> Previously, VIVS_MC_MMU_*_PAGE_TABLE registers were written only in
> etnaviv_iommuv1_restore() while the front-end was stopped, and
> etnaviv_iommuv1_context_alloc() notes that MMUv1 page-table updates require
> a stop-the-world operation.
The comment:
        /*
         * MMUv1 does not support switching between different contexts without
         * a stop the world operation, so we only support a single shared
         * context with this version.
         */

In our case we are not switching context, the pagetable is the same.
Also, all experiments with flushing in other ways did not help.

Your comment triggered several extra rounds of testing and everything
looked good. So I am more confident in the patch now.

	Sam
