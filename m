Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566296;
	b=1RpNdid4MDBIankSizngoHlmZ3H3PqUaXJ7Mwnh+JKUUmJkPiXGt4Emdj4IqxuwJBEQq
	 /H1TsIXkYdPEOd04q8epH2lh4yM2V2bWdcv0bq4V75Xhpzv1SfM8tN44vWyd84dz09Dxf
	 Jt9cSUHKycTwOqi+9V/rE1TpRe/sYWVujogmC2jHgUFqLY0UTWfoVQdiCGwyrW6QId327
	 XMYHcbSXzzXSZlj7o+lNLEcSlU7/k4K/rOCyNaOh/FlsNVJXWpcSitjaUW6eAqWZ62Itx
	 SDCJsAx7+RJbFdHWY2WshZiAa6XMCg5GYnrLNay38f52oOtgRy6KHL1PADVnVq6eGPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=72dHDSrO7/maxvh3SZQ1b4+a1GkjQ8JvvTDCk2UVY+k=;
	b=CWC67yIRdLAQEIK4ECLzwga5Vr81i72T/eXQs6EihFgUkIHH9wFYvEpzcsiJeMxU6Scr
	 Hc2KBDaG79mYjL6y3MMChkOZtZFTrj9y0z6WisL1gDCcGDy9QY8n6GKvS3CTrjHwSHFkJ
	 ACxLgjOfAGmqQVP2PUXycr0q911UbJNHyR5PAABWJJ0bupmFF7PCcB3EIBY/8FZP+0yzZ
	 m/TsR8+QFu3CAOc/kzKE+V9wBTY+LLXETG284Xcj/0WjU8vtxE9Ke2WN+r2s69XqxvwQX
	 xUz3IaX62T9ZSrAmV4714v4OLzlxmP21lwcszwTAthCpXifTFC7uLkBwOZPIVsEqfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAWddSL4;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A70606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 14:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAWddSL4
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aaaso30827466b.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 06:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566295; x=1797171095; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72dHDSrO7/maxvh3SZQ1b4+a1GkjQ8JvvTDCk2UVY+k=;
        b=yAWddSL4b+quGKizRi++VmlBOgT5uMNdFvTUuW8+Gb9rhQ5pANzbeUZONuLx2/bdIh
         CB+3HDBotcSNsKCUafPwix8WX11UgAw9o+UA5wVPLkMK/blrtI4oVFzxw/Gx/izNgnfZ
         QknK/5hW0R8KSecB3WVJlZmeW77Y5qwpCIkEaFEELxjbXqdp8h6i05qkeWqFe3+Ok3iX
         5hhR/gfMeCjGTzkRsrYWTakj4ArV0+YgjbnboE6XS2KVvIYthVUYtqL/aDQ0hBkW9f54
         eMWnyLc9do7RYUZwgYl9Z+6RAYDQs20D6eYaaSdvUGDNxB4SN7TSrpt8WsDc58cCIyT7
         gnLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566295; x=1797171095;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72dHDSrO7/maxvh3SZQ1b4+a1GkjQ8JvvTDCk2UVY+k=;
        b=jJhpa+ztF/ujHImTSmstYGgGULQnq5u8KdQ067kzpQ9TF6vPR6c28fy4j/8Xv6JVo5
         KLwgfZ7zhL0/xll5wTU4CMM+gH3EI7ULnwpxU45VTyEWChAuL3XsLxjn2OgCAZ2nc2y7
         EMbXnQJ3rOBS8a2iuLEoasaoDwG6f3iCqr+2VMdSigwZ0er7qZm3/gswc+lUaHBhacXc
         o7SuxYUvcZnsXqyvb1fH4pQZMDcGDjzb8x+sCiJ6UgEmBGLX7Jtr2fuu+EwqZ89JCWOn
         KY5NnuG2in6w28mu+vtt2H6gh0NyLSTuhC9RGfjUMNIs4lYnn9Qef64OeaWbYp34vGta
         TXpQ==
X-Gm-Message-State: APuU4Z8DDDv7ZiwZNRxD1SWkib7pMp1tUylZl5uKn5T8BqrWtVjYP/Zc
	9sNzPAK77qahnkmPggCPUQpTvJa2K59FCVEtL937CyY89qElKqtb8i1cdyxnDw==
