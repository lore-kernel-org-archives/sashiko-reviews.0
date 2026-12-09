Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857295;
	b=dF1TA6XAuWrIun7pdREgQDZf1bnkYzCxokmw6zzIK/UF1Yoja7Q9m+9X0Wvb3fPlqBwA
	 tMzINti0XHnNr2Y+oqcDeLe+AdRA3gkltxw42KWBf1fdxPUuN56nfNOInDuQbcHqfgeK4
	 FBm2Mi0nFIOdiNVHbz0kVa4kBmo8C5MjZ1jsUvBdFXKxq3J0igMoneoApKBVcvRE2RZzf
	 GST1Z4edSqzqfqtgSMqFzUeM0Z23wGkHb/hfbT3xAobn5F2w/hlHMau3SweL4k9jdEBkD
	 +1Dp1+0GtQg2izD8Up5XwU8nlXcDtjJNsSmKm82pyWVBbRMZZ879WD8aYoA5IjTfhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
	b=H+CLlo5NN8ONfdy3LVWAMIZMWsbF4bY31GnsLg/nxeP+YzUa74lAWW8etQrPvZI5IJQr
	 Jfi+YIMeNJYDxTFRue+xYYmIcCErpOEPczOatf76Suupu9J/wR/tjvVKygke/ouOHRo1X
	 YpTsvnUeR4tmkz7XMA2Xwub1gWCs/zFF93ptUOwQRsbHPoptXd5Gbe5uG9nXYj0nHDvq4
	 tXg6HntlDt98g+Wa5rYr26wZ4aa3LcT8vOpHpYhqprhtJrwtGxs4FOGfwCD5cMMitG+kv
	 ljXyHt/E8sCyeERDLwHuOm+0mPJs+MWormMLsW5OpUXprFvQWymUVq81EMthqEJWY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0oNCySXy;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0BA606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0oNCySXy
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-475920b9ca2so570972fac.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796857293; x=1797462093; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
        b=0oNCySXyKBcNypFuT6j2Fb1nwXXuzome9zpXBLOpbLuz6ZcdYIQ4JWQQSg5NmGruMR
         o7RC5pKWukissh1N6NpcRb+uot83gdcNoH8j0EbMvDwI4G+UCvfL+79xgHNkKYLWe5BZ
         HWZgi4YNMNO+dgluF79FNyFsVnCeFAyPKZ2vplxbZ7gPzXiNyddp89bvgPLil1/nnaKE
         Jif2nTB1xUYMVuYSkbNa6gmnx0MOtfx+K7pK2jxloPG7xpLZNJRO2EDmnElSa7TPCoHV
         tEEaL1JtFuZcBVCoXePK4Se4XASgTe0yYraQ8EdDD+r3Z9lxDMljRGNY07GA86OQ/Wqv
         X61Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857293; x=1797462093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
        b=UlZSFaOJxNdxPX/fBU7ys4ON4W0QS9MmxpERRB+wG/V4+bac3tvu6y3WDAW3P1KG1u
         ZHKfFfVl+n6/pKgZBdt+CJ0S+J/lbUO76awk1VD0j0f2gImsVJKfCzBZclW2NJN3ULQ7
         /OW6OE7WKwEFarirSJcb8n9lesmtdtJaiy9F9wc/uDX4lA6XUWpoV7o+S0zIm2OAwxqO
         rsPdONEyxITXqzOG+kDjeT+nUt3IiwEHMPQ/UEdRfrqeVT+c7YRZKaTjrkWIJJnerW7M
         6nNQo6HKyVpHd3vD6xH7xCHPnwXLqLZOTisNd7dGReEuhj7wCpU3fzeYA24qPpBOR+wP
         pZMQ==
X-Gm-Message-State: AB4q+uELHJaCIFOPmxEwcPe+Z9O2MoKCPyJWpG08BSD5svBn4kh05NrD
	fNkHaY1InEFJLnPiltZtUP92jU+AdJNMZ4xWyAAxGjJpv9Huhgo2csyWyqKbfddtGL/YoDSPXl1
	idkVQsis=
