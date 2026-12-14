Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282565;
	b=oVd6jFPr4TAyYq8/JpHw+VnNEgRr/Juw5rsgGyhcFYG3vR0F9SrprKxFGK/qg8jM+Oz/
	 WuDTYQkUw8pFCQatExo9gX/nfxjk++CWCPesQTqMCphzfgVaAlpBCEeNC1l919ogCKY5X
	 8tO0IWWLSlNo2zVmVCaNHCFJFuqsLnq+gmU/1kPlXbjLaxqrtZnm+BqzCZt9pyqfXhp5b
	 b7QxMgC1m7PECPjLq1vBysNgzlig71Vg5VECZ1lk3eZt5Vr4OVleGWFP/FLIn0EjV8dVJ
	 QoFMI385X0NvnxU1a2bK9+2iFGEULg1GK4qbX4h680wBFGzk8tSzIlaKNMcjrQv2Kog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=d5Tl3TqtTNF5PqDYk8pnmppBaMmYrjGWpU0ItHSrkqo=;
	b=HNwsTv300BY72xpTPk5HRu/YcMKlLfxkri2kr6+8LG7uXd8bl7d1nHSZaaJs4PmWHCQ4
	 Ez0gvEsSfOtxkz+cXXYXq/Qj/gGG2nk/dOvqK6U8FJ+VbM4LJnP0Gp+Jv7LathLoRgXSA
	 oN94a+3vNFJp1vsfgItDf8QPnohAXN/4PrcEUWZVrYbngwQJMvn6ZS7T2PtqE1ZJQXdnM
	 qLPKsLAV0NqnqSWU83nP/Tq1OVzWFvfe7r2rSFRSKtqb5gGXEeVHdBAFQ65RJ6YFq9izB
	 InqsTbB9hrGWeeXXEgSz8jamMxDfADhoUj0PVf5gTWY8XXfCKiADEbUd3MAc9w65FVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d1fGmx/x";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8B8606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1fGmx/x
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so5935398eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 13:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282564; x=1797887364; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5Tl3TqtTNF5PqDYk8pnmppBaMmYrjGWpU0ItHSrkqo=;
        b=d1fGmx/xxG9cUaXgqS7E/uFumejPKSF3WDBwPjPc1XdsV4Y966yj1x6NMmIp7eJ/0t
         V179Z8GlYW2ZAn9iIlR0tJFnxNGl4YzZuVTbK/MIzpGwT8xXrGNQk0ZRuYJUSV6SeUCq
         ADTNnT+lNDmTWuZwQEmPXuw0eTlkyk8z/f0tu5Mn0jYERlozwg8OyYIwER2WTg8EyHz8
         JPCom7W4a67AhPO/uP32etq41IhKeSayNnMFyJBYhyJaPvcJebDewjeWiq6PfXq3TkxI
         d1VtP4bFKwSKX8/UW1kVRORfkdAc8OMUk53RUmEidj6nJQk9Ts/y5Vlt+y+Ib8R5nQNv
         mg2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282564; x=1797887364;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d5Tl3TqtTNF5PqDYk8pnmppBaMmYrjGWpU0ItHSrkqo=;
        b=o5UA8xrculSNOkBjlckx7p9AehV5hkliqTECATRfliViO1TWhAgDml9WaFzB9lyv4b
         mL3O+gNBndFFf5M4YGuiamhno8XtuIluJsUSzRZ5NUSa472GuOd7OgbpVVCgnMwTJAEP
         hhh7R+uzwVyr/VyhpMO5K/RTIV3DczCrDenNHnTMUn2xwMQ370zcsJzM7WmAw/OXLEJM
         sZBeC55pxh8kzRi6gKuO7VALMRrfy36X4SLid1AQ9cZcFN9D96cEbr14kKAb3j0J2EJR
         UjBShob+XX2vvhkWvbmOnXVqMEbY3dCCkofY6qCnbyiU9B3a4PFMvKJtpYRwatVwLWZ/
         HNrg==
X-Gm-Message-State: AB4q+uFMWNhkVFTyPYy8K0RWOz/Iw76Ll1qtEaHCC1R9dkryId1EIUv9
	QANh3NvYAUe4i8wNchA4BgJi/iZtaMOdSsLVOyGWODjQ2eWwzJxqhllK5H28goI6
