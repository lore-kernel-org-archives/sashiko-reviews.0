Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335485;
	b=c5a/jht7Pwslj52PWGNs/jPW8z65vY70Cz2SN4vIW5xr9ENH10ajFbWd6HjRGi6HSaiy
	 EH8KFvTMEKHD22UJr8U1aCFtH7JN9G5z4Gj67lxW7SCeqgA9AkQH7AlmLJMGp750+trxt
	 FJ6YcwRQmPQj9xDlSJfXtz1Mz0Ev7AmZevddv76lmj3q/PvRP40N4/x9AVBj0PglFTi2O
	 posmTHooqOmE5VCepY4bn9tNeYg0JKYlfmYhtHjNoeZ0jY28vK23NJiS2wHeFSzsp7ugB
	 WO+pulfbWioltYecjUrIBkkZkFKOUMkoBzloSt5jDcTXwdVIHNbR7Qf5TGfooSmnKWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Hv0gvTqJw2YnGavubapaJO13Kdmm9cnZfQBjo5sIKNE=;
	b=3isgsZM9lX5Jmpl4qX8wmqWKPy7URQ8vksfxVf8naf6znvZ45QGKVJwt72hYzIrkCE8U
	 yunSECjf/LAPvFhxCBGFvHHgZDu9AXESlek2FCNKFtel9mjucpf5O7d+Q7xdn03tLxGmC
	 PTWyOQ3Mv9D+Avd0EmczSVuxjfD93MsQ4k5a3VE65NUg3d0Ct8K13NTmxlMucqB85urnD
	 VFzfvfmgJMNRcxsk+sNvGS9inhJuovCH3XRhJrOCTxfYFpBy3TmpGb3DuRWmA1xL9Dkhr
	 SvAePzQ3vD5Oqkx+TszIyNNe9K9Y33RnPHq+aQJFEDbc05qryS6+TQ/3hk4LeKN01eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O1P1g1SX;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C9A606A322
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O1P1g1SX
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso539760f8f.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797335483; x=1797940283; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hv0gvTqJw2YnGavubapaJO13Kdmm9cnZfQBjo5sIKNE=;
        b=O1P1g1SX/s2501hXKuSPu/nTKMcdLURXN7zPcDpYutuFPrduJF5NY0Y3KhL7kPVw9K
         IIoXJeTz5Mmw1Y9ZoVhMxTanNhKnYX0pXWdUtfJ90ZKOyR5y1fifAOfn8IEbQY+8GDLw
         bQyJrQ70dRQXeF7nXgz79PkRnAPu3J/D6gBuYydWDK3CHukw7iL/dE9Ytr6ByolRbPL8
         YIceioPCiXQss5oQUbErGW+B/aRBMvS5ZeT23r8pY9KNPLxLTi0ZQyirhfNhv3X5ffiZ
         IBfMKuRaHxe/PLv/G8dTVGahXNBGqyfhz7U3odvbpXV5l1QLX76Y3KYayX7uBsSXtxLd
         Cjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335483; x=1797940283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hv0gvTqJw2YnGavubapaJO13Kdmm9cnZfQBjo5sIKNE=;
        b=DE8jXOz84htKnPofyqubRgmpYe+ErUAW7p+bmIRgSvBsKVFQKHOiwVdTclBS8mJijW
         XLVA8ImK0p04eGVshNUw0xujt0iKuaDz4x7FUx/qV81KUMr6LTxLwjTlbx9Sf0pczsiK
         oGvu2ZRte1EcCjB9rcF5eiI8bdt5v7khcEQ3qOOkGZKza2YAwVTARBeNturo8wtTHZbi
         FPeh8AY3tjXucK6DKA3UOSi7hJxWW7jAnebvkeBBkKbIpX68zEBKw1uAmvv97E2gYKk/
         itvMaHKohsz4THT740obcfZOt3XUxm3vg4eBcH1EQZCNJ5l5kGaKnWXgvLjKIgSi3sS0
         VyiQ==
X-Gm-Message-State: AB4q+uE4VD2f+lppl8PHd4GySmg+djJl1AOudSLjk1swO+l3LtmUclac
	3j3ier01F4y9mus+WWJfBetFvZUHO0dvtpgAWNMrxCvxRIOAwlMhry5tn/Gp1K6/Bh6Xo2gvW+s
	p0Po2HxhbJw==
