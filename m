Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334491;
	b=GiCM1sO9yA3obB4xAXaGUJf8RyuGRcG6UN+ED+I5L0AUV9Aybl+e9goDUy5V59HgNZOZ
	 AX+QQ3l1cp396if7nTbzGPbhZamMji73VZ9na7Fy2g6EEsSj9dExiMUQg+qU6n0SKmcCG
	 8mRGMeuhvP99OpnP6Vnl8mlOMndc6CXAwFquUCmn7Ym7BXrc245izbD2A/uC7IsI2untw
	 +7Ge6zNmjmjcI0EHSsgZkzxbXh3h7Y7CxhtQhBx2G6HgHu+fYxKOm+TZ3HbyfTZThuJGL
	 19xTH+yg83WUNEL0bDg5fCzP3R9IR5GcxObc7eA8m9v0uAWp66Sz+Y60xfBcMSqDA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yf8Q5yHG0yfFbYmzlBhenc6FarC6Vh2Z3purXKOPNMI=;
	b=GxMfgU/50vKI0So24blSYAQ5FaU8xK6BM/GU1BeooGVmWuLXTFWnhVfHnJI97DXuvXIY
	 Oz0OaMkgf+5DJ0K+aj4H02eza39uRqKjkInXl0ePyS8Jxa2MdmFx3UhgU1O8hDPsSGW2P
	 KzMWSkrDuQ0c6qRlfCyRJKEKmtL4860ADrlw4GoYmbXJ3Vgdm85k3z6xukfTIuLjgizQi
	 v8llB07B08oPuNffVSx79htQMHuzXOzjIZ7LB82anUXhUxg/MtLYNVezFmEHiBSOhHdFj
	 8LxVArjzvCLFiaFPhwNz7uD247MGMniV0VaElgvx1ekel3mZpMU2Rk7rlcabaRiBXjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EVqYMfBi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9C5606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EVqYMfBi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so421354f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334489; x=1797939289; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yf8Q5yHG0yfFbYmzlBhenc6FarC6Vh2Z3purXKOPNMI=;
        b=EVqYMfBiCwvERtxRSuHQtJjICNIOISBf1I5zmXfPO5IyxbAQbde/pil/3vteiNHheH
         PG8OyanmZ36MpIAzIwwYYjf+vJn+0FcdlhmoU6opw8XjPhjCfGFlkfVyeEdhJtWhnkdL
         uJy3ED0TMauXn0RsWRB6u4KJfrp7t/9EzLtVQ+aoeKuaChrvF+lah8kvkm9OcMBRNOZn
         5oQEhmJSIEn0gU4rmPAChffFdDxLIMQEhVMp8j830pQ64mVvWL4auvC6H0OJEWUNXB8W
         G6jM6izCKYhaogmKZJcOyK2zUTXFYRxgtpYB1jojlCrfUTiugRY8hj5ixekmSZkS3ImN
         qhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334489; x=1797939289;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yf8Q5yHG0yfFbYmzlBhenc6FarC6Vh2Z3purXKOPNMI=;
        b=U8f38CnNe1QDlmoyId9tXCq+gtnheff8wKUjOzhFKMAZlHeSkAuEaApkCLrQCKCX0b
         3HqOBXllvgYiHMfIdhDpSGeIDHYxE/Ga2d1FKMZv+GCCv8AwIk6iK8HRqn+W3sEWqcy1
         6DQDr2LNabG3QngipAN4QUgFzZIrwJp8rpwyvxtqgI+f6el6v6JpY32ytt09gd+4Z5Ed
         U3nFwhBBhw5M5qz1/v3XSuGNofKlaU3aIGBu1OCgrev2CBC06QuHMkZ1YuvML95xytkz
         5oewqy1AVTtZRd6DSLoSJve1qiwbFgOy3KbziRr9/E79DeWGgeS4tyXw8NwiBlMnTr/n
         xU5A==
X-Gm-Message-State: AB4q+uHIiTexeBO3xyJvPvnQAdeC3uUotc2FJaN+DUlo/1SAwOpLVHfk
	OJuBqb8HO2M2AA/oYZ2QKGMmcL/9d6Ou3y9im3T2Wj7VLccTRcsjTN5NY/rSCa0jYwCpqTOl02C
	e3fUNgK1IHw==
