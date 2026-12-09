Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857292;
	b=iBZNyFXgauwBpzTeXtVijO0puVPIQCAi8qrTKu3CULIYeiJhBq8SSFXZ7Fr2esiS35h9
	 7ytFwJtuRDXUEnnH93lA4B/Rmdcp81secenzJvLhqqRxYri7rgTMgICx893ryc9qceV3x
	 dcoIevarckd/Aw6RQ6x8sa/5WVBjjFQcicoMJcY5k67aS0iDsev1mjUi7kewOvyZ9bd4A
	 266gfc4W/ajqZ8tbpFcarVhJOisyfnz0APM2+5Y3SeF/z8tdVqMbYo2D5TkNRxCgGLf+O
	 HaWaDDwtHxiFoMjUBF56W0Q/Zicqrm4665004mn2zdZ4tbeAzokB7w7uMJ9+G4wpgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RzQ0+3SztDYWYttk4zLUNffsp8CXZ9MspVIujBNjshk=;
	b=sU3XkyUPt3skp+YErF4PwIPjGL7nEJLRl1i1pu1E2S3esJYkrNbhnMtOulOFGoBEJod8
	 QrIEPJq8SMBspg7X0r2uhNrjVRj4Rj1Sz7YcpIWX/zJYD9x45TBsy5H2dxlt5MrXqpS+3
	 dxvqht53Ea+lO0q3TvfKWd+PlOIEHpjyG/TUNka0L8wCQF3ZzD5akXmu7atDXls03uuI4
	 jKIMI9uePuvpgofVIkVnHh+OSHNQpzFmCMJxh5SNUQ8gXn0/d/T5SSPaVE14uHdGXbBYo
	 jhzWPD60ZuYju0FF5k3QfiDeTVUBywA9QLCSnBC3kIxqDtyQ0HxYi3RuPk8x957q1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3IjZkOkx;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9C7606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9C7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3IjZkOkx
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4d37b7b345cso991747fac.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796857291; x=1797462091; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzQ0+3SztDYWYttk4zLUNffsp8CXZ9MspVIujBNjshk=;
        b=3IjZkOkxb9+lva301TqdZ3mypdkDtBAGqSbuaxIiShv6g5Ig5MZV+94EsOcoFeI84I
         I+gQ/l5ZUUlcsryl10wGlmibyq4cjfDumbUcJZZ8Wj5jxLxOCAsnFYzZ60BjcPdiu5Vr
         chNZyYtEJbjSXjzMqUE7CTXux3qOm9unLO2k6lQWos0ECyv4BXFEQBteus3fKp3coFtS
         Ty9kok3Lxq+QmtkRVLt/OH3yGpjJy+YXiF5PRD/4FfToiAK8Mk8XkFuw5EZ2Tw6W6u7E
         Zmer3QwJLerKx8zjTO/fzcpJpRAskDhgGRG0oAOHLNAupZVlWBK5i+El+Xon60clf5pr
         92CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857291; x=1797462091;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzQ0+3SztDYWYttk4zLUNffsp8CXZ9MspVIujBNjshk=;
        b=J/V7pdK5soM7yfMQmrVB9hms/pa4eOjDZ7vuXsfx+6yFtOUAWcfNSQ2eM0HAEKRsYa
         W2X440KznpXt/iL7gZ5rtjp7sVwDLpfiChtO/oOQNo2Q0MjW2V1pKPifSt94fmmwC5QT
         EYQm58Fxgq4v/1VHCxwleglS40IzYlUna+/9cCRnD29UOQvDpYFpgDdmSfXv9mVYWRQK
         CkXwspEFC2VS1s90hXWdcpY5557bAgUvRS50jT5zXtlqZbh1c+liIyT66DNzk7NtaRby
         qYuwnwmn4oDezzcP4hT1U8C0UHIfFyB41bDTn9Mrs/BN1aMD9BqvWyJWbgvIAQHvelSD
         qbug==