X-Gm-Gg: AZFdTZcqP7JHbmYhoVE6An3d/KN7UP6mWxcwXY5pKs+hyV3Chp74PoVRmdIp634RzuH
	NrlmXebnubYDLr9466h8w792iuqm03j83iuuzPW/mxPD1AjWKx0/kq9nw19bzdzvjgV6QKkS3/A
	PN8OGUzS7OzCd/8exJmLk4AZ7SV7VfR2hlG3m3QAsxvIHTfKUszjGvIIRuR8yZY3msRlMsFxvgd
	ovouXiKqkT9BapChPi8iQia9UGxLO6dPK62P1vC8ZjY90sYZX5XNMCKJd418bM+AwibcxMnJX8d
	DyRjwHDLh8594CfM+owSJUsvzMrdDFGQHPao69m7liQuXH5v0fiv9ZkZmUhrXFk3SIHTV9gkZ4v
	hQRIiukjqOHD1BuuSZHiAoYuxDVtshexwpxms9moo2gsxvfgfGc1M6DdmiJobY5OyHU8gXVi4uP
	NczKXZCLnZtOsEON4kmKxjcIlipHwkmvmDMBxx6PrdXWK/KNWIE1aKfdeHyqpZryn4NnEPGmELY
	Jj6ko3pAeb1GlI9p7S4suJbu2Nz6tYNoKiKr8EQvB1J19y3RijdxLZwospJ+4lyDpm3Gd9Fggm7
	EC+DclUj8PvaIxtTTrljoZh+4T+0oDU=
X-Received: by 2002:a05:6870:b013:b0:4da:8fb9:1e75 with SMTP id 586e51a60fabf-4f514878981mr3489425fac.16.1796857293006;
        Wed, 09 Dec 2026 15:01:33 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm3091694fac.10.2026.12.09.15.01.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:01:32 -0800 (PST)
Message-ID: <57d03d0b-7518-4a74-87ef-4396758cb03d@riscstar.com>
Date: Wed, 9 Dec 2026 17:01:31 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] PCI: of: update PCI function ranges dynamically
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-3-elder@riscstar.com>
 <sashiko-outbox-259508@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-259508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] PCI: of: string literal in prop->name causes invalid kfree() on
