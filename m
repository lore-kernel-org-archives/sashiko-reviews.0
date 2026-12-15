Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344351;
	b=NNTEoHVJSolgoSjCfq4XuZs0qWAGNm84R8jAJMIlnQGh+TUPDXqLQMtrjkgRd1wAQ86Z
	 xKZRN5SWMn7ZWWXHPG74qYtfYNR/xQJce1ens/RsjsIvFp+Ed/n+5JWcAfpAvLm91ArKv
	 PsgE9yDO/lL58Dbe2T1khS06djd8RsJfsbKxesMbOwPZHiOMgD1CC7/ci+gN29cBTHBER
	 geORBAabxLVITQSvcAooEO1gXcRoqBYHWElWPSrwrsBeVrajrM/tOrf0P9rr+KYbKm7nC
	 geISuU7zrhxdIcJHqkA9P7WllyTkpJWCCadyvcXtL1NuhnY5Zozb1e4t3VzHtoEByyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O8j9i6zPI9xXWkW9f6753qjmJ7EXz3ebaI36XugMNn4=;
	b=FvWwSyZxtZ7nfOM/NmKIA0Ita0PK7B2fY5MWOOWiMQYGgNRcqm821GbIjtIn1p2cr3PI
	 C6dr4C0NFz6iguJp3+dLB7QiMxAC3J12BjfjjGa8xHz8aphgTgMNRMiby7E37ihLZpTBI
	 oKIzL9U8qb+G1u+KkeiyTI5Nm+wCcGw9c/3+Fd0Ir847OE4pxbdk+8Ul62xljoonp8VlZ
	 GPyLurR/MYHispiXMBzY/1wm61La4d9q5n0T/ukLqc7Lkf+kuhGgkLxeZwSUqZdhCqJH+
	 xRFu0jXUH0548BPGM5cgSjIV+ZMJ0SqOJRpChwHzrBOAZZCzzVChnrUQmzw4TX223/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U9AicKVO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F1C606A680
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F1C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U9AicKVO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so7735275e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344350; x=1797949150; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8j9i6zPI9xXWkW9f6753qjmJ7EXz3ebaI36XugMNn4=;
        b=U9AicKVOb/MnQCaHVpYdudNsYRcJIUOs/AcaQ5mS5dnSI1yvwRcK3hGGc+1w+PoUFb
         /p+Nw54RrTj61qCRaWKsn70ilfELwnrN4jcY9t7gSwKQC/c0xYeLaEBopkC2L5Egacz6
         JZlMmqlaTfQ+D4vf10qIuEv/TydzFSrMrcHJ6WrkKQ3Hkm0tXDGqMbeY18e3vybFSyLd
         xUNZmDquIglIfbNPXYW4xuNfH1fMLqdiJgvpaLA3qd8wBlkKxw5s3S3rMiHB2BtjjZmz
         eUS3q1CqsNXkS/VKZ3B8I4i9jW6jnw3DIxF8Dk7WYrLs/NdGgDainJ4yWDkfOA76dz3M
         Yk3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344350; x=1797949150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8j9i6zPI9xXWkW9f6753qjmJ7EXz3ebaI36XugMNn4=;
        b=tTxdc/lNKh/oMQMbNkEWFnFSV9R3QfnGt/DLzHgUK0tqcJjW0eUdNtZfkOJrOhrpIU
         bBGB1ArCZW5wRgCedBoT+evTpJ5dL4CEKsRFcHQQNlXpira8w0oc/+BBTi886g7/Ey1R
         RgAG6qwANx6Yw89urlltXj8R439hhVxhco2TtluCCvFKZd7+Fw77RpG98VVN+OU5To8D
         3pyMVe6ses4nBdRBPBfVRgXIxuw+IYL5t1sQLIOyzW/WlBhaapkHYtiC/tULzCckV0Qu
         PGCgpI7T2CFzcp5BKWme95tT4KCHXf0V4vZijY/8BInBkSm7QeNL0k5h8oZO2XnceLHi
         ou2Q==
X-Gm-Message-State: AB4q+uHnNsyq61ErRFFOe3eOsCbiaBWvlkqMSabEjaBvQUrhShMOucxJ
	ltjsZCAwCP8XgFaK/yn6BiSDOjfJNvv4gmfKdNGJ8OulYNRA2QzgI7fq37GVk+BbjT20DCwzZe8
	4MfRB0KALFw==
