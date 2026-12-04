Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345126;
	b=YyCyYSaD31HuWVGAnkeCF31Uhqob69r8lxtuDImHOG0FrIKrISx4qZwf0uY6HvlBXbNd
	 nBZPfkFOmv7cZzjwRXaNCUu5slUF8ZkDyY7iXUI4ZYzlhuu3v/Q6pAWq8XwO4A7zwlh9L
	 uNauICCkY74H03rkkwKH0bJ5mUWZHVGXEZ2n1m9KtWu+myfi0SBAwacjSW1lG+N6pOT0A
	 9SIfQDfCZ30KIhhAKE7L2CATR6Ai6h5BjTkLjWoKLuqZtmeMNzAWvCMRAlqwjxb5Fu5ds
	 +HM/bq4A5DXHX7rwJFr6z5NwpipBmN4ozL9M7njZFPkyTdZCDmq19xSuY5Q04C+zxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vxePQlhuO/XBwz/Sg6zyCj4JUVJUZSEHwy89HxcysVo=;
	b=euBPR3zIPvPmrhGsWL6eXrTg6tUYRZJvpz1a2Ko55nY81oOzrIsDkb8urWYqaRU6iq7c
	 yM+f87r2ATO3XHSEsDUYf1NC5RTA1IqY7QqJ6BInm9sMHw0qQ61Z3vTxBQwe4/2X50HQC
	 b8SkqaKi3wRll5NaHyrI25pIPUtwfkSTi8zUXGmQ2z/HBmi9PLnC7tdRqerlZmuTsTO6B
	 Jes+Kl9B1WZfJ3SON1UyvBDVA5dUU5hD9lhLT1JbZoCBOe70iH76G7Cl+bRSpFsWYYRrm
	 EMX0qdYxYSJ9/7BLkll+mhguXZYc+LSKv/GX6KUNvnPX9S0GG47v1HCJ842R63YQ+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkEzkBFV;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7B5606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 00:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkEzkBFV
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03eeda984so2653135ad.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 16:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345125; x=1796949925; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxePQlhuO/XBwz/Sg6zyCj4JUVJUZSEHwy89HxcysVo=;
        b=NkEzkBFVhWiX15hH/UyPZxOpGWPIDcblyEf6Ol9dyi4tUncu21vnQYDmOH0ALM0MLO
         FltX0Lz8rYLzlAWe8V1yPUVd81gePEd4sBqXf8l/zvECZ/AGAKp4XxX3tRfNTeNyGpW0
         qTvV1aBuLTgzBC2d0bAH4t/WVwaZaB4f6kgzu5yufrrjFC9qJ2oamTX8z1EjG8peDz0P
         wkz4IQFdyloV4F9U9H371ySc8E1V5W6QBisgrhvarxzOZkkfkl6JmTQnPnSUZsxE4GQ0
         Le+NAX5cherIGaMFIleYCg0SxZ0ZaOb7061Uq84p5Lhi5+vQbeYQxR67J3fjb7mj2DfN
         k+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345125; x=1796949925;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vxePQlhuO/XBwz/Sg6zyCj4JUVJUZSEHwy89HxcysVo=;
        b=x4mpUrnq2vLG+mct7DUofOdn4u1Dd9/v+Io+vGevaB/EKYx3U9s9GzoM7F0gmxFO4F
         I2002hUOMq1CFZ1x7svaumcq6QsA3ERYBfhGpl348QiJBXh2xG4xsUVj4gmKjMgPygw3
         UUufgmeJ7n96QTF+eMTvAk8k6X3YxVitSXyJvk+V0JfkYS4DVy+h6sa7hSOY0f7aJbvU
         hJsi+ERElO9W8IHGOqf4BaP9m5i0NyXeKgZAA6IXTi4ZGy0hw7doZNDtuEiLk52YZ5hx
         0xqH8Ih5Sg2Ilwo+bQk6IVqYn4KZJ68mNKGEl88cH0HJUPQqmBk5uaBUwGpGoX52E3e3
         DE4g==
X-Gm-Message-State: APuU4Z+BVeyWg6xDiLdM6sqPeIX+uP3gsEmecRO5AhO0JeV28EXPn/sK
	/GU5WBuByaV8Q/G6jD6x4CkpXFsUoTYqrzw2/gxUXyGZ1Gq+6/KZk8ic8AIDWiQR