>    dynamic node
> - [High] PCI: of: memory leak in of_pci_prop_ranges()
> - [Medium] PCI: of: dynamically updated ranges not reverted on remove,
>    stale on rescan
> - [Medium] PCI: of: non-empty ranges check skips TC9564 DTS and
>    conflicts with binding
> --
> 
> commit 652dc41bc1e4be43d8a43ee8c23e79ae8a77f3df
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: update PCI function ranges dynamically
> 
> This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
> pre-existing devicetree node and a "pci-ep-bus" child gets a dynamically
> generated ranges property when its ranges property is absent or empty.
> 
>> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
>> index 03181e472f77b..a21a41877f3b3 100644
>> --- a/drivers/pci/of.c
>> +++ b/drivers/pci/of.c
> 
> [ ... ]
> 
>> @@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
>>   	of_node_put(np);
>>   }
>>   
>> +/* Returns true if the ranges property was added or updated successfully */
>> +static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
>> +{
>> +	struct device_node *np = pci_device_to_OF_node(pdev);
>> +	struct property *prop;
>> +	u32 *value;
>> +	u32 size;
> 
> [ ... ]
> 
>> +	prop->name = "ranges";
>> +	prop->length = size * sizeof(u32);
>> +	prop->value = value;
>> +
>> +	/* The property value needs to be in big-endian byte order */
>> +	while (size--)
>> +		cpu_to_be32s(value++);
>> +
>> +	/* of_update_property() consumes the allocated property */
>> +	of_update_property(np, prop);
> 
> [Severity: High]
> Can assigning a string literal to prop->name cause an invalid kfree() when
> np is released?

Yes it looks like it.  I tried finding where the property structure
(and its name and value) got released after it was passed to
of_update_property() but was not successful.  Now I know.

I will set the name using kstrdup("ranges", GFP_KERNEL), and
will free the allocated property and value if that fails.

> of_update_property() links prop directly into np->properties without copying
> it.  If np has OF_DYNAMIC set, such as a node created by a devicetree overlay
> via of_overlay_fdt_apply() -> add_changeset_node() -> __of_node_dup(),
> teardown runs of_node_release() -> property_list_free() -> __of_prop_free(),
> which unconditionally passes prop->name to kfree().  Freeing the static
> .rodata string literal corrupts the slab allocator or crashes the kernel.
> 
> Mutating an OF_OVERLAY node outside its changeset also leaves an unexpected
> property reported by of_node_release().  Duplicating prop->name with
> kstrdup("ranges", GFP_KERNEL) or applying the update through an of_changeset
> avoids this.
> 
> [ ... ]
> 
>> +		/* If the ranges property is non-empty, just keep it.*/
>> +		if (of_get_property(np, "ranges", &rlen) && rlen)
>> +			return;
> 
> [Severity: Medium]
> Does skipping non-empty ranges properties leave the Toshiba TC9564
> placeholder ranges untouched and conflict with the pci-ep-bus binding?

The intent of this series was to operate only on an empty or missing
ranges property, so that one or more existing in-tree DTS files would
that specified ranges would be unaffected by this change.

However "pci-ep-bus.yaml" *does* say that minItems for the ranges
property is 1, which is problematic.  It looks like ranges might be
an optional property, however, in which case we can use a *missing*
ranges property to signal that one should be generated dynamically.

I'll have to discuss this with devicetree maintainers.

> In arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts, the TC9564 dev@0,0 and
> dev@0,1 nodes define non-empty placeholder ranges annotated as being updated
> dynamically, so rlen is non-zero and of_pci_make_dev_node() returns early
> without updating them to the enumerated BAR addresses.

The above is a correct statement.  However my intent was to update
that so that the ranges property was empty (or perhaps, removed).
I wasn't going to make that change until *this* series was accepted
though.

> In addition, Documentation/devicetree/bindings/pci/pci-ep-bus.yaml requires
> at least one item in ranges and
> Documentation/devicetree/bindings/misc/pci1179,0220.yaml lists ranges as
> required, so neither an absent nor an empty "ranges;" property is currently
> valid under the schema.

I will need to update the example in "pci1179,0220.yaml" at least,
in the same update as mentioned above (for the same reason).

At that time I'll make the ranges property not required.

At this time, no real hardware uses this code yet, so I think
there's still time to tweak these bindings.

> 
>> +
>> +		/*
>> +		 * Otherwise create a ranges property, defining an entry for
>> +		 * each BAR, and map BAR offsets to the PCI bus address based
>> +		 * on the BAR's assigned range.
>> +		 */
>> +		if (!of_pci_update_endpoint_node_ranges(pdev))
>> +			dev_err(dev, "failed to update ranges property\n");
> 
> [Severity: Medium]
> Will this leave stale BAR mappings in ranges across a PCI device remove and
> rescan?

I honestly hadn't considered this case.

I will look at this a little more closely and will report back
with a plan of how to address it.

> When the device is removed, pci_stop_dev() calls of_pci_remove_node(), which
> returns early for static (non-OF_DYNAMIC) devicetree nodes without reverting
> the ranges property installed by of_update_property().  On a subsequent
> rescan or hot-replug, of_pci_make_dev_node() sees a non-zero rlen and keeps
> the old BAR addresses, so pci-ep-bus child devices can translate MMIO to
> unmapped or reassigned address space.
> 
> Recording the update in a reversible of_changeset and reverting it in
> of_pci_remove_node() would avoid preserving stale ranges across rescans.
> 
> [ ... ]
> 
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index b6495e41d6684..56ed4daf97bb0 100644
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
>> @@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>    *
>>    * Caller is responsible for ensuring the returned pointer gets freed.
>>    */
>> -static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>> +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>>   {
> 
> [Severity: High]
> Does of_pci_prop_ranges() leak the buffer returned by
> of_pci_build_prop_ranges()?

This is a duplicate of what was reported on patch 1 of this series.

					-Alex

> In commit "PCI: of: create a helper for building a ranges property" earlier
> in this series, of_pci_prop_ranges() returns without freeing value:
> 
> drivers/pci/of_property.c:of_pci_prop_ranges() {
> 	...
> 	value = of_pci_build_prop_ranges(pdev, &count);
> 	if (!value)
> 		return -ENOMEM;
> 
> 	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
> }
> 
> of_changeset_add_prop_u32_array() copies array into its own temporary buffer
> and never frees the caller's pointer, so the ranges allocation is leaked on
> every dynamic PCI devicetree node creation.
> 