X-Gm-Gg: AZFdTZdGDhimgiKFY7JbSZWtIvtfZCo7pGKazKIJUiolKwoGvlU/OVcCMF88Az08Kpf
	gP3dgB6i+4tF41MNUq1+ZJWkemhJyaTiLGYSNHN/7vAAOCwJTXVbRzuy2DnEuYsoIxP9agis1ue
	t5LayoJFtK3flFGLJUFfxm76o/n4wiaMjx9+nC6aosqunnsKkrrTFEOX5dQcwiUKnBh+9feninZ
	0tZnN6aQve/ZWRFVEgF3Hq6Rwto8FqosbMa7b2BDAtRtr90yXqgH6Amn47PRCfGIpbmBZfqj6qv
	Q8ZKHIg8pOdI5/oTtC2jpEMYbo6yaTBc1R/pzPihwY9ptiyBrZTmvJEzx2RaDKOrGCgp7vDumL3
	5T91GPSO2e7eeFVg+A0iPf2zFWo/8s0N4gT0A2GGLJFUJVbLx4UKTOo13c85++jd4pufH6TmXhW
	JQa0q7EI8Xwzvq9Cvr+qXOikxcbubHtKu8vJ5qwn2YdrOIckWVEsmGbUmvVgM9bdQL3XdpG+ChW
	gFfJibLtUwONCZQNcCEIuFd8pfQFslVD/FGRcPZWCufOxBJrKT4dHPaC4BFfFwoFxWrqxEDGDhc
	pPDTgIF4KlEHdbyBJOUj79UW1No1DCp7F6rInVrPaPvYgEfBW2jLlhurQuA=
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr8453389eec.13.1797282564026;
        Mon, 14 Dec 2026 13:09:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm46379300eec.14.2026.12.14.13.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:23 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 06:11:01 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 11/14] cxl/extent: Handle DC Release Capacity events
Message-ID: <ayBbZakzCzDGGSAv@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-12-anisa.su@samsung.com>
 <sashiko-outbox-198297@kernel.org>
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
In-Reply-To: <sashiko-outbox-198297@kernel.org>

On Wed, Nov 04, 2026 at 11:28:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential issue(s) to consider:
> - [High] cxl/extent: missing end < start range check in cxl_resolve_extent()
fixed

> - [High] cxl/extent: cxl_resolve_extent() misses overlaps across decoder boundaries
fixed

> - [High] cxl/extent: deferred xa_erase() and unpinned group in cxl_rm_pending()
teardown made synchronous

