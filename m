Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977165;
	b=Fjfyc57YX0RNU/Sugoo3RxhCy/L7jtL13aSlebwJwiDaOWGzAATrPZeanit7lQz2aBLO
	 5B/Fv3u60PC1RgssIPDZKwwlKrob9iq+hc3TGbpYacdsFGrF9MqF55BsfUhBZbbFIAs1P
	 QhbOvGJwB0EvjGgTPk8R6Ytlvk5Apq1r4vYpQE3IwucSWPnsyx+AhJl39mDxH7PVRLjJg
	 eBskb4rfuQy0lHa2H+AR78kDmE7SfxZ3gUyeFerDnd9qTI8f0QK7teJq2wrBzdIQyVcgR
	 TSrvMo/aGBN+l3Kflh0TqoDfwYK0/K6GZdZy9g+wCe18BFh4MZj2WjvOCVYL5/SsuCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977165;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=;
	b=sV2/P23SEJAtri2MfOglnAc7YZ+uXbUIn9c5fd7mS5UsPoj38u/VIU/fMwGypbReZB2t
	 UtYYc/9QAurU+eNLyDG/ZHJLbsXMmjKXwDBgmNFSJKeLBi+37Eja01P0jon/xDpmXTVm7
	 nZpDG6eD2uaTsMOuLBuo4dny3wBF3YqVwk5SznhDTgA7GqQBdGW6RyT3BDuIe+0MgrUUY
	 ebAExlO1lxLX7fdeoOnY56aNGA67rbGjcN9gKZEmR7fLw5EToUsBAjlYU6lp+4D60+cXz
	 pdEm2Qcn+FmVPEklcrj3Ft1QUeXZlxGcUF1fvE4dWFp9KX1oOFNdS+Y8xhLGfdTmp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIMXAg5j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVshK0g5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44801606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44801606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIMXAg5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVshK0g5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JGNS3980568
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=; b=jIMXAg5joKnu3jqo
	d18XM9gF8gu1mrIWuHiP/45tW2VnPgnbJxqIGpFp379ksgMR/OgvEDAQ9YYUXSFF
	4kcbRTohnF5z43jBcGdd1BxkkX+AYbJ7VLz0XQDCgzFNb8lkok3q1J5Ua7JdZiJW
	gihR8v4imI6FbB41QgbHVfycw/5+fO89KTzAOl9O11xE7wO8k+CGfAfsWIiNUEFv
	NlnLfnCzKKYmpMdKsHtFD8nA5T4873UqOv6sKCFEJ7xmkXAivYWqwmzdyCKVxMVg
	QF3rAQWIK/w7FiZ/d1r7e1bnc9hXAZ/8/aBrpTbiznrr7LuCqOVzRVLd3nhv4k3w
	uYbLDw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gdby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:24 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3cce972adso663083b3a.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977164; x=1797581964; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=;
        b=FVshK0g53N5mNXNWGNm1JbplhzPly4SfHg6y8j6m7flM/LpP35R5C87XJrX6adTH4X
         trDoOpCr/WphBfvEBBr/Uu01CGrxVnO95JgXAoXjDoaOO0DVUsPacQjHEcgnXrvW4gwA
         TYbskipyxvtbymdVt1pS15e+bf62EZI6IlD+pR5s/SuL+wLg3hcWupXCG0Ui+1uY7oiC
         EADnemblIvH2dt317S7CV07zs2AhgwHYcy6HOYtW29fMMxvEkyk92k3AMNc2YSroQOYZ
         QHWwDYtV6SSUb4WEeD0EpPyaB4W1AtslIeD/hxwUkXH95v3pOosRfsEG9wWC61G+P5SU
         6jIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977164; x=1797581964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=;
        b=MSIxorxaa164XrU91ftYDpTRmgBrVc+CxCRu/BYAniK6zJja2Be/xeLOpYAtGyQytH
         +v9JokzweemhO5Fr6DmtFEUh1yaduSy7aIhJCi+6fVXGoAkaULdgAlPjgoqGQBa835Bq
         n7Xe/KyvavJczXDhrMVXbaaxjo0UPMIzUbSP1WNstytjQvxv3mUW1Jw9h04ay3ATiXks
         Ra6i3vOJZZh/Roq6+YR9hjhibrTADk8f3L+By9sxh4JmSqpc/zlZAYqaYn38IilO8btz
         ZRAVCXOCTA22mEPjadqCLBbxLRUqHdkrXivxS8uWJ8crl5qiaIsVcdIRuu1idNYDxnZ6
         MqVg==
