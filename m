Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273726;
	b=R5Gw6CyRNGm/kHmn4CjuQPm6w7G4M3QWdie+1xyAP9alx80Gbcwi1mWItxWWap8RPBrO
	 UyZDNbBDFGNr4ydgN3/Hk4GWcXMSw2KZiyTIvl1yvhfejnTCd7TcoAMLdxKhSCpO9ktxV
	 EJZM8qjyAYIVjMHyCm8JHbOEyS9IPb9aFoO32G5P5ckl8uTOMK8lFWceKqhy7Jla8n6fj
	 bwHh76bez0Qx9iP6lnXhHVUSbTz+GfKgiV3JeiZfpMCsTDKemp2T30WQS48K3TuZlTvse
	 Ogjkkye0Oh9+qd2hqSGGDudWQOK88zsdnLFIZJehjuFhb0q6Af6N2KgNtg6WMCdXMsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
	b=PwpN0KOzRxlGFlt5APtXpBPzUM7QfyyTVFkRsnTQmTLVNDLy9R3XcxOiYx6XCI6hI7YA
	 vstNSFklx72tw+uYzyyNajWma7pEsvuXMNEwahSa/ogjf64jllQwSpDbuMQkY9wLOlYgY
	 +syjvx3ItAKuoj6cx6tBa+N1FF8+bK9Fk59voPkKiec+49u89Ed7mo5b8EjhNY8F80LKb
	 Xqy/27CI42Ebr19amNOMQXqAOH2P2u6f40vwy6rBYArVwjmpYtOE+fXu6XTAVD1Szws6v
	 rk6MqZ07r7sD5QsozyzAMXo9TUXMbQIIm//ajib6Q3UOj3n6YzyzdRIjaomoLC0eDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PoPVox0/";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126FF606A321
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoPVox0/
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4662509c88.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273725; x=1797878525; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
        b=PoPVox0/Ks8lpQU1KzgvBVpLRpOxuNVc+x/K6QLWP+2lVlETYTgFqTk+Sy4U6O7qrJ
         u+HowXa2XiKFyM8+F+uh3WdoFLzQdIzCLGc5OYc9vmw4VcM0b0F0srtkrCz5NsP+wpVU
         3dQvhImXK5rAvTkQRWKR6rxN31zPJY7cvGW0ChljKvZFdpWDo7yYQbQEwd26nTQNIZYH
         J/jmOp75V+AVpy0XyDHhVVLY4ZXkCWpaO4btq7lMzGBcKYF/86VCfFYfGCRb7qC2V2He
         zU0duqwSgSZNu9iIFJ4gGFAJM19v3lAggb0+4RXaCV57c+6sXv+29tsJ4BumycNRhpMr
         ltmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273725; x=1797878525;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
        b=ht8damEgqq68RhaJd/3b8jTvp87+y1G5Wmva60nlv3TsN725SdFBoSlrKrVhHqfVvz
         z8hx+MWxyRUVEJPgOCgWiybMQBRgj+vKYHuGEOI6QTD12Y/bmlS2rO4MW29KVrv4bjQ7
         +yHMN6v75oELK1IkNHBUoxILluVhSLM7yBe1mwAl1xVo8r4kugdhKwaCebMd+UU9Jz33
         yrWyZ3b+AEnw6SR/ghdZH70L2zP6nKiV2aJbejc9N4vfATIOyd0zwaVgpR4mJQqLAssR
         JyYhEgVOqg8qG1hzLXF0T2iI+ev8XxCbMlF91Tramrmidwt9xDPII09Uk7Q+Ab0aY+kz
         f37A==
X-Gm-Message-State: APuU4Z9mXSMEgs2O9OuION2Duug/QH4K2vBDYOh6x/40sww0XkMfX/Kl
	lOI4eLaCsnMcFqBSC4eI1WeBjJsyISKbtc6yPVRDvJEK826Klv7X9cxdDuPOP75H
X-Gm-Gg: AZFdTZfJZHJU1s6mtqLtMBuR/wOy705pwwcipFjAwru1nHlDQIg/lruZiheU9/v1+OM
	j7h4sP3E4Y20HpP+D0qWHuAr6SuAYE8HnkNEFWpdIAQu9lzrKIWpx8WcM610rNrJ4dQ9m3Cfskj
	25CXB/IwJRh1+E2vaMgQsrm9C28w0kJwB+HiEcTf+kgK48obWKtPYPDH0vEVjhD41O4uLt++7p1
	7XM5vKTCosTtPFe+szf8HlH3Vs8KOEJ9RvDsbVSJWYqt6+HtfojDHdEHb+AP4wsmgMry2cjFPDs
	OIwVf7CvKnGFc7lPgXdPjTpn+fj8sbIgbxsOPyMpgSuJhdn3xn847lPuB4fSATLE1UGWyi3Ut3J
	08IQEKMTsPDHVOkDF5LCajd93KaoOvP2bYElHI7/eVI/3oZrdvJ25wW9HRQ/TDcnDUd4fskBASd
	mBEr415/ISLOCdptExNiXuYtA88m+QH4RK1gZEZw6qYuBpscKOkLOiJSOiDzrlQwnItwe2/18Bs
	mEwPlxcvaAisWpBUr1Gj7bcT2La7wH6Urewir/EZdF+mU0guhiWQ0JcaA72rfS2Kl80+HZObiig
	+QG4e1s6CAw0gqBtum1O3sFS58Evldq3rnqQwUR1hrdFJHYPYp3I8S7N9aY=
