Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335706;
	b=YEHjzJhlBVkZm8/S8lleNC6hRmZgRkI+Dn2jgkRcKqZDq9Spu1M5zxM0m7joccjfpxfU
	 41CE2tk/nlnI3wu19Va5LhLmzk0qBUwwN3hSkfSNaGpTeiB5HKARMqoFgQN1zWLIpBwmL
	 Q0pS9jy322pPNPg1DH0FxzE/nL8CmKuhUBG/KAPmJvO2coalGNK/dajswfGUXR3ZjsFmn
	 s8FmU1RIsARNHMqOVQmObVu+AW2HiGG3AM9kk9fwUXpSUfHJAQvGt2k1E4IpVparhIDNC
	 mGYMMk6Ax4gVSBo13lenmawgTlhwccPRgkbMQNGRPUhRYkGLGBgD1pPpIU9RfZVjLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=;
	b=PZRNDW5fh+EFvZ5gWGht+bElGR8wk5H7m5nVzsFmYtFO9ySY61QizjBBQxhB3u4tNt3Q
	 mZoHNXgkBSecxor4Vtvn6Wr87sJt9ajRvoVmpCrmeNcDG2TOz3QWUXvahpy6PIPu9aSuF
	 JLeRQ0EDY4phUq2a6FNIF3MZJsyhZ01qrG53mCLRx/ly83rjTTUs7/37RMjVDu20iy/Sj
	 pT5jPbQEyTXPkTsJME3YP4EJ79OwD7QHno4CaZ7BtbWmNaZvrhmGXli+TSgJ1CQScOXA4
	 bq+MNUG4G3csLC1aviFWSdIJMusKvmbOA75fKWzlrsF3B32dkKqA1XdD5KEXGDhyqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axubQz8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ERXY7djd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332D8606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axubQz8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ERXY7djd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Dvop2763120
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:55:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=; b=axubQz8leisPccFj
	zCj61ljz3/r/WZUct41tg31z7fQKFm56aJEo5FnthTN1sSp691JzgaKMVPXPv82z
	80vGdccwrKhK7VcUhz1e0ilgUNeNps+UFXLPejtNFT/6ICfxPnfF1NY62zMe+Q6d
	OoUyXtF6GSheBeCuUBy9SWAPpuekiCOmx2rSTaq/7KGjrCea0kU/WoIPALfNlTRh
	X/KMKzenVuuvZGSSQv2DjrRuvVHjS+2dYYdDMNiifgpSawmsA/ICV6Gn1y2KEAMX
	O7Co7yvLeV+ntN32LBMOTDMxlw+H/crDqzzpCUJnbbN1Qa23xLvrSuK/gK9jAM1B
	+9dVYA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb6mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:55:04 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so459572a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335704; x=1797940504; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=;
        b=ERXY7djd7MmlyGDmuZXx3GZfj49CFbsmfx4MP7mLgsdDAfpPgk9sFHNaWwHfMT3wQA
         GBIpSA2F5TVBSaOxvQ22qiK6Aeib80ALBBaABP+QKFn+aJFJyrcSnhcQVw/EF5N3fMqD
         lmu/R6Y3bPseR2pEtYdWqqztNp3SLkH8i5zwC2R6DKVY2/LMop5OMFMsSXqQFVuY4N8q
         C4aMg07uFHN8cg8exN91kiACjGCVoPSZLbrjm4w6vzxC7pCX7+nUYyIdL3f/NqNc5tcO
         vXpZr70rVOJLG4oTX1BXbhcbh4Fhssmig9Ov5FTcFCY1T1ZgSSl6VppP9RXeKb7A0r1d
         wscA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335704; x=1797940504;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=;
        b=1IID0vokBfTq+i+MGReka/azW9zaVbsNsxDmDh/uee//V8Vi6FVm7G4NqxleDS2QI1
         Ad+6kZYNUQAkS2d2jeHWVQRvLIfOscWNvVZhpkTxSuIjPcfYLZfQ8dAVbjMxSoadstzo
         +QW41lxmHqGKfW+FDXzBb7eGcM9C7kzJxb8sjuqVDM56kDwex3xQqRIY6bk5wxF0Xd5N
         V6eFQzConHb4Kg+YyPw1xJ6hDg20gz7wc/fBqM9CLefy+4h9xNk7Y+W43ASXBkon8yWg
         BB/9F72FQ9SKdAu9RoldXoObu2lab27yU8KpAhtsPXvBWZgQMCja8PJKzxKxXieoHkN/
         8h+Q==
