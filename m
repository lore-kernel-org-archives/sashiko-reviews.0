Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753818;
	b=E+5K9cT4bkJfin+jIiAbZ3c2vJFF4FNIX2OegrMSVeD6TK2DwoCf8LgQ0jElPE98a0r7
	 7ZtAIr55RHuMQGwgKfjg3VimwN2ZXWl7Cm2W3w8nrROMf/yd037pnYmeocGJW/gNPoytb
	 d2fOZmLs9w05sMq1lZ+UiIbdBqtu4RLmGqQkyZwlTzgxm1XKfIF3bq5sotF89Upl7SijH
	 mN8Tuj+UsX8ymADk8D8eUXsV+KTGTOeXT4f/kJdXNbyuCetUVEiZFw7dW1+AsahkYZZ27
	 HtgvDAlOZg156lH74VCgGoUz8glCCyk95DmuLHRiUmS5YD1YBiU6S1qFQlRHERvWKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753818;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=egTV/u0sj0GyDV54Y5AwPkDSNnquPUUfImIUzBJf/qI=;
	b=oBs/VTzcKaPFpId/dQOY06fO7TsyY+75rNiV0nwI0I1d7y0W0qbUrWjO2IvOh5lvYfsi
	 OWeVREioioEbUDv+cW5rku9IV2zHD7mBLx16h8mkJNEnj/m9r8ws281dUtqMmqcmifxi5
	 iq8pDRvwx4EcgCCOUA2KvNmv59vmnrFV72bBYMhTjnGdIOGpc6DDXsyRDqGIjq7AotRYT
	 xxsiNLYy3Uvq1AlX4fi+U0ik7P2OhOnC+4hjfxW9uM9NIkLwI/kxghHrwFjoXWrWCFVfu
	 Dreg9PXdPJpIrTjmWeQDgBoRONL/hog1aMH3xEZVCYIuSPbFPfUoopqZjp8YtensEhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNptGekW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55E78606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 18:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNptGekW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B7BB1476;
	Tue,  8 Dec 2026 10:16:54 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 34D453F86F;
	Tue,  8 Dec 2026 10:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796753817; bh=GCWoB48ubfrrs4O1CLohmNF+tGRmKBRee/mK+gsknMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WNptGekW7jZIOXVj/QgrCA15fSPV1q3GGMu5WjW4XdaKxOZK4pqQSh0HxzyOUZ4Jz
	 YHTykSgz2qoPxgIX+oj2xOPh0qhAvPmFSn98KHLsP1YhdRWg8fQvP3FbvzimiOrOBC
	 O6NOTh4cfrM6sbirZ/LLVSho1l3I5LMsmlwUfjOE=
Date: Tue, 8 Dec 2026 18:16:53 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: sashiko-reviews@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm: kmemleak: Keep full physical address for OBJECT_PHYS
 objects
Message-ID: <axhJlezd0M06BvR-@arm.com>
References: <20261203115429.2383861-1-stefan.wiehler@nokia.com>
 <sashiko-outbox-249738@kernel.org>
 <3b70b677-cc33-4b18-9e4c-725d4d87ddeb@nokia.com>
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
In-Reply-To: <3b70b677-cc33-4b18-9e4c-725d4d87ddeb@nokia.com>

Hi Stefan,

On Mon, Dec 07, 2026 at 02:05:46PM +0100, Stefan Wiehler wrote:
> >> mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
> >>
> >> On 32-bit kernels with CONFIG_ARM_LPAE, kmemleak_alloc_phys() and the
> >> other *_phys() helpers pass a phys_addr_t, but kmemleak stored the
> >> address in an unsigned long. Memory above 4GB therefore lost its upper
> >> bits. At scan time the lowmem check then compared the truncated page
> >> frame against min_low_pfn/max_low_pfn, painted the object black, and
> >> skipped scanning it.
> >>
> >> On our KeyStone II setup, the unflattened device tree lives in a
> >> memblock above 4GB. Every pointer that only exists in that tree, such as
> >> kobject names, property names and fwnode links created during
> >> of_core_init(), was therefore reported as an unreferenced object.
> >>
> >> Store the object pointer as u64 and carry it through the object tree,
> >> lookup, create, delete, paint and scan paths. Virtual addresses are
> >> still untagged and cast to unsigned long where they are dereferenced
> >> or printed.
> >>
> >> Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
[...]
> >> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> >> index d84c1e2c30478..428e2679dbcef 100644
> >> --- a/mm/kmemleak.c
> >> +++ b/mm/kmemleak.c
> >> @@ -144,7 +144,8 @@ struct kmemleak_object {
> >>       /* object usage count; object freed when use_count == 0 */
> >>       atomic_t use_count;
> >>       unsigned int del_state;         /* deletion state */
> >> -     unsigned long pointer;
> >> +     /* virtual or physical address of the block */
> >> +     u64 pointer;
> >>       size_t size;
> >>       /* pass surplus references to this pointer */
> >>       unsigned long excess_ref;
> > 
> > [Severity: Low]
> > Could this use phys_addr_t instead of u64, and place size before pointer?
> > 
> > On 32-bit SMP architectures with 8-byte u64 alignment (such as ARM EABI),
> > putting u64 pointer before size adds 8 bytes of padding, growing struct
> > kmemleak_object from 116 to 128 bytes (+192 KB for the default mem_pool)
> > and pushing size into a second cacheline away from rb_node and pointer.
> > 
> > Using phys_addr_t avoids both the growth and 64-bit arithmetic in
> > __lookup_object() and __link_object() on 32-bit !CONFIG_PHYS_ADDR_T_64BIT
> > builds, while moving size before pointer eliminates the padding and
> > cacheline split on 32-bit CONFIG_PHYS_ADDR_T_64BIT builds too.
> > 
> > [ ... ]
> 
> The LLM has a point here; it would save some memory on non-PAE 32-bit
> machines, but it makes it more opaque again that pointer stores both
> physical and virtual addresses. Any human reviewer opinion on this?

I'm not too bothered about 4 byte saving for a debug tool. But I don't
like Sashiko's phys_addr_t point either for 'pointer' as it is also used
as a virtual address. Can we have some union:

union {
	unsigned long pointer;
	phys_addr_t phys;
};

I haven't looked how it fits with the rest but on most 32-bit systems we
keep the current layout. arm32 with LPAE will have a gap of 4 bytes. The
arithmetics on 'pointer' remains 32-bit.

-- 
Catalin
