Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716557;
	b=JiLQL8Go0ui3J33+SaSEWCb5yDStHh4BgVMzIbINJcH0cPMrEJ4nJyw7+N7K/2dt0MOu
	 iQ5XvAXKTY/5dGGZ6hVDKvsTuv8O0K9incQ0+H3Psub4T9nVPK+60R/PAvv/x+Sh4MziQ
	 yqM+3v+9cpxzl6FvEuRxWdICzb0eewUub/bVys3CsG55K59etNldjGtJbRrSKMod+Vnfn
	 Z1iXGc8oWlM9RvHnMLY9bMu0ACDdRC42a6LxPjAk4JWEdqeJW4ukN5U92tgESJifiaH6b
	 T3rA3A+obHTkgvGRUy1bddgp/GO9GFTFtr34ATsdA6SMcS/x77vCtCzYQm0vEftIi5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=;
	b=JYfAEJ20lYIrDeiPF21vHDvJEyUvVjQM9e1qfLpek9V4hEVyZwpmYXqe2C9wN237DyoP
	 Nkakh+9i2eBQddy9Oa6pPVIv6hlKaI2jOW8W7vJWJPh6kPQcoZ4K3efCMnVT2L43sakS6
	 P2i++RbULwwtsWKv2kSmSTRDecD0KwfTX4/FMNOKIBw+AZeN4eKKIUuSfnxwlTTsaGixJ
	 rEZ2Edq+ZzkTHtS4v5Qaa09zTxuvb4jgbIgXyeDc5VMT7Az+j+UtCO/ATi0x5RTINELdL
	 VrNmpZiL8hOIMA9BCwoQEbCPrW1B2aI/8VHWV3D85r7uQwzF8aqjC5lwJ1VbCFRNtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uh28Ti7s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hjr7R0Xc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E318C606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E318C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uh28Ti7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hjr7R0Xc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtLCn2793090
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 11:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=; b=Uh28Ti7sL7nggKjy
	qT+uUEnMjr3SFISdPIvcnkwHPEs+jKROloTOrtvrwJn8VJRJ8PVZNH0w7DKF806t
	z1i/EpADwV7iBQDkIAHOvlTEMXPoWvdAGlvQ5Symdv7cR4EO7x7VcSFVIbxDIXRo
	ZctLgeNjdYdZ2VPMz/A4gOamKdPmKEYj9fK/JyWgnkCkiwaKeHBQ3F7J7xrT7D+U
	Z1yzuBq/RHddGcQreg6aNLqpcGeBBWSEBvkrDpsICJRoNY+uxpYBuvnIZjvBhDhI
	XvZvwtXqqW/jACbAx0HZNWcrEHxYheec7aQZpUa1wir5kLmXC8HLbZGZ8OcHuluP
	hNYsRQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqsa7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 11:29:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso8207082a91.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798716555; x=1799321355; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=;
        b=hjr7R0Xc6N3gVe2ARBrPiL/coc2kss+Jto6b1OA+4TlhWGK30sG7iNP8rYFBtSI74c
         EIIYa1RVp4qbFSAJpXKs5X0fbdnZPiBC7Qy+kw854dcqxrc5Spsr0O9MQtnkfDbXGUXG
         af5o5xNi98MMWfZ+ygr8h7BDL1w7kcKfCUa9n4656Ua2lSwhyLEvuqydP35nWNvzJPQY
         a9urp2tUauF3D64S1agNFEcKuW5pg/2xJ35ad0prqi260pNp6xoIp75HXh0XU7KOIUSE
         nv+JjN2+FKnYOfucYGaZpL3WBBKadt7TQf0eH7Dh/8OHQZrKI8PnbrLY6EYKRjzwmmWX
         UoOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716555; x=1799321355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=;
        b=OmDAMl7oMC2nquDVgg+GPlJub9iOG8+FXeccTvzQdTborSszlNjuyaiVRp5m1IoYkF
         HrEBrLNM727/GQe5R16//S+v2qj5v9ciV2AASsLr2KUwVK2+BNDgDEN3ovT+Ccs594U6
         f0PJp3n1+wbGnRTFLLKuFE/LgVTNKSM0J/vh3lzJBzXa8hsx6IljzSJWsubbL1cIOfX3
         Oj/+IgVg1RM1qKcrESYNKw5u9nkk6tEBk+jcrjoI+aUTj47S4A2FQp5Hsji7AtJpiGks
         ZZHi5rwU28ozbEHDE13ICxT0OHmxC1GkpEhFgHGj7fRTYbZxbEHMXU7MwHKjoJPVi+/m
         sBsA==