X-Gm-Message-State: AB4q+uGH2g67YYNz6NIQq2AvbRNy0hl1rL6WEtz/X7KvTk2T+OQw5/UH
	W8/OzYmKETogYmsw3J7MHSz6FaHAvSQWw3EEt5NtFKE5mEscCF6OeP2rH8ClBBnir5kMQeKcd9H
	oNZfH+LARoGfKpG59ZIP5nY4IAiC7as6anc/YkHmnTLaUUhViMsTB7FbiB9w7q3cLZmiMk+7Bew
	I8aGXEcQ==
X-Gm-Gg: AZFdTZfUAPCy/CzpTwE0EYYC/GUitv8Vbeb+1xffbbm4/+7Hudw/IwkplwgW00DMsqf
	/ISy9Xyu+VZ+jspFgdyxkoyicZDaaxBb03J2Gb2iDXesLn2I+kkO2B7O/JDn3TsJaZVKuU8SkIW
	DH2yYVVEcQeh07XdvjqMSFS6SkuPzIlgZmIsPecB/kGNCfOXmfe0NKNTLdO42Q4e75I3LFzIWkC
	DCXdapAD4PPbM/rBHEjp2jcI38MKqsGKx2bIbfRZ/K5W4VBrDEB4nIxCb0EaVT3CpCNp8rqCZ3x
	nHZ+C/nHaArHqPxq6+kqBp017KbW2jxkJRXRPGxyUhUcU53o2KKHxBcSuQunnNQm8Tf40yeQ2YV
	m14gH7ItFnqM9mOuP7dw0OJoW2FdDnpElmyTt8cE43ftGyczilt7CdxRVy/XquAg1NGlSj+Vpp9
	AtjTZRqjUpvOp3zwFws3HU6Vm8xyN1hFJDkBQkFg5daHVMuqghRNQ7FqcnA6zbfHK0L6iu9Wz03
	es=
X-Received: by 2002:a05:6a21:ed12:b0:426:6a79:e68f with SMTP id adf61e73a8af0-42707bffd44mr2028575637.68.1797335703795;
        Tue, 15 Dec 2026 03:55:03 -0800 (PST)
X-Received: by 2002:a05:6a21:ed12:b0:426:6a79:e68f with SMTP id adf61e73a8af0-42707bffd44mr2028548637.68.1797335703267;
        Tue, 15 Dec 2026 03:55:03 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c84360afsm1503406a12.5.2026.12.15.03.55.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:55:02 -0800 (PST)
Message-ID: <e5937926-647c-467a-a861-600583a7724d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:24:59 +0530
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
Subject: Re: [PATCH v6] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
 <sashiko-outbox-270385@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-270385@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9SxnD7lMExTC
 YviR8Nv7wotIBPjXIzvNHGbzlKI+jffzTrAd7wsAVDYto8z55TQOv4RmOHBi9CfUmbEMUMOGd/H
 3iM+IV7SjvVagsmf+9enBETz9FJNz3E=
