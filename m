Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977163;
	b=OWyKJTlbPcv3ZKQNy+paLCug05d2oJ3lXjF0Rjwft0/zq2+ELaCgoB98j3deJTyzWFmI
	 b7tbVg3Z7tujLCeg4f7lWsxxxCmnce+hOmJTttdhQpdD/vdn8W315PyRZ+eutuoMmPBjA
	 bBeTJ+0FlUNojv55rKRuvllVyjO8JankUe4LV+IlTAiHSbjqYmPz2imi89ENdIiVdOnF+
	 keqiLuFG+e9dMoh95ui1TVv1OAQbZ7/yCA1ch15F5vMTrN19hJsRmzx+lQQb9KEaP780C
	 KmxqT89wRUFCRPFT16TQPQM+mdHk9KTX/DFy3wR46fgzerb+HbRvprNxVlIml2DRH3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=;
	b=RuqafRPpyffSmytpek30MPL6oUGjhtBeqegiTOQHjZQUGrWgdWNc0CgoF2tzSFxEXgyz
	 pzxWFsUPBZ/6BK8eppxjPlao2RZDM/IslviDDub8ggZbaCZuA4d8Jl2dhUoBSEGRw5QjV
	 J7tceH+YZQRxV2dxgzCelgUogi1GkPdlb6mtQaQZpCe10GfgEn3VsToDjvW1hrKXIWiIN
	 cf9BrC1mBVQ139Jwy17mnY8eNKct0iZPyHp4MHKiy5XDFurdxWHGQIgD/mzVsGp7dgH9w
	 PmVDgqmO74scgbklV01Y0muvrhrjwB45TM9nYgWLBKobfSisdymgmh/GuUH6H7PDhRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O36cvyPT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fEBV+nP3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2639606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O36cvyPT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fEBV+nP3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uW041486812
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=; b=O36cvyPTMI5lutrL
	5VRPfO21dK6hoGO7TUuaBPfYPhpXGm3LiFjXA9JKcKw2p9Mhx0/0Pdfybxc3LGx1
	QxauFQKjbdndkbUJO56GH8I8cIdgqrcGBbIE7gNCJ6POr9pEgT3VhoDr5ycLUdBn
	yTWx47c8pPkHr3BlvYT04S8bF4k2y5xfWixaiBL4RLcvjBJiVAiiygBc3Vntwumf
	VMU7BhZeYtsOQoAo/xSPy25dNzpTaNPhSwNperR7W0vJpqiZTghJszO6Sibjb7Lr
	bfmJSgjLFE9R9bCKTRe9UIPi4bArG7/a9O5TF00ECE17h2eE7Tcqx6kfclVeLYIo
	Y+ObAw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1teae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:21 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e386028a0bso735151b3a.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977161; x=1797581961; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=;
        b=fEBV+nP3EV3sgHkmKt5XYLTSSLf50OpbcQZgXyQ78qBX4zAer6/jAP9SK4FzWGQvGX
         jhAGqdqWsW3Aqj9VOCX2i9FaEC5BEymmNe9zDRpRyl2gSyxxDU/O6P3BIYLU7XDzmvP8
         XV19mWAZe5fFunI9WYEUmd+hhq56VfMJGLZ0D7AWo6snysakoprnAd0TpBvzBrmXM8Il
         an7Op+Ym8TvFYhHSvoekc0xy0FuTE/etV3m02PB/fQbd4/V8DFUHPrvD1bpxq1C+jZb3
         NDrI99tH2m4WvSRAprxNPqWF5OFJJbxie9UKCtKGc9Y7BJoVSSb7/q2Cv0aYdrKhEDcs
         7tew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977161; x=1797581961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=;
        b=ff0JJuhykJwWaZGuwldeJy/6Fbv1k4aaUsZdP1inDMwSbq+iMqPxrpNubPYhf53nt7
         FR5T29ybrjPF8gGk48kjK0bgkMUfMgII2Tz8MHfTgsDpuZ0am/1mfFcvx7UTSoD0d27t
         Nh72v5S5S/EeJ1FGhDcUzJ6l2Lhgkh7sQl/xCLMGejVy3fCu661cXrMFA3fe4JTs88TZ
         oudS0jBAby2b99lfJMRN6k/GLFOvUjO6xZzYoD1DSXjpyY+WnSsjqKUuCiPCbGlUt9DQ
         k/praAiaQyH3EBsTd0csay7xqPz6dD11U/Mjb6CpPbSJ0cZR2yKtaSQXVldjot1iOCsU
         NIHw==
X-Gm-Message-State: AB4q+uHMZXJ1I2luAGzwKwrjXFM55k/J2sVGjnRC4yAQOUj9H+wv3GFw
	YZFISfkQ4Znd39QjSrx0rjui+A93djA6DhEVEz4qP8nodrKseTMYNgwGmr0xt2t2BnFBbDp7XWm
	Ia/aLJmqoAyTN5piSsyRQiOhCvlWcI5YNdHOKUjnXH4sosh02s7nz2nxNfI1TvODK45HVk8WHfo
	kfeAI=