> - [High] cxl/extent: premature capacity release in cxl_rm_pending() during teardown
fixed 
> --
> 
> commit d32b383472a7ac06793ed19dcde742a2c32c23c3
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/extent: Handle DC Release Capacity events
> 
> This commit replaces the Release Capacity ack-all stub with extent lookup and
> tag group teardown, matching released extents by DPA range and tag and
> acknowledging released capacity via CXL_MBOX_OP_RELEASE_DC.
> 
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> > index 4a59db823af4f..1873a3dfe8e0b 100644
> > --- a/drivers/cxl/core/extent.c
> > +++ b/drivers/cxl/core/extent.c
> > @@ -449,6 +449,109 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> >  	return cxlr_add_extent(mds, cxlr_dax, dc_extent);
> >  }
> >  
> > +/**
> > + * cxl_resolve_extent() - locate the tag group a released extent belongs to
> > + * @mds: memdev state
> > + * @extent: extent from a DC Release-Capacity record
> > + * @cxlrp: returns the region owning the group
> > + * @groupp: returns the matching tag group
> > + *
> > + * Pure lookup, no side effects.  A record names the dc_extent that contains
> > + * its range: the host cannot split an extent.
> > + *
> > + * Return: 0 when @extent matches an extent the host owns.  -ENXIO when the
> > + * extent doesn't match anything on the host (no region, no dax region, or a
> > + * range that has no overlap with host-owned extents), so the release can
> > + * simply be acknowledged.  -EINVAL when it overlaps owned capacity without
> > + * matching any single host-owned extent: it straddles multiple extents, or
> > + * the tag doesn't match.
> > + */
> > +int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> > +		       struct cxl_region **cxlrp,
> > +		       struct cxl_dc_tag_group **groupp)
> > +{
> > +	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> > +	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct cxl_endpoint_decoder *cxled;
> > +	struct cxl_dax_region *cxlr_dax;
> > +	struct dc_extent *dc_extent;
> > +	struct cxl_region *cxlr;
> > +	struct range dpa_range;
> > +	unsigned long idx;
> > +	uuid_t tag;
> > +
> > +	*cxlrp = NULL;
> > +	*groupp = NULL;
> > +
> > +	dpa_range = (struct range) {
> > +		.start = start_dpa,
> > +		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> > +	};
> 
> [Severity: High]
> What happens in cxl_resolve_extent() if a DCD_RELEASE_CAPACITY event record
> has extent->length == 0, or if start_dpa + le64_to_cpu(extent->length) wraps
> around 64 bits so that dpa_range.end < dpa_range.start?
> 
> In cxl_extent_dc_partition(), this case is explicitly checked:
> 
> drivers/cxl/core/extent.c:cxl_extent_dc_partition() {
> 	if (ext_range->end < ext_range->start) {
> 		dev_err_ratelimited(dev,
> 				    "DC extent DPA %pra (%pU) has invalid length (firmware bug)\n",
> 				    ext_range, extent->uuid);
> 		return NULL;
> 	}
> }
> 
> Because range_overlaps() and range_contains() assume start <= end, an
> inverted dpa_range where both start and end fall inside a host-owned
> dc_extent->dpa_range satisfies both range_overlaps(&dc_extent->dpa_range,
> &dpa_range) and range_contains(&dc_extent->dpa_range, &dpa_range), tearing
> down a live tag group if the tag matches.
> 
> Conversely, if dpa_range.end wraps below dc_extent->dpa_range.start,
> range_overlaps() evaluates to false and cxl_resolve_extent() returns -ENXIO,
> causing cxl_rm_pending() to queue the malformed extent onto acks and send it
> in CXL_MBOX_OP_RELEASE_DC. Should cxl_resolve_extent() reject
> dpa_range.end < dpa_range.start before checking for overlaps?
> 
In v2 cxl_resolve_extent() refuses 0-length or wrapped around length
with -EINVAL. The caller, cxl_rm_pending(), leaves it out of the release
response, so it is up to the device to retry.

> > +
> > +	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> > +	if (!cxlr)
> > +		return -ENXIO;
> > +
> > +	cxlr_dax = cxlr->cxlr_dax;
> > +	if (!cxlr_dax)
> > +		return -ENXIO;
> 
> [Severity: High]
> Can a Release Capacity extent whose start_dpa lies outside a decoder (or in a
> preceding endpoint decoder) while dpa_range.end extends into a decoder and
> overlaps a host-owned dc_extent be misclassified as -ENXIO here?
> 
> cxl_dpa_to_region(cxlmd, start_dpa, &cxled) only checks which endpoint
> decoder contains the single address start_dpa, and the xarray walk below only
> inspects extents where dc_extent->cxled == cxled without verifying that
> dpa_range is contained within cxled->dpa_res.
> 
> If start_dpa is in an unmapped DPA gap before cxled->dpa_res->start (or in an
> earlier decoder on cxlmd) and dpa_range.end overlaps a live dc_extent in a
> subsequent decoder, cxl_resolve_extent() returns -ENXIO instead of -EINVAL.
> The first loop in cxl_rm_pending() then moves the extent onto acks and sends
> CXL_MBOX_OP_RELEASE_DC for the range while the host still owns the
> overlapping capacity.
> 
In v2, the lookup runs range_overlaps() over every group of the memdev,
so it gets -EINVAL and is dropped from the release response.

> > +
> > +	import_uuid(&tag, extent->uuid);
> > +
> > +	/* RCU keeps entries live during the walk; teardown happens later. */
> > +	scoped_guard(rcu) {
> > +		xa_for_each(&cxlr_dax->dc_extents, idx, dc_extent) {
> > +			if (dc_extent->cxled != cxled)
> > +				continue;
> > +			if (!range_overlaps(&dc_extent->dpa_range, &dpa_range))
> > +				continue;
> > +			if (!range_contains(&dc_extent->dpa_range, &dpa_range))
> > +				return -EINVAL;
> > +			if (!uuid_equal(&dc_extent->group->uuid, &tag))
> > +				return -EINVAL;
> > +			*cxlrp = cxlr;
> > +			*groupp = dc_extent->group;
> > +			return 0;
> > +		}
> > +	}
> > +	return -ENXIO;
> > +}
> 
> [Severity: High]
> Could a transient kobject/sysfs reference on a member dc_extent->dev cause
> cxl_resolve_extent() and cxl_rm_pending() to see already-unregistered
> siblings or trigger a use-after-free on struct cxl_dc_tag_group?
> 
> When a tag group is torn down via rm_tag_group() -> unregister_tag_group(),
> unregister_tag_group() calls device_unregister(&dc_extent->dev) on each
> member, while the xarray removals and group->nr_extents-- happen in the
> device release callback:
> 
> drivers/cxl/core/extent.c:dc_extent_release() {
> 	group = dc_extent->group;
> 	xa_erase(&group->cxlr_dax->dc_extents, dc_extent->dev.id);
> 	xa_erase(&group->dc_extents, dc_extent->seq_num);
> 	group->nr_extents--;
> 	if (!group->nr_extents)
> 		free_tag_group(group);
> 	kfree_rcu(dc_extent, rcu);
> }
> 
> If a sysfs reader or udev holds a temporary reference on a sibling
> dc_extent->dev when device_unregister() runs, dc_extent_release() is delayed:
> 
> 1. The sibling dc_extent remains in cxlr_dax->dc_extents, so when the second
>    loop in cxl_rm_pending() resolves the next sibling in the release chain,
>    cxl_resolve_extent() returns 0 instead of -ENXIO.
> 
> 2. When the external reference to dc_extent->dev is later dropped on another
>    CPU via put_device(), dc_extent_release() decrements the non-atomic
>    group->nr_extents without synchronization and frees group via
>    free_tag_group() -> put_device(&group->dev) -> dc_tag_group_release() ->
>    kfree(group) without RCU deferral, while cxl_resolve_extent() reads
>    dc_extent->group->uuid under RCU and returns an unpinned dc_extent->group
>    pointer.
> 
Teardown is made synchronous in v2. The lookup takes the
cxl_rwsem.region read lock and teardown takes the write lock.

