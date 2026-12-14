Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262745;
	b=AS2u7qrf6SsV9QCEy75n5X4ga3vX7c8HEsu7WpwxIluR2gBzu/QYaEOVDFeZ/ms32Rqb
	 2CxRAS6yiiC05mLvvXrdUEh2kJxssOZ41NAcoB64Ic3kFuny5GjzFHD3Q6BybCh7D0BqZ
	 pXNgYiOTu1T4/KNoNEt9pECz+O4FXT9O3mlCojIKIfbc2oRBHxCXTLwv6yiPfHWlfFNdo
	 tbjx5oIaG4BVCp0vK0usylmdE0bwQLO2aJf5gYFcbKl228/gpKR+w9Lu8MwB0xanRe5TD
	 NyEE4TjZq3SI+euD5X6AI91mgRql+bG4otaszQ8svdSDRgJn9NM5TZXvBNTnHjv6sEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1t2yY1P0x3+5XXNaDqlJYDSaxRohnbZ4hAea40pSS14=;
	b=wh3utoQlXMK8mld69ebB48k27cqJ24yV0iGMBHdx7RKCiipqHRSRGwHkYJH8EGx9VJef
	 V1kkMFl8SeMewPBMYujABVpKgBizBXUt7NMBSjK00Q0HZfuv2qSpZAqT4SkBGUikRU+yT
	 lu01/aaP/T4v8/t8hgIxRDZoxGM9sAZsd8k2Ng5jJKC4PX1cxN0/Lf0dreai9JmPr4LFt
	 Iop847mXs5d8JB8KU4aIBzgMa6FlW76ADTZNFPkXlN3rcQVu4Nqk8Gx25NxBhGJqPBkPD
	 MjltCZJiXSieL9jLCUJA3MEIg6iOHzgcW+02PO9EpxCkzMzfCGUZdQqAykJpEcxMk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/pkvYQk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5pJXGZm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286AD606A334
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286AD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/pkvYQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5pJXGZm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrNF3671813
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:39:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1t2yY1P0x3+5XXNaDqlJYDSaxRohnbZ4hAea40pSS14=; b=n/pkvYQkXl8QDBb9
	e41ToOe9TB8e6DLadZz+25J05V4xJ1e7QX20oFedzJ6yVKglw4CXXKy6dalzBhsn
	IvKX0+PIIaqT/Z4DbFK3D/2b+iXnvqgM7suTq9YwoWyKuTFO4FG1DzDzAWGv+uk0
	KxEDQTGOT4b5ZbOFo32lhV8jkforTt2iiCR5cqcP7eI7ONFORfyvyeOEZQcXmFHf
	7vZv93AxC6x3Jxf7FIGINtkVyG387x7EE/jCGuszX6isLLpeGzPzTqyR0rNNTOXx
	4A5kr1X0WmifF3MitxvnNY2j4orzDbHSXyevUALIqupBLf6i/drJtHzZtJlYndp6
	Kgohbg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks31j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:39:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so33614985ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262743; x=1797867543; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1t2yY1P0x3+5XXNaDqlJYDSaxRohnbZ4hAea40pSS14=;
        b=V5pJXGZmu0Q7fwjY9BKRYupP3riVPSwi3p84EanLz8CZcZrgkPNHIrHG7J36ZMYuS8
         Z1zB4sy4yMpcDPd+lVZVXwyw0mVD7ZGsyINDLrCFJ3L7cjsQjCOC3YORUYDSk/T9YTGD
         JUuVXxm5btxm29PKRAJ8RccgZBLu5BlljpSHemt1OTixhdLojgqZYRqPhjLsAGSlkcyj
         vzY7mJUXopJ/zsLS4BivTap9S83JHtFUgz9Zgn91YZxwp1nAiKaMS0e/+/hEgBhklR8v
         Wx9DzQGHM4zvDk5BByPgqD2dUCVqFRVXLS/qBSQac9kadxNTS13af/NW/oH0iAauEOBG
         JmSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262743; x=1797867543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1t2yY1P0x3+5XXNaDqlJYDSaxRohnbZ4hAea40pSS14=;
        b=ELDYZx0esY4knvo+x8kt6GFpvzYmA/6T+VOQmkUKSUTq69MsuRb0VWCBTMSDnSIYSk
         7Z3MQ/NIVpV81rSp8qLpUB9GVRCIhJW1FIjBmhuBCalrPmbtMouSJxok4XRrAg5y0TgJ
         eFmudbvmg6EqqulUYh+FVzdVGNfr83Il98BAEOm3oXp6rt4kc230jRMi05Loy/d1l5Ki
         d5lQvVBzW9i/kqnYV/wmNfT53qxnGJKG8x3fLBx+APhOgKaPKKoHVywgq+FKJBFoJaHs
         uOoQHrF/X2GneCuRPuicMBF7Ey8CiU/k6BJrIrtt2tKfQnqchHEw0rspNorMHRP47NE1
         xgEw==
