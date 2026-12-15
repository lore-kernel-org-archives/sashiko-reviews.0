Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344235;
	b=Yv5b71ttVyPNwoDGQ7opsncWqn4QbAN6NbMSKYsAC6zRxI4D9wUnb9y6MBWvCpqPPl69
	 e97ohgcWp55Z5XLjQf7Kpm2D5kY+sZUuXH8fU+XWtrDi2jDjcDax+CaTdM/GDXwJBRX+i
	 Zqz2dvIM92fb/jcAz9oyl40+UjgkENpzAjxL2gmWcXfdm6PLUfFSL/9+TKzv6a4/JpxzF
	 b4g/vRvbG6RE71TS0FuvWN5yL5gbRBATl+Rf9q2ZYWTzSEr91mgs63ML66iYsBuGK91JD
	 ltT/mExkjMojT9f8hEFIHiA79fXs1bb/nIOfaD+4BTmhc3Y/WmLx1GTha0GyWRNZaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=14zRzJr37igAi+n6EOxuOffHsCv7msGhyduyPQ52C90=;
	b=yTGS0hBhcgEalAs4/YZLl3tAVSSmrfD26JSiOekZsqWG2bG6Eswgw1pO5tFq8IKp6Ltv
	 IvYZxrEM8cDG3ZoQAIaJ60xHjA27zWAico12YJMpDOgTwQ/5nwewulfIBaGTeElO/Pw49
	 3ELXgnohNmtPzy159OgO6Ek/Mp5dwofo0DGX0zUsVFp8E2bqWwA1bnCLr2ITmAan5s8Oy
	 z0JgM+ydcJIUP13qIb7Vn27rTasYYwv6gV7rQ9A/fp2SiYB5UeW+6Bs8QP80zhGTAHNtl
	 WlMtZBnf20fYbZj/7ZY0PhTUb6WnQOFW8I4SAopjZPBoCx4sGAUJiAcZRsIDR8gugvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qqFJuwzX;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E62606A322
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E62606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qqFJuwzX
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so657556f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344233; x=1797949033; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14zRzJr37igAi+n6EOxuOffHsCv7msGhyduyPQ52C90=;
        b=qqFJuwzXg/rIOWfbpimar2TDyydA7nBxzrbvUyGKbWnams+/0GtTuW6mE6KiiToN7F
         tpOWFzr6gG1GJZ1IffoOqg0cAKheSKPbeW5BmOiqzdAog65ddEi/iHdq7rx38GR4+pGp
         XsQsccP/rTaafYTjkLCyE41Gd9kkrB0QqZ3t1L6fEO9gVFWyk3VmSGb1DDg3tmMaFxJX
         91Xql6hoehMGOp5vVwDyNPQB48n5i6A7CBh5Zuy9IPjf0Xcts6VCO7JnriChre1hjRRJ
         M03oqd8VhRwxdIBPKuLDU9i3x8EN/RjT7nFM38auBj0t1GCkDJ0Sbe4f8eNJhO+n+qOg
         ttNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344233; x=1797949033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14zRzJr37igAi+n6EOxuOffHsCv7msGhyduyPQ52C90=;
        b=Uo9bSC9v1UWV1yZdlfLHKlzFoQoA1oM320EE2DThbgi1mMzqY0cspBCGOlCbI8FAil
         IecLJto+z3yy29MndUuX/N/UDu/KdP+MKnreo0/TKDGUq+L4eFGGR9gBjsP7CbhYUiex
         Ba+jP7VNG3oDXcPa44laot0OE/N7Nn+pi8fwL8xEmq9L2rGUVNQ2Bq1pD9lPJQV/abeJ
         g8HNBx+H058vzy9Hx7J8WiNzJharb4Fn9K8AWA4Sf9Nj6JVkIp8acOwy2VGiL+Q2OFIx
         x2S6/hVI1yhU8PZqnsnfyKJBL/haOPFmGlptveBx87ZoHWsAVIdZgtb62KUbNh7lRcyX
         tnBQ==
X-Gm-Message-State: AB4q+uHn4jpD0xDikk42R5eLQ88szwYKm6/a7kG8aECdRz+BPQoupoCO
	sDlZmVIyZq4z0RoXOivvM52EAEpdp/llsMU5D4+j/J73PPRUCtXTpOMBjbAisBIE7Z17cPzjRv5
	CgM6Pyfv2XA==
