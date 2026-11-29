Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961521;
	b=gIFKPvEesRZXojWp5wbirmM9uTSo6QWoY4xnWU1QtTGuF/lqPaadqaOHQMInGXsI8WNm
	 SHp2kc5kEnTkls6vGEPGWq+cmI9JHnS5k5Ro28SRrnHcc3Qm/AG+HhH52GsEYhWyztG1B
	 SjF8xRDuD2TqvN8ybKVqNZ+yUiitNvFI9UL1MH9FIMrR9J4Y5Ingr93o5GctQbYES3AzA
	 7dfDesEtc5ogdh27Hte3rm81HgdhnmyuIjgH27PhcUl0ct6CkuQjbC9ZtXpORweGiBb42
	 suvdSgwpOg3yiqXTWfcYm7skZyY/XyIoakaaEtatanSXNTItl5HlVNYKvDlNDX+gFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=;
	b=bUj5QK/eKE0U9ZgF3nrJb6+vG5f7tv+3wxZgRImI04nksNWWsqdqSTm8qDY2I9tc9tS8
	 En8Eg4JhCz2c1MoJsx+ljkIl6MiKpPMO9RM70eug6g++aB4A0wMTtsuJbJRwElZmSnQ+D
	 ePkwe7cZK6+kpkX+DWAfefeCozNd43epfz/CgvU9K54doRmNFyYPVQTwlGNbwQ1QWcTIM
	 t1IQ8Rbj+9rhbV8tbJOfrKuktpYS5ChRMNcKxA34fvIhzk7C/YKpVAMHJgAl3Y75/fFpY
	 sHwhKwr/ILeEHOuCXuePUiPzQDei+x8NwV0qYah1J//24MsiDilLwA8cNL7UWwvzHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmSIiukL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPBgAP6B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD935606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 14:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD935606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmSIiukL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPBgAP6B
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALsEO1048294
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 14:11:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=; b=nmSIiukLD3dETJjE
	3z01MkmV0AKr8S1SFmVB6jVvuWYCxzTQgzILWxfiUnfhgrHM4BD6kFODiX/k/E53
	IRYtPDVKNa9zhUKfVMAor9/5kBfM0lgBiLQ/MNcmZdMjcd2wB9KmVJGFSMt5vad3
	ee+1OWGPir42RRR5c5wsOMikGu8UkIsUjbbzJMgi28ZlJV2VaQR8mMWl60dg3zUp
	jQJrNzC/f4uG04zOw5h8Eba4aOa4rSFe7y3wzSpFeA/pW7EDfdKphGTmi97PAOTb
	nZ/Pe88zG3O2mHTqdKjiNG8rpd7gBmFsPQvlO8cURqFFMRUUua9Om5XBXZIIj6Vh
	nD/dKA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2u78g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 14:11:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso10773806eec.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 06:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961518; x=1796566318; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=;
        b=KPBgAP6BY2QfK/hwwl3j52mFakCapufQJxOk/Ad07vos11v9+kuYgHodTeE4GPXet9
         aav/uR+6HC/QhqRGtuQ92ICWKGhOWawSHUyhLHUuFiXhIP1BCzf6h7dwVBwhUBXv4gyu
         FtCB/ID0rBHQn+AgbRtCiNYX8Hfr6IXftJJ/wKfP8vx3ZLGuXldKN6JhgGh1H89/7j8s
         Zs3ARPrsTNLQ9nQt55lqdSN6BBA/qn/1KCW1UB1xMC3M78T17qv0tkFw2r8XI4rByk+7
         Svbeh9Pumi0dCCX82Vh6voOv1f/RgxzCA/LjQt7C5ay7CWU0kTla+dJn/1jA/eRk/PRz
         NQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961518; x=1796566318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=;
        b=GUNYtOY9r1xK4Q3p247Ld+9h/G6UqSXbnKuXDk73OYHhE5JZiMxShCPL3EA2aLoBUE
         weFO1qdQ1dMGUPabnPswK/ueBPhdCiYku8Q9OzzT3LRC8WlFI9NExMM+fLANh/KG587b
         Y4+rGfSXlSzt0Vxu42HGds2YwZwLfe9UfIyXhTcc25qICEgR9MzBSIwG/qJfQee74MCn
         kkcuoFWtL0mKdxN5k+L6Jmj3O+hKQZkqN5I3hCfqkMRyImSGNdziGkw91yGQdsUDhpOP
         wBMXRpYSmG/bVaOp0aefOnJxkHs7tqDEIIu0u0+xiQBU+3LV6Og4IEOimvMZID96J+bv
         6tjA==