X-Gm-Message-State: AB4q+uE8VTghfDlkdBnnfC6qoggNnIHx8BmDekRJ5LeIjfVqj5NAxORK
	7H8Tn28JhfhracLcHMG4U0gpVwM074hq+hQg0tjeVAVTeQKZaqbahyiPyOqFI48zZLoSVi0O2LL
	rMA6xDpmIS3EC2kCYc5fJzA6WdKN/mUk1qJywaKZZDP0jqi+nRgWc3Sd/B9tkkS/RUv74BM9+hn
	kkJ4laGVPO
X-Gm-Gg: AZFdTZdiuwj61RE/f6rSFB4X0b0PSO4yu1IZjJTWrc3SYPGhgjZzRiVC2LOEZ3IaZKu
	aZUniZYrRbBAncEqrhdiuiCqluGGfG/OJSRADC01Y3rpGfmE1JS2Dtowsy/tdn60964n5FarH6C
	Agb/qxBolJtOKrXx6TdcR+bIhHPH9nmWXDOj0OaE4mObOVLd4wWxB51q+g2zdVt38+prLmIrMlx
	V33reFG7yUbeusbOO15sxztAIBb6hUyZ19t1URqwLkWcSVJwvk/ijO48v/vpbH2JwnvnXbcOFLH
	uPz1oDhW2cVzsb+wDyIfvu7EEjjTmf6g4pzxQYaNkaPlgBvrS3BayANNuop8doYWvEYl6aDrhDl
	JWi9VewcrMxIJ6dxhJCg5y+Qj5MRtG0aYi7QHMRszV/CKJlE21JnaRE2UVXXC6LXWQ1y8q5nJ5P
	mzr9Ynolrnmc/fKnFfqSVImMt8UnQe
X-Received: by 2002:a17:902:ccc4:b0:2dd:ad74:ac28 with SMTP id d9443c01a7336-2f4a92b6879mr51623395ad.26.1797262742765;
        Mon, 14 Dec 2026 07:39:02 -0800 (PST)
X-Received: by 2002:a17:902:ccc4:b0:2dd:ad74:ac28 with SMTP id d9443c01a7336-2f4a92b6879mr51622395ad.26.1797262740936;
        Mon, 14 Dec 2026 07:39:00 -0800 (PST)
