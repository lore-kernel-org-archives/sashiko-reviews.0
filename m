Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622123;
	b=z/5Y3bHzjLEHqRebuLvMuHt+ZlHfeemS6b9+nxi26l8se/sjvAEHNREcB9JcOZMR+JnP
	 eERosuwvwaJRsJC2F8xMEW8de5cvvrKNx+585zBxPuG3kX0Vahk/EboHbE9sauvwnV2nL
	 RwbHTld/CO4MHm+VaAkFETBYsbUsoiIXco3Rah8OXVDAdai8AQTeuPx8/gs8QYEut7SF7
	 jwyMlOn3+++15mrdyB/LKGBpSyraZRjVQeQoKehoV5Bb8RGtxp3oIlUxpGSq1H3rkN7Zp
	 JTGC89deC+cQ1Q2hbv97NoNanj1XMvzigj/WEMWtkfVYaRsjIDE7xVyS1vhhvEd6+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
	b=qLJ6/UeYg0MZdoV+3LOE1L0Awe2ud93U12fO41x6ArzkZYXejAtHDkOs4paJ6JtYTDex
	 nwcPnLLwhMBkMfp7yKSDGEJhtNs/tw7fensjAl+KdLD+JdxW9DkNUq4c38GbAT/n9rn4Y
	 wZggFqUM99QC4KNEzsnrIGbYBU+kIadFr8+e+/WFub6cGFbIZnlmLrs3Q27Z3cntXLgIh
	 wEaI4NOvd8/2kZAPwZtCzpeADbjU7H15JbZiJFKs4tsLYBsM5mdNubcUoH1hfCRYiZsul
	 OSx0AefjCE+J60tMcJHXpzwhLKmpfrXrokKzshGkAtu8LGcC84j9sMVsPluk/5lsTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+wL1x5n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BC3606A6B8
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BC3606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+wL1x5n
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a3BS3440589
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=; b=JY7D2TdltW2ipoYb
	VjIFsyBTVAktUaF4UDzk7mrbY7rKFNC7+fW8YLgTkKgLgoZZV2rm2eVv0xCFiFmn
	N7wCLHPYqD9XiaUwuB50i2VZkN5NX1vc6a4SSH4kWdwM6xJo7rfS44CcoN1/4b9M
	4mSY+R7ovgjA64/yMSJ9EnZKDutdKaMiwYwuNL5Y0vXzXKLSUIW4tlv7rn30OXGE
	XYkti0tqRnELtvhc7DdQo2VW/pRLxXD6lbkUrm9RBd1Ejuq4NU/+/hkz01xin+0u
	3oqRmuW0tJxaXJ2raKLdv9JLM9fyEKpDTTWu2o/zb7l+9RvsaJAMOojdft3qfbuB
	7sDTtg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp324x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so9594048a91.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622122; x=1799226922; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=Z+wL1x5n4MEZW/C7RE60ZiFLQnRm01cSR2BvD1Ohlany/WOgQsTSSA7/J2fWkAaSqO
         h33lysBMV/6Brw8+znu9UwysXlWrQwSyDBD8OYBtbYvwbfHHxXmrBZpn4fIFpq2gaXiq
         H9s2WA9KJtiFo3+231DZaZvE7+RX54wsQs7Qf5OlwWpV3W+fXEFs9demXvANuPO2gBrG
         pJuaR8fqnaHVTgkSlzLNHECSvsGi0QGW3TWsbk5PnzZ+ntWiHnUeSMOPNLvPg8hAjXP1
         C09Z8tTkyFYjGhL4zGBVYZkojgvlu+5UhnMMuY7JtsSOkkEy4YByjQLlDHths+Wjh7hN
         mGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622122; x=1799226922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=busQPlk4+xeCxSzmu/pbBjvWGrRS7jje0XsDq0P6E5veIND2KlEAToOLcqI8DaQL0g
         daBSjhr7BfvH1LrB98OGOhORXUtrj7jigq/napuXdGix8b2MMRnoSEkDjiQz7Vtw9aBx
         4yqz0uTTSQP0KNIc7WIBj0LbxgXoZJPIECUCbgEsKZH+9xtDAhQp2kxHkd3d4k5dyKDC
         +h35phg18IEZWbGXiXr8+aKD5iyzUqvj82GBUmtc2Wxh0o45klaMVy75NIPq6Fyw7ryh
         rm1Y1I0rU1S375RQ6W21n2jj9Nkg5oiBmPqbSqvIjy2BfJfDAWR9sQgjbCobN1Lycfc7
         r4MA==
X-Gm-Message-State: AB4q+uG1QMtUOm3BFMxIyrxnjpmhcSwjC092eMHm2VtzfnHgjt0recrW
	Xv9agZdxQO2g3XjPfYfdTFlH2jVs7wEie5t+ySa28mbAEoCmuYq6PEeQVuxX/CpdYsrfW+8J7id
	tRY5u245WfHUeNLEanlKuQKew71Om5l1cvMoud61DbJYvppKA+2N7Wlg6yH4wQRmYSByiT0/d1f
	DbyPM=
