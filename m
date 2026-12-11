Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977145;
	b=ar7DMiLocjLhm/y/IZ7BG6rkqS+sdjYAHLp7iqNpBmS2WkUSEhzYA+IYTCbbJ0keVrZh
	 Nw+LiZMHFrZT2e1wztpD6rf21KtPrYeNqchUwY5v9LLxn8bKRw8eWHG7w9AlUz3lv9iz7
	 xcltDkktaF+1UK+Mu6wLA8sTx7ONHTXBCGgJj4JGg9QaFAygYKJNPp3/JTeY+/kCVvXDX
	 gTt7DY+SEonnVk4QQYWmDy9ShFxab+IzLQdtLPazzGF4u4bWf/Pk6im95FYyRunUtep4m
	 kaYj7T3rw+cLFMtp7Mg2fvOWVz7XprOg4Ss1EkCU5wYOSsvCo8qWJNb7vWsrY4csDEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=;
	b=wnbNjeClXNeCKsB/Tt8+i47xJ1RI+7SBslpbRuzJ7oER0HlIoXLKpWK4bR+vWXZ2v+8D
	 sorfpFKk5gBvLwlQns+fmAgpiaXIll9uj8G41hN76cR9qw1QzgL0BaLILRt1bgWXiAIlb
	 JRcObVF0yW3yj/IKGA1LJ+LUk2onp9oMWikfHXd6AOquKxmWNoBzX/8DyfrWvnKxOvh1D
	 ZOqy3AjKTYM9eZZGtACeASqz35gxUsRZ72cNgkyxlcAUU/9gs2poHItneNOYZN9zouYgl
	 GofTvkruC+BX+iq4ir8bsPvKH3vAwzlDtTq0+lua7VKq6PY9lTQd5sLfIFmYiaAJzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo+rrKYq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6sb7gvD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAC8606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo+rrKYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6sb7gvD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6MMKt1148360
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=; b=Bo+rrKYqJd0umCXl
	FzKKMqA+G9LETNAMBS72+A1AVPPFrURZNVXnG9ZOPaU5bQA4pRY3DipgYyKsVcK2
	kOj3NCjF+9hugwoIojrHZ+UDuSF+1QZPX5tfFBPeU5g0MhAfsa9KqcXIQy6nqfU4
	w+pPDfyMXiVg8r6DmWk7neJrs+39UmCQ9k5c96rthHrwyX4Y7EQgjqwIDrhjJSTV
	yeP89OBHjoJX06I2eF9Joj2M1Mkvz8smc1kyMpntblP9guNVcaWDWHP0zwK8dS3a
	PoNlIYeYgd/DaDGcOjJE6f52VeysN4RtFqbGVWVZDoKSX/oL3mYsikVdRYTwsf1B
	nfddTw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgcje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0cc88f3dbso522429b3a.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977143; x=1797581943; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=;
        b=H6sb7gvDu2AmHUMMucpAnhP1xkv8t+5FZxrstK9OYHHxEFx6oiktVusr6n07j6JiI0
         lO6yNtD6hUy0vik2FEu0Z/o4mT1SuJKcl5XpYiqcPBp+cPyeWSJZHjbo88qHCm+a1hO4
         DE01/yJLaZlA+UtHDtL5X1QmddIkiyXWeT6agqARQNZ2Kc9Qu+KP+OgQVbZmy+now5YZ
         FSV0AcAOB82FGUMCyGem8ZPe99gWC2S24xP7MNngaC0llw+0EHIia/UrLH0ML9/EU8x/
         tD6eP6OPkmHBclyzUXK+jVgg+FtAaSEHehf4NaVuZ7yCgH8kfiXa0Ua5pFwVDNTsMeSg
         AHCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977143; x=1797581943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=;
        b=f77FBu+O1pPRZdvvV8QNeNaJ7s4pP/1UH2xwm3groFD+GDNW58DkcAwXwRbUuMUyJm
         gfph9o7lZlOcrkOD+EIeibLN7Oug22UnRLVRg66pqdnf1mJaiSXze8zleUCWRIhoXq0R
         W1CeAh3aqa0LnaxFLndx4O35/gOjhmNIr5CE/tFrdHJyz5fwLgZITZFqzpOodARMB1T7
         Dnzlb+uLvbKULubIV7CTqYGvZ+oOmmbTB8Q0jr6izrHmwbrI5weSuIix/Q8yZlthdag7
         91ue14bBmmCkwDAzd2Qw+RxI76ll23LEE56j8DIvpmv90qR9u56fE6ZlS2/wjOsbXetL
         obtQ==
