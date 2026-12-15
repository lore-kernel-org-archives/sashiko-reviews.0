Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351037;
	b=30PmHeDYO6b/Scg572Q/03IzBZs48Yn9PgAtbbJJP7XeX9XLOsB/pvjOKCyXc+O/h5et
	 nkAJmNb/NGXexGv9pMrJADxNe2J/cXohv13r070dJpg9X4irL9vGjIPCkSBbN7uOWQJqL
	 qhX8OijbxDqA8ikrVZnZASBle5QJO0Q9p+u9QrQTT3oQtWuwQJixvVsjksUuIvzsiKOG9
	 iBZCsrFoJimoW5hEtXVM+d5knx3r1rSNgIAK1l8bEDlKDT0R9WcDMnWeC8zKeG3On+YVK
	 V5eI6owEXMaL7/qz9VvUQfgH3WXMZe2Z1J80Nci9fJ+fx6efMez0Ug6thh81Dvghg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=;
	b=LKfNH9Y6JVZJpvxbKoLWt5DmjrhkIcv8kT7/ONS+OOwbJy9w4BAg4kdgDhyvBjIu6IdD
	 xC0wYfrZQ72YyKwX7zq3oA9hd9U57DC9eEacQHDETIoR4s0ewk4Je7aSKkWm4U+91Hqkt
	 46zh2K7ECymRnDcPR2V6W0Yr2MAbozX/TbtOndijP0JYcyVsBGJT6ynLYXHuzbIc9kRPW
	 PnLvpjoc3feIiS9pLWCEeV+4clKOLSRwm35Uv+yWCdDxgnQhKSt+5EpRXSJcSQtk13op/
	 VFfMelNNPG02350L43BPbed9AMp6YCM04PHx+sze6Qx7tU1LCTK1mijjBB8DoGKhtUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYx6iURJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXXCD7vX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914CB606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYx6iURJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXXCD7vX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1vCS3493912
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:10:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=; b=pYx6iURJuRKU9Tmt
	PzGKUAJZyFGGh0x7G0wrjcFXoesVCtIKSzCLb90hUQpITuZ93FJO0ErW6OE5KLL9
	iegLx29JbDqpab2XjXT7TabngNteXTjDWjHa+N2/gquvXaAAK6Tk1H32Yps+b2/a
	gbZVMABTrUldVHU4t1g6gKuBrt85vkPQHIAEjkgBBIcZA/ZIBg4ZRGXx95WklGk5
	N3zwt5ZPB9mEEdImrq86+P2kvkBa2fe2T/IOV5Eqw3wMtkEejQVIC4GD4cng8abj
	kCzLI6gwN7B9i0S9zhOTYX3xjyzphSx4OlndnkFwrFmnDtysaXb432PGY+X2wKp6
	YN1uvw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabbja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:10:35 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso1084082b3a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797351035; x=1797955835; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=;
        b=QXXCD7vXCGxrbIDs+SAGSBo4NXXLDlEaduQPcSz8RmJlaMZpvpl1LZ53p59HZqWN4b
         P5nNdaCP6mwK/ZuoCUT9vHuC4zLxM1f9HvlLUUE9dkUOT6oqGNUcTOGBLaQaRP4pwvCp
         V5xEpSej1l35E4EumaBh2Wu4rJ8CCwQa89PSt2AKVg2MCyz8gb2HfE1dkPQTBZqczGG/
         /nai3xK3EpB25S6MnvS2OPWp02vW1AonI61yfuXyHERal8/AAUdY0dfRVkX0HKS7IN7E
         uXFNNBq2orlee1w21ymM1kbhpxJHvH8255N3n3gzwEONqe8WTcf9MvhdcDTdhFZkC4fF
         mKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351035; x=1797955835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=;
        b=fpdRSj6+DDYZhFCaw4ivh4NFFnKwp/AdE5JnlK2H+4d2xY5Nidqx1SQpibBvJ3SPcj
         +xSnQ2WtgD2VMxGBcRPIOK8CTzsD+E7bL90ZIXAy+0fCi6jDn8EHw+gxHOY/M0oOtrwX
         7P4zUpzkIfRHReuyziDqKWq9UL5sQdXJwnJ949YznGtZX4jf/7J7Ymko/DVXch40g9QJ
         yq5eEEXWzPdUmpvGlPhYw/H//8n5/vBKoXCQJhbkyUk5XiA7ClOvApQBDhMEMNMfwv/v
         EzW5ZYoh9AJxzm53xqtoOJBdpv6hlZBzGoa4B3LjyjI2NAvGqdISuqhEHfOzflAlDyrR
         ttkA==
X-Gm-Message-State: AB4q+uGYVbjE+xKFVNIiO3WZdqCkByiyxu8UAYoMyUk35F6wcEj387oy
	rNAVqNwndKxwN6E5rR90cPD+JUkpzxJp0v80mCIOG1L8fhnGYHrKSFqPaeyxClvjwhEu5AiPUEB
	Ugyg0kBtX6hWQIDOsEEiUYwrdnKyO42Ut+L+VU5ewhnDHO2zY2fQqO83pRrw/u/Wn8OhY6/3spL
	F4dPo=
