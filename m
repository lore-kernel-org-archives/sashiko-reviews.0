Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515458;
	b=CjKsY+ui4tsrpdJTCgVwXgOGIpntwuIZXH5j09ELucjbD7uwxqZhTgGALbTbtt5s7bgP
	 exbdXMTEOQb0yPEDEwl3QEE6hjpjlnKvd3xbfQJv9HCJ/xA//gI+bSpv7SsLaos5VogO0
	 5kKtZ8EoaySjxt0V6kFnycQx9sbitBVnI5C0t39IUpodI+4sCQSWphBi4oQkhKKosaUH0
	 BgPaAdYP9+BB48wbL3g2xpB9KuH1mRtzKt7flhFOWLKubJNC9qZPK0INw60MscG5JSJFd
	 9EjGiDUS+SSsqPDnc9Xfml1Q79xzlbFBpxTKoauIgIVgKDhgauhPlExcJknDUJkUdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515458;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=;
	b=G9y70s3mR0Oy+eN0B88F0KbeTg4/nfB6sYTvLVSXf5BZjcHCIw2nPDVHnm+sqZYlA2Al
	 ZUF+jE7gkCic5A3Mq2D6N5ClRr30AclrS3oTUXIUxYHhuRPkapM1BQ7rQP7uoFgh4uuul
	 1Qo6zKMkh5SOD9/9uCWmFBgjIyrH347e85ML7MKVF+IrDkfawKU+pSebNtjtf4qR8uu71
	 2N0WXftkFr231QHmuK3EA1saOOblwnzUz6MhZEnEEqpHqOZ1EJNkQPstV95aA21+GVm2V
	 Sb4Fd4TFZgdxyFT+WpI324OdSxBhEW4cSTK5rKtcpCiBnGDn7/HNxKVQCpIjwO3lCPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFxLOtSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPUrSrfV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253B6606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFxLOtSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPUrSrfV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbOi3295477
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=; b=MFxLOtScgFEQnkbU
	O+9phl2M5sEYQ3NJpbG1u3tf2gSYeiGxpStwDNRJZwv2qV6VaEPieMAAGytBOl4i
	VYhZHVE5dJQB2LDHOq30BDwzDF+0PKk9Fwx+3TSe8hrlxZsCaYX+7/7gMh4PyQTa
	MY0MHLFgdcChlWCWT27v/e+Y83vX0sTCnQ6Z9vVz8Iv0JePlQvq1bWJDr/5A/zQP
	koaFAaXUng3RSsx5m7kp8+nI3WinTABVYf++8Kj7niVdm68CCwNCZf2vUGWe2VQI
	JKT1yivJjly8R2Qhr9nixL675oIFd1Zj1Yf9zTVqt1JIFLz6EQTr4qKXtSdef3v4
	672q9g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e464f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:50:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1e7e3d078so7287965ad.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515455; x=1798120255; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=;
        b=HPUrSrfVbtSz9gtgSbqCGbrSJks/7n/CiY9kIQ2DrSSr3Fn9afSl+HxGY1SU07BHvD
         AXWSUJgFZgv8udzaV1YCVEu+eKwhZzHg2JEYkqLpIxvpY2oimnVI1LsQufpgG2k1cPNd
         VcyAE2PAICXLhOrWaNFbRjADjVVGgR3XuPryCDRVFkcdaDZLCbub0rhuGYfA/o2AuYeJ
         ydf3RJhAqCBD57E90l6ftIZH1CoreUy4xMJWilDpVgKeLMj8cHrXaykmQRh6a+LDNYjX
         PqpUoglgrl8ZIldrq97i0auDMPLb7ChkF9HG5PX1s2rYQor2Q32iNULPx+zueBUPsngs
         cG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515455; x=1798120255;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=;
        b=ooNAQ6PfYK422Y8ZpcqUbj+iiLjeCrNSDIUQUhGxET3MLbBUoBsZn0spyYGaR6TDl8
         KZhfgOy1IQ8LaBAMJtovyNqLykV7mWRJXVpTiUuoIoZ8dVO8zutTvyODxgYQ/PS+pZFE
         Rpc6wztd5wgZon1MS8H21HR+IjQrI4vEtrndZIvaskO4qjheTylyGM7P23R8Psd97W+K
         QhzGls/cPOOoiqu4puZfHh0WGMKQ1mmDVN9LVI8p8cqez6GmqaOMoU8b8w/0lHyA08hQ
         Dx5+wzma9mWatOHlT1TO8mK3ed9q+KduR4MmqTrHDwASE814QPti7xmhBlcE9CQydIm8
         S3dA==
