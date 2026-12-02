Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200688;
	b=owWezzYcx3v1+jFRH8ErxWwb/B7o38CMh38HJJHN/bO8tQNVElYh2xpYc5bect2D2diX
	 XjMCEZVgBxX68jG+2tgxvDZiRfuqfTE6G7TA/1kVJgmL6/FRDxyn2dvLBpmdPwWdRCZBF
	 kCZAs7KmVfJqMQ/Rj9kZXFfGzFtRFMvB25WKe+Gu7yeahC+MZrP/PvQHOQydjFUnG7GT2
	 Yy3UFS3yNv1Mfjne9eNsgkcerc6XoxXalz6RZG8labvZjbsyBPvDrBLa3aHfNHVlAay2k
	 Y2cJScmwm/23SGP0C/22gCPqQJFXP59eIyfn/o+5vyGA4u9xK9uFXGj+9TKQVAboYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ADQU6WpLWYeVwbnAtRU7/0Lc7zMBSPSQpSlSDEoSvvg=;
	b=iD8qV5dtPdY79NYS3m5xjjyjzBxOQTZafxsjyC0ITvpufyQrXawHefEP2tdek8cfvWAG
	 Ev7GPpkSc/8/IUvtwtnmbX1AHD+PnCCFXLNrUDHxaoTt4MyZJNZaFd84TCxu9yDE5dDyE
	 HNrHG0LA4jM8UtClEFmkTgvXhD0h/5KIw9UkvbrmeqyCb8DNInT3BBGZYtZU0ETlTf0J5
	 ANlbP6RJl/QzsfW5NcVt52UQ9NarmuSI8qiYndpkHCWWsjnbgrD9HI+7ZesMn0zdzgehv
	 wX134joo/3DSvwb0ETA3d0LmW7XiWFuVbbwnuDobUPhjf/pWGr863iSVbsnih1T01YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t3gH2e/S";
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B5B606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 08:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3gH2e/S
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so6344299a91.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200687; x=1796805487; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADQU6WpLWYeVwbnAtRU7/0Lc7zMBSPSQpSlSDEoSvvg=;
        b=t3gH2e/SexDfxLh6Vxn37vRc6evXYMDNWuq4E4F6t98ZOsVYPoPPNrGYz+txWHPkRt
         9o0Q+wM22hlL0/iwatczHbBjm0fyDHxAUCLk7oApu7dxLjtKL5we9QQyq7AKCFMF5ilN
         j6Dnj43lZmcOkq1FLxtO5p1VU9UDzPPxZwfad4nlVCOVUg7/SeW5DwqMJZxprnzTjvuy
         HnmxbK4xCPrIHr8LepXUoJyKHs8CYhra0Q1VAS88rqYaBTSZYRUv4lHXrjX9agOmJhgx
         Cl68wuhgziQTAlk2IzTNEoXQPcEu/WK3iti3MSPSwCeBmaWdrHXvqPZ3SijNvdEUsXcS
         ojVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200687; x=1796805487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADQU6WpLWYeVwbnAtRU7/0Lc7zMBSPSQpSlSDEoSvvg=;
        b=AND3Nm19WzYVyfgWzQAJi3ZymDbfTShgFW3ukM0uiIovoDZoCf4qLwhwM9z8+QsaYd
         7mWbl9iojAKd/+fKP5z+5eve66kMMteqFJ287Y+FYh2Zcr5Eq1fxIc2od0rG9kTthwWJ
         l8P7Y9NuBURGmNxROCRfw2Gsk+tGo8fmLxOJOHep+eStiIUPXPoIBD0Gy9HZwJndzTAL
         sh5zDvqmC30qlixQl09lozaN84gv6RelbCYO0c8ZH18nRU8PnUsWV+UIdvYFcTYW7grh
         D9A1pQuPzpzv6DlEc/yXx9WQb3CMMVaqsIn3qxgQBW6robF1C0e6AiPXtTt8RD/ULw/g
         GmxQ==
X-Gm-Message-State: APuU4Z93i+DnnoL/Gi0oKaMV6LdNbLDc8ohIf8zVQV0luyaAFrfPrwci
	fY2uEyicukcozPecgfsMjUbWsFYGf0d3V4zSawwxmjSVAPkMuPPJdzg0yVK6SZq/bTLGLw==
X-Gm-Gg: AZFdTZdeoIhYwOWeLPuOZ7l89VGcSLE2QBNllB907LKXYj0dqSG9Bovhs69ooOLcYJq
	CV6dEJbmSrh9A8Ctcl8WRMDG2cTYzQ9r69ZJhvMj8rSEejPc7cK4ASEh5gBFS0xTvV86m/QjN8w
	pO6DLsXuELIDgKAZ6EcHUpoMNHpS0m9B6v5RhCZyi3I0jk3HQRayv4Q+sn/CbZ+yGqoiYen5RU6
	IgCZUfCmMpDd3WLKjUh/goimAaPl/yq8wVs6eTmnccBl+5E/MyCEJTQu6fjFYmfngCOEwPXNavZ
	VkKLjeedQNHQdcJBEpOXDbOedsvpc7GydlKL4W/ujMCH7jU+pzqjkd7MLyp7cD9JXN2JAj0VXzQ
	LA+aZBoLtsK9kby7oZpRwIGpFUgfdo1BO9D87gnMD1Sc4iMI+pFd9i12bz9VdCcDLLqNGcxKvDb
	5knUoNEx8J3vDMKBWFsrirmc/A9p61MeqJzVwjQN/5uUf80ZTON5fLbF8lo3H6Gv+tlHa7KzOlR
	olf10fz+meERaECR9x6M84fyCKalQdWw0/lzfppeJo/awIF8Kkz6w+tHhbJDSscMsTBlLJL4uSr
	bknw3inA25VN5z4uHWvjf51+AtEyznyW30FS
X-Received: by 2002:a17:90b:1d03:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b41c9bacc7mr42272844a91.65.1796200687104;
        Wed, 02 Dec 2026 00:38:07 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm18196763a91.14.2026.12.02.00.37.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:38:06 -0800 (PST)
Message-ID: <1231c02c-a771-4e8d-a3f2-43d100baadda@gmail.com>
Date: Wed, 2 Dec 2026 16:37:54 +0800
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
Subject: Re: [PATCH v10 0/8] kdump: reduce vmcore size and capture time
To: sashiko-reviews@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, kexec@lists.infradead.org
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <sashiko-outbox-238580@kernel.org>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <sashiko-outbox-238580@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/28/26 17:15, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 8-patch series:
> 
> - Patches 1-6 and 8: no issues found.
> - Patch 7 ("of: reserved_mem: mark /reserved-memory entries with..."): 2
>   potential issues (1 High, 1 Medium)
> 
> A detailed review has been sent as a separate reply to patch 7.

I've replied to Sashiko's findings in the patch 7 email thread.

I'll send next version in a few days.

Thanks,
Wandun

> 