X-Gm-Gg: AZFdTZfFrlrSJcE+4pVOVHiAzsukeUwZ9HqaML1iMJ5T8FxS+nmRe6mWHraUrJzrgR3
	3hryNFNvoFef5J4XTqn8KKkOskZVVfxLBxDAmSZYKmpFiSpg229zMMPP+KdueOZ+V0wSJOvuhDd
	gHhbXIjAprhe9NmjpuEA79M6iSq4z7cdTiGqacGaW1xU+t9e9clu6lA2wzcBdhCosOG0b2Hqnse
	TFtzHAjWR8/YULm16cPGoF04tXCpFIT6L5bX66NKmgK7theIeJ4TjHiRfeIFUl8y1jrvw4MKZQS
	9AvPrwgO6fenBiGwzcWowegHvoGYE9KXlONCe0tRQ/JAW3tDJ8gYDlDMRZNjzCsi+Htp9LMjnVD
	q66QRycjB1+lOXdOrZO/oaxxh/oigRokjW8K0UxnB/c9jdZk78M820xZEPqAzFIgX5dxIJfXZjB
	0nJIzp7zNGLqbaaJqJfFnkVCkGYDSbDsiKVd5qMhuIQUnAvr7jlSd1ozA44bfJr+VcsaG+6/hA6
	GIPE7M1L9vNAPYXCXqmkfkRyPQz2siGK36BjzfA/AhQme8eH6kak/waDXelAAUYX/NuGstjM8K5
	Vndtr03ZWEfViOK/qhnzwOmWwb+oyiEg5g==
X-Received: by 2002:a05:6000:4210:b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4e557100464mr15195207f8f.5.1797335483131;
        Tue, 15 Dec 2026 03:51:23 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5a29sm3329791f8f.31.2026.12.15.03.51.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:51:22 -0800 (PST)
Message-ID: <dc798c6b-782d-465e-8305-464799608b48@linaro.org>
Date: Tue, 15 Dec 2026 11:51:21 +0000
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
Subject: Re: [PATCH v3 20/36] perf cs-etm: Don't special case per-thread mode
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-20-ded477841da5@linaro.org>
 <sashiko-outbox-268863@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268863@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf cs-etm: cs_etm__get_data_block() skips TID seeding for
>    other CPUs
> --
> 
> commit 73d06ad848371b6f5f040efbf239514d09b6a46d
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Don't special case per-thread mode
> 
> This commit removes the CS_ETM_PER_THREAD_TRACEID redirection so per-thread
> decoding uses per-trace-ID queues instead of aggregating all trace IDs onto
> trace ID 0. It updates cs_etm__get_data_block() to refresh thread contexts
> from etmq->buffer->tid by iterating etmq->traceid_list.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 9c0dcf29bcdad..debc23bf8b28a 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2198,17 +2185,27 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
>>   	cs_etm__flush_all_stack(etmq);
>>   
>>   	/*
>> -	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
>> -	 * different threads. When the TID from the AUX record on a CPU changes,
>> -	 * re-initialize the thread using the AUX record/buffer fragment TID so
>> -	 * we can start decoding even if the context ID packet was cropped or
>> -	 * they're disabled.
>> +	 * When the TID on the trace buffer changes in per-thread mode, use it
>> +	 * to re-initialise the thread on the context associated with that CPU.
>> +	 * This allows us to decode accurately even if the context ID packet was
>> +	 * cropped or they're disabled.
>>   	 */
>>   	if (etm->per_thread_decoding) {
>> -		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
>> -							CS_ETM_PER_THREAD_TRACEID);
>> +		struct int_node *inode;
>> +
>> +		intlist__for_each_entry(inode, etmq->traceid_list) {
>> +			struct cs_etm_traceid_queue *tidq;
>> +			u64 *cpu_metadata = inode->priv;
>> +
>> +			if (cpu_metadata[CS_ETM_CPU] != etmq->queue_nr)
>> +				continue;
>> +
>> +			tidq = cs_etm__etmq_get_traceid_queue(etmq, inode->i);
>> +			if (!tidq)
>> +				return -ENOMEM;
>> +			if (thread__tid(tidq->decode_thread) == etmq->buffer->tid)
>> +				continue;
>>   
>> -		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
>>   			thread__zput(tidq->frontend_thread);
>>   			thread__zput(tidq->decode_thread);
>>   			tidq->frontend_thread = machine__findnew_thread(
> 
> [Severity: Medium]
> Does the cpu_metadata[CS_ETM_CPU] != etmq->queue_nr filter skip updating
> decode_thread and frontend_thread for other CPUs' trace IDs present in this
> queue's buffer?
> 
> For pre-v6.4 per-thread files, cs_etm__get_queue() maps AUX events with

Edge case, will ignore.

> cpu == -1 onto queue 0, and shared CoreSight sinks such as TMC-ETR can also
> flush multi-CPU trace frames into a single queue's AUX buffer.
> 
> Any skipped trace ID stays pinned to queue->tid from the first buffer
> queued instead of etmq->buffer->tid.  Without context ID packets, decoding
> then reads the wrong process maps and attributes samples to the wrong thread.
> 
> Removing the CS_ETM_CPU check seeds every trace ID in etmq->traceid_list on
> this queue, matching the commit message.
> 

Seeding every trace ID would also cause loads of potentially unused 
contexts to be allocated by cs_etm__etmq_get_traceid_queue(). The 
CPU/queue comparison avoids that.