X-Gm-Message-State: AB4q+uG3vQWyefoKdNWCqUCODYUqxwh915NK2ItFrR4cNb1RjuAls46K
	jJonT6S3jQ2CKQmLmkCtSVlswE7hN7bcmLqYEVQAr1u8+3BESkrEFp0H3pPnGYRf8hpumdBHAz6
	bLrC7eSQ0Ee+nyWSn0hpID6qALKy553emZDHGxA7Wt8HMFIkrHfqWndB7qEg5g5VyEi7y6dAEUM
	H8I1g=
X-Gm-Gg: AZFdTZeAWMIZ31hzYdJszimj1Er99guWz7zghRghBkveBz7nGnpXnitK13xt1sZatFj
	NYC8S4BhhSg+eIBBKWn5ifxnPD27FXSjXNw4nz3bzfxXvNV7b0BOAkVRnLp/3S3lx1nq+1eazpV
	O3qqcXObWfyyZR11jFEBMLFWcQtMlqGXqUCtGr9fbGcpNXUaO0dKSHt/zlfkt5Cy73/HZFr/Mn0
	QUC3XEAo3tetTMjRUqGocvEo1UpMpYLFmejjuiajgc3ZXRTTC/vSpxaaKwBhf7QAe3wjfL+nUwM
	yP8CARpLkYU9adaQPLtDQyvFQGXpCpRGSidV/abMlKF4/ATvZwrNvdnLVYX9oArhLNr19qNv6T/
	MVQrtGYE41L2NFg77p+cZGkR/l9E/5exHopLJPzYz9ZE+qE10EsaBsZ8m+7dOziWxsPUBzG9coG
	IEH5kNR/eN3djILSo/tfENgCUajBzrmlZsNv34+uKWSw==
X-Received: by 2002:a05:6a00:a90b:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8e7c469c298mr2358222b3a.8.1796977163766;
        Fri, 11 Dec 2026 00:19:23 -0800 (PST)
X-Received: by 2002:a05:6a00:a90b:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8e7c469c298mr2358208b3a.8.1796977163338;
        Fri, 11 Dec 2026 00:19:23 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1144591b3a.10.2026.12.11.00.19.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:19:23 -0800 (PST)