X-Gm-Gg: AZFdTZfXoKr1HmnAryur22Rn3z0wrkfu1F2n3SAyhFdUAOVhINn0HpP5o90gGrOggRN
	bcDcJRLzYqZfVVtuSdUDQCYLFVz5nvhX4JGVPSZ4KFwjAZPSDUMcf2cvIPpaDhtpR4iT+SS1eLF
	V2hXBICsh5YndlrfkqYB6//6oVBsJNfyBbGJo4AL9dLPLttE3wcXTuDalmvhj0M7VUcgdDdzGrV
	16yI1DJcfSsWve2pj3NjYLWwcRki8Whsmv7IXiuvcecH+e8NfyB0vYhFedkwEPdTgBMddXID8Vu
	df4jGAVmlfZCu5MXvbpT9NqENq44sI8/zbsiGC+S3U8pSehTmmQqdd57uxa4YJiqKCSWH61TXfi
	ombx8vdPB/037clrTYlw+NDkG1WClst3g+hC22WC/ladYh7xbcXDxiS0ZMxAPu/z79IN4mRzD73
	Xzzg7A4GVYuBauHvSmGjOBrNt2evmsOWQ7eslXF1Y7yOHn/t3oQ2vK4OK/OBr0mocXw05VPT5Ml
	Fk72zAo3B7KkE5DnerKp/Av3Zu2CzO846RZfKKL9muMbJDl3Mi3qvs3AZSbRdsKlryS
X-Received: by 2002:a17:907:daa:b0:c40:91fb:b76 with SMTP id a640c23a62f3a-c5262477982mr462734466b.33.1796566294772;
        Sun, 06 Dec 2026 06:11:34 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm339289166b.48.2026.12.06.06.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:11:34 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 15:11:32 +0100
To: sashiko-reviews@lists.linux.dev
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axVtFF-iyNmPqRYA@milan>
References: <20261201173727.90526-1-urezki@gmail.com>
 <sashiko-outbox-246347@kernel.org>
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
In-Reply-To: <sashiko-outbox-246347@kernel.org>

On Wed, Dec 02, 2026 at 05:37:45PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/vmalloc: WARN_ON_ONCE in __get_vm_area_node() on atomic
>   kvmalloc()
> --
> 
> commit b5a4024f17bff0a7c18243c940b773dd42c4d2f1
> Author: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> mm/vmalloc: Bail out if in softirq context
> 
> This commit replaces the BUG_ON(in_nmi() || in_hardirq()) check in
> __get_vm_area_node() with a WARN_ON_ONCE() check that also rejects softirq
> and BH-disabled contexts and returns NULL.
> 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index a4c22c569b1de..fe5bdb4fde52b 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
> >  	struct vm_struct *area;
> >  	unsigned long requested_size = size;
> >  
> > -	BUG_ON(in_nmi() || in_hardirq());
> > +	/*
> > +	 * Reject interrupt contexts, including BH-disabled task context.
> > +	 */
> > +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> > +		return NULL;
> 
> [Severity: Medium]
> Can this trigger a WARN_ON_ONCE() splat on valid atomic kvmalloc() calls in
> softirq or BH-disabled context?
> 
No.

void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
			     gfp_t flags, int node)
{
	bool allow_block;
	void *ret;
	const struct slab_alloc_context ac = {
		.caller_addr = _RET_IP_,
		.orig_size = size,
		.alloc_flags = SLAB_ALLOC_DEFAULT,
	};

	/*
	 * It doesn't really make sense to fallback to vmalloc for sub page
	 * requests
	 */
	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
				kmalloc_gfp_adjust(flags, size),
				node, PASS_TOKEN_PARAM(token), &ac);
	if (ret || size <= PAGE_SIZE)
		return ret;

	/*
	 * vmalloc uses naked spin locks, so it must not be used if
	 * the caller already holds a spin lock that can be used in
	 * a soft or hard IRQ.  Use heuristics to detect this.
	 */
	if (irqs_disabled() || in_interrupt())
		return NULL;

--
Uladzislau Rezki
