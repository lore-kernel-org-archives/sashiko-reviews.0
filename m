Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313567;
	b=oI9+YgSD7J0labUg1qkz24fUKJUbjA1xUx2NUXFP8h0Vbaid1moq/pgWAxyfHTVh8Uyf
	 Ll1YXX9u749bmKsMoR1qiJ7WhRA5dDmMPW8LJ7GqDmJp9h4A/Vyuy1wQVMQWSn/giomYo
	 Uzt6J675OTJJV5VKMiujm1Ag0Com/2OiXTJSwN68OhsvWwFDBLO2Kx8uohfM5paUyaefG
	 XyK2qVUxCuIkR8WKbxfU4MUNlNxulrSxwIpIUTIClWVNUGXsCamvbSit/2ApfusySORr2
	 bEai42m48NC+WWgu4DCN2s3LRiTgQCXZimSykQ1wqRv1nLIvye+Vc/UTWRdWJd96m5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
	b=NqAuKJInqYnlTGTxgVUWSv5Phn4bNGqiNCmrIeeqMurxRQdwJnlenJBDMWjBVnlwucd6
	 BRnFa02dYFRaxcoJv55jA0HmDu7Ylfw8pxvl+NSui5tmU0ynDbIEg/+T6Pg1Y5I6Vjkyb
	 DcvS09SBGSA5ZxLar8RRqKpm5Fq51Q9I27M+F6U1Stb+1SWCup3SroOQ8S3fsz/wudtTT
	 Fgr7LBakX/j+9I0xinCYwi8k1Z3sqt51hFutIh4iFqsalkq/aN6S/gR0WAjxuKngWkts3
	 Gp1XFp40i1OS+8x4jvC09NavPpjBU4AkwfnZIrMyFlEBonlFI6rYAiXjqp7e3yqJ/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=D0zr6BaD;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D82606A681
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D82606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=D0zr6BaD
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-85a5455bd3cso107a34.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 07:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313565; x=1796918365; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
        b=D0zr6BaDaMDtsFaQ5bpCh65Sr99WHpAA2tv5BE/xgu0edDh/gm46gobBoXFWD+bcAW
         2/hrS2CfMLziCgfQjjqNLG5lmYNNDFDKhuRejEbMelXi9iMoeIclmnIGK5d/S2R+FLc2
         euhncswTbqpoNcA4HQ7V7FyxbDO0RBWMiOTBEVjOh1WpJQUXLiaOnWuUDR3r41N0yyh+
         IYlTKEhDTmFP8sC4pCPJjwyFa9WjUPNhcIejR2Wlxw0wLoz4CjaGTvtuhAqL7wLZ9oUm
         zjH7DcehNefbtm3KYl8VqHQDALaRiOYQkS9syvlSFvlnUym+ANgH9x5QFyVmuwTeG47I
         mXNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313565; x=1796918365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
        b=kOLYyUWwt2YwRrhLHrbCwOoWBCEAXW+40PzT4+S9MR1HH/IID1C/qeh3HP+8Ry82OT
         EYjP6rfIFSMdU8j9kJ8VB31QK16Wrotb5NaiWPSxGXSQ2EQPZgR6B86PT0NgoBymVpPc
         t4e+H2hXh3no58roNz45M1cP24d2YxwF44vIsren0LKYJBCvuDFdPMxFGVNyoItKuFTC
         6R27o9cd4w50xtXfhEMV1YQ835bNjKCc6a9CJuHMU4joKFb2Nlu6TuBLMq0f+Exu2co1
         gsMD7YomiLNWngzWWGCZVVzdQARfJDi/OBSmsKiDKeKvcIIej2Gf44rXnMKdOI7VZH2q
         J9WQ==
X-Gm-Message-State: APuU4Z+VNN7SBdLN4bwxcxm7mSKfcQ0mb5THJe3HmwaFSS9JL/Ud7Jrf
	Ki8pcqiMVucR5pjEKnHN4Pw2oyVbkJ+EU+5Vis2xS7tj9vnMUAGyd8DzrbCIzJ3BssQ=