X-Gm-Message-State: APuU4Z9Ki3SPr4Iiet8+2wuDDcfq2ORssRqEApLcRnAiTisSqhlRalo7
	1z/0jvbAAVblRJKTZBRxNLcSU60Q5FmAD+q1WaLO9vES63g9dNCdMyfY2peibEXsrMCbavklxMQ
	IW/+xAlPOagqalaIec5SZH5EYKjMRCqMH8aIw+Gw/tJFej89aIX4dyjDvMJX4nWndSkVAoFsgpk
	JxRo8=
X-Gm-Gg: AZFdTZclTOJQ3T+QOucVMzYPn4jVjT4VPoPPxzc/9LulLNCprPWfJ5jz6eWEDocWjta
	CjbwfJU7R+2Wj2kZ8fNRez2qHzvnpPaw+J2eCsUzi/n4l3XuOsHmnP/65iDv0hok/TP44yZqhZd
	RZyU1GH5NwRoXhnqrv7j+Snvpo5Qj7PIqnM2aljHFTrh81YfEIqE3DoprODQY7322QMObtkJt9n
	rY7yB1eFChhRPZWwdVB/RvDGeFbNTrY+HcvBVSAfrb0flIIvX/SCAIcmIN8KajfienR5+q2YRe1
	XgmMc8O8mIab6LcdrTPpT+m06g3cg/aHCIm3QwB9VdwvFnLwGkHd/WfzScU6r6vLSq+n2fhhlXI
	MjYzQ1yNrqDfKXZicaTA1w4tosh/OMdGk9FN/ZlYWFLLfO+iK4xDcTuY/ff63ZWIE9C4Mb6CYG2
	IOIiXPANzO
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr21387761eec.19.1795961518359;
        Sun, 29 Nov 2026 06:11:58 -0800 (PST)
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr21387736eec.19.1795961517788;
        Sun, 29 Nov 2026 06:11:57 -0800 (PST)
Received: from [192.168.1.102] ([157.48.135.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51016911eec.17.2026.11.29.06.11.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:11:57 -0800 (PST)
Message-ID: <999ee50a-92f4-4eab-8cbf-977a74204dcc@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:41:53 +0530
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
Subject: Re: [PATCH v2 3/7] iio: adc: qcom-spmi-adc5-gen3: Add support for
 QCOM PMIC5 Gen4 ADC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-3-94d0e1fd6847@oss.qualcomm.com>
 <sashiko-outbox-224862@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-224862@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uimTwxFNutfvAw8SDFJfyaCzJkmLRy-t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX2tu1uQzvxB7p
 BW2EFUeNMmUg2knsdrTu3uZNrCeipHS6K4r95udd+86ejnGIREDGTmC67BHjppDAyoZx8yDjlp5
 9P88zpymBbC+cq/8iEWc3Wq8Qk1FZL5qOAn5BGNIj8U2HOMQIgIWgN6W4puIRxA+svYZmiwkbjp
 CziK0HcjUMIDGWS1saW9NZgYEH+gAObIAiedCErc0oTwh/qJ7uDzsNTE7ptRDSYC6bxXdk2+aai
 d/lt6wAQ16EpVHxVHw4eqiDmaF60jpY0M5WndYEXqOpaAel5pY30vOWPTRmQkWRTO22L81Kg2ue
 21arqnGfbM4DUxMoL4LVDZ+3nNRPtW9Xj9ndUrL++MczqWtQOOpDGeX676706CfkqzKY/MaJejp
 V6W8olVPbmcTEEUyuRV3YUFLvNeeSDni2GE5ezBHw1dq3kwYhHdZj7nl5NYAYsVk/GtKjJehIV0
 UvomeueK79HT+X7sZvg==
X-Proofpoint-GUID: uimTwxFNutfvAw8SDFJfyaCzJkmLRy-t
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0c32af cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=nc1psVOndk8T/X+6wm4l9g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=oHb4s7jRWmXhKYAJVeoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX6Us93LiWJ5US
 csj46mFJ/xFmft4iL2e7v3F4LISAPV44l/Z3d2OF0i4zUPK/t+CI+ES3MJ4KSefcwd1Qi0HhV6S
 HFMuoiti13bCpsX0PVFhRmBqQYZ75DA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290056

On 11/20/2026 3:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] iio: adc: 32-bit overflow in
>   qcom_adc5_gen4_scale_hw_calib_therm()
> - [Medium] iio: adc: missing DIV20 channel entries in
>   adc5_gen4_chans_pmic
> --
> 

...

>>  
>> +static const struct adc5_channels adc5_gen4_chans_pmic[ADC5_MAX_CHANNEL] = {
>> +	[ADC5_GEN4_OFFSET_REF]		= ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_1P25VREF]		= ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_VPH_PWR]		= ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_VBAT_SNS_QBG]	= ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_DIE_TEMP]		= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_PMIC_THERM_PM7)
>> +	[ADC5_GEN4_AMUX1_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX2_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX3_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX4_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX5_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX6_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX1_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX2_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX3_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX4_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX5_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +};
> 
> [Severity: Medium]
> Should adc5_gen4_chans_pmic[] include entries for ADC5_GEN4_USB_SNS_DIV20
> (0x11) and ADC5_GEN4_VIN_DIV20_MUX (0x12)?
> 
> Both macros are added in include/linux/iio/adc/qcom-adc5-gen3-common.h
> (matching ADC5_GEN3_USB_SNS_V_16 and ADC5_GEN3_VIN_DIV16_MUX in
> adc5_gen3_chans_pmic[]), but without entries here their info_mask remains
> 0 and adc5_gen3_get_fw_channel_data() rejects those channels with -EINVAL,
> failing probe.

