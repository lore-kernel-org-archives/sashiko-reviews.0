Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403042;
	b=C1HXyvOSKa60+YS/vZxHG/YOqpYn3RPYuynE2eH5OxjZhhtDdKrjSBudaOKYxs4hSFVF
	 VeCcFcb4y/ohe1VJ4iKANeVvW/JjYWyZiBe04rURt+rCcnnSaD+0z+CvUfu6o0dIoeYmp
	 ZGXCJIQJlSOMdKV1br1FVQ5pNXTDu68XrpMCPs2Iqow1TJnNZ7MZZdVS/mz2JEHPCsKr3
	 +elCJdraMPEY4hlSHBm2I+olisIxRwNJS3FvnfwHGIEfvJdtt67vsyu8S2E8/CI4nyu9x
	 XCCntzAtAErlAjTOZrzJ/hhE3fXt41htiw3IU1lp88PGI/E/WAFVFCXBMLJ04TyVohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=;
	b=XMLpvJ462ny+9ocx84DeKN5usu+KIb8Mc2B6NQBakLHP9kl1YXh4M0g7CMO4wHSPpP6P
	 mjUbGL7nz6Tpp/Geeax/q3I8GX7tT5A8JJRFtxJtec1u8kz4Z0uGO27GrxxFMkM43AcjT
	 3/YowQ/WBcpKlsWuTNFjARLCFZpvXYcngtJcjFSajy5IQgezFjoCYaGLodKP0wd+I4Evv
	 sYQGZI63JoLtb03e/hfY3Jm7L7nTas/s7dafGeACMA/F5vnhSXyIqv3itH2qLImZBWCWX
	 e7XJTzK9va09uKUkDAa9ADRa3BOzzx82MrIdGiRvtBZhoWMlE3P3NOsNDErvWcGIHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy1qI46k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fUst81QL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1F4606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy1qI46k;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fUst81QL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDZi2147776
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=; b=Cy1qI46kiLhBrNdu
	AYTuD316caOOTGBRdOZAUqtZ04tcsBsxKLiXemmsBxU97snGroqym2q2pDP2H+M1
	CtuMLyuXfij638n0fb3/GI1ECCOJFlzDBUPUpQEOFhigvENRDYEaOaKVDZeXa9zL
	WBodzmE6oX8CZsrn0NtoIhyrw5JQ4s7XNT98ecrt1HAIUD1oYx8C8F6pEe7UmgpI
	/eX68DlvMDB5zBmxZ7jJltJesVOvYUpXOXxZgv6Ru9sQnr0D/DU8dpDpvkFVRjfP
	x3Eu1NhjiAPyLWN5D0POoa1LBBH9Gq/yAV/KlGHLaFWQOrmci9d75zyODOrjS6gc
	NPx3Dg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sa7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:37:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1124445a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403039; x=1798007839; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=;
        b=fUst81QLyxQZTB769A9QLuhTtR2UjgbcktUZHqyexD78a3A/CJWV9hhAGyQKxIMF2J
         dzPS27hcudl6MkXQOOMTjI5wJiuG69Ku36ccfpA8JLkc9uHiAxGkrgJmg4Y7fnxJltVQ
         q/yJucovRmlSUAT1LcpXmnldyNj4DqaQ0SLCtXGwGOjJpsGONU6W2oXY5a0ECrToUKQz
         jeKu+4hsI11Fu+GNVUsKUKvh40iE4BCGstDWF77wJUIVICKrG1RyQAtZIvF+p28iOc+Q
         c1tgKjUEXOwrUg+xJUFujp2A2k5SL5bufZtAStvPrESIKwPRROfF3fy3THY+3Glj3Kp4
         2llA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403039; x=1798007839;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=;
        b=jlr/yBi3Nk93srAhy6PZvudi8e6HmavGBRKRFS/JiQrZw3BDOXyp+dNZLb8VFNLk05
         L7PGJkoDnJJc4reka8FDjYDY0OraLbQGHFxoajuKDdGxGJCkyISXhYflzV46fkzHGpwS
         QqQOJiVmJ0hchPaUqRHndfdDziN+i7/vYD1kbwkv9XWTgUwutGhSCzXzKXiyxZIIkWJe
         aQUGaTZi+2WEzeQBcH97yKLzxpAPzypWOtLQYDbNAUjRiGfbHzch8LM5a3NxnOHBdBLn
         3hkCydELo9yeaV6mW4Lw486Kshauq82WKVZBDaLB0d74XkWuS/d8OKQKoT4QeIz0kT/k
         IsRQ==
X-Gm-Message-State: AB4q+uGbinpSpadjZKL/TCSvcmeRj06Vs9eCduWH3orER6oUbBHjdD6A
	gw7WXfUDcanxT9MX+1QWzC1hSQQwGXGzr7dwKi529C+Cqqy55nML8Fztzbk+AQD7bq2QQJSYYfs
	+bo8j3vOHIqI7ptsu+QbdVOLUiiKeqkDZDIM01af1oDJwovoWjvHYuQ0wb/IC2HsfUXXtWuZW0W
	GAMPY=