X-Gm-Message-State: AB4q+uFbEVoW06YHYQwSQuH79wpyMol//dcmB3PxkyYEPI7yVZyHnkUk
	3oykHG9ZuR8jQdpBMWJoRedUSq3wytgcSW+jFBJqDdVSd6rHQet5yKs5UR9d5WL8wlYGlARLk55
	TOhsDnKsGyhwniItTq1CIeoGQ6HqbHv7RCu0rjtfBKbG28IhVMYd9B8W5Smh+qYTIVIRHwifFBt
	NjBCg=
X-Gm-Gg: AZFdTZc/AFq3pOkTKpMx5x550T7i5gneRNNCqVVVfvYEDIb3AFyvMfsdbN3qTB0me9G
	dW+C1PM+VrDj/oloJDhg255PjDrrY9IvZB+jIagespRF202FYqY0AT3Fe1ORVKVn2ADgpvpoHzw
	TwSp6mvSFIEJwjAJAw+0jp3OBOu39IxdAtITlc2VC2hRA/Rr1suhjAUJCMCUqovTxFLinkJrKcI
	OhrVKSip8eDW1LHcD26XWylbz0Yw9esBNFLJpb/ApbQKkYSi+qAAZOjPqPg/j7GZpQ8V25ss47O
	311gX3DPwLp8RdE0KQj39bGW/ihKTwxDvmLS3gjLGq/Y2CSK2qdOo7Lak5fSADf068henSSrMpO
	LqAGTKY7pTIHii2hdgMb0rgfQhb4pXfzrmrhNpjpmqMdnB8lBhKZ3rQ72UzxOk09qOcQalxfRuF
	k8SxGW5B88omTCEA==
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr20997034a91.44.1798716555128;
        Thu, 31 Dec 2026 03:29:15 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr20997002a91.44.1798716554558;
        Thu, 31 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff4bc34sm2108782a12.3.2026.12.31.03.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:29:14 -0800 (PST)
Message-ID: <71857dbb-46b7-4259-a376-f3ea5ae5fa20@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:59:11 +0530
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
Subject: Re: [PATCH v5 2/6] thermal: add hardware-binning trip-point filtering
 support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-2-215c58f5d3ec@oss.qualcomm.com>
 <sashiko-outbox-293868@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-293868@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 8QpUUxfBjqpv2GOUgIbFyww7FA8tvkwh
X-Proofpoint-ORIG-GUID: 8QpUUxfBjqpv2GOUgIbFyww7FA8tvkwh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfX4uMoclSOX+KW
 3FcyQ57PGqo9L6zVF9S34Jl85/zcPTUg9EU9tAP+Vj0yDErDdGDEbI7emDAilaIE3veiKL1oGIg
 2FcqOu8rVqSY6d0OS8gtNJxdmA8hayw=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b363c8c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4dmTveXXTCzemcvp1O8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfXz7SRxfXi6Gb0
 ekSYnUAcC1ovpoXYbGIe3xUwqOzR369Yv8VRsMMg9HpZGsI+tiRdci13Em1Ig1DQ3b34PIoYNuS
 /3kEhwWM2Jl+hRF2fPzIiJKSL/eZ7iHuUXn0LTqOqfWi+iat6uDeSMNy283ddazs/JjyAvlx5/0
 qha+km5UjsfhWUsxomQEmTPpVAyMVSh/Epu9I0foiczT1OkoZFVQWHZ+cs9PA7FgxvttJqhKBVS
 /shJyF3tw7CfCmDZq49RHlLGO0E+e7laghu5/sWB552yfyI+9+NB9Pzf/7AlexNFgzEiFrQQ4ev
 iKizpP46alVMgsSxMwDvjM3hdTHfK94cOn2KJv+YMVe/95w0FsIbEYTOxC6gPDBBfdwBPigXmSc
 3t1itKXHuLjVkRdn7Pdvja+7hdsvfVNs4tjURHppF+XYrtmT86t9xZKRFlEptOQvSarSzZyv+Hh
 x2UKdnnHZ7CXFjuvyTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310045

On 12/31/2026 4:22 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] thermal: silent fallback and unenforced hw-bin pairing in
>    thermal_of.c
> - [Low] MAINTAINERS: redundant hardware-binning.rst entry under THERMAL

All these are by design.

The silent fallback is by design, an exact bin match takes precedence, 
and temperature is only used as the fallback to preserve backward 
compatibility with older kernels.

The MAINTAINERS F: entry is also intentional. The existing directory 
entry already covers the file, but checkpatch warns “does MAINTAINERS 
need updating?” when a patch adds a file without touching MAINTAINERS, 
so this entry was added to satisfy that warning.

