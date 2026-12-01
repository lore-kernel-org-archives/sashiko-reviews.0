Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160521;
	b=rx+mLp64qHwwvk8vJlZ0DUJTRbUzlvcKfB+912c9fPBZXl7cflETUhBn9SyMpwQy7uIB
	 1MJFTOSmmKLgJEjusyv06HCj3RfdKP+AjPCE2N6jZo9TBGcBzbcy9yKla3BJ/+giz+QQV
	 voW+NhlHqjKe0fxMEiYxzLZwN+O97Nhfy+StWxnlt9xVRPMIaeaiwQxyReknSSVnExaSw
	 Sn5sst77a7KidryL2j93jiwIitELMEO9nvif0JFeYWHdrNXIG7wBoWZ2b2lXhJcj+Gh3L
	 SdErxQPISsFS/ZH4ktIWdqGZLRh2ZgbwZyskn1ybfPnNn8rM0KntHLkjWrw7soymHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160521;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=6y3whUhHWKQnbIbN6aVEzVnNOLyDkEBPHZCIbIyL7jw=;
	b=dPy5ySi913uu179cRty8KIWyu39xI97ihIksLiJvAqk35S6IhorcUveg7Zssqd87owqx
	 IUVLHD6twrlCHqbYXTm517sL74J3Ufslby7XuJ30/DQ7FQD/CbQzNKsfpM0kp53ChB5+V
	 3P6DWguG/MMAzM39ajftodmDljIfnlpkf7JIawiD18CCPnNYE/dmtMP38OXCMOEUIikD6
	 NLk4XxxnNY/ASqGC0x6huaTryj7z0nFYDxqLtUaR67c9cw6vHPQk8DDYGzF6TiU+rlLmR
	 /dK+lJWEziPUmHbq+pMctr93VsXjO9JWJmccveqMK+YQeZdfi5Sz0JN6qu4XwTsbnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cB1QWW7n;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCCC606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 21:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cB1QWW7n
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cded3aee68bso2433069a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 13:28:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160520; x=1796765320;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6y3whUhHWKQnbIbN6aVEzVnNOLyDkEBPHZCIbIyL7jw=;
        b=cEfQZjxb5Vnow3NniunvOv8+SUfF8vihTij9pF6uayaY4LZs0sOuNSId6VwdSC6R3M
         y568oOiz0X6up2uBCBnn/jsXRf+7BfAsGX+Qe0tgcmd4DOAtqFJb4YzXvMWzBpHdFPQV
         KAS1Zdo+522I1a4xajKY50s8RkWb8c2fRrGkKCgxhbbrZsEOof2gUie2ut7Xb2M0nq22
         ws1U6EuX2+jmDmsNyczfeLy9zrmQ7AI1plj94qeDk8unzcNwH9/DOFzgd0MnAWxdVNeG
         e0pUG9+ew6IbnTl1loyKbU53mWZz8KopSaAW8CCjVf+RsVj8s8xyXxzkrFS1rnNX1mOR
         zklg==
X-Gm-Message-State: APuU4Z8UVk3k9PygSj0Ig6AL/eY6ELOwf2oNwoI4spr+RvR7ZzwGf9KV
	jw451afOyuN9cnVMjNbrXfHycERgsiCWvMHC4rufkygA8MmMsDkglLdfvke95ShCMlwx+FvnLg5
	kRz8zLTtPcgkQ6xyaylEVNUPtf2OrQCCKHlcTg1CkNKuZYvuZCjiahUnuaVJWdTzn6tfDK/T9hC
	ZpScJl4rC5pOAUmzl56k2AEb6WJIcFWj181icn02TNGlHXEZIUsx0misro5I2JnAhgGQtn5tE+Z
	hII4/hP11ImHh4djwDufAxYo6X0
X-Gm-Gg: AZFdTZfeauGNfmkD/GUXjYPQJuagGHaKl/tZl5M8rhSr5XFOvCVX7HHle974CM31UHN
	hnEgersJcycUsRhN2MvU1dwfzCyYqGF49V+/pgQPIghcZfhpDfbiQtwicioIWkaWA9fq/G0s8r2
	ohUW5HST9wkn3rgY68cMYMNnrrqyL5ijIxGZRkv4ldC00DUMdHOSqY9MjneAIbuH44fO7XdvMGx
	eWYxEj7m9zNRJI+pAjE1yVAhSXO6zOs+3p38qGxzTG+K5TxqhPFzF9eAQJ9Ey43i11V6GQ2BS69
	sEQMRpb9Sr/Q4pb/304WawCcbZZd6QF4WbeZ7PwVqBGNhX/JKDVwRDpEHFk7LXnGYlUBHmOTeIs
	4qVTnIPZUW9LiYWE5acl9iSWvF1rZ+YK6ETdmjMdSqBrNdvypW+OpGSJGx+RDUvZzuJfSxvTffA
	rmTlQRlcj/exsZaF/IqT425bEnCHcv8JZGj8u8vqkf7to=