X-Proofpoint-GUID: 6r4cmr__BrehN7ODGVrZIBx2QxYt28xW
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212a98 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=3zGHjvJxtzpjfU0zZ20A:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-ORIG-GUID: 6r4cmr__BrehN7ODGVrZIBx2QxYt28xW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXyxAiDR5+wncl
 5sgXvzpLdW2dtrm/oNJtL8NhmU1h0paQmMPFswQ80l3mrQEWG9iqR5Lkzf8E/YoPwmE5vtGaDwQ
 dZLFKZ2RbgQTZJHP5nnPPfyUPpHayJmrfDJFozP4XHgQx5ew/cPWUfF50DFbh2bHkXtVWBbAGPW
 3v3/SpmYcVXXyv8of0veejfewh4vGGmkQ8rs5m2dfs3EcNSA3MzJcaE5nHL5R3inXuQBOrjk/LR
 ADUKjsdks9yRaJ8PhcmCBvMX2sL3BNDgoVpYnSVAzERdS79QQmBGQu86luyB0gpHoZLW6EEaBwE
 krdZrI4zKr62ThwuZSsAPfQym0I5Fj/V4Ron6NCF/VI0JT1plLW1QUFlTqU54hLjbGpAxujXCj+
 YRpdhefX06CXlCM0N/q6qprVrbFySBjbBZVrwNE8Yu8P6oivU0O5d/G8xLgHhYOfQJepuM4Qhie
 flzcFp+NuOq0sjiAywg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047



On 12/15/2026 4:02 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: touchscreen reset gpio48 left undriven
>    without output-high
> - [Medium] arm64: dts: qcom: missing qcom,uefi-rtc-info on pmk8850_rtc
>    breaks UEFI RTC
> --
> 
> commit c31dfb58d65f5120601740a9bba6b752d93e8d7c
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: Add Microsoft Surface Laptop 8th Edition
> 
> This commit adds the device tree for the Mahua-based Microsoft Surface
> Laptop 8th Edition (13.8 inch) and adds it to the Qualcomm arm64
> devicetree Makefile.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
>> new file mode 100644
>> index 0000000000000..635b99f5909ee
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
> 
> [ ... ]
> 
>> +&pmk8850_rtc {
>> +	qcom,no-alarm;
>> +};
> 
> [Severity: Medium]
> Should pmk8850_rtc also set qcom,uefi-rtc-info?
> 
> Commit d3daf22e99cd ("firmware: qcom: scm: Allow QSEECOM on Surface Laptop
> 8th Edition") allowlisted this board for QSEECOM so Linux can access the
> UEFI RTC offset, and pmk8850.dtsi sets neither nvmem-cells nor
> qcom,uefi-rtc-info.
> 
> Without qcom,uefi-rtc-info, pm8xxx_rtc_probe_offset() leaves
> rtc_dd->use_uefi false and rtc_dd->offset at 0, so pm8xxx_rtc_read_time()
> returns the unadjusted PMIC counter and pm8xxx_rtc_set_time() fails with
> -ENODEV.
> 

https://lore.kernel.org/all/awfZQEs2PmbPtcHM@hovoldconsulting.com/

> [ ... ]
> 
>> +	ts_default: ts-default-state {
>> +		int-n-pins {
>> +			pins = "gpio43";
>> +			function = "gpio";
>> +			bias-disable;
>> +		};
>> +
>> +		reset-n-pins {
>> +			pins = "gpio48";
>> +			function = "gpio";
>> +			drive-strength = <2>;
>> +			bias-disable;
>> +		};
>> +	};
> 
> [Severity: Medium]
> Does omitting output-high on reset-n-pins leave the active-low touchscreen
> reset line (gpio48) undriven?
> 
> touchscreen@41 has no reset-gpios property, so i2c_hid_of_probe() gets
> NULL from devm_gpiod_get_optional() and never touches gpio48.  Without
> output-high, msm_config_group_set() clears any pull via bias-disable
> without enabling output, while vreg_ts power-cycles the touchscreen rail.
> 
> Unless boot firmware preserves gpio48 high across that power cycle, the
> touchscreen can float or stay held in reset and fail to probe.  Since the
> generic hid-over-i2c binding forbids reset-gpios, either retain
> output-high here or use a device-specific compatible with reset-gpios.
> 

https://lore.kernel.org/all/f8b20d50-795d-4068-ba29-af75fd011825@oss.qualcomm.com/

Thanks,
Gopikrishna