> [ ... ]
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 0fa501f5800c9..c3236fe9e7c5e 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> 
> [ ... ]
> 
> > +static int cxl_rm_pending(struct cxl_memdev_state *mds)
> > +{
> > +	struct list_head *pending = &mds->dc_chain.pending_extents;
> > +	struct device *dev = mds->cxlds.dev;
> > +	struct cxl_extent_list_node *pos, *tmp;
> > +	LIST_HEAD(acks);
> > +	int cnt = 0, rc;
> > +
> > +	/* cxl_resolve_extent() -> cxl_dpa_to_region() walks every decoder's dpa_res */
> > +	guard(rwsem_read)(&cxl_rwsem.region);
> > +	guard(rwsem_read)(&cxl_rwsem.dpa);
> > +
> > +	/* Untracked first, before a teardown below makes a sibling look untracked */
> > +	list_for_each_entry_safe(pos, tmp, pending, list) {
> > +		struct cxl_dc_tag_group *group;
> > +		struct cxl_region *cxlr;
> > +
> > +		if (cxl_resolve_extent(mds, pos->extent, &cxlr, &group) != -ENXIO)
> > +			continue;
> > +		list_move_tail(&pos->list, &acks);
> > +		cnt++;
> > +	}
> 
> [Severity: High]
> If cxl_rm_pending() runs concurrently with region teardown, can this first
> pass prematurely acknowledge a release before DAX teardown and CPU cache
> invalidation complete?
> 
> During region teardown, cxlr_dax_unregister() clears cxlr->cxlr_dax and drops
> cxl_rwsem.region before unbinding the DAX region driver:
> 
> drivers/cxl/core/region_dax.c:cxlr_dax_unregister() {
> 	cxlr_dax_unpublish(cxlr_dax);
> 	/* Unbind first: the driver's teardown empties untagged and the groups */
> 	device_release_driver(&cxlr_dax->dev);
> 	...
> }
> 
> If cxl_rm_pending() acquires cxl_rwsem.region after cxlr_dax_unpublish() sets
> cxlr->cxlr_dax = NULL (or after __cxl_decoder_detach() clears
> cxled->cxld.region = NULL) but before device_release_driver(&cxlr_dax->dev)
> finishes running dc_tag_group_teardown(), cxl_resolve_extent() sees
> !cxlr_dax (or !cxlr) and returns -ENXIO.
> 
> Because this loop treats -ENXIO as untracked capacity, cxl_rm_pending()
> queues the extent onto acks and sends CXL_MBOX_OP_RELEASE_DC immediately
> (bypassing the !rm_tag_group(group) check in cxl_release_tag_group()), before
> child DAX devices are torn down and before cxl_region_invalidate_memregion()
> flushes CPU caches, and dc_tag_group_teardown() will then send a second
> CXL_MBOX_OP_RELEASE_DC for the same group.
> 
In v2, the lookup no longer needs to walk from the endpoint decoder to its
cxld.region to cxlr->cxlr_dax then to cxlr_dax->dc_extents.

Instead, v2 keeps all tag groups and their extents in one place
(host-wide cxl_dc_groups list)). cxl_rm_pending() gets
cxl_rwsem.region's read lock and cxl_dax_region_release_group() gets the
region write lock. So neither can interleave.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=11
