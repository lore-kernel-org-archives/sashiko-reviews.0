Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977143;
	b=rT/14OHe7DKTmNC4JQ4n1ECEaaDK6ydQNwIOfdc6AQiRX+hwkAD44h8YTV5/ta64I6RO
	 ptTX9Va1KnAVy43SJz5C3b5hNHsubhuPejVPvlNOlcvGFY0IEC5kMVnyhFGk5NinHWNYz
	 X+drMLYXfwKbNVCGq4fxrmEsNr2AfAQCVnlGV/EZflKCHSLPM2iZqIqLn59VEc8wuc5hw
	 WUlVucYnP8s3vosKPBGf68iI1afA1CmAjiGNtsV02AlKAmLR8aOXX/WmjOxEJFiiWDMDa
	 QDEvdfcmYQkYlWyZp4UVKESBvcL4lQf0T+FPDrnAP1sb66xJ4bbEh0xX7WPRc0OX8Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=;
	b=u4lGSZRERAzr0+UGnHh846r1triQ4fZjQh6MBMiPYKBEix46Qy8hgupDDZj3IZ7Bris7
	 rTjXLrI/Uv5zJ/EDE8XcwihCwZpCKw1fYDiUYrdr86XOVzav4cXPEbBVny4MAKMPTXcYz
	 o5W5/dNKgJqyi7trE/SqPmR5H+rsja8oV8kLJg+mURyZDPRnc2e4R/6H0iL5mvsMx8fVj
	 a2Mc0XC4lRQaaJP06mkONouLkSseYw3juL7lj4fNk6b1wgFcqnfLtsWkPb3lvYO/yygAs
	 pusr6FI0ZwmiI79RafpIzAqvjanqpie03OJo7NhNLR1y8IUzIW82fEas/Z7kdBtlU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMCn1eby;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gjz9Pxpj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C132606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C132606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMCn1eby;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gjz9Pxpj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uWTc368838
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=; b=lMCn1ebycs4X8VKt
	4p3DgUkcleb6kQXG8dsMIOmceLZPWwCDIVrpvjqzHM7KkKU/7T7EbKksw8Yne8LR
	aXrDZAvB6MuUJnss/+u3NpDog6agZjbsx49dyq4x5xAWWTKiY+52+h3WRciLPRae
	fDe5+WEzLdwAcNV9jK3X0SQVsZkZN12RCdZWxqZeMa7K18GoxRV7/dpd3YPD8sBR
	jHRrF5moxrjIb2uOXCDDY3blJl4drSPkwrG8KYxCZ9F1SdeBAcLp4f/UI/GEUsOx
	jsgvrotD525+W/Ja8TKZJt2+AsybSvgD0USFYhhftz/x9uMG6Np78DLkRcX3mhEF
	mrrOOg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9hpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:19:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1013719a91.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977140; x=1797581940; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=;
        b=Gjz9PxpjT4h7yX9/ZgLi/VKk0B6TTVB6i7pvB6rQrDw3H4aBoTbyJ7iPwtr5NI4peC
         zU1GkWOl1sgjM7Y6Q5a88vtkxt1fX6riTT4mTtwBhUD6LsImKU4lGLBAin8XJ4YHZ/Ze
         TakitgP7ywlx6tbf2IUX5KrJk5tysoFffTwU/UEdiW/ohYhPl2y+1d/XbmJWSH8ThGCQ
         KeirXGh+UPPJ/ibUK2HvFm2Ei/RLHL5AtgZR3VXcTCDJGG2GueyAEEaRUC0ELhtJ7HVR
         aaVw1+LqwMdBoiDhgiEOYU4RaBlqzyWURtMBNXHhbO/wCCEtviWpBG1RJrftQnJqeksk
         Tisw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977140; x=1797581940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=;
        b=GqpfoJV04LHP2aJS6DCA7MgNo8Ix2JbwDQ4SDZ8Zfz2zuj6sx0h8nRfG+j8yacfaOT
         CTEEydn1DyjDv23qIzJ1U6EGpMQQNVuJKBwuKvu/Kw4H3wtBtj/MwBG5lz/K1FfEuDdK
         XBMkJq3gj1xzZ826EsBxOrGdubepuFpJ7ybr6DE7Vpjg3n3qTs0/VUcGBdPd/WWQCXDt
         mRvTMnTj/7vxhwypH1bRBltM5OYC4LxqLhl7IBShpVK9YXmRHQ0X/qKfVScOXO/kxsRs
         G4MuiGPNvajZP/wQVtEygU9l+7e06SPtsXnyTpT5nI5ZRSoqJCEsW2nFpAfQAR6FU24g
         O6yg==
X-Gm-Message-State: AB4q+uFKrWEd91UEbmbnArXRDt4kng/dLLSE2AswBfWMlImmQJ/sFbrN
	6s13N8M8aCexC25TkFWYeetmvT4/7XGiwjM6jfxR8gCB4mVh541uDAH8tZ2PvskdXtvlNYUouiv
	IB+PO6xmNnCco/Wu82QKxuKjjJGk9Oaw+JK6qsDYxZdw8JFnN14x1g4jrLV0ZqfHkQoZpI2AXEo
	Twwxo=
