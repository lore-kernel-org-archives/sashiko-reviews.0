Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492835;
	b=maJNZuKL4uu8r8s8pipbgSHpXL9ileE9umCLblvuaeU/kAm8rY2C48bq4RZrWAcq67oe
	 SBoCmjo2suD/CHBRiedvVUQZYDm9gQkhff3k/NlYC8YR3h7AKd2OucyKmvvRwWieu0RGo
	 i/YKlq+Iij28SUnpureMlzNzzWY6bn1qfA56rcKQeBRvlVZo92CNo5ZLGw9mFHuxLoA7m
	 frSkgB8rjEo1NFPkTMNBVbKOtS+SRSun0Ules4IICKo6GXvCmAXXF0Db/EiOScLkHNjgn
	 zknwF/JO6Q4A/ifNYTfP1oR/0FAtlHdU1nZFRGQiAHUlcHX+afIkVvBrdmLjXwNRbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=;
	b=S9FkMu5HR6QmH+xx6SxT2/D9JEHtriHXaRXJwfA5TGs1jWbhjKd3hRMIC2fDCRsgZEKR
	 INmL4dARal7ljaYcvrg2ltZVUYyixtyB7ug/N1tIY7l7pjM+Owr4f+hf7BZQq/zi6UF6R
	 iKokpMjfAAWdZwbTrh73Pf8vLkGJCEooeYudzY+v3q52aMq/Tye+KH0vQffEAoS4c/aFb
	 i41aWeIoRXTHd4Mq9lqWNhnJLpSPc+8lOUmvXD0VK5U9TZzdcShh6byNdTqBMv63ELoKe
	 y1bvG6nezQq2lRV/7cYY86fBaCnKBrKSdIg1EsnR9okKiIPtB2kZw40CoMXxjm/3bVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YblHhrjX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bfGCWeB8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B867606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B867606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YblHhrjX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bfGCWeB8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b4Vt264584
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=; b=YblHhrjXGyNRQveS
	eSTPbDCQPEPg5rDy+CLm2p17PASxZiVo6T9wLBlfyxSTeb7EmVx8Q0IkgqCY+UL7
	IrQANma7iXNtBGKkQrV1VSDxDzw9oGdze5fQk8+e8+JKxLXD++ej/tCfHNOb+0xw
	i1dvQsp/0oMI2VsEIMROXg2s4ZTIsN7BEUoLirnpSQc03p2Qel9CKsmVoFsCY2O1
	d5+30MFD1Iw1X8e8D2VuWC6qAlsi69LPIhuIyoo0X4xjHBcjtYT4XMXS3Z/M3I/B
	OrGtPT1B+ZrThWwDFDzJOfYPV0hLNqLWtqL5Jf3aoaF9rTWLG2zJcEXL6m1Yfnt1
	SDOEqQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuvsf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:33:53 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so443385a91.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 23:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492833; x=1798097633; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=;
        b=bfGCWeB8OJsghoMs2qoGsEnmDO9L23aSEFZkYVjm+VCz++xT7CRLOQJRzc9hpYi+Bm
         fNNi9fSLCvWtLPhW2pG8vyAUIgDHGIhMaKSFs/QYG44z9OgsH0SyNwD97GL0fLAvFrTh
         Diisxblz1YEEW2uN87v6SriVtsjmrE0tmown95UTgiIxT1+X185iSfOsU0wkggubExlH
         UvzFgbErzEfdpQFScBEU0290LeMQkgDicP+nTV/MqqYn1QhuFBZrbA4r0W6r4YY1Dil3
         pWAIMFAIw35SVunIr6z1s59Wd/lnnobNGozTi53vJIv7XLKbr05nU4mkF6O1Fs/2xwxx
         x+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492833; x=1798097633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=;
        b=FcItxoup7rSvf4+1C3kildZqF6mwG1FkmpAP/K2UtOYWvIEwQkunArG9sl0wNxrP94
         kG7RcdOdlXCC3T6X69cSE5xbnorzJCDxnc+f/c1WzEi+YZkRShJA0ZVQIreDQosaofYC
         Isem1fzkK45MgJx0cGwFjOZcAiAYSTxHCr2CgsOQqlo9Mz+IjQbWULCZsvSAnNLue2yj
         CDuZa+AV5L8yut2sGQZmJ4nWBTJ7D3pngx+76Nuu6rH6nu24rRcm1NzCA5dJ74du0olm
         42BbTs9whiWvJU78qN8sRM1Lx7gwwjkCzeZI4zkhqp+7vVd3X1ejX+wb0evtxIWrHzHv
         fEKg==
X-Gm-Message-State: AB4q+uFImQmTVXlRBds4OBv5gFMgBZvR68hEViw5TPylR4D8EHRDI2Gi
	fi3Z0jwiCTYHoPfy+K0DW+BRpifACykY0ExKkqbvEuaXo+TUlrmAkaZwkdUjIorVsbjeCYLeyx6
	YcUExw5XPSjAbi92TkG7ob26aFpUCNz/rPA4Phyem8LJ3fuwIS39hrkD8ySFKQTp+XzrBlYhFAM
	RHClA=