I'll add them in this list in the next patch version.

> 
> [ ... ]
> 
>> diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
>> index b03cf584b1657..5c4052f6f24fd 100644
>> --- a/drivers/iio/adc/qcom-vadc-common.c
>> +++ b/drivers/iio/adc/qcom-vadc-common.c
> [ ... ]
>> @@ -556,6 +561,31 @@ static int qcom_vadc7_scale_hw_calib_therm(
>>  	return 0;
>>  }
>>  
>> +static int qcom_adc5_gen4_scale_hw_calib_therm(
>> +				const struct u32_fract *prescale,
>> +				const struct adc5_data *data,
>> +				u16 adc_code, int *result_mdec)
>> +{
>> +	s64 resistance = adc_code;
>> +	int ret, result;
>> +
>> +	if (adc_code >= RATIO_MAX_ADC5_GEN4)
>> +		return -EINVAL;
>> +
>> +	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
>> +	resistance *= R_PU_100K;
>> +	resistance = div64_s64(resistance, RATIO_MAX_ADC5_GEN4 - adc_code);
>> +
>> +	ret = qcom_vadc_map_voltage_temp(adcmap7_100k, ARRAY_SIZE(adcmap7_100k),
>> +					 resistance, &result);
> 
> [Severity: Medium]
> Can resistance overflow the s32 input parameter of
> qcom_vadc_map_voltage_temp() when adc_code is between 0xfffc and 0xfffe?
> 

I have a fix for this in hand and I'll add it in the series when I push
the next version.

Thanks,
Jishnu

> With 16-bit RATIO_MAX_ADC5_GEN4 (0xffff), adc_code values in 65532..65534
> yield a 64-bit resistance between 2,184,400,000 and 6,553,400,000, which
> exceeds S32_MAX and wraps negative when passed to
> qcom_vadc_map_voltage_temp():
> 
> drivers/iio/adc/qcom-vadc-common.c:qcom_vadc_map_voltage_temp() {
> 	...
> 	while (i < tablesize && pts[i].x > input)
> 		i++;
> 
> 	if (i == 0) {
> 		*output = pts[0].y;
> 	} else if (i == tablesize) {
> 		*output = pts[tablesize - 1].y;
> 	...
> }
> 
> Because every table entry's x is positive, a wrapped negative input
> advances i to tablesize and reports the hottest temperature in the table
> (+130.048 degC) instead of the coldest (-40.960 degC) on a very cold or
> open-circuit thermistor reading, which can trigger false critical thermal
> trips.
> 