X-Gm-Message-State: AB4q+uEyfMF3V8MaAVuNfjwqcheXCrpCc0tBr13simZu+Qm5917/wp7c
	7rUo9eXoqx8rF+H4BD5wdKBGekljfm+uzFuBgqAtvB+c3e7fDyyXQFRfNPOlSd2fh4lpKzWOdcC
	U30BGoVfL1Jk++mJwSMdaVLTAtRAtQyUVaFuD/KquiJdk4NzdQDHapYC9FZgXiafuGqXhxNxOcz
	mAGcU=
X-Gm-Gg: AZFdTZeZdeZ8O4N6HQllSXUUgkctpILzms1l5/t2iS+yil5C/KLKuMrN9inp5UsYaA/
	Q/LwwoII5Q/0tGj9mQO0Vzmi3c3XNV/FLU1YsKsfz9bBR/uBYFsiZysYDdW9zkIWLUlmFTUkOSN
	eDdzJYnRsYkrm9xcCjsyd+UEK/qFQ66UVlm8zEeK5sUGEmaV3WjUVZZIYmOFtazx3R8p7GqJUkI
	UiRsYbhW6vW6cf0kqW9cySSrgIrDGqI6m13LYqQZVxQ6xfAPp8ifSGn5ccd5lbzzfHTHlBkKPKF
	WMHrUwxFNlX0L461Ys2lKL4AOCtorW+9tS4W21/h0oQLYJwZz3kFACNXSY0ALk+rwnYO/bYq23v
	b3xwdai7fwG9lmCEAh8gp/5zcGdHagUY57bQQ9YO+i6Xes/Ekq0qjxjhtiX+K7XS58VfgpH/s+d
	lH67NXFkqqD7Da
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f5488e278amr17735265ad.8.1797515455462;
        Thu, 17 Dec 2026 05:50:55 -0800 (PST)
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f5488e278amr17735065ad.8.1797515454808;
        Thu, 17 Dec 2026 05:50:54 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm75843995ad.4.2026.12.17.05.50.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:50:54 -0800 (PST)
Message-ID: <0e7b366c-520a-4e1c-a224-fb78e0532e49@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:20:51 +0530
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
Subject: Re: [PATCH v9 03/10] phy: qualcomm: qmp-combo: Update link rate
 specific DP PHY tables
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-3-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275306@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275306@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e8c0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ratobU29RyefLV1K7voA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: kJbCkoslxjoBshVkB3Hpl5ztBG39N-ZL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX2ZKhhY3g1pyO
 6VTMQgSP6Mug2MMYCzwyN/X+RFtO+D20oQRPTtIkhMaoF5lKXRCefQtRtMjZYCW/3Dl+H9x0tB9
 BiuOhHFWEX5gGoTvb9xS6pjLiZmlUgc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX8zpq3Shj1NRg
 JxY8SKcMjuu0k8gLVe9WrLZ7IPfKuB53ro+aeqa/ZB/oof89EIasK49APcKIxrbbq+JVBxByWI0
 UkrcdmyDNtdcgRuCDgfPjCX0Gc3BZqWjoFysmnEeaONqg2ozXCvNwQmW4XdE2OMpVYUquvRtqhF
 Ix46AoAlLKLXUfz3m3qhbP2yLAem9MH6o+O0BsnmMAzy31CMFO8wZgf9cmIODRjK3ntr4holSjh
 C+8DKSroU65KfO3nzJ9+32aRzUGUXM1n2iEkf4zRDVjXhrIsVgvNZNSBFkArdYWPTuuLmEWUh6C
 88G9nK7bqJxC+VpyHKIMcS+8rebkenoYTmL8T1acE8OuT0vS0IlnK9Gcx8Hz6/7TSy0aKu6VNMc
 Z6yycRaLMimadf921TE6065tfxI6N+DflfUCBMocWYQtuTGcLxAA5nUJqp+ffTPZ62VMGfvlD6+
 8fF7oELlTwYF+m0HJsA==