X-Gm-Gg: AZFdTZefjA/zD5mkIw94YvIfguUYLaLkbr7PB1bW61jq500dvY8bUSpF+Fa6bDKOTZM
	M5eixg296w0irb3ho9gAl7nF7zJM79n0a4pAQojNsUlC4ni9pW4LiG1RQFBWmKHhbicNSfjtVfE
	JZPaj6ZycMb3YG5vDZRxQCBPsbkWhrv8r00AMATuEyMlj5pMvuUxOh4cBJWwqFf1pV3klMhyigj
	8pxE+YBO/LD9/0V2V8ihZ2EPvw61NZ3vDNDz5w9iC6zlfOXgZRwmIf168gqCecs8HsqpfnyMF4G
	nbb4ewG5dUmLzld68thRlkgaMWfpzSzYJ15dZ52wdemrd6C4iEytd1kFD0FayDlErdCcRui7oUb
	Mjj5xosaHVhMdCQL5VY8Ne3tAImXI0ilsJcWvxnLlvLtVCOsXxrGSVL/hzvmpfG89YS5K8zOHRq
	b2Bflajp2mto1V
X-Received: by 2002:a05:6a00:408f:b0:8e3:c5fc:8de1 with SMTP id d2e1a72fcca58-8f08cb1aad4mr1204709b3a.21.1797403039466;
        Tue, 15 Dec 2026 22:37:19 -0800 (PST)
X-Received: by 2002:a05:6a00:408f:b0:8e3:c5fc:8de1 with SMTP id d2e1a72fcca58-8f08cb1aad4mr1204701b3a.21.1797403038939;
        Tue, 15 Dec 2026 22:37:18 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm4137588b3a.10.2026.12.15.22.37.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:37:18 -0800 (PST)
Message-ID: <9d6e21ad-38e6-4dc3-ad7f-91c38ba4215e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:07:15 +0530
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
Subject: Re: [PATCH v7 07/11] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-7-f4fbde8755a0@oss.qualcomm.com>
 <sashiko-outbox-258520@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-258520@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfXxpXJcDUi4wfi
 JjQwPwytnNs7dtMedMJsBqb1Q+0ygrIMPN46JWGTtV4ywWL7BDDaQwI+6Je1TTL6Uu4J9/7Lrf0
 W0KjxusJkULl3NlapnLiAIc6GzNT341eswM32GOwafY1JHHZ3sgj1aGhYWNmHjGEblAnc4PBTqN
 tE7FhnxKS168qqC+eiQ3Yzyd4PhHfL8NjAKFXyfQKLPf+2j7XEqdJitX4wW1MwxI1ZBngdinKdn
 HHgxe0iffFrTa10bA9BvYLzPrUSjo8f+L6GKLGyzqJAyja0pGiwJvmKbSfn5DshgKs4l0NB20xr
 Dh7x6mMR2vBdOUhGg71JWWnmc30a18BjrI34VgAaUlqtxUT/fPEJAKHKD6LkvNU3tmuUTlglQs9
 7dj7x3Gf9TPMBXWcTCmFAfcFVO3UO9oK/xS3jJ7vzujmFpM/aeRquYkyR0lPMcyO0NW6UOgoxD5
 WTJcJxjP+Cy4Qx+Lo4Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2231a0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gzLnNH_8mKbfO9uZ4OYA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX3GfsOVL/Rg5F
 kni06DQh1Lsy0Chc//rWiv/peOuBSgG570cmS0jqmRgrfPM3xLLHBrmHckN1VRPq0RdVjtbznE5
 0XjlCQmLpYFHg/Pihdm89QfJHiQChRM=
X-Proofpoint-ORIG-GUID: I76rFi2rrtZYOxkIjbzI3saemdchcVa8
X-Proofpoint-GUID: I76rFi2rrtZYOxkIjbzI3saemdchcVa8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160026


On 12/9/2026 4:04 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qualcomm: qmp-combo: wrong caller updated in
>    qmp_v4_configure_dp_phy()
> --
>
> commit 31204863396b3992c88e538fc84f6cd7d348212f
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>
> This commit extracts the shared DisplayPort PHY initialization sequence
> into qmp_combo_configure_dp_phy_common() and refactors
> qmp_v456_configure_dp_phy() to call it.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index 2e109b59f0094..8d6d1f6a1440d 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -4019,7 +4037,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
>>   	u32 status;
>>   	int ret;
>>   
>> -	ret = qmp_v456_configure_dp_phy(qmp);
>> +	ret = qmp_combo_configure_dp_phy_common(qmp);
>>   	if (ret < 0)
>>   		return ret;
> [Severity: High]
> Was this change meant for qmp_v8_configure_dp_phy() instead of
> qmp_v4_configure_dp_phy()?
>
> Calling qmp_combo_configure_dp_phy_common() here skips
> qmp_v456_configure_dp_phy(), so v4/v5/v6 platforms no longer write 0x19
> to QSERDES_DP_PHY_CFG or poll QPHY_DP_PHY_STATUS BIT(0) and BIT(1)
> before configuring the TX driver and bias registers.
>
> Meanwhile, qmp_v8_configure_dp_phy() still calls
> qmp_v456_configure_dp_phy(), leaving v8 platforms executing the
> v4/v5/v6-specific write and status polls instead of calling
> qmp_combo_configure_dp_phy_common() directly.

No, The change is correct only. qmp_v8_configure_dp_phy() => 
qmp_v456_configure_dp_phy() => qmp_combo_configure_dp_phy_common()

That is just a refactor. Polling behaviour is same for all the v4/v5/v6/ 
and v8.

Thanks,

Nabige Aala

>
