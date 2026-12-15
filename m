Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335204;
	b=1iRdHDJLhB+FqO5P7Qst314YPH4pQbOXmWKImuoapj8G1cuqiOP+H1aCiLJggp3Js5dK
	 UUdVyNE3Mf1Iv3OmQ/h4UUvxoui4tXsHTOav/RcnfkjNX+RgKTHeR95WBlUtuteGOla4B
	 1wSbzyiBU97rFh0K07PEZ1wAmkBTqDFb1/tuuWY3/dhGl6fsd/PfHLrVKSMrEGTOrXuYB
	 bLktJ57GbTZqWS7ryr8V8TYWt8SGmnXUMy5eDiiNSOY6QiQihjfZoOr7YMRmqvsRVmBDb
	 eLljz4VCJf+74Ysl1R/lNAHNG1g2SjB0eLbm/Nklw14eRZp6xX479o0PkmnSsHNxaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BV966LwHb77TRvGNWxWrp7UxGpGtdADu/KkEQjLQnb4=;
	b=NgnuepcJAC/DoypOXRfjT85vx+aF283oeIuHl23VU05a/Ykn42+eLCV1XEr0Xz1aVWeK
	 WJ2Er30LgmTVblatvaIuOFWpf+AANhtfjX+4Ig3mUa34Vt+m4p3ZanAqo8rhrvXrJvep3
	 si5edkAorPx63Jut/euVUkkp7ucN5/htMlLuWP7t4UEvi3uBtDttcopCL6Cf0uNPTMmxJ
	 05yxugM2ED4QK0f35Bpk1F+WxIggriaX0lMdhlD4KzukvVKT3cJL9GF71eodb0J+NQIGM
	 hF2U5tKP2TZFpbD0quyqN6ciadhSdX6DpcHH8YHhJ64onXIjrNfMv+2XIsHoD3xzB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O9APPO9a;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57181606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57181606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O9APPO9a
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4938215e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797335203; x=1797940003; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV966LwHb77TRvGNWxWrp7UxGpGtdADu/KkEQjLQnb4=;
        b=O9APPO9a02IotOjj5/b/BPh3Nijw/OD6oyNx00OSz3Kc3hMgvTZQPeURd+McxyPfRS
         MhK7v2SceyX3OkZsxPTwm3xt5LL1ZULk16hx3qe6QNDe7jJq+w6QNdSFvfVMYnXIKRst
         Oc0Y3K70ixWlUALZzBIUaRHA5v/fGppZewjhtKcRM65pdJKnQKAEX+rWalnmjGOZe8OQ
         lEj7NnYkcSv/tS+Gyn9ZQtip36SEpk1eCwvuY9xGBjrSzVoUpUMNSkvjzomUQD1JPWww
         tMtBcgjHd/zL6TrhYCYLQ92mZaY0XxbipvlvVmmsO+fDSdSxFUY7TYSRwLU5kei6PkNI
         YoZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335203; x=1797940003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BV966LwHb77TRvGNWxWrp7UxGpGtdADu/KkEQjLQnb4=;
        b=1MUZQCHxP/VFm/okGZDZ3RCUEWvAllAzsF4m/bQmLHZyvgX/PRQm4AP3KWZhy97c34
         vJ+BDNKPZulTznWMw4WAgT0lOpHJrageOyPRfM6Yr6RbjLoEEqNgAliTdYoDPvfrV6tf
         fEz87dt5v2ZAq5a1TNGcX4ZHPW5X2ax01eKBpboxIUkCLVxg5qHlqZkp4RlZDXF29YIX
         yRlbtfXeU0sDdZ+SmP46NBA/JuoQm5LRUKx2eGYUNrLdcRDBqaP+Oyi4DlhD47K5opWS
         G5Ur1FXZjrDEUNYlNg5iJ+/rSWyKzyPnXZltz+PPKM9VFLQJB2RBrc8ZjPJxk3t7rbDm
         rJig==
X-Gm-Message-State: AB4q+uE5lPYY9TTi5z2Y139uLq8INmbgQl6SdArxtG1vBXSGjXIZrYOy
	Z4McEbX3YJc2GbpBrQ82L/bn+cAu0jdvIVWT43o3i05Ym5vB9m5uUameEfO76O3IdHxgiljkPhr
	gaH2cmEIrxg==
X-Gm-Gg: AZFdTZdul+xH+dCAcMxieGUVybUFzZSz4qXbxJmxLbs7WxE2z+lweAEjFlL+y3UsDAL
	wu1DNNvEdo/kiJkxZ05NRaX2YgJjCXngJp3nRaXLj/Qv6gdDRnFmtJURoKVDdYRaCAu+lbkG+6+
	npIpsxKVwpEPR8v8bno3JUUnFd2CZJRKqgt6NtOvoS9XpBjRzCQcXXaT7OE9LLUafg2yndexMVI
	U+jRL3IjJM8qLEOTL9BXvQkwzn21mRsfSZKNoov84k+quxLpuXXmD/d24UojK6iZSLsB2/u4Oi7
	10BKVZw29YDA9S2vjxyRYWn24KtMVvd3WcxDslngNfxQMd2wgMpiG8kagO48qlOa2yg7Tc/yuo6
	nJwG24krIUrUDjBPw4Ebgsghs/hr75JtRGjxqZJVp1gSYQOfvw9qXhJm54MbuNy5AGPVNy0q8no
	VihnKfM72yhgIDsgcDP9xuliMJ8BFiQz07t0LzhOMUwo2TgjvNuHNWuOaNCCQsM/TN7oIGGHOJm
	wt1YcKTJBBw1hMlRvLKSLZTgIT645SXuR8GY2j++/KLXGtsMhH9H3e/v915gJv91QHuHuUe+MFp
	aB8ZGwbl5cjxaZVeZxehB/tYIiHepfj76g==
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bd8aea1633mr38847955e9.4.1797335202744;
        Tue, 15 Dec 2026 03:46:42 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6cd9sm3198984f8f.36.2026.12.15.03.46.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:46:42 -0800 (PST)