X-Proofpoint-ORIG-GUID: kJbCkoslxjoBshVkB3Hpl5ztBG39N-ZL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055


On 12/17/2026 6:41 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: duplicate common register writes in v8 DP
>    rate tables
> --
>
> commit c3cc58d9ef3dc97d3f3c48044db6cb6ee8694326
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
>
> This commit updates the v8 DisplayPort PHY link-rate serdes tables
> (RBR, HBR, HBR2, and HBR3) with revised VCO calibration, lock compare,
> SSC step size, clock forward, and bias enable register values.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index e531d3dbf3a6a..a51e5d6fe832c 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> @@ -1756,11 +1756,12 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl_hbr3[] = {
>>   
>>   static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl_rbr[] = {
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_HSCLK_SEL_1, 0x05),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE1_MODE0, 0x7a),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE2_MODE0, 0x02),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE1_MODE0, 0x8d),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE2_MODE0, 0x27),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE1_MODE0, 0x83),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP1_MODE0, 0x37),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP2_MODE0, 0x04),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP1_MODE0, 0x1c),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP2_MODE0, 0x02),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DEC_START_MODE0, 0x54),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START2_MODE0, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START3_MODE0, 0x06),
>> @@ -1768,16 +1769,17 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl_rbr[] = {
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE2_MODE0, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_HSCLK_SEL_1, 0x05),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD3, 0x07),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x30),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0xa4),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x3f),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0xa7),
>>   };
> [ ... ]
>
>> @@ -1842,19 +1845,19 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl_hbr3[] = {
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYS_CLK_CTRL, 0x02),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x04),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x30),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIAS_EN_CLKBUFLR_EN, 0x10),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x3f),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIAS_EN_CLKBUFLR_EN, 0x17),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD3, 0x05),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_HSCLK_SEL_1, 0x02),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0x84),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0x87),
>>   };
> [Severity: Low]
> Can the register writes that are now identical across all four link rates
> be kept only in qmp_v8_dp_serdes_tbl?

These values are taken directly from the hardware programming sequence, 
and we prefer to keep each rate table self-contained

for clarity and easier auditing against the PHY spec. The redundant 
writes are harmless here.

Thanks,

Nabige Aala

>
> qmp_combo_dp_serdes_init() always programs qmp_v8_dp_serdes_tbl right
> before the selected rate table, and glymur_usb3dpphy_cfg is the only user.
> Keeping the same constant in every rate table adds redundant writes and
> makes future updates more likely to diverge across rates:
>
> - QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0 is already set to 0x02 in
>    qmp_v8_dp_serdes_tbl (by commit "phy: qualcomm: qmp-combo: Update DP PHY
>    common init tables"), so the 0x02 entries added here to the RBR, HBR,
>    and HBR2 tables (and the existing one in HBR3) duplicate it.
> - QSERDES_V8_USB43_COM_SYSCLK_EN_SEL is now 0x3b in
>    qmp_v8_dp_serdes_tbl_hbr3, duplicating qmp_v8_dp_serdes_tbl.
> - QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1 is now 0x3f in all four rate
>    tables and can be moved once into qmp_v8_dp_serdes_tbl.
>