X-Received: by 2002:a05:7022:b193:10b0:191:444:425 with SMTP id a92af1059eb24-1b6250e1e39mr4826012c88.2.1797273724762;
        Mon, 14 Dec 2026 10:42:04 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77c3f5e17sm2639788c88.1.2026.12.14.10.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:42:04 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:43:42 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 10/14] cxl/extent: Enforce cross-region tag uniqueness
Message-ID: <ayA43gmLERGHjxN1@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-11-anisa.su@samsung.com>
 <sashiko-outbox-198287@kernel.org>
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
In-Reply-To: <sashiko-outbox-198287@kernel.org>

On Wed, Nov 04, 2026 at 11:17:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] cxl/extent: same-chain tag group can span multiple regions in cxlr_add_extent()
Fixed in v2
> --
> 
> commit dccf3410f0df24895d72657ec87c46291cc4a6bc
> Author: Anisa Su <anisa.su887@gmail.com>
> 
> cxl/extent: Enforce cross-region tag uniqueness
> 
> This commit adds a host-wide registry of live non-null tag groups protected
> by cxl_tag_lock to enforce tag UUID uniqueness across regions and memdevs.
> During group validation, cxl_tag_already_committed() rejects groups whose tag
> UUID is already registered with -EEXIST.
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index a1d3e04a1e1b4..0fa501f5800c9 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -1640,6 +1640,22 @@ static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> >  
> > +	/*
> > +	 * Cross-More-chain uniqueness.  A non-null tag seen in this group must
> > +	 * not already correspond to a committed tag group anywhere on this
> > +	 * host.  More=0 was supposed to close that allocation, and tag uuids
> > +	 * must be unique across all regions and memdevs (the orchestrator owns
> > +	 * assignment per spec).  Either constraint failing — same chain
> > +	 * redelivered, or two distinct allocations colliding on the same uuid —
> > +	 * is a firmware/orchestrator bug; reject the whole group.
> > +	 */
> > +	if (cxl_tag_already_committed(tag)) {
> > +		dev_warn_ratelimited(dev,
> > +				     "Tag %pUb: dropping group, tag already committed (firmware/orchestrator bug)\n",
> > +				     tag);
> > +		return -EEXIST;
> > +	}
> 
> [Severity: High]
> Can a single More-chain still create a tag group that spans multiple regions?
> 
> A single DC partition on a memdev can be decoded by multiple endpoint
> decoders attached to different regions (for example cxlr_dax0 and cxlr_dax1)
> by selecting the same DC partition mode via cxl_dpa_set_part() and allocating
> disjoint DPA ranges from the partition resource via cxl_dpa_alloc().
> 
> If a DCD Add Capacity More-chain arrives with two extents sharing the same
> non-null tag UUID whose DPAs fall into cxled0 (in cxlr_dax0) and cxled1 (in
> cxlr_dax1) on that same DC partition:
> 
> 1. In cxl_add_pending(), extract_tag_group() groups both extents together.
> 
> 2. In cxl_validate_group(), cxl_tag_already_committed(tag) returns false
> because the group has not been allocated or registered in cxl_tag_groups yet,
> and cxl_check_group_partition() returns 0 because both extents resolve to the
> same struct cxl_dpa_partition.
> 
> 3. In cxl_realize_group() -> cxl_add_extent() -> cxlr_add_extent(), the first
> extent allocates the tag group on cxlr_dax0 and registers the UUID, while the
> second extent resolves to cxlr_dax1 and dc_extent_build() computes
> dc_extent->hpa_range relative to cxlr_dax1->hpa_range.start.
> 
> 4. When cxlr_add_extent() is called for the second extent, it only checks
> uuid_equal() and does not check whether (*group)->cxlr_dax matches cxlr_dax:
> 
> drivers/cxl/core/extent.c:cxlr_add_extent() {
> 	if (*group && !uuid_equal(&(*group)->uuid, &dc_extent->uuid)) {
> 		kfree(dc_extent);
> 		return -EINVAL;
> 	}
> 
> 	if (!*group) {
> 		dev_dbg(&cxlr_dax->dev, "Alloc new tag group\n");
> 		*group = alloc_tag_group(cxlr_dax, &dc_extent->uuid);
> 		...
> 	} else {
> 		dev_dbg(&cxlr_dax->dev, "Append dc_extent to tag group\n");
> 	}
> }
> 
> As a result, online_tag_group() inserts the second extent into
> cxlr_dax0->dc_extents with an HPA offset computed from cxlr_dax1, and only
> pins and registers dc_tag_group_teardown on cxlr_dax0->dev. If cxlr_dax1 and
> cxled1 are later torn down while cxlr_dax0 remains active, the second
> dc_extent is not torn down and retains a dangling dc_extent->cxled pointer.
> 
> Should cxlr_add_extent() (or cxl_validate_group()) also verify that all
> extents in the group resolve to the same cxlr_dax region?
> 
Fixed in v2: cxlr_add_extent(), now tag_group_insert_extent(), refuses an
extent whose region differs from the group's

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=10
