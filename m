Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687910;
	b=aJfgieuxvIuR1QLSwA0j4MmSLkFTGB8wuh4y0HlDsxt6irI+zU5yYIXmhdtzD5dJurJk
	 lc9JTyQCkLCH7jFThrQkgq4dlymKY4ZTySkD//xmZgz8rIwP81Ci/kAIlwL8mMFq7ic4W
	 BmFvXdsD5YuowhCe28mc/EWi876rLqBN4uV0Vvi50LLTQDdoIVFIe3RU4OXs+HYWkLxRI
	 ql+rlPf779sZfPNQPwwae80asR+7Z8gJy2YgEUQv98fUKntg5tJgE6NX1UUlSSk1FW0RY
	 DYML8hvWKBAvoM4gOlrKQBWvpi5ud9uWpmndgrTp0VHgymcDVv1ZaQqQwHbMS8oer9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
	b=kpvHBcLyuDBPekUVd/mPv/iTdDjkfItly2JZhH38NNbz9p3UpRehPLgFyVi3rhzH5Poa
	 q3S6fiTVznZhpDQBBQFrM/PDMlbMKj68DPl/HcNeBoDXzqYcBu54r9ck1fZQA5p4Cme4I
	 76lHMy5H8qaGg7gc+agvdCGtieO3KVftWSQd3yzbAS/dnYIb+RbwUpivskAMfWiXtbx9h
	 dYZ8IIXx/GTq2QAtszVEexaMn94y1Dv0ILWG91WBqXz5vaZll90xrfv7v7MhE5l7wiLpM
	 Kbf5yoMQ9fTPAJTEbb73i9NVJXP3j9nKnQ0ElBtN+OmG0XbSx1Q+JDuHw77rczlRJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jYYUTFDn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D674606A332
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D674606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jYYUTFDn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so20927795e9.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797687908; x=1798292708; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
        b=jYYUTFDnv9Sxlfg1YEk62zeyjeWaGt4bwYkt37icfjLsll8KK5Y0V3BYVhziAp2zaD
         Ia5vlYLeXELuDP5+AW4i32i/K+Ve6Ad/dJIXgXs9Q0DbiRTlOc6bOIoE9V3nB6DDtDiv
         Hy4PqEzrQtnYz29mC/ySLyTr99BfSDoXHFSkYmvd0JgpkW7ZzniO/fuIIu+rc/F9zQha
         8QPcxbEu7WFrLrlVO/oYjB0edBgzw1huBmhKylZ725z8F11WiYiakfxJRkVjF/JpEmJA
         x1EfyB8idlwxA2Sxc7d3rBYEMMALCPsorr7TepwHq5lYVOzIbi2OIVnclwFRBx9Avt05
         pklg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687908; x=1798292708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
        b=JJuM/SHozdwaTyZDeraLn/Qon2KG8Hees0ZsPOMxvH+jFLOff/HlH3qJezHALOQXpw
         j3fPTCtj/Zyyr9bQUK8Lk3bH/3s17nUt2m4zCxM7tMy3IRIIVBu/b0fMZgNdC3HEehRL
         G/NQt8hnfQJX5S5ekjeSujv0VAk12hBcFZElbTahgVwu+TaGI9BQm8pFScbIsJDE4N7+
         e3yiE6/YcihEmHzv1amdQEVd3RYazXGgEKRzVEeecVbnhS/CiSSQqy6xBI3I0kx6myz7
         Tss64h4WYWFrEZC6EVu4Mat2X4hga1K/OwOfXXmI5gX5YvuWUNUTEfSOmwt7rAI5Bfs6
         ZO6Q==
X-Gm-Message-State: AB4q+uErfHAwMHVAEpB/qahsZx8hGoi2o8mla8NUXSLgUWd9MPsLW7Ld
	d8fwpw+ocSr4yp0sE5Nl1waHJ51nxhpG8u14f2DRZISoc/CpzpCoz5KuscNQPASC0ZpYOOS69kH
	j0+ge