Message-ID: <36733b9a-f015-4eb9-98d1-fdac834e3f51@linaro.org>
Date: Tue, 15 Dec 2026 11:46:41 +0000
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
Subject: Re: [PATCH v3 19/36] perf cs-etm: Decode in order of Perf samples
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-19-ded477841da5@linaro.org>
 <sashiko-outbox-268893@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268893@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] perf cs-etm: per-thread.sh tail -n 3 fails on 4-line
>    non-virtual-ts output
> - [Low] perf cs-etm: per-packet heap and OpenCSD round-trips in timeless
>    decode
> --
> 
> commit 247828a0cd116b8705824d4405e67577a3d32474
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Decode in order of Perf samples
> 
> This commit replaces the separate per-thread and timeless CoreSight decode
> paths with a single heap-ordered decode path driven by Perf sample
> timestamps, and updates the per-thread CoreSight shell test to match.
> 
>> diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
>> index 8a1ab9d8f1e7d..bc17b6046c4c6 100755
>> --- a/tools/perf/tests/shell/coresight/per-thread.sh
>> +++ b/tools/perf/tests/shell/coresight/per-thread.sh
> 
> [ ... ]
> 
>> +else
>> +	# No virtual timestamps means decoding is in order of AUX records, which
>> +	# are not guaranteed to be in order of COMM records. The last 'true'
>> +	# will be correct because tracing is always stopped after the last
>> +	# process was started.
>> +	tail -n 3 "$tmpdir/script" > "$tmpdir/procs"
>> +	check_line 1 '(true|taskset) \[000\]'
>> +	check_line 2 '(true|taskset) \[001\]'
>> +	check_line 3 'true \[002\]'
>>   fi
> 
> [Severity: Low]
> Can tail -n 3 drop the [000] line here when CPU 2 produces both taskset and
> true entries?
> 
> Without virtual timestamps, cs_etm__pop_heap() decodes any AUX buffer whose
> buffer->time precedes PERF_RECORD_COMM for true while comm is still taskset.
> If taskset flushes an AUX buffer on CPU 2 before that COMM record and true
> flushes another afterward, uniq emits both taskset [002] and true [002].
> 
> Slicing with tail -n 3 then drops the [000] line and causes check_line 1 to
> fail on valid output.
> 

Haven't seen this happen. Probably impossible in practice and I'd rather 
keep the test simple.

>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index b6cd263be7cc0..9c0dcf29bcdad 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2936,7 +2756,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
>>   		}
>>   
>>   		/*
>> -		 * Packets associated with this timestamp are already in
>> +		 * Packets associated with this timestamp, if any, are already in
>>   		 * the etmq's traceID queue, so process them.
>>   		 */
>>   		ret = cs_etm__process_traceid_queue(etmq, tidq);
>> @@ -2944,53 +2764,25 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
>>   			goto out;
>>   
>>   		/*
>> -		 * Packets for this timestamp have been processed, time to
>> -		 * move on to the next timestamp, fetching a new auxtrace_buffer
>> -		 * if need be.
>> -		 */
>> -refetch:
>> -		ret = cs_etm__get_data_block(etmq);
>> -		if (ret < 0)
>> -			goto out;
>> -
>> -		/*
>> -		 * No more auxtrace_buffers to process in this etmq, simply
>> -		 * move on to another entry in the auxtrace_heap.
>> +		 * Add the next timestamp or decoded packets to the min heap.
>> +		 * Packets will be processed and synthesized during the next call
>> +		 * to cs_etm__process_traceid_queue() for this queue/traceID.
>>   		 */
>> -		if (!ret)
>> -			continue;
>> -
>> -		ret = cs_etm__decode_data_block(etmq);
>> +		ret = cs_etm__add_to_heap(etmq);
>>   		if (ret)
>>   			goto out;
> 
> [Severity: Low]
> Does routing timeless decode through cs_etm__pop_heap() and
> cs_etm__add_to_heap() regress decoding throughput for large timeless traces?

Possibly, but optimisation will be done later, and there's no evidence 
that batching was making it any faster anyway.

> 
> When has_timestamps is false, cs_etm_decoder__buffer_packet() returns
> OCSD_RESP_WAIT after every packet instead of batching, and
> cs_etm__etmq_get_sort_timestamp() returns etmq->buffer->time.
> 
> Because that timestamp is constant across the entire AUX buffer, every
> decoded packet now incurs an OpenCSD wait/flush round-trip and an
> auxtrace_heap__pop() plus auxtrace_heap__add() cycle even though the sort
> key cannot change until cs_etm__get_data_block() moves to the next buffer.
> 
> Draining the current buffer before re-inserting into etm->heap when
> has_timestamps is false would avoid these per-packet round-trips.
> 