Message-ID: <752e0ee1-881b-4133-9073-42ae79043a0e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:18:25 +0800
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
Subject: Re: [PATCH v20 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-8-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260682@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260682@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfXxdOfEo0hOXcU
 5WvOCThXa47oOKsvmlysF7SIUKmynwnm5btI9UKrMolQxnWXoAvkAmV9VT8459y01Ey1BdpwY13
 Wvb9hjkDtKkRZt/Nq4szkyuNOBD2ObaOE1jY4KmOAwQHei90OyrS57LfkbdT4f5Y8pE96yaGQfF
 agAl8hUne099H7R7W5MiHXAEWR4qkxJ3z+wzNdMg+zE9EPiwHn4ZweDghTiEn6qk4NqAMISMjKD
 hndkK/CZ88MkkzYIsV+5gnAkc4njaVeoobL0Y7JmKlTRV8rnJ3jVwvJ6kahkEijjbkzPtMGa6KC
 cSBOb4jH8KudX64+gm8rLbAAFh9Lnb/W41hZ+/QPKNbogqbAdt+Lk9hL+kUS5DhUMORW7gDeVUr
 T651hpSNNfL7RE8LvxBlmZkNWCzYFJsu92NtXg4270u1gd6OhVYU4NtiEhEDGg22ie6LruQtFA+
 P1D+69tAWLkfTCRZHXQ==
X-Proofpoint-ORIG-GUID: 6YUtqmEEYobWuiGkGPUvJoHF07c6xfeW
X-Proofpoint-GUID: 6YUtqmEEYobWuiGkGPUvJoHF07c6xfeW
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bb20c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIXfx2tL4FwGucmeWb8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX7r+WyPN9C9Vo
 BmFgxc3hdfZi5BBWJB/V/8zcS8eAOL2OFCHOTQDfn8aTez89bJbi4Hv92POREQP+u1hylZ1vX1m
 NNcRmx8W8x1y6fRi5qSDkD7xWXWk2vQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110032


On 12/10/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] qcom-tgu: tgu_dataset_store() silently truncates 64-bit input
>    to 32-bit
> - [Low] qcom-tgu: tgu_set_dev_caps() collapses DEVID2 timer/counter
>    fields into counts
> --
>
> commit f15be7011caa3a1c6c24334e487c8befcaf34a39
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add timer/counter functionality for TGU
>
> This commit adds per-step timer and counter support to the Qualcomm TGU
> driver, including DEVID2 capability discovery, sysfs attributes, register
> flushing on enable, and ABI documentation.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index 373b7d8865a2a..6ec8373762bf6 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device *dev,
>>   		tgu_drvdata->condition_select[index] = val;
>>   		ret = size;
>>   		break;
>> +	case TGU_TIMER:
>> +		tgu_drvdata->timer[index] = val;
>> +		ret = size;
>> +		break;
>> +	case TGU_COUNTER:
>> +		tgu_drvdata->counter[index] = val;
>> +		ret = size;
>> +		break;
> [Severity: Medium]
> Can writing a value larger than U32_MAX to timer[] or counter[] silently
> truncate it on 64-bit systems?
>
> tgu_dataset_store() parses buf into an unsigned long with kstrtoul(), so
> a value like 0x100000000 succeeds while dropping its upper 32 bits when
> stored in the 32-bit shadow arrays.  Parsing into a u32 with kstrtou32()
> would reject out-of-range input with -ERANGE.
Same as 4/8.
>
> [ ... ]
>
>> @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>>   		num_condition_select = TGU_MAX_CONDITION_SELECT;
>>   	}
>>   	drvdata->num_condition_select = num_condition_select;
>> +
>> +	devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
>> +
>> +	if (TGU_DEVID2_TIMER0(devid2))
>> +		num_timers++;
>> +	if (TGU_DEVID2_TIMER1(devid2))
>> +		num_timers++;
>> +
>> +	if (TGU_DEVID2_COUNTER0(devid2))
>> +		num_counters++;
>> +	if (TGU_DEVID2_COUNTER1(devid2))
>> +		num_counters++;
>> +
>> +	drvdata->num_timer = num_timers;
>> +	drvdata->num_counter = num_counters;
>>   }
> [Severity: Low]
> Does collapsing the per-slot DEVID2 fields into num_timer and num_counter
> mishandle sparse hardware configurations?
>
> If CORESIGHT_DEVID2 reports TIMER0 as 0 and TIMER1 as non-zero, num_timer
> becomes 1.  tgu_node_visible() then exposes reg0 and hides reg1, and
> tgu_write_all_hw_regs() writes TIMER_OFFSET(step, 0) instead of the
> implemented slot 1 (and likewise for counters).
>
> Tracking implemented slots with a bitmask or per-slot flags would keep
> each slot mapped to its hardware register.
There is no hardware configuration where TIMER1/COUNTER1 is present 
without TIMER0/COUNTER0, so this comment does not apply.

>
