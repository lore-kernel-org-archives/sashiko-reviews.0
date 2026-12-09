Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827993;
	b=S4PpgQaNhjJv/vhYsJwf8pDNXbNOpYVmaFaFes9WqQyRHn6N4fFYdU40qFuZMjMnc2zJ
	 qtfnhHhXruJjD6UJt9VCDNHROeVK1kyXQJIA4EH+3ZO/aEgE7shPwmK2p5pNvNDs18BCJ
	 4EhIPwXgRse6C4pp1j5b0sjg5HtkHp6BIX8dw68diABfM3rBGrTWgi+MDLcO0sQ2T7czP
	 NQghBe2n4MS0j/+H0wqcgsq3cKYyOpiZvvX+HNS6pf4mEDhqxyfuANSibZ2nfEt7cforP
	 rU1ilelctE1QSmAdTecJ4n+4xpFfNxXCaUldGKZiOZtSju8MFeLQ6zrRjz7xsy2ssgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
	b=jZgzqzBodYxKOL3vGshqeMozJmAVjg/8X6VO6k9KlqJXWhOvO6G2lBvouBIyfWPgM4wL
	 SyZ5hBjSfXXjscx2SSBvPRxMAYQZ2OuJKij1Ja8PkDzQtkkwb9SrqB30YijzVvvCP1aLz
	 BCcZEyCCliFoBYR0pHRbgRLJ8F6ShtLqYuWdmfcWWFXkUmcCjvB6CjUWSxt+pIYQwZbN/
	 RMr6hGcZQl00r7LsGbyXCD6xBPUaeBFrTdHJ2RtFMiClrGN9ccMlCDeSZtaKRy3kBBuuA
	 R1sruPJbAvc58YGsB8GmCx7In8OjuW4GT+4PVwSehtIVCznJMIRkHfrirdssmQ3yyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hy8o2z00;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD1E60A5BC7
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD1E60A5BC7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hy8o2z00
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1117274a34.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796827991; x=1797432791; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
        b=hy8o2z005D5UV7Uhk2QsihdJYzdrx7xO0a0CBVBgMLzRnblQfhcdMjO47QtLe1Pkp/
         gm9sp2pgRmGxR3UREAzVClEp2abb5G7g+gO/F1eSUPhQH4yTHKi0IUYZw9p+RlO4LC77
         Qw1hp7uID6lh1dWtRXqltbnTpUrhecJ/c7v0JJC/BjQK0AeS+WiIKFgOi5VdaoifRCGA
         wewBrT34ePIxcYlXDed72Tr2I0cQzpSfhSDrgQdO/JMlH1QaaCcXoQ4/1Jao55/E8Snp
         sEWhpZJNeMBn98uRewx7kLxwpWg/eOBCanvFFnf0TLdrPcZN4NdcevXwZoM2tnNs6jdb
         yu5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827991; x=1797432791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
        b=YIwtbyyckevsdryLQyJ9WvNkmHuG01pSpMe1z2XvoK1hijTVjbaY/WOREqr9VFrqQZ
         9jsWfSWPfLaIK2an1viNKGFyDrKMou6I9h9v1392iIuscIkHJgrLmFJ3Db0Uz7rWMd8z
         K9VEG6cqsP5JyXf6QXM/agRVrOcihoV98/GrwsoBkuBFFinOn/sFCclwcMzArmQ0ss+e
         +xr7uVBZpmCzJYyOCjwzGyiLSDLIb3T1kIKbKOJy+HLu8929dKj+C/aob8qJzzwe3pgx
         g097jBF49wpeiN1fo68KSscL/uAKdWg3bvQFrkMS5MFqe6RE+cwY7ktlVqC2aiFl+OEt
         1dHw==
X-Gm-Message-State: APuU4Z/YTcuBSjgyvv3S7cSUGJt2b8jAanjTdzNUENmSJnnvKSFUQE1A
	v7Oke7ETU4mMyMQtIievTC1yH8vcr+mApYz9JiYrsDm3aKaFcdfiJlfcd2v9oJBhmEAVDtTfbSy
	g1um/n9E=