X-Received: by 2002:a17:90b:4483:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b41c7bc7ccmr24676407a91.2.1796160520024;
        Tue, 01 Dec 2026 13:28:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffc5026sm8682235a91.3.2026.12.01.13.28.39
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:28:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ca6405c20so219214551cf.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 13:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796160519; x=1796765319; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6y3whUhHWKQnbIbN6aVEzVnNOLyDkEBPHZCIbIyL7jw=;
        b=cB1QWW7nUZPSi9flUa+bUrwB1AEss6rt0C89MTY0Guzq1C1lXV12bFshkti2689hXQ
         KUf3f/yYAyn4CDVP+MnymTdUB4wCwF/GH6PIH065+drCY4r6cIrgS+hYDtoqf7v9uxYL
         L2csQRBpdLnRQ9qGRKKxBBBof4SHtMu7YR05w=
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr710497441cf.22.1796160518742;
        Tue, 01 Dec 2026 13:28:38 -0800 (PST)
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr710497061cf.22.1796160518258;
        Tue, 01 Dec 2026 13:28:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347966desm329767466d6.3.2026.12.01.13.28.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:28:37 -0800 (PST)
Message-ID: <372a7f3f-d0f8-470c-b7f4-84dd183369d7@broadcom.com>
Date: Tue, 1 Dec 2026 13:28:36 -0800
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
Subject: Re: [PATCH] PCI: Add hotplug bridge quirk for PLX PEX 8616/8617
To: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
References: <20261201204844.477863-1-florian.fainelli@broadcom.com>
 <sashiko-outbox-244257@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <sashiko-outbox-244257@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/1/26 12:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: quirk_plx_hotplug_downstream() forces hotplug on all PEX
>    8616/8617 ports
> --
> 
> commit 612fc82a4bcb6bed7fd13ad74e78819a0bf1c86c
> Author: Samyon Furman <samyon.furman@broadcom.com>
> 
> PCI: Add hotplug bridge quirk for PLX PEX 8616/8617
> 
> This commit adds a header fixup that marks downstream ports of PLX PEX 8616
> and PEX 8617 PCIe switches as hotplug bridges.
> 
>> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
>> index fff85df3c301c..c1ca094d6d6cf 100644
>> --- a/drivers/pci/quirks.c
>> +++ b/drivers/pci/quirks.c
>> @@ -3307,6 +3307,19 @@ static void quirk_hotplug_bridge(struct pci_dev *dev)
>>   }
>>   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_HINT, 0x0020, quirk_hotplug_bridge);
>>   
>> +/*
>> + * Treat the PLX PEX 8616/8617 downstream ports as hotplug bridges so that
>> + * resources are reserved for devices hot-added behind them. The size of the
>> + * reservation can be set with pci=hpmemsize=nnM and pci=hpiosize=nn.
>> + */
>> +static void quirk_plx_hotplug_downstream(struct pci_dev *dev)
>> +{
>> +	if (pci_pcie_type(dev) == PCI_EXP_TYPE_DOWNSTREAM)
>> +		quirk_hotplug_bridge(dev);
>> +}
>> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_PLX, 0x8616, quirk_plx_hotplug_downstream);
>> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_PLX, 0x8617, quirk_plx_hotplug_downstream);
> 
> [Severity: Medium]
> Should quirk_plx_hotplug_downstream() really force is_hotplug_bridge = 1 on
> every downstream port of every PLX PEX 8616 and PEX 8617 switch?
> 
> Unlike the HINT HB6 conventional PCI-to-PCI bridge, the PEX 8616 and 8617
> are general-purpose PCIe switches where hotplug capability is a per-port
> board property normally advertised via PCI_EXP_SLTCAP_HPC (configured in
> switch EEPROM, strapping or firmware) and detected by
> set_pcie_hotplug_bridge().
> 
> Even when no pci=hp* command-line options are passed, marking every
> downstream port with is_hotplug_bridge = 1 causes __pci_bus_size_bridges()
> to reserve the default hotplug I/O (256B, rounded to a 4KB window), MMIO
> (2MB) and prefetchable MMIO (2MB) windows on all ports, including unused
> ports and ports wired to fixed endpoints.  Because is_pciehp remains 0,
> pci_bridge_d3_possible() also disables D3 power management on all PEX
> 8616/8617 downstream ports across all platforms.
> 

I simplified the patch a tad too much, let me go back to the original 
bug ticket items to ensure what is submitted matches what the issue was.

pw-bot: cr
-- 
Florian