X-Gm-Message-State: AB4q+uE1imQw1uSRwxIq3wXKoy00s7jAUc6EhG5d45AbnceExohzwYOh
	vHPTYvPqTT83b390ood1ya1xwRjZk2I751LF2nUl657U4SE1c7gmpduncc8lmsHxJf1iqB9duvV
	LMVaxYkQ=
X-Gm-Gg: AZFdTZeBtoR3dCeH2aiYQEVZ4U/1pjmAmwyCcUqx8DnJUrR0B/W9nb/IWhtE27OBmvZ
	ejp3JwiX20dIdbmtsVC2jgJr1zBegVZU3pAXG16W62a9xhPVly0Cyty5CpHtO+fPyKyTn6PETL1
	dUOBki60OQS6YBmhq9QcQcRzZmatjb/JNzev4LTiZWMPN92M30qTrMkNZQe+UX0PBMi8Twb6XxH
	WihxE/a7xMIMuXNtUlMsEgO/4rUfYZwDLAzryhrWfC2lYUQFlCVlgN2O3f8K1vNJk/qJhKrrA05
	2JEI1skZT4wLxcKycsj37gMROsFOxGr7nrY43Hyyh7P03/goOmckySIa4hvnaIEyexlWWe1VMUQ
	gVYLGPyUXalgdRF1Ao5Pa4gxhowNwJhV6XxsNytBntOS/l4OklZQGOc8yev44lGTfrYIxLVATn4
	PRJmAasxhfG/rcC3KdaQPwbSg+h4zzjLgn9uThsQoymtn3r8VgQWJ5QRmi5tX7syoE+1x+0EzmG
	bbk1vOa+WYfAcaeNoOh9i0DrVHDlLjPzDS1PCwjXnIqPIjxdm71CAXMT+bUPn0WygnR6h4Udl+J
	ydK9DKDFYL52pNhLV5iVXpTGu0HKRVFKts2i/N8bQM9cjIdGUcUE
X-Received: by 2002:a05:6870:5250:b0:4a7:6dc:af5f with SMTP id 586e51a60fabf-4f5156438e8mr3432164fac.53.1796857291053;
        Wed, 09 Dec 2026 15:01:31 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm3091694fac.10.2026.12.09.15.01.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:01:30 -0800 (PST)
Message-ID: <265f3dae-1dfd-42cc-8036-e4bffe419cb0@riscstar.com>
Date: Wed, 9 Dec 2026 17:01:29 -0600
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
Subject: Re: [PATCH v5 1/2] PCI: of: create a helper for building a ranges
 property
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-2-elder@riscstar.com>
 <sashiko-outbox-259476@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-259476@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] PCI: of: memory leak in of_pci_prop_ranges()
> - [Medium] PCI: of: unlocked two-pass resource scan in
>    of_pci_build_prop_ranges()
> - [Low] PCI: of: wrong struct name in of_pci_build_prop_ranges() comment
> --
> 
> commit 35ea207321e032afe14d3cf74f2bbeff07a855af
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: create a helper for building a ranges property
> 
> This commit moves the logic that builds the "ranges" property cell array
> from of_pci_prop_ranges() into a new of_pci_build_prop_ranges() helper.
> 
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index bc0827e73871f..b6495e41d6684 100644of_pci_make_dev_node
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
> 
> [ ... ]
> 
>> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>   					       ARRAY_SIZE(bus_range));
>>   }
>>   
>> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
>> -			      struct device_node *np)
>> +/*
>> + * Build a "ranges" property value that defines the mapping between
>> + * child and parent PCI address space for each of the given PCI
>> + * device's resources.
>> + *
>> + * Returns a dynamically allocated array of u32 devicetree cells, or
>> + * a null pointer if allocation fails. The cell array is built as a
>> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
>> + * byte order. It is suitable for use as the value of a PCI device
>> + * node "ranges" property passed to of_changeset_add_prop_u32_array().
>> + * The total number of cells in the array is returned in *count.
>> + *
>> + * Caller is responsible for ensuring the returned pointer gets freed.
>> + */
> 
> [Severity: Low]
> This comment names of_pci_prop_ranges (the function below) as a single
> structure, whereas the cell array is an array of struct
> of_pci_range_entry.