Received: from [10.133.33.43] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d6137esm47966735ad.1.2026.12.14.07.38.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:39:00 -0800 (PST)
Message-ID: <bb2f1a8d-736f-4dbc-ac28-6e67b0058d8c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 23:38:55 +0800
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
Subject: Re: [PATCH v4 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer
 once the service is up
To: sashiko-reviews@lists.linux.dev
Cc: linux-rtc@vger.kernel.org,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-4-0de36b8ff895@oss.qualcomm.com>
 <sashiko-outbox-267794@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-267794@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXxng2tagM38e3
 2diA4vT7q4spy7F/mR6jnTtf+/tpNfKQ/N15MS2dOXBOfDXFQIcr+8mWD5rw3f6KkZqEegfGZ9L
 BMnxWYaqEqrcJxZDeZbsmp/7JeqMqnJ+DMARQQ+SHnZEIrKiRZOBJU6RzqgK/wE9ZAQ2diOxWUc
 LNOuTFll+oD2qEc5/W5DRPX99HxJ2GiwagrplXqRUXw+afKIiyOTt/kiN0a0qEu5jZYJ8XT5A85
 W4LOf6hRh97TM+kmS2abZG8A058vcg+zr8Qv6AVQB/N8evwgDb+ayrkx+ZiFaN8eC3HN8jRuvAa
 vxbimVdA2RXFuCA3v7v3rESrOghJ0wD9rKK+jLkEkJSLuD5G0ECfvIkmt9zBg3MFKtx0F8VeThA
 nHWxAawB7X1QMLHKj4BQiFPDNpJ/3fei5oM877SgwmuIhOel5rrFgsZBKLua+uTH5PPePnFq164
 ncE71Br6I82YSug6AJQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200d97 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=K-6KPefR2OUVGs4WI1cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: YiDxyh1eBvun6eMMBwSnq-LPn1CorH4C
X-Proofpoint-ORIG-GUID: YiDxyh1eBvun6eMMBwSnq-LPn1CorH4C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX3JZFK2Pj1Uze
 2I+Fu8Q+SJNN1QYQzTICoI9D2Bubz/iSBkEF34hnaGEn9ONKwIz49USkvxZSmopNXM207XfP32g
 AlM9uB66/ZGHl2OfZsK1fNVgoxcAIao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062



On 12/14/2026 12:26 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] soc: qcom: split locking in pmic_glink_gio_init_work() races
>   PDR and remove
> - [Medium] soc: qcom: consumer_lock vs ack inversion stalls
>   pmic_glink_gio_remove()
> --
> 
> commit ca29f709e83dccfa9a71934e9e461a7f9f01d635
> Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> 
> soc: qcom: pmic_glink_gio: Create RTC consumer once the service is up
> 
> This commit creates the "rtc" auxiliary consumer device from
> pmic_glink_gio_init_work() once the PDR service is up, and adds
> pgio->consumer_lock to serialize consumer creation against
> pmic_glink_gio_remove().
> 
>> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
>> index ccc0b9a54ca2f..d6433af6e909f 100644
>> --- a/drivers/soc/qcom/pmic_glink_gio.c
>> +++ b/drivers/soc/qcom/pmic_glink_gio.c
> 
> [ ... ]
> 
>> @@ -310,12 +314,28 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
>>  {
>>  	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
>>  
>> -	guard(spinlock_irqsave)(&pgio->lock);
>> +	scoped_guard(spinlock_irqsave, &pgio->lock) {
>> +		if (pgio->removing || !pgio->service_up)
>> +			return;
>> +
>> +		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
>> +	}
>> +
>> +	/*
>> +	 * Create GIO consumers after PDR to ensure the transport
>> +	 * is up before consumers use the GIO regmap device. Hold
>> +	 * consumer_lock and re-check @removing, which remove() sets
>> +	 * under the same lock, so no consumer is created once the
>> +	 * transport has been torn down.
>> +	 */
>> +	guard(mutex)(&pgio->consumer_lock);
>>  
>> -	if (pgio->removing || !pgio->service_up)
>> +	if (pgio->removing || pgio->rtc_aux)
>>  		return;
>>  
>> -	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
>> +	pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
>> +	if (!pgio->rtc_aux)
>> +		dev_err(pgio->dev, "failed to add RTC consumer\n");
>>  }
> 
> [Severity: Medium]
> Can releasing pgio->lock before acquiring pgio->consumer_lock allow the RTC
> consumer to be created after a PDR down notification?
> 
> After acquiring pgio->consumer_lock, pmic_glink_gio_init_work() re-checks
> pgio->removing and pgio->rtc_aux, but not pgio->service_up.  Because
> pmic_glink_gio_pdr_notify() only takes pgio->lock, it can bring the GIO
> state down in the gap:
> 
> kworker (init_work)               PDR notify
> pmic_glink_gio_init_work()
>   lock(&pgio->lock)
>   pmic_gio_set_state(..., UP)
>   unlock(&pgio->lock)
>                                   pmic_glink_gio_pdr_notify(DOWN)
>                                     lock(&pgio->lock)
>                                     pgio->service_up = false
>                                     pmic_gio_set_state(..., DOWN)
>                                     unlock(&pgio->lock)
>   lock(&pgio->consumer_lock)
>   if (removing || rtc_aux)
>   devm_pmic_gio_add_consumer()    <-- probes RTC while gio->online is false
> 
> During probe, __devm_rtc_register_device() runs the one-shot rtc_hctosys(),
> which fails in pmic_gio_regmap_bus_read() with -ENOTCONN because gio->online
> is false.  Because __devm_rtc_register_device() ignores that failure,
> pgio->rtc_aux is latched non-NULL and later PDR up events never retry it.
> 
I honestly don’t have a good solution for this. There’s no way to
serialize GIO consumer creation and PDR down, since
__devm_auxiliary_device_create() needs to be guarded by a sleep lock,
while pmic_glink_gio_pdr_notify() is called in an atomic context and
requires a sleepless lock.