X-Gm-Gg: AZFdTZf1mhbGi1kSz/FRKXkiwXMymLUeJU1y4gg+/VjKZiy+kfsM3JIAwecFK6i9zyU
	KAGNslTsaQzXhJA9GQjVFvZhG25jcPCAPCCuv74MJT7YTIQbvyloQi4rc75CyvY6ZUI6cRxdtAh
	bokjwIy2pfrpza5WJOByChNuovXaRu/w5ETpjH2xZb+/l03NpQJjBYJpi57iUsNoOy13oxPxoea
	1ETG7k3DgStVlLImo+yWZzkaPamyjmwqDnG/jcsoiJW7w6Ud/Z6RavLbi9mUGkafgSnFpDK3Tp8
	pqDYTtmE27wXj7frtR6AkSem0YEJ9KlLoBawlTlsRGf3eD3nHA7J6ZMDd1w8S8qCrGYtz423GlD
	lTW8lyl1mq2mq1PP5wCoRL82RL0j3OAU/1BL7f1FEu0S42KY8pMrP198l6Xl0FIBa12eEFEwm6F
	Ik0rZy+/PB6et4BfwzY4MMVI/U0qdxyWES2jVirIevn3eaeeYwzIq7HkCr66UR4nlaCiHeeDcJ1
	NWxoHhRYRtJI74n6fEyZLTULd5TOghrEU4/ku4iADzP/0jb35uDuPHwhmHMATUZtujPU4Abfucz
	uPYRQhdmdTk81ESHf8HhDIEzGnid5GU=
X-Received: by 2002:a05:6830:268c:b0:863:eee3:be63 with SMTP id 46e09a7af769-8643c4d79famr2176055a34.10.1796827991378;
        Wed, 09 Dec 2026 06:53:11 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2454330a34.22.2026.12.09.06.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:11 -0800 (PST)
Message-ID: <667d5aba-c188-4876-9f7d-95da15358740@riscstar.com>
Date: Wed, 9 Dec 2026 08:53:09 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
 <sashiko-outbox-258919@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258919@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 8:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: tc9564: direct int-to-void* casts break 64-bit
>    CONFIG_WERROR builds

I should not have missed this warning.  It's an easy fix but I
will now wait until (at least) tomorrow to send yet another version
of this series...

> --
> 
> commit 1791ab0097713faa3f93e7199f93dca72890262b
> Author: Alex Elder <elder@kernel.org>
> 
> clk: toshiba: introduce a TC9564 clock driver
> 
> This commit adds a platform clock driver for the Toshiba TC9564 SoC that
> registers its PLL, fixed-rate, and gate clocks and creates an auxiliary
> device for the embedded reset controller.
> 
>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 0000000000000..b3e5e0f2f1014
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
> 
> [ ... ]
> 
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
>> +
>> +	ida_free(&reset_ids, id);
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int ret;
>> +	int id;
>> +
>> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
>> +
>> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> 
> [Severity: Medium]
> Will these direct casts between 32-bit integers and void * break 64-bit
> builds with CONFIG_WERROR enabled?
> 
> On 64-bit targets, casting int id to void * and void *data back to
> unsigned int triggers -Wint-to-pointer-cast and -Wpointer-to-int-cast
> (and the Clang equivalents), failing the build under CONFIG_WERROR=y.
> Casting through uintptr_t or unsigned long avoids these warnings.

I can't really believe it, but yes, this did warn in my build and
I managed to miss it.  I will wait for a day before fix this.

The fix will be:

Assigning the ID from data in reset_adev_id_free():
         unsigned int id = (unsigned int)(uintptr_t)data;

Passing the ID to the cleanup function in tc9564_reset_auxdev_create():
	void *data;

         data = (void *)(uintptr_t)id;
         ret = devm_add_action_or_reset(dev, reset_adev_id_free, data);

					-Alex