X-Gm-Gg: AZFdTZfVUWEOLYGYF1xhRrTJdEinDF63fBMhAEDEi/1JX2hIxV2XQe2Lda0ecbFv5bw
	9DEzumAgLOgqeFSoYdRXJEmApjERzxyjrC4MoWf9RQRmoPkWrobVTOaCYkr0NmKFT5oLivMF4GV
	5S2tEakZsJfvQ249cB2RRFEBWTtdL2N7twuFiuDrxJ2qx7Px6YjzQJHEHxqPFCqxvxcF5QHE0YN
	YgpMgJAyTHj+zFQYvId/85O2Jx2PPcqh7EHDI23kEH/waRbVRSF5mrVaavDlxw9AJYuWEySvcQE
	lxQ7bjzR9ahHQeOkOvf4a2vW5jA/V+25+XQJoep6EejWVhxz/wp+/hVqEExvD21X8xiZd+qN45z
	X1654+myKi77ZOgI15um1JXvx4bvcQ5KIHMW4Y2sCRU2pi1LCt3fyWTDiB7ekKlJWsThLZmhnW2
	ku0nSRPzKK7iNSlqLJrROvdB3RZsJsD5shGWXTwFMetH27+DI8BruMcrwkzodeZ68jDbL/L47f2
	f+Ttt/IveZKbd79fLK8EX7We8hzR4f1gQ9lFTa9jkE4yIqCmj6k0x6P2wj6Tqnd9q6e6bwHi3m7
	j3elBfE5F3gAzuLzo4JgBUHrzbZZIuBCpdOg+tcLnEVpdT5TkedN
X-Received: by 2002:a05:6830:2b0d:b0:861:580a:e3d7 with SMTP id 46e09a7af769-86315948fd6mr50031282a34.14.1796313564861;
        Thu, 03 Dec 2026 07:59:24 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:24 -0800 (PST)
Message-ID: <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:24 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630455194.3767986.11607648073194181268.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:29 AM, Jerome Brunet wrote:
> On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
>> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
>>
>>> Thank you for your contribution! Sashiko AI review found 5 potential
>>> issues to consider:
>>> - [Medium] clk: tc9564: conflicting OF clock providers registered on
>>>     same DT node
>>> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
>>>     reset_dev_release()
>>> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
>>>     COMMON_CLK_TC9564
>>> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
>>>     multi-instance
>>> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
>>>     header
>>> --
>>
>> Summary of what's explained further below is that all of
>> these are legitimate issues that I will address in the
>> next version of the series.  The first one will take a
>> little more work to resolve.

Thanks for your review.  I acknowledge what I'm doing in the
next version (to be sent most likely today), below.

