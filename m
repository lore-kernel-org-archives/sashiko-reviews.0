Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343419;
	b=qGLGAfnLCT3UVc8QEmMUwg9EavpXWWJN4CVKc5swBdUbhMPTt+CzOYYN5FKHvPFnHPZk
	 5pqC6OwXxG3vNBTmshArKYcBAiXxOja4cY9pUAB109RS7DEEJ/jssFQ947X9QANBM/d5n
	 OrGgLZKlbo6kgGY55u1WwAqksqATfZHCznfW41Z/pzazVZM1zoSq26yGgKXv3Ujv2QoBA
	 7qwk9ahh1a7fjqH+1XxRiex2EUbLZZugqh4j6bPLoa+QJG/yRDlO8FaBIydgqXK2rO8Px
	 5Io6+r6QCcPHJbYsiKQ9bUp3p8JdzlZ+uJJBmMrBM0M3oi/6aH0SESnbjL9ntvV4Z6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lkMvaVq9Nj7nAL6Qd8irg8gra0lq4mkMo1ig0EU11LQ=;
	b=Ip7owS68ft1GJUvJtnanJGzP9JTrusYz0UYHRUWpsUvmFKuDn5E73J7aFhBb6xh5xFR1
	 CuW9nuY6tt6p0JoDcCPnUrf5YydGTChCZHxDc69pH1Gzd47WEuxjYSxn6bJzMVhmSh23l
	 ks+1Sz9SIG6fqyu1yj3K3htd79HZXwtk95vzkuFuvLL25vq0pY/TLwxOyvFtYXMGm9Drw
	 54jZrLVNZT5U858T7UTHXb5XU/BLnXEdAjgGMC8pmaKvv3I7B5qUmQxgcFWWsxDpSYnhv
	 AtY09c3+5/NiRsqfW9rg1U+CcN8vhEKG5zsqEQRB9hT5eiUEJlA20OIzRGgE9HrR3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AfUYDj0n;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B11606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AfUYDj0n
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso794103f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343417; x=1797948217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lkMvaVq9Nj7nAL6Qd8irg8gra0lq4mkMo1ig0EU11LQ=;
        b=AfUYDj0nhlaB2aybxGymVrJG1JBzN4T8NjCQnGPjHbSBLDYI/Ju2pCiSoZCTsfR1BG
         2axkNq71Fd0IrXob8+e9luSeNrAduqXvmO4a1IgdqlqPT4qkPZYobWNfbPnknJ4mfX33
         O652PQwbPzRyLax0P7h+1fEkMvYjP0fp4bV69NU96v0tU+67np56f0xQ0Uq44uc88GBe
         UWbbU3C7M/uk0Ej5/6uLhY8FJSWts77A3Q2MUrz1oASj1dfrJ+Nr31sLZEJv0+gJx1pa
         GKxLKaLmBKjNQw8z2mrmsnJErpgUqKKf75Mf2ccXGT99C3GGJCifbfBzxTOpN9BH1PXJ
         /wNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343417; x=1797948217;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lkMvaVq9Nj7nAL6Qd8irg8gra0lq4mkMo1ig0EU11LQ=;
        b=rc0dZsq+lWsEuwJxMzFzPDngGg0Az3pWHTGhQp7qGJp48vKX7JvGmRLkf7FHJlgeOL
         f07KVD/0sO63JNNFgIefSLCNcRcdARv+yDjqIRzY3H+46ZtrEi65BnElnZ7WlrVVjJ17
         xFhsYVvrrRHszIucxWFPqHh5tnjnMoTru8z8YedL7sLSaYnVfntQQzxiAO0RB5Hw1IvP
         s6Pv2KTgZvKW+H6E80yCSNH4J7/qpXnMQj8LdBUvXnOsii3jSB0yg1ZM0xA8v8vYQEzE
         BG9SlvB3FJow45YTzx77hHpy7Ix25eerBVBBNJEArIJ//Ryl4fnAcLzniqarN269dkC5
         R/iQ==
X-Gm-Message-State: AB4q+uGM/hxgyZHCKjmr2rJ82PanDsxsM4DtY2qSNHMgwFeXl3kF9rQS
	MUhyPeIUiltT/9g0FaXR/nMtGYaiiOlux9IZ6lK8K4rOOq/wvRgbjcFZXJkjtQWuGv1VNhAX8kx
	fAH5LPevRpA==