X-Gm-Gg: AZFdTZfechKz/QNdPnwxdh9u35oPRwi/KmEFfMUUsqpqqIqKxJ0OD6oHOVx+pOHRc4F
	1qBqRu6QFGF4CkTgDlrWMfEXKx3V2z1aXBhl7mkjRkWlz5MZcP55bE0ZR3eeDrEuuMFR/HXocCn
	heexsQ229/MFqWX/LGzSJJnB4/6tiJajKTiZxeztxmBFk+x61Hon9zCDJP+g4ZeTfI61T9xWu06
	+Fid1bxAHu4FMz55vaZhZgDbeJiojAWXTD7yRaFllsRIEqLU3ODe/UcwE8HxHipbS7ofGKRutY+
	URslbezN+Pt97re2oxAk90zRWfXeWtIDTDVx+SksoxdRXcYcD+4nDKxzTyMjdIXLifecuVhD4fL
	/2VA/oAk3x0SKCBzWf3mLB7parcNCc1LpOl8QW6D6Me9i8KDmRgM54UWtQqxJ+/wcOa8WNdJ6Ya
	QgUX+31vQjVDOClVzdxb6bGKS+tQlhZNjT9My5prNt+3FJDiQvlg6fVjGuzb1GPXhOZltXr+eTK
	cWRjnieQiz29YhZHCtJsKzxdUCN6YPNOCmUY3TAxkME4IYHKu6z682mXHP3FiMQwn1usZBK5LVj
	GSNph7usOPSBhOXvz8o=
X-Received: by 2002:a5d:5d0d:0:b0:4a7:7bec:e16d with SMTP id ffacd0b85a97d-4e559c4f574mr16461608f8f.20.1797344232988;
        Tue, 15 Dec 2026 06:17:12 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29524asm4129826f8f.48.2026.12.15.06.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:17:12 -0800 (PST)
Message-ID: <8f7300b3-97cc-4ee3-82fd-f278253e9eaf@linaro.org>
Date: Tue, 15 Dec 2026 14:17:11 +0000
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
Subject: Re: [PATCH v3 33/36] perf test cs-etm: Test trace is ordered with
 context switch records
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-33-ded477841da5@linaro.org>
 <sashiko-outbox-268886@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268886@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf test cs-etm: context_switch_thread.sh fails when HW lacks
>    timestamps
> --
> 
> commit 7adc88cc1a3b432b9d554c18a16e916fa1b1a522
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Test trace is ordered with context switch records
> 
> This commit enables CoreSight timestamps in the context switch attribution
> test and verifies that decoded branch samples appear in timestamp order
> alongside context switch events.
> 
>> diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/tools/perf/tests/shell/coresight/context_switch_thread.sh
>> index 2b9c44b86c591..59ea1ed1c315f 100755
>> --- a/tools/perf/tests/shell/coresight/context_switch_thread.sh
>> +++ b/tools/perf/tests/shell/coresight/context_switch_thread.sh
>> @@ -55,7 +55,7 @@ mkfifo "$cf" "$af"
>>   # Pin to one CPU so the two threads alternate running but record into the same
>>   # trace buffer. Start disabled and use the control FIFO to only record the
>>   # workload and not startup.
>> -perf record -o "$tmpdir/data" -e cs_etm/timestamp=0/u -C 0 -D -1 --control fifo:"$cf","$af" -- \
>> +perf record -o "$tmpdir/data" -e cs_etm//u -C 0 -D -1 --control fifo:"$cf","$af" -- \
>>   	taskset --cpu-list 0 perf test --record-ctl fifo:"$cf","$af" \
>>   	-w context_switch_loop > /dev/null 2>&1
> 
> [Severity: Low]
> Can enabling timestamps here cause context_switch_thread.sh to fail on
> CoreSight hardware that lacks timestamp or counter support?
>

Doesn't exist in practice.

> With -C 0 and no explicit timestamp option, cs_etm_recording_options()
> enables periodic timestamps.  On ETMv4/ETE hardware where TRCIDR0.TSSIZE
> is 0, cs_etm_validate_timestamp() rejects the event with -EINVAL, and
> when TRCIDR5.NUMCNTR is 0, etm4_config_timestamp_event() returns -EINVAL.
> 
> Since the script only checks for the cs_etm PMU, runs under bash -e, and
> redirects perf record output to /dev/null, perf record failing causes a
> silent exit 1 instead of skipping with exit 2 or falling back to
> timestamp=0 for the attribution checks.
> 


