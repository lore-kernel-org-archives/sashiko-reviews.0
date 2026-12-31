Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715146;
	b=lffVJbXLpnBFDEpvcxofgVKir96I0j3b4Xy+mfaEi1IhWkvqML6lqBoCUwT7LwHtghiq
	 SnxY09sh9coSAkFne9/crOJQ0/UdBjSKb/Z3rW3qbWTLvgTjGMQPx5IxOaemRrYYqDHZK
	 xFuUfXBsijFSe5oNa7awbcWi5GgBUtn8x3/xPjmJa9SQ1rO7lArZIlGXa834s2PvcrsUA
	 WIISGuEJWW5M6m62IU1v/eGF4+Apte9Wyf6FVMq49ymdTweZvUSnLB4LE6ToHEve1wTOO
	 GPBMM3CfTggXu8gfh2tbyLDIVM61QCi2T+rpsmTYSEUxq4FA3T7qEXcvGRg7rqXkh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
	b=gD1fbxlwRWU7S+pat1E6I0LPTrS0jybYl5hp8corMnZcFVcNEXeQHqWjl8KAzr3/IIVk
	 4QZPeh0IlxEaH03bEyAR8yjFAnO6fpxRfkKAmTJxshXRq/yvAZlmE6889XG6LRWP+atIy
	 RLo5nAKlzdsKKl/V2prnlC+cz/IUZoyDcK78/GiLTyyZc/RHJqz3pZRoOOuuMT48/k5t6
	 MReerLOGqCohShGoCaHo1h6+wPVOEiW56xnEZyqHFhElJ4mDloiFXbZ5nkL9oVoLV3fTK
	 joh+sPWwJyaTIG2w7SGdDdjq57dKsuSEHA7B+Y/B5cTCKL4Dov6LF04LwMdbJUNj8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDbiGbeX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e67uuc8i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6AD606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 11:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6AD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDbiGbeX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e67uuc8i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtLwq799393
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 11:05:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=; b=PDbiGbeXBpCpayr3
	5ixvRkE9TnPT44foOfgU53eywp2V9uD7HTxZ3JX8aN8dXCvM3j19vSsvzBgk0iPv
	QjTsM/k0Cb1Ry9lOi49hWG+rgkWTkmB5juPRIvwqijgX3MMZw0WdhK+E4pqVlOXn
	kp5wx1gOo4baPWh9JHk3XgqLy/OAQOpVQyY7gRGCz4xLSI0BMps6J9zuFsIVYe6C
	nFj7O4lerfFBfOVfI/blHmw0bUQ1A3NVrE6DggMO2J6XoLNuOlSXf0c/BNly2hLA
	PmF7jiVNgAGTroAWLnE3aPbZQqSMLI/gMWLnuzFUWn4RR1sp+mt4htmhlQjqLvhh
	QYgbvQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx9ndc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 11:05:44 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so115201325ad.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 03:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798715143; x=1799319943; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
        b=e67uuc8i1+ssX7rmetiZuNoxWYWCI3EFoGqSkBn7N/S3mpW6pa9hniqqtKQLbnYJyC
         7KWNEXzv8rL11g2CgjVAYw+naeHagr6TlYG9HJ/r3+8istkFeWtGYnNAFK5qHq4D5TMs
         y0dep/xndvWRhREGRtkIuGUwES7XG6Qih/GEwVvs54OCgHMF6w4EbkT5m81rIOWQf3m1
         oaE6Uo7q1lYclWngDEAxbLbq2LZ3bVr/0SS/+cU2fUeLdJRfA3Ar+5FTTSx5Kqp8uimH
         AdiC2NP4r4TozNs+naHYjiRULPYEtoTJnG2TzE5QvefaKB6m+R3gQPVkeq2FQ5aCC9Cl
         wb+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798715143; x=1799319943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
        b=xv8yRHscXw9NSlaEKfaY1dm+X0oFAc7JJPS3cqpof5fkL47DupcVIxrQktCokOdo9G
         WDujUavXqhRYQX/8zMcvaW68FSLRatvbZCgUPDLvAZSUCIjGNM6H0YKfu2jeyDEvkp4X
         CEI/OQffEEsapyh9Htzs+HVxoDFMhT6Ao5S2bTPqtw7RXr0u7BuLpe9RSJdR1C4t8aic
         k4Q7AeG+vJIXqAo0VGuozsPDo6AWbUb24ZE6srkQK+Lnw5RAbFtpZForx3UZV1LzeUGJ
         Zdby3GhxLh+lXmVO8ylyXQWIo19V9X3kQGW64weT9XTHxyJIXphHoZfzWMUHBzDLexUX
         0kkQ==
X-Gm-Message-State: AB4q+uEsE2JXAtfUFYVW0xYzILQSDhHbrBcYxIYdocaz8UxHdn83v9TQ
	YnMTtjTrPSuEPvyyTLICb2P2oWnmy6PeVn35sueMhVoo31nuZH/H+nV+Nog1rBT2S6mjw4C83fo
	aogOrp5Xac90eCf0iIc8RIJMFo6HnZeXpL97zsTJ60kZkguGHW76lmACcs59DLvycw4Xf3oOTyn
	eJf20=