X-Gm-Gg: AZFdTZfxq/HC/CjSAgaao+TnmoEJG4fCi+q5wlgvjPqRnLQqwuUwhIOp2RIhxFwh5TI
	N+HB32LOMlCkqxmA2XB1mDotgH1sh2ge5ekIzc5JQypEPaUGG+lnEsIQvcLl8UfVYQmVIHzGsNU
	+4ccWQ/52tHuZHXiUxWEKUZxb/aoA2Me2ToAsXG9mUyq1FUb7sggeWWQbKQwhCufmZyneE82en4
	lA5agEZPJGr85Db6S4tIsyLVoZm7k1N6VUSQpHvFFvkeYMdM9OG5aLWTJtGNdqFIgO/o1YXJhpQ
	C2DmGoCeFMuT24zvJUUk9KuNbNrgdvXKDH7n7EQn+F4R2BzcNvEkD8zbAAGxRFxBk5S5RZIwGYp
	PoncAZRAGGkO6gAkSspFiAqH0aZQ6Mwzr3V0gk1DUZps6vCnX+ZZYAL+FXEIfvECa+IgziENCom
	sMURS9FN+sfT+QxThry+H2INHdqvUAdp8d5cdMwAqhbRrZm/gLaSpjDRxzXSd455SPAbR5k2Mmi
	+gpego2lkgI+CxvNl+7LVUmjt3kIUZtknOJbKFtZ1pJ2CasmeOr+qJtE83ZMzDwuki/iukJwjPx
	VUgwYZNK1f5hOez8Ph7eor989w==
X-Received: by 2002:a17:902:f710:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f1ba148d38mr2570565ad.10.1796345124920;
        Thu, 03 Dec 2026 16:45:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2051485ad.48.2026.12.03.16.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:45:24 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 09:47:18 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 04/14] cxl/mem: Introduce DC event handlers
Message-ID: <axINln4PQ8jBh-aG@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-5-anisa.su@samsung.com>
 <sashiko-outbox-198289@kernel.org>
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
In-Reply-To: <sashiko-outbox-198289@kernel.org>

On Wed, Nov 04, 2026 at 11:18:43PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential issue(s) to consider:
> - [Medium] cxl/mem: incomplete chain abort on staging failure in handle_dcd_chain_event()
Fixed, see below.

> - [Medium] cxl/mem: missing chain abort in cxl_handle_dcd_event_records()
False Positive, see below