X-Gm-Gg: AZFdTZe8E6BYqVGk03Cs43uQAhteSe9HWM5uMKvNdnydScmSBR1kObH8Vu43OeuiCVz
	gW1sxpOMQp3kQZcRwr0JMyBVbfChn5cOoWnrTRY7duxLpSxbqbR7ve5MvROkuQ3nQxRu0VmEdXc
	mQrIoL7Ec7ijaEe91Ml1Be35u51aX7MohPpQVek0c+9eJgN5OI6AokguqNZM8JdE0YfnOTcwgXQ
	9+qGMRoY4D1f9fjjeGQt+2zTWkjvrGD6ijsT98CUWcxYoigJ0MxBbUWMlo+DpLxpgfxtpyONbRf
	ctmkgbsHsXxMN2IT71MCDdIQhJM6xJNlcw1WTBfqooPKKxnUuSa0k7xtvC6bH6UO5GkiIk/eHKY
	3RqNjwhqNb/lBk/ewrztkiKKIbY4NoQ+EjdDctkojQPopMf/XxqDVxNQdnSDYavUfeeRBgrXCI6
	XGafC81XdFxB1cDHGgqWUcqMGf3sHuuQBnGi30jvJwrITIN2dfaWNPejKE2DSXI/eEzZj95jgNZ
	yWGTyEBHmn/2TxDTLD3SBrHchbY29QsGqZY0jIWK2eIZgMN69XkGVuyowCo9zsxBXq8jX9zgaF/
	c2YPVq7emArGEf4O1rXloPzVLKRMyoaB3A==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr190452435e9.34.1797344349832;
        Tue, 15 Dec 2026 06:19:09 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3935723f8f.35.2026.12.15.06.19.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:09 -0800 (PST)
Message-ID: <f4b8ced5-42af-4e9e-ad68-0acb4da36a57@linaro.org>
Date: Tue, 15 Dec 2026 14:19:08 +0000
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
Subject: Re: [PATCH v3 23/36] perf cs-etm: Fold packet state into the trace ID
 queue
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-23-ded477841da5@linaro.org>
 <sashiko-outbox-268866@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268866@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: unrelated cs_etm__pop_heap() change omitted from
>    commit message
> --
> 
> commit 120fb963a89a5a094d7e5113db33a18df461a957
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Fold packet state into the trace ID queue
> 
> This commit removes struct cs_etm_packet_queue and moves its
> packet_count and cs_timestamp fields into struct cs_etm_traceid_queue,
> updating the decoder and frontend helpers accordingly.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 02daade57840a..c4794c525a1e9 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2693,6 +2645,7 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
>>   	struct auxtrace_queue *queue;
>>   	struct cs_etm_queue *etmq;
>>   	struct cs_etm_traceid_queue *tidq;
>> +	u64 queue_time;
>>   
>>   	while (1) {
>>   		if (!etm->heap.heap_cnt)
>> @@ -2706,15 +2659,11 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
>>   		etmq = queue->priv;
>>   
>>   		/* Don't go further than the trace timestamp or collection time */
>> -		if (etm->has_virtual_ts) {
>> -			if (etm->heap.heap_array[0].ordinal >= timestamp)
>> -				break;
>> -		} else {
>> -			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
>> -			if (timestamp != MAX_TIMESTAMP &&
>> -			    etmq->buffer->time >= timestamp)
>> -				break;
>> -		}
>> +		queue_time = etm->has_virtual_ts ? etm->heap.heap_array[0].ordinal :
>> +						   etmq->buffer->time;
>> +		/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
>> +		if (timestamp != MAX_TIMESTAMP && queue_time >= timestamp)
>> +			break;
> 
> [Severity: Low]
> Is this cs_etm__pop_heap() change meant to be part of this commit?
> 
> It does not touch packet_queue or cs_etm_traceid_queue, and the commit
> message does not mention it.  When etm->has_virtual_ts is true,
> cs_etm__flush_events() passing MAX_TIMESTAMP now skips the break check
> instead of comparing heap_array[0].ordinal against timestamp.
> 
> The moved comment about MAX_TIMESTAMP implying no time on AUX samples
> also does not match the has_virtual_ts path, where queue_time comes from
> heap_array[0].ordinal.  Should this hunk be split into a separate commit
> or described in the commit message?
> 

Will fix.