X-Gm-Gg: AZFdTZelgs71b9pDPG7s3y7Obpm15zIt3xal3px6acizPivAqCKBIXXIZxB6JBpPpAt
	xeTpopK4S6wl0x75d38POXHr17MbMyBepOdPXFkpahsKBxMufNX22CIubAtcIepmc5i3BH+KWiB
	Wba/tyOM5/JR3QmeDNajuauIqV6s6hxWlVt/2e/nA7ste1hMmNXfcTGz0x72TEcSFKKV+fRLhT5
	jXghojNhbfB28BSyWmNSULJ9iyuWx+jcpXV1fEYYdTeONE8oINXCbtmyiSvGK3lXMFgS6+r+qGk
	UTWjkQ66FRwuIJLwx2iw1R8lwwH8dC7i4klo6pqikCyXdMZ1z7QN/T4oYQ480lK/uJ0iSIJRhia
	HawLC/cHO7mF8AhIK0aqyq7mcXKAsAdjnf9mPTo/nTbbD4uT7Xcv6VxvtAI+lUDryz5ScopFF4L
	CPYWBz9UqkrDBHjVBc0AAmc2fUQjdBF01QpLaXoW2TPOULxRClQOnXztgK3BaJ8UkfxxhbOCfsL
	PaaWSyk0inrtDgDC7jaVum9bCXrRH43ps0cu0UunhjMKpCmtFDtmb7PRrWimB+x7ftcg9TIDFB/
	lWkb+qLlci9GgJ5W1FloC9QgWonCLuJqEaoCcgeBuPSgkrwpBETrCA2RWg==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr29208075e9.31.1797687907875;
        Sat, 19 Dec 2026 05:45:07 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419a33sm3672266f8f.28.2026.12.19.05.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 05:45:07 -0800 (PST)
Message-ID: <e5a96f44-a016-4139-9902-ee4107ccf5a2@tuxon.dev>
Date: Sat, 19 Dec 2026 15:45:06 +0200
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
Subject: Re: [PATCH v5 03/16] dt-bindings: clock: at91: Allow referencing main
 rc oscillator in DT
To: sashiko-reviews@lists.linux.dev,
 "open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-4-ada@thorsis.com> <sashiko-outbox-254054@kernel.org>
 <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Alexander,

On 12/18/26 11:49, Alexander Dahl wrote:
> Hello Claudiu,
> 
> Am Mon, Dec 07, 2026 at 12:51:25PM +0000 schrieb sashiko-bot@kernel.org:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] dt-bindings: clock: at91: SAMA7G5_PMC_MAIN_RC reuses PMC_CPU
>>    clock ID 12
>> --
>>
>> commit 5446a5867e8ff2cc95472bbe66ba5a36dfef8b3d
>> Author: Alexander Dahl <ada@thorsis.com>
>>
>> dt-bindings: clock: at91: Allow referencing main rc oscillator in DT
>>
>> This commit adds DT binding clock IDs for the main RC oscillator on
>> SAM9X60, SAM9X7, SAMA7D65, and SAMA7G5.
>>
>> Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc04ee90e05@thorsis.com/T/#u
>>
>> [ ... ]
>>
>>> diff --git a/include/dt-bindings/clock/microchip,sama7g5-pmc.h b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> index 27668634b0a2b..d0cf7d521bf0a 100644
>>> --- a/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> +++ b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> @@ -18,6 +18,7 @@
>>>   #define SAMA7G5_PMC_AUDIOPMCPLL	9
>>>   #define SAMA7G5_PMC_AUDIOIOPLL	10
>>>   #define SAMA7G5_PMC_ETHPLL	11
>>> +#define SAMA7G5_PMC_MAIN_RC	12
>>>   #define SAMA7G5_PMC_MCK1	13
>>>   
>>>   #endif
>>
>> [Severity: Medium]
>> Does assigning ID 12 to SAMA7G5_PMC_MAIN_RC break DT ABI by reusing the
>> retired PMC_CPU clock ID?
>>
>> The commit message states PMC_CPU was never used in code, but commit
>> 91f3bf0d5315 ("clk: at91: sama7g5: register cpu clock") defined it as 12
>> and exported sama7g5_pmc->chws[PMC_CPU] (cpuck) in sama7g5.c until commit
>> facb87ad7560 ("clk: at91: sama7g5: remove prescaler part of master clock").
>>
>> Booting a new SAMA7G5 DTB referencing SAMA7G5_PMC_MAIN_RC on a v5.11-v5.15
>> kernel resolves index 12 to cpuck instead of failing, and an older DTB
>> referencing PMC_CPU on a new kernel resolves it to the 12 MHz main_rc_osc.
>>
>> Using an unused index such as 14 (and passing SAMA7G5_PMC_MAIN_RC + 1 to
>> pmc_data_allocate() in sama7g5_pmc_setup()) avoids reusing the retired ID.
> 
> Despite discussed otherwise on v4 of the series [1], apparently that
> value PMC_CPU = 12 was actually used in code, at least between v5.11
> and v5.15 of the kernel. 

Yes, I failed to remember that, sorry about it.

> If we re-use it now, we would break dt-ABI,
> but given we break it anyway with the new clock requirement later in
> the series, what should we do here now?  Use a save value here and
> document why 12 should be skipped, or re-use 12 because patch series
> breaks dt-ABI for sama7 anyways?
> 
> I'm not sure how much sama7g5 based devices using old kernels are out
> there at all?  According to [2] the chip series was released to the
> general public in May 2022, while kernel v5.16 not containing PMC_CPU
> anymore was already released in January 2022.

I'm OK with this break as long as the the DT maintainers have nothing against.

Thank you,
Claudiu