X-Gm-Gg: AZFdTZey8q+4JhPExYPpOTOapzgBXK/yhazXpNYLeRn9mvnuNK7ehEYbUhqb30s2v9O
	TuXSWHofuPmzKd8maBmDTgQku+R55SRZCrPAE3xQMYmUMtgEDR1kM0YdxYVxaZov/L/mYvKnCRF
	l9I+yhKTPsTyer9tJ3MWvXZ2vT7XBK70gtHsAaZJZSYASPhO9aESKPkq3D7FxPXbBkEPX9fKESY
	W4TnvJblhLGkfkZSx6CPz/N4IzAmNWV/BV62j1fuozLEpINPSPcx01/WMyZsiFcMM0S0YUbceba
	xZBLP/3iic/hGGGOuL20jhP08ESzdGdHGTaOGdtq+3HIGbsvxCvjvw0mcjSkZ/QmVYnRzL2Gvdc
	fIhHow6k5TTTZj2CFaTbFbiG2WB6CaplVtw2YHuR5/FtcKeOtuVZAbLHDTLuqZFxmB2acajUku9
	MePzleyOoKsw1I
X-Received: by 2002:a17:90b:442c:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b9701cf0e3mr721550a91.18.1797492832951;
        Wed, 16 Dec 2026 23:33:52 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b9701cf0e3mr721532a91.18.1797492832404;
        Wed, 16 Dec 2026 23:33:52 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm14927633a91.10.2026.12.16.23.33.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:33:52 -0800 (PST)
Message-ID: <dbd6c402-81d6-44c8-9fab-f8439b3fb2cc@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:03:49 +0530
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
Subject: Re: [PATCH v8 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274620@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274620@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b239061 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TuBwO0AiZLMkUGfzqYMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX19mamqKIbzmN
 o+hSMM2zzpozND0MosVx2vV3MstNJvqLEJbKOxqJ5l5xhqgI7l5G5j/zaLCVmRjvizeu0syDeOA
 sP0fy12AosxZ/v9Hwy1OqwvRmHUZ1mc=
X-Proofpoint-ORIG-GUID: iXaIHNlgjfVgOScfWYDdlPh0d5bsVLFG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX0gKwzWhxrtDd
 M13zSUhSwPddoeYg1/i6Q14fcbwMEi8IjyR1Uwi8PzSxOP8KFQzwKEtOwstOEkMr5qLiJuty3LD
 x03j/xvRBpsXqPCvLnkt4ihGtKhlUodUlZ17Q2L1pMHcBL73wcs4Vo7u2o++Htgs7QCGC5jjs2a
 lvmWKF8iFjSL0Xw3wXOVNHmwhYRBEvPprRrIFs+hVfdwm2ioluFNBvoIlHcfNktJpcmHZxvijhc
 G5YmXKKFieoP3fjWHNncUtTJcdnj+fyRHeFfajFIu3XwX456+igMlm1mUXj4wrTg+n/q7hEEB55
 hjjQNNww3/K7gePbc1tgLE4X5SWPiDAI5BQpipqMkPNh0FbRiqW6ETDcvnPKf/COpQEX9x+jqqj
 R3U9FF2y+KZr/wVYx0HNkVVUsmyM2an6PwJJf9QoSsW7ASwebACXtX0lUTkG/Vwr1V49ZzCe0hT
 0hqcZR9rvk4iKMCYHDA==
X-Proofpoint-GUID: iXaIHNlgjfVgOScfWYDdlPh0d5bsVLFG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170029


On 12/17/2026 12:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qcom: qmp-combo: wrong caller updated in
>    qmp_v4_configure_dp_phy()
> --
>
> commit a7d96aed1f29b23b7aea5a5faa447831bc203dce
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>
> This commit extracts the shared DisplayPort PHY initialization sequence
> into qmp_combo_configure_dp_phy_common() and refactors
> qmp_v456_configure_dp_phy() to call it.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index 954272a598084..5604aba711446 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -3998,7 +4016,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
>>   	u32 status;
>>   	int ret;
>>   
>> -	ret = qmp_v456_configure_dp_phy(qmp);
>> +	ret = qmp_combo_configure_dp_phy_common(qmp);
>>   	if (ret < 0)
>>   		return ret;
> [Severity: High]
> Was this meant to update qmp_v8_configure_dp_phy() instead of
> qmp_v4_configure_dp_phy()?
>
> Bypassing qmp_v456_configure_dp_phy() skips writing 0x19 to
> QSERDES_DP_PHY_CFG and polling QPHY_DP_PHY_STATUS for BIT(0) and BIT(1).
> On v4/v5/v6 platforms, that programs QPHY_TX_HIGHZ_DRVR_EN and
> QPHY_TX_TRANSCEIVER_BIAS_EN before enabling the link clock.
>
> Meanwhile, qmp_v8_configure_dp_phy() still calls
> qmp_v456_configure_dp_phy() instead of qmp_combo_configure_dp_phy_common()
> as the commit message describes, running the v4/v5/v6 0x19 write and
> status polls before its own 0x08/0x09 sequence.
No, The change is correct only. qmp_v8_configure_dp_phy() =>
qmp_v456_configure_dp_phy() => qmp_combo_configure_dp_phy_common()

That is just a refactor. Polling behaviour is preserved for all the 
v4/v5/v6/
and v8.

Thanks,
Nabige Aala
>