> --
> 
> commit 5ef1f10166c3a30ee58534de97a6b9ec5412cf04
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/mem: Introduce DC event handlers
> 
> This commit adds the event handling skeleton for Dynamic Capacity (DC) Add
> and Release event chains in the CXL mailbox driver. Chained records with the
> CXL_DCD_EVENT_MORE flag set are staged in mds->dc_chain until the closing
> record arrives, at which point Add chains are refused with an empty response
> and Release chains are acknowledged.
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 13a68f5cef692..3acf5ace48dbc 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> [ ... ]
> > +/*
> > + * Drop the open chain.  An add chain is refused with an empty response so
> > + * the device can reclaim the offered capacity; a release chain is simply
> > + * dropped, the capacity stays with the host and the device may retry.
> > + */
> > +static void cxl_dc_chain_abort(struct cxl_memdev_state *mds)
> > +{
> > +	struct cxl_dc_event_chain *chain = &mds->dc_chain;
> > +	struct device *dev = mds->cxlds.dev;
> > +
> > +	if (chain->event_type == DCD_ADD_CAPACITY &&
> > +	    cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
> > +				 &chain->pending_extents, 0))
> > +		dev_dbg(dev, "Failed to refuse add chain\n");
> > +
> > +	clear_pending_extents(mds);
> > +}
> > +
> > +static int stage_pending_extent(struct list_head *pending,
> > +				struct cxl_extent *to_add)
> > +{
> > +	struct cxl_extent_list_node *node = kzalloc(sizeof(*node), GFP_KERNEL);
> > +	struct cxl_extent *extent;
> > +
> > +	if (!node)
> > +		return -ENOMEM;
> > +	extent = kmemdup(to_add, sizeof(*extent), GFP_KERNEL);
> > +	if (!extent) {
> > +		kfree(node);
> > +		return -ENOMEM;
> > +	}
> > +
> > +	node->extent = extent;
> > +	list_add_tail(&node->list, pending);
> > +	return 0;
> > +}
> > +
> > +static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
> > +				  struct cxl_event_dcd *event)
> > +{
> > +	struct cxl_dc_event_chain *chain = &mds->dc_chain;
> > +	struct device *dev = mds->cxlds.dev;
> > +	int rc;
> > +
> > +	/* Chained records share one event type (CXL r4.0 Table 8-229) */
> > +	if (list_empty(&chain->pending_extents)) {
> > +		chain->event_type = event->event_type;
> > +	} else if (chain->event_type != event->event_type) {
> > +		dev_warn_ratelimited(dev, "DC %s record inside an open %s chain; dropping the chain\n",
> > +				     cxl_dcd_evt_type_str(event->event_type),
> > +				     cxl_dcd_evt_type_str(chain->event_type));
> > +		cxl_dc_chain_abort(mds);
> > +		chain->event_type = event->event_type;
> > +	}
> > +
> > +	rc = stage_pending_extent(&chain->pending_extents, &event->extent);
> > +	if (rc) {
> > +		cxl_dc_chain_abort(mds);
> > +		return rc;
> > +	}
> 
> [Severity: Medium]
> If stage_pending_extent() fails with -ENOMEM on a non-terminal record in a
> chain (where event->flags has CXL_DCD_EVENT_MORE set), what prevents the
> remaining records of that aborted chain from being processed as a new chain?
> 
Fixed in v2. If stage_pending_extent() fails with -ENOMEM, mark the
entire chain with a flag to discard.

Add bool discard to struct cxl_dc_event_chain:
+ * @discard: a record failed to stage; refuse the chain when it closes
...
struct cxl_dc_event_chain {
	struct list_head pending_extents;
	u8 event_type;
+	bool discard;
};

Set chain->discard to true if staging fails in handle_dcd_chain_event():
	if (chain->discard ||
	    stage_pending_extent(&chain->pending_extents, &event->extent))
		chain->discard = true;

> cxl_dc_chain_abort() sends CXL_MBOX_OP_ADD_DC_RESPONSE (for DCD_ADD_CAPACITY)
> and empties chain->pending_extents via clear_pending_extents(). However,
> cxl_mem_get_records_log() continues iterating through payload->records[i] and
> passing subsequent records of the same chain into
> cxl_handle_dcd_event_records() -> handle_dcd_chain_event().
> 
> Because handle_dcd_chain_event() checks list_empty(&chain->pending_extents) to
> determine whether a chain is open, the next record in the aborted chain sees an
> empty list and starts staging the remainder of the chain as a fresh operation.
> When the closing record (More=0) arrives, a DCD_RELEASE_CAPACITY chain will
> send CXL_MBOX_OP_RELEASE_DC for only the trailing subset of extents instead of
> dropping the chain, and a DCD_ADD_CAPACITY chain will send a duplicate
> CXL_MBOX_OP_ADD_DC_RESPONSE.
> 
> Should struct cxl_dc_event_chain track an aborted state until the closing
> record with CXL_DCD_EVENT_MORE cleared is consumed?
> 
> > +
> > +	if (event->flags & CXL_DCD_EVENT_MORE) {
> > +		dev_dbg(dev, "more bit set; delay processing of extent\n");
> > +		return 0;
> > +	}
> > +
> > +	/* Nothing is tracked yet: refuse every add, acknowledge every release */
> > +	if (event->event_type == DCD_ADD_CAPACITY)
> > +		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
> > +					  &chain->pending_extents, 0);
> > +	else
> > +		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC,
> > +					  &chain->pending_extents,
> > +					  list_count_nodes(&chain->pending_extents));
> > +	clear_pending_extents(mds);
> > +	return rc;
> > +}
> > +
> > +static void cxl_handle_dcd_event_records(struct cxl_memdev_state *mds,
> > +					 struct cxl_event_record_raw *raw_rec)
> > +{
> > +	struct cxl_event_dcd *event = &raw_rec->event.dcd;
> > +	struct cxl_extent *extent = &event->extent;
> > +	struct device *dev = mds->cxlds.dev;
> > +	uuid_t *id = &raw_rec->id;
> > +	int rc;
> > +
> > +	if (!uuid_equal(id, &CXL_EVENT_DC_EVENT_UUID))
> > +		return;
> > +
> > +	dev_dbg(dev, "DCD event %s : DPA:%#llx LEN:%#llx\n",
> > +		cxl_dcd_evt_type_str(event->event_type),
> > +		le64_to_cpu(extent->start_dpa), le64_to_cpu(extent->length));
> > +
> > +	switch (event->event_type) {
> > +	case DCD_ADD_CAPACITY:
> > +	case DCD_RELEASE_CAPACITY:
> > +		rc = handle_dcd_chain_event(mds, event);
> > +		break;
> > +	case DCD_FORCED_CAPACITY_RELEASE:
> > +		dev_err_ratelimited(dev, "Forced release event ignored.\n");
> > +		rc = 0;
> > +		break;
> > +	case DCD_REGION_CONFIGURATION_UPDATED:
> > +		dev_dbg(dev, "Region configuration updated event ignored.\n");
> > +		rc = 0;
> > +		break;
> > +	default:
> > +		rc = -EINVAL;
> > +		break;
> > +	}
> 
> [Severity: Medium]
> What happens if a DCD_FORCED_CAPACITY_RELEASE,
> DCD_REGION_CONFIGURATION_UPDATED, unknown event_type, or non-DC UUID record
> arrives in the DCD log while mds->dc_chain.pending_extents is non-empty?
> 
The spec does not permit this. Per r4.0 Table 8-229, records grouped
together by "More=1" shall be continuous... "with no unrelated records
between them, and shall contain the same DC event type"

No need to fix unless a real device with this issue emerges.

> Currently, the check for an open chain is only performed inside
> handle_dcd_chain_event(), which is only called for DCD_ADD_CAPACITY and
> DCD_RELEASE_CAPACITY. If another event record arrives in the middle of an open
> chain, cxl_handle_dcd_event_records() does not call cxl_dc_chain_abort(mds).
> 
> As a result, an interrupted Add chain is not refused when broken by the
> intervening record, and if the next chain shares the same event_type as the
> interrupted one, handle_dcd_chain_event() sees chain->event_type ==
> event->event_type and merges the stale extents from the broken chain into the
> new chain.
> 
> Should cxl_handle_dcd_event_records() abort any open chain when receiving
> these non-chain records?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=4