X-Gm-Message-State: AB4q+uHS70a2F/Lmbr8L9FB0dlxrClJGo95EPAF4tzJa8QbPeV2jrLDb
	bqwFkvAzs9rlf4G/gvafZ0rPLhyKJD/xzDIp1UzKMz7oJDhniEnELHNvQwL0iFOw9ZnmhuKtHno
	k5xzi9uaQeYQT8J+ekyelsmL6Z0QozhiDE4gR04dVEFGoae1k+S3JSqWvkvI6465/6EQD3iUsne
	dKECM=
X-Gm-Gg: AZFdTZccgJF2vyofC6IwasT+PyqwCeiq014oi7b1XLWLa0GnbBX59wDHeopYphg5lLV
	xLkcHbcDmKXdr3PsPe0Xo0ox1wRtf/Xu/m8dz4EUZeynpP53/ovA8t+WdU0RwkOfwXuNBf1UFlP
	vWtXPdNaYRbbEdx6pNigOcXUCEcFby8NVOq+GGBpkvatyyxQsDKLtjTJipaXr4FEYFYBlbjcL/F
	1mgQHzFJ+qtZHxr/O1lF/7aAb/2gppZHxMLLG1q+oaNcWAtIswLsEJvYmaOFuCI8x7x3vyic/wM
	K1TzF0iWlZiRYofKqn+ebXb38B2qHBKtnevSKormDhZvEqxMfNUcGT8CYgbA0heXx+YOstfeRVO
	jY6auSqyBpyBfbDcESAep8VVjM6qkHi+zGfSfVGCGkbxqifumq3TYlvOEYIS0lovk4MaJHgFtXX
	akD66+hSNmNIeZ110zKWNJd0aRAVeJQv7LYqTKCw2z/w==
X-Received: by 2002:a05:6a00:302a:b0:8e3:5b2:6d68 with SMTP id d2e1a72fcca58-8e7c69fd366mr2589596b3a.13.1796977142727;
        Fri, 11 Dec 2026 00:19:02 -0800 (PST)
X-Received: by 2002:a05:6a00:302a:b0:8e3:5b2:6d68 with SMTP id d2e1a72fcca58-8e7c69fd366mr2589580b3a.13.1796977142225;
        Fri, 11 Dec 2026 00:19:02 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee534f47sm1202555b3a.6.2026.12.11.00.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:19:01 -0800 (PST)
Message-ID: <1a809e0e-97f3-403a-9b7b-e7fa825ee768@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:16:24 +0800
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
Subject: Re: [PATCH v20 5/8] qcom-tgu: Add TGU decode support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-6-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260680@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260680@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: C9SdE5KeT_7XVxUeYmR2F5pjTSfm1VeY
X-Proofpoint-ORIG-GUID: C9SdE5KeT_7XVxUeYmR2F5pjTSfm1VeY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX3s5dw/g4d3KW
 Oy5jlWPl/hbfdccBqWdSRUrWh7Bp0M0FdwvwglsMTgA9qsRxiC42EpGjt40zeR4EGB27GmV7GWT
 N0ZZ1jKJOa1PoAxNLsF/ZXWuhLuqOzZCBd+9Iue20GVh4sCRxsz6qakBuwP+sjeUqQ/Q1PnQ3Sw
 OGwDPeR4UbIkzHjWDkSx7d+wAPYdA4DuxqxG1o17uh339wFZQGZCn3JhGt6nzjze2XYr8YNomVG
 et/dIXOfH70TomulR/9eBGI4zbl5FiINnn9hRhB9CCzDs+2SjWU0QK5JNitj5gU6bQTv3vToLpp
 qEKbXrilrpc1/Nr8hIYfzDJfscs2cLseNcI7NFBik3rZuLh6gXYYeJ8lKZCCsEuUHienZAmaKu0
 dkbjVpiIX02g0q7bE5bzolekhggX23XbiFFhp7eB7w3z27YP32KD3q1Oozmogm9LLiaRY5GxqKO
 9IuyQehfXaEBu2QPDrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfXyhkpsbkiM4Sv
 nfKD+8GrzkNN0jCZHZc/L5bAA10B8gMXKld38+KeuGECaoTA0BKrp1cthyRRz0Y7hgORJ/w4fVb
 hqlstf1C5pmpoHdadnBEydCIn3x+KRQ=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bb1f7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VpU9EmemRY2M6mJRUFUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] qcom-tgu: silent 64-to-32-bit truncation in