X-Gm-Gg: AZFdTZeg7HXf1IutCujYk3Ty2DmkfcrYPwowQJewVmziO7TBLfjvAFTiyIg8hkFIB9S
	DEM1lLn5pahXjFvO+iXNbjCQCLKWVlU8fG79QEAxnm9u8IiIiTwG/w9UeD8r2s6tMbLNGRooNc2
	ODCZJ9P04NGO+3ZmiGoNzxPp3Out0mzWcb1bhJGZwOz+xDQ5o2eOWymajgoiV/MSTzc+OKqLraZ
	ct+2dtKOeW5SeyGgPLAPG5owOPuxkIWWlPFD0EoSgRvDj1xaY+OIdt/c2NssopTpuLcNzvvZw7d
	Tj6BAVQPYYuNlGJqlCZhNZRQtrrHJ1fNlJQTrwoBfI5E08CkNWCRzy9duWoljduxCWROPq1kYre
	kEBmJga/N5I20eu3k8I8f0lwFV2oleLW4vVf3cfJbok++HLqpgS/LWva5o8EKpibFbk/XkugYoa
	CNNvFlUlrEM2Ga++XyuuX/sVvgWD3xqNBOjeOYw+3O0w==
X-Received: by 2002:a05:6a00:94e2:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8e7c838958bmr2203234b3a.32.1796977161044;
        Fri, 11 Dec 2026 00:19:21 -0800 (PST)
X-Received: by 2002:a05:6a00:94e2:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8e7c838958bmr2203184b3a.32.1796977160539;
        Fri, 11 Dec 2026 00:19:20 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1144591b3a.10.2026.12.11.00.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:19:20 -0800 (PST)
Message-ID: <44e60afa-8a0f-47ea-a86f-a3deee8ffb6b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:16:50 +0800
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
Subject: Re: [PATCH v20 6/8] qcom-tgu: Add support to configure next action
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-7-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260673@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260673@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX+zVQ6APKSAhS
 0iJOzMZ8klRIHkA1mtTav3TKXxFDyXDdaiRUpOrPn9HFgFvjM/gyE0M8cyKbzhxG2kLhob1LEm+
 36fKMV5Be9qS8UpRzhirLfbSjYxfKzh7Pc56s6fmPIHSNToc38hNmWIFkxU+JoL07Luw1ogcY3I
 +Py7/v6W/03LfrrDGUgWtW4EK6Nqvs+gw6NFvvgzxKqmwrTRk2UqQ7CwbxBPSjYC6gNFPbkwE0p
 7H5S11iUi+i3APRtJN3NCH6iVPZ2OPp1nFTeDK7ObOf0DlQIAS+R2+hn4za2wOxbEmU4HZir4JO
 R9cC70kHkfczOz8qV80LNBzj8H4ebGihrLsfJ39MgHOILFnPVZm5yEL6135i4UWtjWgHKEwdJyL
 cHmPOOxS1RgDpA5RrJdNOF+EJCXKdlesUDnFW9KxuR3J3+4BMOILqGgswR1sB2LTqbmw1hKO0Lw
 07+TfXraIrHe+HKxRNw==
X-Proofpoint-GUID: lZFxKVrDVO4Bdag-Y6HWScdp2kZTCXpm
X-Proofpoint-ORIG-GUID: lZFxKVrDVO4Bdag-Y6HWScdp2kZTCXpm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX+tBmHwqxk0eT
 pvfAjqkccoq+K2TSwlWlC1Qe2E4r5WhsLiyw6dwAljVG7CbR8z0tx87VL4Fowi0UcWIkGJk8jVk
 nb+mccIPawvKpgZm9/yDwQLixxGN1BE=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bb209 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DCW4r90t8ynMs5oKxgMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:32 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] qcom-tgu: silent 64-to-32-bit truncation via kstrtoul() in
>    tgu_dataset_store()
> --
>
> commit ce4fe061a18f43660cb544f648ded8a9c5726024
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add support to configure next action
>
> This commit adds per-step condition_select sysfs attributes (reg0..reg3
> and default) to configure the next action for each TGU step and programs
> the corresponding registers on enable.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index 99bef7f94026d..373b7d8865a2a 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -121,6 +146,10 @@ static ssize_t tgu_dataset_store(struct device *dev,
>>   		tgu_drvdata->condition_decode[index] = val;
>>   		ret = size;
>>   		break;
>> +	case TGU_CONDITION_SELECT:
>> +		tgu_drvdata->condition_select[index] = val;
>> +		ret = size;
>> +		break;
>>   	default:
>>   		ret = -EINVAL;
>>   		break;
> [Severity: Low]
> Can this silently truncate 64-bit input values written through sysfs?
>
> tgu_dataset_store() parses buf with kstrtoul() into unsigned long val,
> while condition_select[] (and priority[] / condition_decode[]) stores
> 32-bit unsigned int values for writel().  On 64-bit kernels, values above
> U32_MAX succeed and drop the upper 32 bits instead of returning -ERANGE.
>
> Switching val to u32 and parsing with kstrtou32() would reject
> out-of-range values.
Same as 4/8.
>