X-Gm-Gg: AZFdTZedO8eKqUOb93oVJkbC7a8Ai191G1jBDmFnP15/dCXL3QC2zptLJNNxbboE8Sw
	7sHgEFMqJBJYBDLZK3rOSTPmAk+5jx3mNPi8Bp1vEWmFjQzbp52XsX2aglGDL5tfjBV80BW6IVT
	WKhLC2A3Fhqrl93YkHgdfZwIK7PU0e9kzNI/OaQxp56PBB/FQO1qjPxPp8J3br38NSVDGffNzI1
	voTFg2B1SeYlnxEyEwCvKGB4BIBdi2iVI5qfNCx6O95UEjigIFSOrvLHcliQlnCbkdLYQUAqu0/
	8reqlZaKxpHOzgWuEB8GszQMRGzv7/DrhfQhynC8ZcrPXdigJran1/SRYusTeO9nwALBJsrGg9b
	3Dz6w9fvj0ElorudrC/YBAcv2XvBToityjTSFmLQRbxEmPK90kz1pnrNV2Um+MfQTBydcu3B1qY
	9FDneTJtOKgP3kCeA=
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498277a91.21.1798622121891;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498268a91.21.1798622121397;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:20 -0800 (PST)
Message-ID: <e6c3272a-1e90-4f74-9871-edd358ab911a@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:16 +0530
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
Subject: Re: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290513@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290513@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX1p1eGmyz9Zhx
 8xQu5Umov9B02BLqJVm4LBxvwXWUCimD60YG0lfw6wBjeANZefBCkb6lZl0nCvRje+7Ng0Fu6h5
 9h2DGHL66AEIqYdbBvwpNWU9PIe/YfpljcfH5mcjTPcbTPV5KY23INHyT5L345XGMxOHtiTzVTc
 UWSLKMgDmeZ10ByeFKrdF/1dgZdOxMczDvj97GYWU/cQ2Vp5OBZUQ7mWP8ug3iR8NlSukEp8RBd
 Ux0C8a7bb4FJLrTj/c24ayOlhXu+YXFdb9xSBKzB98S2Xkd1iO0t/Qrw/TeYL4qUbTpUzqRD9Q2
 U1k2Fzu57ikA3r+y0z3kG7KYZ8xzNxBCOr11CFmyPqipdPIJfTD2FV4BG0ZUJEdVsaOugJT2W6h
 BtZUprKTdhKQg65Uwp5zITeHUAx+9PlfCDBkbb7lpkPW+EBC/9GSXETrgYytqvngIUdgTUFjss0
 JFz5CpRpolLhxr6Zlig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX71HuPROTotTY
 gBBYk2QHLD25M0NMd0ZLWNbUT6rZDHB48qRjX5sAtMzkvqZN2Yyph6zYShRLRK5W+H0Z4Z9guaS
 CvgD2Vlb/xo4SdXdKn0Y5zkZvAdkuko=
X-Proofpoint-ORIG-GUID: xwz9DqKD3Tfe_Q2vJuc0MGuK1ylFVGN_
X-Proofpoint-GUID: xwz9DqKD3Tfe_Q2vJuc0MGuK1ylFVGN_
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34cbaa cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cPc_VquWGQTzqMiZBr4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1011 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

On 28-12-2026 07:42 pm, sashiko-bot@kernel.org wrote:

>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a bug in the original wakeup interrupt handling in
> dwc3_qcom_resume().  Should this include:
> 
>    Fixes: a4333c3a6ba9 ("usb: dwc3: Add Qualcomm DWC3 glue driver")
> 

This only hardens a failed-resume path, so I did not mark it for stable. 
Happy to add the tag if the maintainers prefer.

>>   }
> 
> [Severity: Medium]
> Can this leave port->usb2_speed out of sync with the armed DP/DM wakeup
> IRQs?
> 
> dwc3_qcom_suspend() overwrites ports[i].usb2_speed before calling
> dwc3_qcom_enable_interrupts().  If a resume during __dwc3_set_mode()
> skipped disarming IRQs because dwc->xhci was cleared, a later host suspend
> with a different USB2 speed updates usb2_speed while returning early here.
> 
> On the next host resume, dwc3_qcom_disable_port_interrupts() branches on
> the new usb2_speed and calls disable_irq_wake() and disable_irq_nosync()
> on a DP/DM IRQ that was never enabled, triggering an unbalanced wake
> disable warning in irq_set_irq_wake() while leaking the old DP/DM IRQ.
> 
> Moving the dwc3_qcom_read_usb2_speed() loop into
> dwc3_qcom_enable_interrupts() after the wakeup_irqs_armed check would keep
> port->usb2_speed consistent with the armed IRQ set.
> 

Agreed. The speed should only be sampled when the interrupts are 
actually armed, otherwise it can disagree with the armed DP/DM set. I 
will read it in dwc3_qcom_enable_interrupts(), after the 
wakeup_irqs_armed check, in the next version.

Faisal