X-Gm-Gg: AZFdTZeJbKBwuE3XEcHrcmu++VxyhDO642JCwz4tnR23sU7S7axOSSz3o9peeyM41Sg
	RXPQKSzKXrg13z0zhiWJjSoId+q7PBVWWAbs5FZ472pekB10jkOU9QxtGDxXR7gZrAu3BiT+R/k
	wNERUuyUYb3CF6VYtVOQ+NiyL0yCzYCTrGasvisiNAGV9ONlLNbYKD4kH8CsG5v9/L6uBrY5qJi
	KBGPTC/52VsBjYv8xbkXaZ8d9uOr8nDUedop9oL9USuldya/KHg4IzAvEs1xSNxpQfLMvZC15rq
	jPnJ6rkTVbYmHpwsKMJOPH8AGBHOJH1C3h1QJPDxqaKIuiq9awI9VwdV5os4qVLH5+AoyDlRyiw
	PJPjFFuL7/B2DC+tJQ4ToQiGPCCjNjjVZ97cQNyEOVDMkhZXdGeE5TibMoJ+lUYV5qMJZ77FbUh
	CZ9H3fsm1NLgzyaA==
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr240547455ad.43.1798715143393;
        Thu, 31 Dec 2026 03:05:43 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr240547375ad.43.1798715142857;
        Thu, 31 Dec 2026 03:05:42 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm26447832b3a.7.2026.12.31.03.05.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:05:42 -0800 (PST)
Message-ID: <e0800a5a-ff53-4da5-8325-8ce0f005d8a9@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:35:38 +0530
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
Subject: Re: [PATCH v5 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin
 support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
 <sashiko-outbox-293877@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-293877@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: arHCISToSy4vvdWh1-z2g-3ZNuWPii-q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MyBTYWx0ZWRfX3EIFj9mqdvza
 Qd3jdv6zqIcaJB1lIRIDe9ZYDDVklakuy8O7UyLKQVKuUZI4VijTKFVqMi/rv+GbZe9HiAEROv3
 cGAsBNmxOnIvJP1W43qNBjJmFqXBR2fTgiT0sZPhlKXh664bSi1bYZGEouDF1KH38JsTbOM4Pdx
 uS9cE/P5BVSu0q63xjgSKoyarJBWKiVj4Lv+k0jlg+UxECkzTeedmO0AWaE7umM2VcDYfeqaMzP
 MO66CAJTEjIxYxmYKW9rTi5mOPIKLQTHvirhUGH1PYYTfnbXLiSjm4hB4/P0hG3pSgPcDm7+HR9
 xtvuFiZhK4ffeuNIa5j4CNUS8SBpcrP9UmWTqUl1CUDr0T8nB0XssG4ST7C31CAnrbH+ysqC8jy
 0EkFOp+6ZUUJMMNdSli8QS0AI86G6KiY3INjwGOAep1WqIaO8gtmT+MjiLWvFrPFyhQkZCBmq0m
 fxeHuZYeTAQQuUlEKqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MyBTYWx0ZWRfXyEDY1xSCDU9z
 c7kKKgXNaRE3iDt81Ijx0m/7RHbTQsUhMhn6u9yy7zE5OeZZXXK5DZHUfOO+5FktVDyq4q8V51g
 4yHvRA+VA/tG0eLJEp7HWJlnG2OYyJ0=
X-Proofpoint-ORIG-GUID: arHCISToSy4vvdWh1-z2g-3ZNuWPii-q
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b363708 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4pTQamBPA5EoFFgkj9cA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310043



On 12/31/2026 4:26 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: hamoa: hw-bin trips shadow IoT board GPU
>    105C overrides

This is intentional. On fuse based kernels the fuse bin decides the GPU 
threshold. On kernels without bin support, or when the fuse can't
be read, the board's 105C applies. This looks false positive.

> --
> 
> commit 51d5265c8193ef3ef030bc7d39a738ffd73f8d63
> Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> 
> arm64: dts: qcom: hamoa: add thermal hw-bin support
> 
> This commit adds the i-temp qfprom nvmem cell, wires the tsens0..tsens3
> controllers to it, and adds hardware-binned 95C/105C temperatures to the
> gpuss0_alert0..gpuss7_alert0 passive trip points in hamoa.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> index 7d540e8394522..461ab3dd0ba50 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> 
> [ ... ]
> 
>> @@ -9949,6 +9967,8 @@ map0 {
>>   			trips {
>>   				gpuss0_alert0: trip-point0 {
>>   					temperature = <95000>;
>> +					temperature-bin-millicelsius = <95000>, <105000>;
>> +					thermal-hw-bin = <0x1>, <0x2>;
>>   					hysteresis = <1000>;
>>   					type = "passive";
>>   				};
> 
> [Severity: Medium]
> Do these inherited temperature-bin-millicelsius and thermal-hw-bin
> properties shadow the board-level GPU 105C overrides in the four IoT
> board DTS files?
> 
> hamoa-iot-evk.dts, hamoa-som-db5830.dts, hamoa-advantech-som-db5830.dts,
> and purwa-iot-evk.dts override only temperature = <105000> on these GPU
> trips.  tsens_compute_hw_version_i_temp() always reports 0x1 or 0x2, so
> thermal_of_trip_read_temperature() always uses the binned property first.
> 
> On hw-bin-capable kernels, that silently drops those boards to 95C when
> the i-temp bit is 0.  If fuse binning supersedes those overrides instead,
> keeping temperature = <105000> makes non-hw-bin kernels throttle at 105C
> rather than the 95C fallback stated in the commit message.
> 
> Also, hamoa-iot-evk.dts overrides nsp0_alert0..nsp3_alert0 to 105C while
> hamoa.dtsi leaves NSP passive trips unbinned, leaving GPU and NSP binning
> policy inconsistent on that board.
> 
> Should the four board DTS files either drop their temperature = <105000>
> GPU overrides or override/delete temperature-bin-millicelsius and
> thermal-hw-bin?
> 