>    tgu_dataset_store()
> - [Low] qcom-tgu: PM refcount leak on sysfs_create_groups() failure in
>    tgu_probe()
> --
>
> commit b8eb4c10ce82e0f758d21d00e973a8f4fc88b2cd
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add TGU decode support
>
> This commit adds support for TGU condition decode registers, exposing
> step[0:7]_condition_decode/reg[0:3] sysfs attributes and programming them
> when enabling the TGU.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index c3cfd0e1e009c..99bef7f94026d 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -73,12 +103,30 @@ static ssize_t tgu_dataset_store(struct device *dev,
>>   
>>   	guard(mutex)(&tgu_drvdata->lock);
>>   	index = calculate_array_location(tgu_drvdata, tgu_attr->step_index,
>> -					 tgu_attr->priority,
>> +					 tgu_attr->operation_index,
>>   					 tgu_attr->reg_num);
>>   
>> -	tgu_drvdata->priority[index] = val;
>> +	if (index == -EINVAL)
>> +		return index;
>> +
>> +	switch (tgu_attr->operation_index) {
>> +	case TGU_PRIORITY0:
>> +	case TGU_PRIORITY1:
>> +	case TGU_PRIORITY2:
>> +	case TGU_PRIORITY3:
>> +		tgu_drvdata->priority[index] = val;
>> +		ret = size;
>> +		break;
>> +	case TGU_CONDITION_DECODE:
>> +		tgu_drvdata->condition_decode[index] = val;
>> +		ret = size;
>> +		break;
>> +	default:
>> +		ret = -EINVAL;
>> +		break;
>> +	}
>>   
>> -	return size;
>> +	return ret;
>>   }
> [Severity: Medium]
> Can tgu_dataset_store() silently truncate values larger than U32_MAX on
> 64-bit kernels?
>
> tgu_dataset_store() parses input into an unsigned long with kstrtoul() and
> stores it in 32-bit unsigned int arrays.  On 64-bit builds, writing a value
> above U32_MAX (such as 0x100000000) silently drops the upper 32 bits,
> succeeds instead of returning -ERANGE, and programs the truncated value.
>
> Using kstrtou32() or kstrtouint() would reject out-of-range values
> consistently on 32-bit and 64-bit kernels.
Same as 4/8.
>
> [ ... ]
>
>> @@ -341,6 +471,18 @@ static int tgu_probe(struct amba_device *adev, const struct amba_id *id)
>>   
>>   	tgu_set_dev_caps(drvdata);
>>   
>> +	/* Initialize all condition decode registers to NOT */
>> +	for (step = 0; step < drvdata->num_step; step++) {
>> +		for (reg = 0; reg < drvdata->num_condition_decode; reg++) {
>> +			index = calculate_array_location(drvdata, step,
>> +							  TGU_CONDITION_DECODE, reg);
>> +			if (index == -EINVAL)
>> +				return index;
>> +
>> +			drvdata->condition_decode[index] = TGU_CONDITION_DECODE_NOT;
>> +		}
>> +	}
>> +
>>   	drvdata->enabled = false;
>>   
>>   	ret = sysfs_create_groups(&dev->kobj, tgu_attr_groups);
> [Severity: Low]
> Does tgu_probe() leak a PM runtime reference and leave TGU_CONTROL enabled
> if sysfs_create_groups() fails after a concurrent enable?
>
> tgu_attr_groups lists tgu_common_grp (containing enable) first, before the
> priority and condition_decode groups.  Because amba_device_add() has already
> registered the device, enable is writable as soon as tgu_common_grp is
> created:
>
> CPU0                                CPU1
> tgu_probe()
>    sysfs_create_groups()
>      creates tgu_common_grp
>      creating later groups...
>                                      tgu_enable_store("1")
>                                        pm_runtime_resume_and_get(dev)
>                                        tgu_enable()
>                                          writel(1, TGU_CONTROL)
>                                          drvdata->enabled = true
>      group creation fails (-ENOMEM)
>      removes earlier groups
>    return ret                        <-- TGU enabled, PM refcount leaked
> amba_probe()
>    pm_runtime_put_noidle(dev)        (only drops amba_probe's own ref)
>    amba_put_disable_pclk()
>
> On failure, tgu_probe() returns immediately without checking
> drvdata->enabled, disabling the hardware, or calling pm_runtime_put_sync(),
> leaving dev->power.usage_count leaked on the persistent AMBA device and
> preventing runtime suspend if re-probed.
>
> Unwinding drvdata->enabled under drvdata->lock when sysfs_create_groups()
> fails, as tgu_remove() does, would avoid the leak.
Ack, will update.
>