X-Gm-Gg: AZFdTZc+r+tJqqX1c6oBp5WNEURXLd44Iz00R8JTi4dYByz9ie3J3Td23nGXQNQmu6p
	8aXTa7ZkdTB7N9dp3a0E96bsl/ZWtLmchan7ADSqTETJcC1BLdbZx5FTTjrun23hVYtBMpuK4lB
	W9lDu1ApA2BNnPw7JNXeZ/82oQQsVdBoD0tJBFy3cBiAtvznQNhJLMrLUS6zexzLW14KmXTNE/X
	wxuBIgTUrJT/154iOszuBC656Ku4cjZXoKcLhoSvN5mF6UhSOvPIRqd3mKGTvlEiBgaYECeOr+3
	VWiWEzG5zGXI0xFqr3MCq2KqvzhewJBJ60qB2qHpPZFtbtBm8PUy90F83vOC2V8N7QvYQo2306M
	b2TUQAFsxtLOvUC8rJ36XLiVKyDS97XKmISC11MYnQi+29WSBwuXv1hmc/bfvwI0DfgRzI1p6Yv
	HsxausuK6bCu5inf5Mygxp46l4OdhSzd2WwCFnczofnA==
X-Received: by 2002:a17:90b:53c3:b0:3b5:35eb:5ea7 with SMTP id 98e67ed59e1d1-3b8ba6bcbe3mr1509850a91.33.1796977140309;
        Fri, 11 Dec 2026 00:19:00 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:35eb:5ea7 with SMTP id 98e67ed59e1d1-3b8ba6bcbe3mr1509830a91.33.1796977139841;
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee534f47sm1202555b3a.6.2026.12.11.00.18.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Message-ID: <87231a1a-1290-48f6-a817-6047ef0a2e3b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:15:38 +0800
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
Subject: Re: [PATCH v20 4/8] qcom-tgu: Add signal priority support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-5-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260685@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260685@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX1KRPsASit0Ot
 mNdTKcTNp1elOfNeapWoqpQhpodSSGOyYOUHPeQkXHb55ThQGjRpV/ZIT31AC+BCTrORGF5LIlO
 MaQTU+egBiJCAL90+C85mkknOspEHus=
X-Proofpoint-GUID: 5tJmczvK6s577tCw-Sin92HV-791zClf
X-Proofpoint-ORIG-GUID: 5tJmczvK6s577tCw-Sin92HV-791zClf
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bb1f5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=izmIFmj_nZrDIDAOVggA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX+70T9SLYfoz/
 F/dirZe/5CWFJRsoNIiQWKUjMlMyJtU5F8sXlG3cS/Dkuk7ufGqEa9uO05hicxs5OkHjfsyLDF0
 co9L5D2MymnMN6X0mLvKiBS8WxdiOvC83ZLWD2vylQoYF1V+2Bl90eWhrU3bHndqFBY6vo6KqBU
 UiBrl5u3JP2OjBMw6xJLbwnihWnqNfPC6z7Pi5z4vie2/hSOGo2f8Ce39h23iQHVTssvIx0IOWE
 Zd5nVPlDdYpteLZgFmkA2xqnLICuHaRD3hxOCGZvGWkKLhOiRmuzcnezuhKP4LztLdD+A9DeLZe
 tsurNXF8LbfenCUznWGK4Gh4YB4/HzcPZEfz32wr2jFDY9C4XHSx/JehgwqJPGrAWFwU31BCwHx
 xFoMThtQ3o4bK+S7A9mkbYE8F/pZm2q/hJgD67GOqqQuqEIvMHV1kpE5w56ddQ7isj8VWqp1XOk
 Q/X478ZsfjGeM6WFMEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] qcom-tgu: tgu_dataset_store() silently truncates >32-bit values
> --
>
> commit a259b97b3577e60d8b05daa0f58ad30b668d2984
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add signal priority support
>
> This commit adds sysfs attributes for configuring per-step signal priority
> registers in the Qualcomm TGU driver and writes the staged values to hardware
> when TGU is enabled.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index faa2658cdedbf..c3cfd0e1e009c 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> +static ssize_t tgu_dataset_store(struct device *dev,
>> +				 struct device_attribute *attr,
>> +				 const char *buf, size_t size)
>> +{
>> +	struct tgu_drvdata *tgu_drvdata = dev_get_drvdata(dev);
>> +	struct tgu_attribute *tgu_attr =
>> +		container_of(attr, struct tgu_attribute, attr);
>> +	unsigned long val;
>> +	int index;
>> +	int ret;
>> +
>> +	ret = kstrtoul(buf, 0, &val);
>> +	if (ret)
>> +		return ret;
>> +
>> +	guard(mutex)(&tgu_drvdata->lock);
>> +	index = calculate_array_location(tgu_drvdata, tgu_attr->step_index,
>> +					 tgu_attr->priority,
>> +					 tgu_attr->reg_num);
>> +
>> +	tgu_drvdata->priority[index] = val;
>> +
>> +	return size;
>> +}
> [Severity: Low]
> Can this silently truncate values larger than 32 bits on 64-bit platforms?
>
> kstrtoul() parses into an unsigned long, while tgu_drvdata->priority[] holds
> 32-bit unsigned int values written to hardware via writel().  A value above
> 0xffffffff is silently truncated instead of failing with -ERANGE; using
> kstrtou32() or kstrtouint() would reject out-of-range inputs consistently.
Ack, will update with "kstrtouint"
>