> --
> 
> commit ed48b921ca6237d34d535b7265e2b05246e1e067
> Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> 
> thermal: add hardware-binning trip-point filtering support
> 
> This commit adds thermal OF support for parsing the thermal-hw-bin and
> temperature-bin-millicelsius device tree properties to select per-SKU trip
> temperatures or filter trips during thermal zone registration.
> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 89e33ec33fda7..05082e2512bee 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28486,6 +28486,7 @@ F:	Documentation/ABI/testing/sysfs-class-thermal
>>   F:	Documentation/admin-guide/thermal/
>>   F:	Documentation/devicetree/bindings/thermal/
>>   F:	Documentation/driver-api/thermal/
>> +F:	Documentation/driver-api/thermal/hardware-binning.rst
> 
> [Severity: Low]
> F: Documentation/driver-api/thermal/ above already covers every file in
> that directory, so this new entry is redundant.
> 
>> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
>> index 9e96fb1b033e9..8ed0d5654559d 100644
>> --- a/drivers/thermal/thermal_of.c
>> +++ b/drivers/thermal/thermal_of.c
> 
> [ ... ]
> 
>> +static int thermal_of_trip_read_temperature(struct device_node *np,
>> +					    const struct thermal_hw_bin_info *hw,
>> +					    int hw_index, unsigned int ngroups,
>> +					    s32 *temp)
>> +{
>> +	int count_temp;
>> +	u32 utmp;
>> +	s32 t;
>> +
>> +	count_temp = of_property_count_elems_of_size(np,
>> +						     "temperature-bin-millicelsius",
>> +						     sizeof(u32));
>> +
>> +	/* A matched hardware bin takes precedence over the plain property. */
>> +	if (hw && hw_index >= 0 && count_temp >= 0) {
>> +		if (count_temp != (int)ngroups) {
>> +			pr_err("%pOF: temperature-bin-millicelsius count %d does not match thermal-hw-bin group count %u\n",
>> +			       np, count_temp, ngroups);
>> +			return -EINVAL;
>> +		}
>> +
>> +		if (of_property_read_u32_index(np, "temperature-bin-millicelsius",
>> +					       hw_index, &utmp))
>> +			return -EINVAL;
>> +		*temp = (s32)utmp;
>> +
>> +		return 0;
>> +	}
>> +
>> +	/* No bin selected: use the plain property, which is the fallback. */
>> +	if (!of_property_read_s32(np, "temperature", &t)) {
>> +		*temp = t;
>> +		return 0;
>> +	}
> 
> [ ... ]
> 
>>   static int thermal_of_populate_trip(struct device_node *np,
>> -				    struct thermal_trip *trip)
>> +				    struct thermal_trip *trip,
>> +				    const struct thermal_hw_bin_info *hw)
>>   {
>> +	unsigned int ngroups;
>> +	int hw_index;
>>   	u32 hysteresis;
>>   	s32 temperature;
>>   	int ret;
>>   
>> -	ret = of_property_read_s32(np, "temperature", &temperature);
>> -	if (ret < 0) {
>> -		pr_err("missing temperature property\n");
>> +	ret = thermal_of_get_hw_bin_index(np, hw, &hw_index, &ngroups);
>> +	if (ret < 0)
>>   		return ret;
>> +	if (ret > 0 && of_property_present(np, "temperature") &&
>> +	    of_property_present(np, "temperature-bin-millicelsius")) {
>> +		/* No group matched: keep the trip at its fallback temperature. */
>> +		hw_index = -1;
>> +		ret = 0;
>>   	}
>> +	if (ret > 0) {
>> +		pr_debug("%pOF: trip skipped: no thermal-hw-bin match\n", np);
>> +		return ret;
>> +	}
> 
> [Severity: Medium]
> Can a malformed or unpaired temperature-bin-millicelsius property silently
> fall back to temperature here instead of failing with -EINVAL?
> 
> of_property_count_elems_of_size() returns -EINVAL for an absent or
> unaligned property and -ENODATA for an empty one.  Gating the matched-bin
> branch on count_temp >= 0 lets a malformed property fall through to the
> plain temperature fallback and return 0 without an error.
> 
> thermal-zones.yaml and hardware-binning.rst require thermal-hw-bin and
> temperature-bin-millicelsius to be paired, but unpaired properties are
> not rejected: thermal-hw-bin alone skips the trip on mismatch, and
> temperature-bin-millicelsius alone is ignored if temperature is present.
> 
> Resetting hw_index = -1 on a non-matching fallback in
> thermal_of_populate_trip() also bypasses the count_temp != ngroups and
> format checks.
> 
> Documentation/driver-api/thermal/hardware-binning.rst also contradicts
> its own pairing rule in the Platform driver API section by phrasing
> temperature-bin-millicelsius as optional alongside thermal-hw-bin.
> 