>> 					-Alex
>>
>>> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
>>> Author: Alex Elder <elder@kernel.org>
>>>
>>> clk: toshiba: introduce a TC9564 clock driver
>>>
>>> This commit adds a platform driver for the Toshiba TC9564 SoC clock
>>> controller and registers an auxiliary device for the SoC reset controller.
>>>
>>>
>>> [Severity: Medium]
>>> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
>>> auxiliary_device_init() and auxiliary_device_add(), which are only built
>>> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
>>> references when no other enabled driver selects AUXILIARY_BUS.
>>
>> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
>> for exactly this reason.
>>
>> I ran COMPILE_TEST builds on a bunch of architectures, but never
>> saw this problem.  It looks like this already gets enabled on all
>> the architectures that allow this to build (arm64, arm, riscv,
>> loongarch, arc, mips).
>>
>> Anyway, I will add this select statement for version 5.
>>
>>>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>>> [ ... ]
>>> [ ... ]
>>>
>>> [Severity: Low]
>>> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
>>> be unused leftovers from splitting out the reset driver, and
>>> clock->gate_data is only written in gate_clock_setup() and never read.
>>
>> Yes the lock and reset-controller include were detritus that
>> should have been removed when the reset driver was separated
>> into its own file.  I'll fix this.
>>
>> It's also true that there's no need to store the gate_data
>> pointer.  It gets cleaned up by devm_of_clk_release_provider()
>> and we don't need it once the provider is added.  I will drop
>> this field from this structure.
>>
>>> [ ... ]
>>>
>>> [ ... ]
>>> [ ... ]
>>>
>>> [Severity: Medium]
>>> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
>>>
>>> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
>>> and gate_clock_setup() registers three OF clock providers on the same
>>> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
>>> internal parents via clk_hw pointers and the DT binding only exports the
>>> gate clocks, the extra providers mark the DT node initialized and run
>>> of_clk_set_defaults() before the gate clocks exist.  Also, in
>>> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
>>> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
>>> instead of -EINVAL.
>>
>> OK this was something I obviously didn't understand.  I followed
>> the suggestion of setting up multiple hardware providers on the
>> same device, and now Jerome's "That would means have a 2 cells
>> controller" makes a little more sense to me.
>>
>> I'm going to have to look further into this and reconsider how
>> to implement these different types of clocks.
> 
> You've registered 3 providers here on a single node but all you
> can do in dt is <&clk N> and this will basically return a clock from the
> first provider that does not error out.

Sashiko pointed this problem out as well, and I proceeded to
address it.

> Even 2 cells is way too complex for the job as I previously pointed out.
> 1 cell is more that enough. If you don't want the provider to expose
> all the clocks, you are free do to so (though this is type
> of filtering is rarely correct in the long run)

The next version registers a single provider for all clocks.
That means there's just one clk_hw_onecell_data structure
with a hws[] array covering all clocks.

The provider only exposes the gate clocks, and a custom "get"
function passes back the clk_hw pointer found within a subset
of the hws[] array that's associated with a (public) gate
clock ID.


>>>> +
>>>
>>> [Severity: Low]
>>> Will hardcoding adev->id = 0 fail when a system has more than one TC9564
>>> instance?  A second instance registers the same
>>> "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
>>> auxiliary_device_add() with -EEXIST.
>>
>> I mistakenly thought that this would be unique, because
>> each TC9564 instance would have a distinct clock device.
>>
>> I'll add an IDA to assign a unique ID value for each
>> created reset device.
>>
>>> [Severity: Medium]
>>> Can freeing reset_aux right after auxiliary_device_uninit(adev) in
>>> devm_reset_setup() and reset_adev_remove() cause a use-after-free on
>>> adev->dev?
>>>
>>> Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
>>> device whose memory must be freed in its release callback.  If another
>>> reference to adev->dev is still held when auxiliary_device_uninit() calls
>>> put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
>>> kfree() frees reset_aux before reset_dev_release() runs.  Moving
>>> kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
>>> and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
>>
>> The adev pointer refers to a part of the reset_aux structure
>> (which also contains data not touched after the auxiliary driver
>> probes).  The lifetime of the reset_aux structure is therefore
>> the same as the lifetime of the auxiliary device.
>>
>> The auxiliary device structure won't be touched again once
>> its release callback has been called, so the device lifetime
>> ends after that.  That means the reset_aux lifetime should
>> end at that point as well.
>>
>> The comments above auxiliary_device_init() explain that
>> memory cleanup is expected to be handled in the release
>> callback.
>>
>> So this is a correct observation, and the fix will be:
>> - Do not call kfree(reset_aux) here.
>> - Do not call that kfree() in reset_adev_remove()
>> - Instead have reset_dev_release() call that kfree().
> 
> IDA or not, please use the helpers provided by the aux bus.

Yes, I now see devm_auxiliary_device_create() (created by
*you*) is there to use, so I'll use it.

Thanks again.

					-Alex


