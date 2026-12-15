Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334969;
	b=e2/bHrmpFgs9eFW9igk6YfJ8b1LypQN9fwwRUKKb0dPS4PjXr/xsYnXV5CIafSgYkgt5
	 X27NSi3EHbspoKzzUsDREkGXaiN4Nfd82nhZthbhgC6yBxTDRsUe74p8zm0/klyPVVcxy
	 uV3zY9oB2KacTW8KxH0hSZV9UpSI5F1zg4BcZsKCrTFcN7hq/7x4XaQjNib5jJ0k4ntq8
	 MOwbyV6KbbxlgMt/eqH7dNl0HVXJW4J0wPqhFLTvii9VNEfR039960Qq5bBdowauzyb0k
	 JrucQWsG/YHSRW6cC3+h4JBuXJ3frTr/sHTwynXyo/QKVGxwWru7/jhOMKRP+gkodng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/Lm/cxP70JnfPzILv8ZkKmFJRUEw7SaDJJ5HfhR1ylI=;
	b=3qu8Ydp+QN9zmnmzpf0q58CKX2WI3EuBaSfuP93z7geeXMJ5RYi2fVLInuBRlBTHTVWi
	 9fksSvhVeGnSKu2J85jltsteZN9VAds5fONM98+wQqWIoRTNQJ3B/5qVc2InQk2oSC3UN
	 bIrmcqN1mrqJl2+uWbxxTrj26mZrclY9XNUiv4/GHPr3u9yNyAm+LlI9XIbKI0bWiHjga
	 9AccJ05DWcxAiGmJk3bTcmYvfhyBGqrA9Hf4lKLaVwu/YumEsNrapMCoxv450SBLwmdsf
	 QQYk6bRF7N9IsYqpyA7qFhJlT//Fl4Lh98x1/a6bIFZy3/iLs9cO2F1SO6rCeY9xmFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ut8ifHH0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA1B606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ut8ifHH0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so449689f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334968; x=1797939768; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Lm/cxP70JnfPzILv8ZkKmFJRUEw7SaDJJ5HfhR1ylI=;
        b=Ut8ifHH021R22aFgzEBhKRQAVcvkJ412c2X9mQPBVguvaCeOufH3C5fDsCPkTn1MFO
         6w9Irv1lyPVkR9SLgJ6rRoEoX6mJ4b6lZfaGfvq9oTHEIeJEfQrpswsS9T7WS33ihMaP
         dB8vVcKxvD7fRQe4qhuuz4QFvk0l7xrqtjxE6LcnYkDbN0/XpqGdgmk282IYXxGKqmcC
         SmboRxwzEJMEGc7HuQ8BZ7fn1ljDmp5YqLk5CAz/uxCtagaAKePljxVBEN6BgSgaL936
         L8hA1PEcHc9kNSqY9y2pa524Rt4seVx6WaXt7dX/JbNPeHfsuStuLyGAGuEn+8pUQ9eK
         M/VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334968; x=1797939768;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Lm/cxP70JnfPzILv8ZkKmFJRUEw7SaDJJ5HfhR1ylI=;
        b=wi9P01RhTQLqGPj1n6WINuOSQSndHKSNYkhKn7as6IPrTpOCvsRt0MUqXms6g8bJEx
         NQ1gy+l/Hu22MNTHmyD7DrDqvE2NmzEf55svhHJDikxf9XD/P6gmPoUn7UKj3ZzbSBJT
         Mo7/HsxDfZxnoLZC9WmZek1tHKyiP7oPZH4jXZyznuWQM7qkHAyq4FW9Dn8MvvyojRIQ
         LHtmtpW6y8UN6yjvVLNWE2NRihFf/tZSChq8HCjz6wkC2enHiE8w+aWJuDkZHleq+MwM
         HiVhb0ruq2ayppF5yPuhqyDHTtF72JkEvYSOWclBCM8SVqdeBMEwpA+HLnBx/qch1G/K
         g3cA==
X-Gm-Message-State: AB4q+uGT/6cfMam2iHkl6lpRjIIlDJkIwdpPTv1Dfm9UYHzKu4F9XuWB
	Biay0n/fDIjd27mPN4sTBa6M4//uRfI82cV5KFlIlpPqVBfKl6s31cMqyNUtG5xA5RsJVQ99Bfe
	j2B9GqSu4lg==