X-Gm-Gg: AZFdTZd6TojOGtXQ6+mOiAuNCwe0t14etfR9+uSrJTr+nhj4W2oog43qLa1tg+z2HEA
	62mxWzgWtHZdtBmcyrhRp2hYupq4yqlgsFaYvtsczEnc0XvV+Yz2jIO7zKTBjq6VVHJxX5/AXWE
	hmWWWNnJ4WP8gMKocKh1Yn9OYGXTi/aAW+yevAKJguOubslHTdAtZMlhDcEIq84ggsG7eKkTRol
	PrvOImVTKQueX3Qj41C8SI/XKAohL9vduAqWN/HGOtBYmHjHwPxT/9gpOzOVgViugJLRPQqqxYf
	jsMK3hEHLUXgR4YqTklq9j+/rswp9zScS82Kx+rqtoqusIoLqsrV9fG1+cRhE+jYsSHyLSK7eze
	QXBaqImYZp2JzvmwydL7SV6A51WHO+huBerngu4rAzTk8wbO1BU70ofzhe/ViQDBy2QcJIuWJCv
	OumTS+m25AeBpGcnpLlhRsMVzAF9ghksaEuVBsvgpq8D4dJyn+4BYQ51C9W0nmAyPN1WqlTcyoE
	z3ra0kRt+/Sd2htGHY2vbPY4k8HO72lzT0jYef+McV9O3KQtoo3zrENAaDCh+G22R/OREvNa+Ft
	yXeRQkHWp5Prd15l3+QlpU7td4PrcbUe0g==
X-Received: by 2002:a05:6000:4606:b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e9055f31e2mr4331699f8f.17.1797343417511;
        Tue, 15 Dec 2026 06:03:37 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm4151166f8f.0.2026.12.15.06.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:03:37 -0800 (PST)
Message-ID: <e9b7565b-35d1-4f2e-8ad6-590be3a7a9ed@linaro.org>
Date: Tue, 15 Dec 2026 14:03:36 +0000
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
From: James Clark <james.clark@linaro.org>
Subject: Re: [PATCH v3 29/36] perf cs-etm: Use OpenCSD's re-ordered timestamps
 option
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-29-ded477841da5@linaro.org>
 <sashiko-outbox-268905@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-268905@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:41, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf cs-etm: missing decoder reset and CONT guard after fatal
