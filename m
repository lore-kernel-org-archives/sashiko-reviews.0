Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356667;
	b=PHKxcLKTPqugiZ2/ANitOclRvZYzh/flpJnyqoTMg2CAjp03oGJ9tj+zRkNcEImHaHT2
	 8tGlhuBTNPnwrUcjzctglrkNjA/JIq5AtRu+DGRPK9FVC9H8wBEpPMzR2+f6yq2uRs6Lz
	 YUsgU/P+KxrLt1xuACKBQvQXfth2N8KowzrVR9DwyVCG/P42BlQk2eAmMjbI/4P3+j4wE
	 s9DwQzMJM6AvIAXwddcyRDLnKgwKQ98PUAk+LJSZeiKRxg52ZcUu7xy37d4rjHS684utO
	 KhlqpFplKuqJaDVT1OBzChR2OWF1m0bfkPNEmifPuNLQL5kzpmUzNzMjVqoqEyfcM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=V9tSwsu8PvRVwvxzp+n/xW9l82ZvjuWRNWPxPmRZqPU=;
	b=3JOIgECwxTqJWaYXJYgEC5Q/8pHkh0U34aejCbqHv2xGpVHxD6gbYiuIbar+oQrBnpGa
	 11AP/BueewuwuXUko7lUFNc8BAXFq8xB0CmA3mpCEGlSpkOIybLfox8Q5jaLu8lLc6ClH
	 C5eKKgGrzKye7CryFEGPJ+kMnNSRX92yXjpgDVeeElHFeaXs+3Sc2eQ+I93gv6TeBDNNL
	 ypjs0JWK+O7qEDV5pVVLXpqyhbTCWNavW3RUFSieJIFMqEkAs6z3MTjtvOyct9ARlkHXV
	 66A3k7BN92Y31UccxvidvmhLrD7vKNgQ/Ijky2lJiatdVbXBBUm9mqIvYsLNVN+IcWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5vQGgHm;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D37E606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D37E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5vQGgHm
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so717022f8f.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356665; x=1797961465; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9tSwsu8PvRVwvxzp+n/xW9l82ZvjuWRNWPxPmRZqPU=;
        b=g5vQGgHm8CXlhR6OQueLwZVroqC44bWwP+3r3vOofQ4BPQ/scxcHHq2v42FXGhy+2k
         p2ycFoj5wLiTeFLNXzTrBKo5H9Gy9RByF6J9o2aRnUj2LCe85IzWlG+UMSQi18cGuDQ8
         51kR5ZQPxetPUMv7nIEoHsN0b3LPOtiwIxzvOhXdOIOzdmqzDCP22xSoLENfUbsJfhZI
         IlrtfY0zXSRoVV1ugfPTshJBwtMEX0lNADJPx3Z/hpjsffka3iag5lKRj6TZ5pBEcjYg
         /VDpq0z+LQkDVFPpbUyXk/SF50mW7dgEbMiRMFXjIPXDlIFOgwQS2qewoHKzbKUqi23u
         4GnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356665; x=1797961465;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9tSwsu8PvRVwvxzp+n/xW9l82ZvjuWRNWPxPmRZqPU=;
        b=gp9/el/iJg8u9sIwlWR2X1du1+6OZwhq2NJSNBVuTdqekWfI/dSvwNN3Kp+30VXY0i
         +0Euu0qN6iG7dvXtPijAAKJbJRKCXIWk8zHnEaeo7mv85k9NhF/PkDyrMcI0bWWgAwni
         jT2RJPudHG+Jx5Vc9lM4surWh18a4Hy7cMrCF0ruPj1NECURO6UHp9+WPudvF+FQL1QG
         RzwWEeMi7TVV0jg88WYrGgZ0CKtgpKG9DQH+t2rq4ECE7Y+nTG+UUqWK+snGvoXyFE9/
         PZuEBlyYOCE16LmyxylrxDUpse6L72TnWrl9uiLSun/8bgqdkfYyz9dtQCCOKRmGfYK5
         zxlw==
X-Gm-Message-State: AB4q+uE0sMVc7D4OheT29HOJXgEhsx/uVV6slHkV3jNfwv85fRfj3RuV
	QlShmIqGIqPwwe8PryLLERC7Fh6HjJG8IEfXrMwUct2/vQuh0SycLTHMrEQVXICW91g=