X-Gm-Gg: AZFdTZdp6GBOWP0SKEm4wP3hv2cZ4kMrraRBiRtMRZLumuTtJZZwmaP8tKBvIIv7pjr
	r+cpv6AJ6UMBYkxnOb48Ov56O4l51pnxjuF0G2nb++b0pss/9DRWpnG/9GfGoa+ayPpYn+ByI84
	27GaSaIIj6kcHdOOhZ9ElA6/WiuXwrHiuNVvEvxZICOHW8kSGyndSxwZyUeHqSTGnG1/Hf30wOD
	Y+LbhKW1yhkDTfLEYSVu8XzueGkzAwhSQLtkk8p4tLZlPfhEM/4qA3JDUwHTbSbgQd8owF74ji8
	AR5NqltbUI5QbvopZMKCJYlLEBrQXXoiShl5+W+VNrrc/jjBGARvYPmF4YwRlLbyDzX/C3ipUCS
	Yz7DaHCSq0Zl1ANBk1XnqK09CU1olxFfKKmJ1qqcDze30+BSdI1PstC6OCdbTH5fpBSjxw8XzWG
	m1P0Ruas+kPVRBz0zbkfA6aoI2Vm+PDuEfRm8FIMQSvlAWB+S56d+rtWQWehBoz9SIAUuPmbMfz
	XDoYc6eyDmFIvoSIIWz6Mnt/xQ/06tcf4pKKlV7ZOBdgd+aPlOepSw1oeRTiBlmMi80AFASDpkj
	jJdU1aN1eDc0JOjRKzO/gCzEt78M/lfbJM0=
X-Received: by 2002:a05:600c:3e19:b0:4bd:8110:259f with SMTP id 5b1f17b1804b1-4bd811027fbmr118002455e9.31.1797334967714;
        Tue, 15 Dec 2026 03:42:47 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm250236215e9.4.2026.12.15.03.42.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:42:47 -0800 (PST)
Message-ID: <9d4d3c62-1366-42e2-833d-2466d6f59a15@linaro.org>
Date: Tue, 15 Dec 2026 11:42:46 +0000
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
Subject: Re: [PATCH v3 14/36] perf cs-etm: Handle PERF_RECORD_SWITCH events
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-14-ded477841da5@linaro.org>
 <sashiko-outbox-268846@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268846@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: guest switch events pollute machines.host thread
>    table
> --
> 
> commit 2dcb87a803d25f82908e457233c512122a128689
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Handle PERF_RECORD_SWITCH events
> 
> This commit adds handling for PERF_RECORD_SWITCH events in CoreSight ETM
> decoding and also associates sample->pid and sample->tid on
> PERF_RECORD_SWITCH_CPU_WIDE events.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index a604b1a5d3ab0..32a2f4a32e85e 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
>> @@ -3038,12 +3038,25 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
>>   }
>>   
>>   static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
>> -					   union perf_event *event)
>> +					   union perf_event *event,
>> +					   struct perf_sample *sample)
>>   {
>> +	int ret;
>> +
>> +	ret = cs_etm__associate_tid(etm, sample->pid, sample->tid);
>> +	if (ret)
>> +		return ret;
>> +
>>   	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
>>   				     event->context_switch.next_prev_tid);
>>   }
>>   
>> +static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
>> +				  struct perf_sample *sample)
>> +{
>> +	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
>> +}
> 
> [Severity: Low]
> Should cs_etm__process_switch() and cs_etm__process_switch_cpu_wide() skip
> guest events with perf_event__is_guest(event) before calling
> cs_etm__associate_tid()?

Existing issue, and we don't care too much about guest decoding yet.

> 
> perf_session__deliver_event() calls auxtrace__process_event() before host
> and guest machine selection, so guest switch records (such as those
> injected by perf inject --guest-data) reach these handlers and get
> inserted into machines.host.
> 
> If a guest TID collides with a host TID whose PID has not been recorded
> yet, machine__update_thread_pid() refuses to overwrite the non-negative
> PID later, leaving that host thread with the wrong PID and maps during
> CoreSight ETM decoding.
> 