>    OpenCSD error
> - [Medium] perf cs-etm: premature thread stack flush on final queue
>    buffer
> --
> 
> commit 42e50c9f6e77f2ea73bb9b01a9ee7a4c29279315
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Use OpenCSD's re-ordered timestamps option
> 
> This commit enables OpenCSD's ETM4_OPFLG_PKTDEC_CONTEXT_TS option to
> attach upcoming timestamps to context packets, reworks the decode loop
> to send OCSD_OP_EOT before resetting at the end of a block, and drops
> the trace ID from the auxtrace heap.
> 
>> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
>> index 512e7ae1490ce..35a607b4cff35 100644
>> --- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
>> +++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> 
> [ ... ]
> 
>> @@ -639,43 +653,61 @@ cs_etm_decoder__new(int decoders, struct cs_etm_decoder_params *d_params,
>>   	return NULL;
>>   }
>>   
>> +/*
>> + * Decode until a packet is returned. If @reset is set, flush packets when data
>> + * is used up then reset the decoder. The packet decoded is returned in @tidc,
>> + * which is NULL when there was no data left.
>> + */
>>   int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
>>   				       u64 indx, const u8 *buf,
>> -				       size_t len, size_t *consumed,
>> +				       size_t len, bool reset, size_t *consumed,
>>   				       struct cs_etm_traceid_ctxt **tidc)
>>   {
>>   	int ret = 0;
>>   	ocsd_datapath_resp_t cur = OCSD_RESP_CONT;
>>   	ocsd_datapath_resp_t prev_return = decoder->prev_return;
>> +	ocsd_datapath_op_t op = OCSD_OP_DATA;
>>   	size_t processed = 0;
>>   	u32 count;
>>   
>>   	decoder->traceid_ctxt = NULL;
>>   
>> -	/* Drain buffered output even if the last input byte was consumed. */
>> -	while (processed < len || OCSD_DATA_RESP_IS_WAIT(prev_return)) {
>> +	while (1) {
>>   		if (OCSD_DATA_RESP_IS_WAIT(prev_return)) {
>> -			cur = ocsd_dt_process_data(decoder->dcd_tree,
>> -						   OCSD_OP_FLUSH,
>> -						   0,
>> -						   0,
>> -						   NULL,
>> -						   NULL);
>> -		} else if (OCSD_DATA_RESP_IS_CONT(prev_return)) {
>> -			cur = ocsd_dt_process_data(decoder->dcd_tree,
>> -						   OCSD_OP_DATA,
>> -						   indx + processed,
>> -						   len - processed,
>> -						   &buf[processed],
>> -						   &count);
>> -			processed += count;
>> +			/*
>> +			 * From OpenCSD programmers guide: "After a WAIT, the
>> +			 * input side must respond with flush operations, until
>> +			 * a CONT is seen again".
>> +			 */
>> +			op = OCSD_OP_FLUSH;
>> +		} else if (processed < len) {
>> +			/* Must be CONT and we have more data, so feed more. */
>> +			op = OCSD_OP_DATA;
>> +		} else if (reset && !decoder->eot_sent) {
>> +			/*
>> +			 * Data used up, send end of trace if we're planning to
>> +			 * reset. This triggers a full flush, even of streams
>> +			 * with ongoing timestamp searches.
>> +			 */
>> +			op = OCSD_OP_EOT;
>> +			decoder->eot_sent = true;
>>   		} else {
>> -			ret = -EINVAL;
>> +			/* Data used up and EOT has completed */
>> +			if (reset && cs_etm_decoder__reset(decoder))
>> +				ret = -EINVAL;
>>   			break;
>>   		}
>>   
>> +		count = 0;
>> +		cur = ocsd_dt_process_data(decoder->dcd_tree, op,
>> +					   indx + processed,
>> +					   len - processed,
>> +					   &buf[processed],
>> +					   &count);
>> +		processed += count;
>> +
>>   		/* Return to the input code if processing was paused. */
>> -		if (OCSD_DATA_RESP_IS_WAIT(cur))
>> +		if (OCSD_DATA_RESP_IS_WAIT(cur) || OCSD_DATA_RESP_IS_FATAL(cur))
>>   			break;
>>   
>>   		prev_return = cur;
>> @@ -683,6 +715,7 @@ int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
>>   
>>   	decoder->prev_return = cur;
>>   	*consumed = processed;
>> +	/* Pass last decoded context back to frontend */
>>   	if (tidc)
>>   		*tidc = decoder->traceid_ctxt;
>>   	if (OCSD_DATA_RESP_IS_FATAL(cur))
> 
> [Severity: Medium]
> Can a fatal OpenCSD response leave decoder un-reset for subsequent
> buffers?
> 
> When ocsd_dt_process_data() returns a fatal status, this loop breaks
> before calling cs_etm_decoder__reset(), saving the fatal status in
> decoder->prev_return and leaving decoder->eot_sent true if it failed
> during OCSD_OP_EOT.
> 
> Because cs_etm__dump_event() no longer resets after its loop,
> dump_queued_data() keeps reusing the same decoder.  Without the
> OCSD_DATA_RESP_IS_CONT(prev_return) guard, later calls feed OCSD_OP_DATA
> into a fatal decode tree, breaking dumps of all remaining buffers.
> 
> Resetting the decoder on fatal error when reset is set would keep
> subsequent buffers working.
> 

Edge case that's only for dump mode. When decoding, fatal errors are 
handled.

>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 4010daf103437..a77a48c22396d 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2484,6 +2443,13 @@ static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
>>   	etmq->buf_used += processed;
>>   	etmq->buf_len -= processed;
>>   
>> +	/*
>> +	 * No packet means the buffer is finished and the decoder was reset.
>> +	 * This causes a global trace discontinuity. Flush all thread stacks.
>> +	 */
>> +	if (reset && !*tidc)
>> +		cs_etm__flush_all_stack(etmq);
>> +
>>   out:
>>   	return ret;
>>   }
> 
> [Severity: Medium]
> Does calling cs_etm__flush_all_stack() here prematurely wipe active
> thread stacks on other queues?
> 
> Previously this ran in cs_etm__get_data_block() only when a next buffer
> existed, so a queue's final buffer never flushed.  Now finishing any
> queue's final buffer calls thread_stack__flush() across every thread
> and CPU slot.
> 

Flushing clearing other queues is a pre-existing issue which can be 
fixed later. And we'll soon not use reset by default, so this new issue 
where the last buffer flushes will go away.

> When one CPU queue finishes before others, this wipes active callchains
> and last-branch stacks on queues still mid-decode.  During
> cs_etm__flush_events(), it also clears stacks before
> cs_etm__flush_queues() synthesizes final samples via cs_etm__end_block().
> 