I’d expect this race to be very rare; it would only occur if a DOWN
event arrives right after the 1st UP event is handled.

I’ll add a comment to clarify the limitation.

> Separately, because pmic_glink_gio_remove() acquires consumer_lock before
> pgio->lock, init_work can still run its pgio->lock block while remove()
> already holds consumer_lock and emit a spurious PMIC_GIO_STATE_UP transition
> right before remove() brings the state down.
> 

This one isn’t a concern, since a PMIC_GIO_STATE_DOWN state will be set
right after remove() holds the lock.


> [ ... ]
> 
>> @@ -490,14 +511,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
>>  {
>>  	struct pmic_glink_gio *pgio = dev_get_drvdata(&adev->dev);
>>  
>> -	scoped_guard(spinlock_irqsave, &pgio->lock) {
>> -		pgio->removing = true;
>> -		pgio->service_up = false;
>> -		if (pgio->pending) {
>> -			pgio->ack_error = -ENODEV;
>> -			pmic_glink_gio_complete_transaction(pgio);
>> +	scoped_guard(mutex, &pgio->consumer_lock) {
>> +		scoped_guard(spinlock_irqsave, &pgio->lock) {
>> +			pgio->removing = true;
>> +			pgio->service_up = false;
>> +			if (pgio->pending) {
>> +				pgio->ack_error = -ENODEV;
>> +				pmic_glink_gio_complete_transaction(pgio);
>> +			}
>> +			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
>>  		}
>> -		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
>>  	}
>>  
>>  	cancel_work_sync(&pgio->init_work);
> 
> [Severity: Medium]
> Will taking pgio->consumer_lock here prevent pmic_glink_gio_remove() from
> aborting an in-flight GLINK transaction started during RTC probe?
> 
> pmic_glink_gio_init_work() holds consumer_lock across
> devm_pmic_gio_add_consumer(), which synchronously probes rtc_qcom_gio_probe()
> and runs rtc_hctosys() -> rtc_qcom_gio_read_time() -> pmic_glink_gio_read().
> That waits on pgio->ack in pmic_glink_gio_wait_ack():
> 
> kworker (init_work)               remove()
> pmic_glink_gio_init_work()
>   lock(&pgio->consumer_lock)
>   devm_pmic_gio_add_consumer()
>     ... -> rtc_hctosys()
>       pmic_glink_gio_read()
>         wait_for_completion_timeout(&pgio->ack, ...)
>                                   pmic_glink_gio_remove()
>                                     lock(&pgio->consumer_lock) <-- blocks
>                                     /* cannot complete(&pgio->ack) */
> 
> When pmic_glink_remove() deletes gio_aux without a PDR down notification,
> pmic_glink_gio_remove() is the only path that completes pgio->ack with
> -ENODEV.  Blocking on consumer_lock first stalls teardown under device_lock()
> for the 5-second timeout (up to 10 seconds with pmic_glink_send() retries).
>
This is another issue that couldn’t be fully resolved. If the pmic-glink
transport is removed while one of the pmic-glink GIO consumer drivers is
reading a register through it, the operation has to wait for the 5s
timeout. The pmic-glink GIO remove() call would then be blocked until
the timeout. I could remove the "consumer_lock" guard so the pmic-glink
GIO remove() wouldn’t be blocked, but that would expose another race:
the consumer could be created while the service is DOWN in remove(),
since they’re guarded by different locks.

I’d consider this a compromise if we want to fix the 2nd race. The 1st
issue would happen very rarely, and it wouldn’t cause any serious issues
other than making the removal stall for 5 seconds.

In general, both issues stem from the fact that the
__devm_auxiliary_device_create() API cannot be protected by the
sleepless lock that guards remove() and pdr_notify().

I’ll add a comment to clarify this limitation, or if anyone has a better
idea, let me know.

Thanks
Fenglin