X-Gm-Gg: AZFdTZfnn8DKspyEelFeUI3iDHjYzSh1EVltbuAJJNm6/gOgDZ7n68DtWoRRQUYjiI/
	IW2NWYWGJt5pqDsFATssFH65fjVHaULoT9MD/6+pMPOeBVeeP3KIiI7Ntvg3dQuTf6Vr7thfRMe
	ntd6vHWYNVUNH7aW1osqAlUCOVHhtHfq3KbJDSZaOILvOy4KI3YwUwWXvjXauXmU76tdfmuu+dW
	8cxqQsm1HILI3n6ZTqDw1zJ0PmIuhinTYo75AqyB7OKTaNixZMhnQ8JN3I62a1M0BhAdxey/4vD
	hzLjG0I+bhGT5zdtL4aAaiY2OlJNMrMV6EqTQS0lMp1nnWWPb9vubLtz30/GcZZ3hEAq43sJRrB
	qdzDTRdxk3U0UVPsDEezXpK5WzgxRRqKxXseQx8SXFtv55Rnr3rqTqomLS0EljRQesuewYCkKsf
	jxRfaFGXg=
X-Received: by 2002:a05:6a00:1301:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e9ea2d62d0mr8459194b3a.46.1797351034822;
        Tue, 15 Dec 2026 08:10:34 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e9ea2d62d0mr8459142b3a.46.1797351034206;
        Tue, 15 Dec 2026 08:10:34 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm2546121b3a.11.2026.12.15.08.10.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:10:33 -0800 (PST)
Message-ID: <e595380a-727a-4342-869a-fbd5c3eaa812@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:40:29 +0530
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
 <sashiko-outbox-270939@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-270939@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXzBEvNxL5LkS4
 /E+ZCew8qLggtoy3HQ+tL/cGfGcVDhOGuz3vyMyWUnPvlnBAFyw7nKWtRUXwcolPB/b/1F/7CzM
 HG7a8IgunVDj4gpVMflNPNANoX1bY68=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21667b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Hafu9sshlxINttLeiIsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: xNlWdVjb5ZtM6Ac2oUZ0UJuTgb7D0ovC
X-Proofpoint-GUID: xNlWdVjb5ZtM6Ac2oUZ0UJuTgb7D0ovC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXwgTBu0Dn3S2l
 BEIyhEMCZsHGW8M/ixOI0OnzCUo9iN0ZSlCUazXKeTyIOW0roKKWCqncZzDuac0WcqH/XC+kJnn
 AVVc7KvV24Wvpe+S1xg5kniJYsO63NClJWqkVlYxzbsYHdrJAiJm8seTogndxDctqRNgMkkwF5p
 8R4klgfg5xhAeUlGBC01xwSEcnaFKe4I8DfFmiyC+KD0/aU7j42P5m3dwn/VLO/oPzjsfn4HrTo
 MYrfFmyAC39nPa1p4qXZojVtXq2uZZBrlDlcG8t+f/VRALFgEKytqNtO0x6xCtnh0aG6tFuIPZ4
 meH3n1Eu0tKSI3rjr+4kOblXZ422fwuyy/BjjRKYKEb8gDNIPsEUmsMWEYgpohgtyqn5hQbSR/F
 CIVHbB5BkW4wY6sTpIjYmnVVvQ06aA/94UxMF+QwXNDOLqvUWo0DGzrGI9XP4xmn1BjPsqMPttI
 3msofPJuZ63QSQYEZPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150064

Hi,

On 12/15/2026 8:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit 3-cluster Glymur
>    SPEL node
> --
> 
> commit c5f8291433c285eaa143ab10e506e6659d47b613
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add SPEL node
> 
> This commit adds the power-limits@ef3b000 SPEL device node with the
> qcom,glymur-spel compatible to glymur.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 9cb7506656fba..a4dfa01e55f0f 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
>>   			};
>>   		};
>>   
>> +		power-limits@ef3b000 {
>> +			compatible = "qcom,glymur-spel";
>> +			reg = <0x0 0x0ef3b000 0x0 0x1000>,
>> +			      <0x0 0x0ef3d000 0x0 0x1000>,
>> +			      <0x0 0x0ef3e000 0x0 0x1000>;
>> +			reg-names = "config",
>> +				    "constraints",
>> +				    "nodes";
>> +		};
> 
> [Severity: Medium]
> Should mahua.dtsi and kalambo.dtsi inherit this enabled qcom,glymur-spel node?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and deletes CPU cluster 2;
> kalambo.dtsi includes mahua.dtsi, deletes CPU cluster 0, and remaps cpu6-cpu11
> to cluster0 in cpu-map.  In drivers/powercap/qcom/spel.c, spel_probe() binds
> qcom,glymur-spel to glymur_spel_hierarchy_nodes[] with all three clusters.
> 
> As a result, Mahua and Kalambo DTBs expose nonexistent CPU cluster powercap
> zones in sysfs (cl2 on Mahua; cl0 and cl2 on Kalambo), and on Kalambo the
> surviving cluster0 maps to SPEL's cl1 zone while cl0 reads the removed
> cluster 0.
> 
> Adding a phandle label to power-limits@ef3b000 would allow mahua.dtsi (and
> kalambo.dtsi) to disable or delete it, or override it with compatibles that
> match their CPU cluster topologies.

It is already addressed in 
https://lore.kernel.org/all/555093f9-f3d7-4553-83c6-c01e7e5a8364@oss.qualcomm.com/

Thanks,
Manaf

> 

