Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456005;
	b=1uzlIsEbdYlsxwsax7Ge7wBOXWIKEw0bxEkcIKDEvAlRIr1cA0pxkX5uMa3EdvDy/cvY
	 /VAIvygcgylVTtGPIgc+1BaCyfcoXuriGSltk1S6a66JGqEomhPaB7ZLeSHvJ3RWMwYAV
	 6YRm8AQ36nGQybdgL9tjubFSPRelBo+8Z8pf0XbGaqQ7TLkDKsWHjb7w8VmFtdHVTdQlZ
	 Hxb0b0IeBRRQAz2lf39qJnvvKVS4wEG90t6mUecxWkev/2zFUQFhcQnbry8R9h7xokkj2
	 8cGEz96p3ieyf3FxsiMfkvugfYk4nctXcTpjtKqRyjRewjhOQw4MrrVU8BNFjY1t5qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GU44Pv5UuM/z8/d1LTyejf3Gk4Zyr/P96XrH0mIM9Mg=;
	b=rjJQ8mgqKequCDY4QpJNibvWo53nhkZePtbt6Ihlp6rfn1Z/IKL1fCaM0tDUDog10Y1h
	 6dHiWS1D/bSGfVK94tXKU0uXEJZuLqjJ33YHJc7ttjKTb5k9w3MbyNHiJrJM3utQ8QPO/
	 b7K6We9473G38n3CGqA2rJ8LvKZawR/qz4OmzPTBvTfof6kcvw74x7ueTRYdgLg2McXUw
	 cXZr/7/hopqs1gVgwdOerZT5sqRxo9a9r5lTU3s8zjbukAuJqCk/viu9uVOpYEUpm2cwH
	 yKLeIfAiHKIpBf80ga1afqF5FHfYob/zzNESdKB7RXdUeCxchJWAUnuNaOZ1uQbXqtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0Znc2qxC;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7992B606A33F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 21:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7992B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0Znc2qxC
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-865799869e1so1731613a34.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 13:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797456000; x=1798060800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GU44Pv5UuM/z8/d1LTyejf3Gk4Zyr/P96XrH0mIM9Mg=;
        b=0Znc2qxCnwO2wXWdm7thclcufic67ccfqI4G1RCRkrC2kIM7wHeFxQx/B6j0oC/M71
         FTU0KENvbqvP/higC+5yQLWaMVEX7oOU1R1x5c4T6j2x9iteoSLGUs2gMbT4Mkeq87J9
         rZvePfMEek+IL9MjDem68mhiR+PxTKG6S5PqKJ5Vc6JmiRiqWHIHzhVBhSlZwrCxcL4E
         eM3V2h/8TB/74B66bBHnRw4TNuMaBsO5DCTqNK20iGyicMoWcCy7OHZ/sNayjh3/igL7
         WD2Evb9qkI2yKU7FAsG81yrvhXOL/Q1CXQk7guvzLMmV+oCSeAnq+tvtwItjaKs+8yrY
         qZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456000; x=1798060800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GU44Pv5UuM/z8/d1LTyejf3Gk4Zyr/P96XrH0mIM9Mg=;
        b=szjkhFv7f1q6dVVa+EaQUgM2iaoSRvFlvWvi6X7si1x8Y7k5zjaJQx7aVV/0FTrytq
         Hw6hFMdHdkOzwamGKYKGMCRzWhpdAGK5tL25f3rmZz3pjaA9R8wzqgCEWwNHEsQmpvOK
         VZkUaGgkbMHlbASUfRXf6IaRtRXSAOa75vGG/pKXr3BLBDtAM9qiMRxfb9NWkaq9EM3i
         FUhdVmFEvY31nn66Vq5mFqlKXe2S5owYZT11Dxp14k01tKe6uHPuq9boEyDgFVAuusBa
         2A/FIH7lqkZF/4LVEe9NFQj3PEKs4a3rR83hkr5y5MZC8uaC/v2+Di8/91nj8be11DGE
         +qYQ==
X-Gm-Message-State: AB4q+uE45psEtoi4qoAmFV9E759qXGzA3wxVfjDVwKYmTWUhTYOiw5KG
	TzVK2LlV94ZAk504WI/tdfSO4xzknZ8ebYoLlKWNY03AoEyVd3oyilSGbmkEQtFO3C8FfRpl1mT
	UIp9XVnY=
X-Gm-Gg: AZFdTZfZukFeo+Q1D3CoOlSAdgwnZwiEUb9WtUso0Ci50nmG9QSpPBbQ1tmgwnuU5n6
	GWMJUzKiBzwBaW8xpiM2RNYtjrj4Eb3m3IH7T3zl3mG30+/K+DG1nEQHLxN8FZOxbB1QgfaiVs6
	rWh2m2dklgwYNpyqXamcPAHD0rWK4OJIR8EdjZ4a5FkNwmhMZKh0zpuhV8Q2e/KEYtyshaVWX7c
	NX9ssYpC1goeV2pPq/xfQ3SyKt619cO8MvRfjtBy73U6IIPSwycfln1gZ30uAAN+REk69ayIQ8M
	cNFyLYvckqMkijPoPqFp1f4kIOozX74ROYGN6obFuumNeLr/11bGhBBqy+p8B0z4VAC2+YY/gPp
	g9aBkeI8OppukUpFmM8sgZ0gw5GWvNHE0ouvhxztPfmnCYCSuxbfy4Q8SzZaxvYttD1yXNui/N7
	Ekt1O+gujBpzH0M9XIIyseORzakkc8FIs/K5UPIOp6hdK/mlWsMJWlTY2i8V+sFLT2Vtxxte6hn
	zknq/hYNTUJ4xzBZeMuovMvCUcPbVFEjIiTkufyUmVVIerj4eIkMiYy+VR2EmAPcn9/cGkQteWO
	ALqqxm3oPpMfJOgFSCowYrZyZ1VH7iczb4Z+qthov2uxBg5GKzNZMw==