X-Gm-Gg: AZFdTZfcWR7qQVZtZh3F84MmFrtmZMoHXw9TGDd76YSOmqvyNVCNxvyQdVMEZn7cc3O
	evYvaXBM5fxQlOhEdTWb6uJPMkwpJmRMOoZOkIPGGLrDH5tg1gMcM6oiG44zmpYBLQQESbBC1D6
	ygZDNhdCGdP49hJQmkzH4lZQHX0+v1wbW8xI2DA0TWSbtjTmHFz9dKPfs9qLQjJcsp4MRROMZ18
	Txk0NmL+CU8EI4JjVpUd1crbCZjPPJ8DDkaF8hckZj29IvmoB7F4hBIYAQZiXLKFIFq3O/A+ikD
	XV6ojbqYL95wAhF0lTJVpkRT6oUUkUVLSrnfhSzmVzyPNbldigZoomAJdKP/nNJiyF/92xXVsS5
	e/WwcdnhBUePegBVUjB8sFMJrP7Ai7jxbzCCQw65XJ+hjqlApJyvx55a24m8e08iRni8XK6XGbS
	MDnXNU0hCejlMjks2GnPowXGxeNZE0xPJSjfh3nlQXCL9kYNr6KBFMo6o7prkwBVaFb0SutTZjj
	GcAK3Yovw/qWq+CusA1cVUs7ch/9k4VjTjgrG0CisSWT0/o+t2MhAiQJxw6edHnknm4jjkUGuHc
	awEGGTP6jF6aH7/7eTW1qnOSfGxdgG1ULrqDxCytA6cDtZdVbmcaKs+zkX/OVrTaiKU=
X-Received: by 2002:a05:6000:188e:b0:497:9e2a:b1e with SMTP id ffacd0b85a97d-4e55a8ce61amr19753518f8f.9.1797356664875;
        Tue, 15 Dec 2026 09:44:24 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295279sm4538805f8f.50.2026.12.15.09.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:44:24 -0800 (PST)
Message-ID: <6771c80b-0c4a-41d2-9363-3ad072803591@gmail.com>
Date: Tue, 15 Dec 2026 17:44:23 +0000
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
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test object loads with a
 narrow BPF token
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-4-be792d64622b@meta.com>
 <sashiko-outbox-271122@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271122@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 4:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: missing FEAT_PERCPU_DATA skip in
>   obj_narrow_percpu
> --
> 
> commit fe545c1d83f7aa8cf14dd1006d96590acbb08ed2
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> selftests/bpf: Test object loads with a narrow BPF token
> 
> This commit adds two selftest subtests (obj_narrow_pre_token and
> obj_narrow_percpu) in token.c to verify loading BPF objects with a
> narrow BPF token that only allows CGROUP_SKB egress programs and array
> maps while unprivileged BPF is disabled.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
>> index b16b9b4d3d456..c326ee1040dc2 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/token.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/token.c
> 
> [ ... ]
> 
>> @@ -1307,4 +1383,8 @@ void serial_test_token(void)
>>  		if (kptr_restrict_orig[0])
>>  			sysctl_set_or_fail("/proc/sys/kernel/kptr_restrict", NULL, kptr_restrict_orig);
>>  	}
>> +	if (test__start_subtest("obj_narrow_pre_token"))
>> +		subtest_narrow(userns_obj_narrow_pre_token);
>> +	if (test__start_subtest("obj_narrow_percpu"))
>> +		subtest_narrow(userns_obj_narrow_percpu);
>>  }
> 
> [Severity: Low]
> Should obj_narrow_percpu check feat_supported(NULL, FEAT_PERCPU_DATA)
> and call test__skip() when per-CPU global data is unsupported?

yes
> 
> With net.core.bpf_jit_enable=0, per-CPU global data is rejected with
> -ENOTSUPP, yet feat_probe_token() falls back to enum bpf_features in
> vmlinux BTF after -EPERM and treats it as supported.  skb_percpu then
> fails narrow_load instead of skipping, unlike test_global_percpu_data().
> 