I'll reword the comment to talk about "of_pci_range_entry"
rather than "of_pci_prop_ranges".

> [ ... ]
> 
>> +	/* First count how many resources will get a range property */
>> +	res = pci_resource_n(pdev, first);
>> +	for (i = 0; i < num; i++, res++)
>> +		if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
>> +			resource_count++;
>>   
>> -	for (i = 0, j = 0; j < num; j++) {
>> -		if (!resource_size(&res[j]))
>> -			continue;
>> +	entries = kzalloc_objs(*entries, resource_count);
>> +	if (!entries)
>> +		return NULL;
>>   
>> -		if (of_pci_get_addr_flags(&res[j], &flags))
>> +	ep = entries;
>> +	res = pci_resource_n(pdev, first);
>> +	for (i = 0; i < num; i++, res++) {
>> +		u64 size = resource_size(res);
>> +
>> +		if (!size || of_pci_get_addr_flags(res, &flags))
>>   			continue;
> 
> [ ... ]
> 
>> +		ep++;
>> +	}
>> +	*count = resource_count * sizeof(*ep) / sizeof(u32);
> 
> [Severity: Medium]
> Can this two-pass scan overflow entries if a device's resources change
> between passes?

If the device's resources change between passes, I suppose
it could.

The suggested fix is simple though--just allocate an array of
the maximum number of entries (held in num, which is either
4 or 6) and only use the ones needed.  So that's what I'll do.

> During hotplug or sysfs rescan, pci_device_add() exposes
> resourceN_resize before pci_bus_add_device() calls
> of_pci_make_dev_node().  Since of_pci_build_prop_ranges() holds no
> resource lock, a concurrent CAP_SYS_ADMIN resize can mutate BARs:
> 
> CPU0                                CPU1
> pci_bus_add_device()                __resource_resize_store()
>    ...                                 pci_resize_resource()
>      of_pci_build_prop_ranges()          ...
>                                            reset_resource()
>        pass 1: skips zeroed BAR
>        kzalloc_objs(..., resource_count)
>                                            pci_dev_res_restore()
>        pass 2: ep++ past entries  <-- slab out-of-bounds write
> 
> If resource_count was 0 in pass 1, kzalloc_objs() returns ZERO_SIZE_PTR
> and pass 2 faults immediately.  In the opposite order, pass 2 populates
> fewer entries than resource_count, so *count emits trailing zeroed
> entries.
> 
> Allocating the fixed upper bound (num entries) in a single pass and
> computing *count from (ep - entries), as of_pci_prop_ranges() did
> before, avoids the race.
> 
> [ ... ]
> 
>> +static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
>> +			      struct device_node *np)
>> +{
>> +	u32 *value;
>> +	u32 count;
>>   
>> -	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", (u32 *)rp,
>> -					      i * sizeof(*rp) / sizeof(u32));
>> -	kfree(rp);
>> +	value = of_pci_build_prop_ranges(pdev, &count);
>> +	if (!value)
>> +		return -ENOMEM;
>>   
>> -	return ret;
>> +	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
>>   }
> 
> [Severity: High]
> Does this leak value?
> 
> of_changeset_add_prop_u32_array() copies the array into its own
> allocated buffer and does not take ownership of value, so the buffer
> returned by of_pci_build_prop_ranges() is leaked on every call to
> of_pci_prop_ranges().

Yes, this is a leak here.

There are (or will be) two callers of of_pci_build_prop_ranges().

The first is in this patch, and yes, this is a leak; previously
the allocated array of of_pci_range_entry structures was freed
after the call to of_changeset_add_prop_u32_array().

I will fix this spot so it does that, as before.

The second caller is of_pci_update_endpoint_node_ranges(),
introduced in the next patch.

There, the value returned from of_pci_build_prop_ranges() is
assigned to a property structure's value field, and then
the property is passed to of_update_property(), which
consumes the property (including whatever its name and
value point to).

So this second caller does *not* represent a leak.

So the fix is to *only* free the allocated value in
the spot pointed out by Sashiko, but to not do so
in of_pci_build_prop_ranges().

This is what I will do.

					-Alex