X-Gm-Gg: AZFdTZdidjJFRSPy7/qqYorifn/FIq0W5JJ2ug8xZCJ/+5C07W87xIH+QQ7DmK+nMgu
	4zGVGuswS/GZZU46sl+uc9+Qna26tlsB91lBIsUgbML2cN5H6sGLE8ClRfE2YlGG0MCzKvy3mD9
	yrQ7xFpJkwJhs/UCirP6vkjbQo42spAFICQ9YYxFrckBl+wflzph7lBTOA+tZw4LsQrlnQ5v9B0
	JLrg0PbXQOrhsBsq74GGdEN4gnMUJUsybw8s9XTmeINyCmIqjIs1238B8iat1zyXQst4cwpdnYV
	5YP0LaqiHAwsROw481x34yDy0Oc+k9izWE0v9nL+T9WbNYgh0zUQmK8nTjkBKNeAl73XL4BpDFd
	/IzngcGXktM76DfvHDgKCEzOXp/iGvcdb3ByRT+YOCh/igIj3d2p1fZ/rUai0nJohB3IM2Cw2oy
	ox+0G7yf5VPnxNZi4/QV8CDTqAj+audkQvbPo9ZWB1G8tq3luLneZ/ZDtB7DdPR4GYOJ4aV++pY
	HqUN5O+HrIs7iuKYaqrAGXA3CuCljfF4uuhvS2NTpIIQlTH+T7GqWUzS6nIBeec1M7BBVE417lU
	NoXwnbkmIRZmNpec7ErLYgBkPD/fq4NMbQ==
X-Received: by 2002:a05:6000:1848:b0:4e8:45d6:a605 with SMTP id ffacd0b85a97d-4e92496eec8mr2765146f8f.23.1797334488841;
        Tue, 15 Dec 2026 03:34:48 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm2992921f8f.24.2026.12.15.03.34.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:34:48 -0800 (PST)
Message-ID: <14e44283-4bb6-413b-af74-579c0dba0245@linaro.org>
Date: Tue, 15 Dec 2026 11:34:47 +0000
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
Subject: Re: [PATCH v3 06/36] perf cs-etm: Don't read past the end of the map
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-6-ded477841da5@linaro.org>
 <sashiko-outbox-268823@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268823@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf cs-etm: map__end() subtraction in __cs_etm__mem_access()
>    can underflow
> --
> 
> commit 3b20b70652eaec83a09f4b816dc38c0995bda4b4
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Don't read past the end of the map
> 
> This commit clamps the read size in __cs_etm__mem_access() to the end of the
> matched map so OpenCSD does not cache unmapped file data past the map
> boundary.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 0bc54c281ad4f..0cc525e88b06f 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
>> @@ -1215,6 +1215,12 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
>>   
>>   	map__load(al.map);
>>   
>> +	/*
>> +	 * Clamp to the map size to avoid putting unmapped ELF file data from
>> +	 * the .so into OpenCSD's cache as map data.
>> +	 */
>> +	size = min_t(u64, size, map__end(al.map) - address);
> 
> [Severity: Medium]
> Can map__end(al.map) - address underflow here if map__load() shrinks al.map?
> 
> On the first kernel lookup, thread__find_map() matches the initial unloaded
> vmlinux_map.  When map__load(al.map) runs, kernel symbol loading (such as


No because kernel maps are already loaded at this point, so the 
thread__find_map() is a nop and the map__load() gives the correct result 
the first time.

> remap_kernel_cb() or dso__load_kcore()) shrinks al.map in place to .text or
> the _stext segment and splits other sections into separate maps.
> 
> Because al.map is not re-resolved after map__load(), an address past the new
> map__end(al.map) makes the u64 subtraction underflow and bypasses the clamp,
> while an address equal to map__end(al.map) clamps size to 0 and hits the
> len <= 0 error path after dso__data_read_offset().
> 
> Re-resolving al.map after map__load() when address falls outside its bounds
> would avoid both cases.
> 


Having to call map__load() twice every time seems like an API issue 
anyway, and not a usage issue here.