X-Received: by 2002:a05:6830:3916:b0:864:4c58:7c97 with SMTP id 46e09a7af769-8661c7f34e2mr3038583a34.0.1797456000400;
        Wed, 16 Dec 2026 13:20:00 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm6807309a34.11.2026.12.16.13.19.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 13:20:00 -0800 (PST)
Message-ID: <08675199-6bd7-466d-9671-3664fac5b018@riscstar.com>
Date: Wed, 16 Dec 2026 15:19:59 -0600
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
Subject: Re: [PATCH v6 2/2] PCI: of: update PCI function ranges dynamically
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261216205544.2437831-1-elder@riscstar.com>
 <20261216205544.2437831-3-elder@riscstar.com>
 <sashiko-outbox-273897@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-273897@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 3:09 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] PCI: of: commit message contradicts unconditional ranges
>    overwrite
> - [Medium] PCI: of: zero usable BARs installs empty 1:1 ranges property
> - [Medium] PCI: of: of_update_property() leaks deadprops and breaks
>    node/overlay teardown

Summary on this is that I'd prefer respond to all three
of these reports, but not until *after* this series
is accepted.

The first is a minor update to a patch header (and could be fixed
by the maintainer).  The second is a scenario I do not expect to
occur, and the third is likely to not matter.

> --
> 
> commit e2a1185fc03225ae76c6bfde36d502530f6b1091
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: update PCI function ranges dynamically
> 
> This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
> pre-existing devicetree node and a "pci-ep-bus" child gets its ranges
> property dynamically populated from the assigned BAR resources.
> 
>> The exception is that if a PCI function's ranges property already
>> specifies a value (i.e., it's not just "ranges;"), that value
>> is preserved rather than being updated.
> 
> [Severity: Medium]
> Does this paragraph still match the code?
> 
> of_pci_make_dev_node() does not check whether ranges already has a value
> and unconditionally calls of_pci_update_endpoint_node_ranges(),
> overwriting any existing ranges property.  The leftover "Otherwise" in the
> comment above that call has the same mismatch.

I agree, this paragraph no longer matches the code and it should
be removed.

> 
>> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
>> index 03181e472f77b..48d2d249af8c9 100644
>> --- a/drivers/pci/of.c
>> +++ b/drivers/pci/of.c
> 
> [ ... ]
> 
>> @@ -742,20 +745,100 @@ void of_pci_remove_node(struct pci_dev *pdev)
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
>> +
>> +	prop = kzalloc_obj(*prop);
>> +	if (!prop)
>> +		return false;
>> +
>> +	value = of_pci_build_prop_ranges(pdev, &size);
>> +	if (!value)
>> +		goto err_free_prop;
>> +
>> +	prop->name = kstrdup("ranges", GFP_KERNEL);
>> +	if (!prop->name)
>> +		goto err_free_value;
>> +	prop->length = size * sizeof(u32);
>> +	prop->value = value;
> 
> [Severity: Medium]
> What happens here if the endpoint has no usable BARs (for example, when
> BAR assignment fails and clears res->flags)?

I honestly did not expect to reach this point if the
endpoint has no usable BARs.

> of_pci_build_prop_ranges() still returns a non-NULL 192-byte buffer with
> *count set to 0, so this installs a zero-length ranges property.
> of_translate_one() treats empty ranges as a 1:1 identity mapping, silently
> producing bogus addresses for a pci-ep-bus child.
> 
> Checking for !size and jumping to err_free_value would avoid both the
> empty property and the unused allocation.

This is a simple and reasonable workaround for this
possibility.

>> +
>> +	/* The property value needs to be in big-endian byte order */
>> +	while (size--)
>> +		cpu_to_be32s(value++);
>> +
>> +	/* of_update_property() consumes the allocated property */
>> +	of_update_property(np, prop);
> 
> [Severity: Medium]
> Does calling of_update_property() directly leak the previous ranges
> property on PCI remove/rescan cycles?
> 
> of_pci_remove_node() returns early for static devicetree nodes without
> OF_DYNAMIC, leaving stale BAR ranges attached.  On each re-enumeration,
> __of_update_property() moves the prior ranges property onto np->deadprops,
> where it is never freed since of_node_release() skips static nodes.
> 
> If the pre-existing node came from a devicetree overlay, replacing ranges
> outside the overlay's changeset also breaks of_overlay_remove() (returning
> -ENODEV in __of_remove_property() if the overlay added ranges, or
> triggering unexpected-property errors in of_node_release()).

I do not expect this situation to occur on our target
RB3gen2 system.

I have prototyped wrapping the update to the devicetree
property in an overlay changeset.  I am prepared to send
that for review at some point soon, but it intrudes on
the current series quite a bit, and I didn't want to
introduce it yet.

					-Alex
