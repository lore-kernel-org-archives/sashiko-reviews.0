Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117315;
	b=B3uWRvMvVV3E/UmZhvMCKYPCCbEIR1KuJ+GjXFsAOxs+8A7FKmbjgiz6gn1+RaSZE0MJ
	 NlcwwaVabYnX2Ogc24b7b94YeL0lIcyC912YglID69CA8vEosK+iv9hFQ45Mw82jV/K2u
	 3U+UQDuB94+wV8UJj0VuZeCKOWsrc2OkdzbuiOOPuMi2orG4YXS+kk6gu5Ehj55qXNKPj
	 sllw2u+TS4xvcWrUaIs/O6iX2/0WUdyY4SNgOYzxt/lyphEwBQLCVuVteKgVNnJiA5JXw
	 xY6Nw9Zp7+5c9mmBnlfIEM+X0aiPYEMzctFt2e69GMdQCPcqobwatXoXPornV2Sv46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=;
	b=irx+RZ7/jcN5D0xzQ/hgSQLFzuDi+5SBJZbFr8+WDo6lu9L9HIs4wacnst6Hi+UJChVV
	 fmY4wSY3h4eDkyxucKsQ1NQDPraM6IYkjvaeXp8QLC3v2IXwyHp6w5NkgQ939L85Guu6x
	 0CpmLLUd3mxO/icDeFlhhg0jKsjyY5wUxks2dBjrgQwSBZkrMrrp37nJfFr+iElOq5BJP
	 WAyK4EerN5NpItZuTQ7o1pQhLXIxFftALUJLiUVqxau0znJsspk0xMEkkZG94NGVkIfgd
	 c+lA0hc5tAhpPVMxJaaFsupcvQxY5W6Ccl5GJfH23IHx7OKk97XMB7hBCKBbE6A7Q2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BM5yN3rd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9Brhwdz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AC4606A331
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 09:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AC4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BM5yN3rd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9Brhwdz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14toiO742377
	for <sashiko-reviews@lists.linux.dev>; Tue, 1 Dec 2026 09:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=; b=BM5yN3rdylqQLykd
	4p25By3FbwZMsPOFaW7w11ysAPMaxTBkU72CAA6ZLSB5Ik0uHYvVWZ+FYpWUgBSk
	34KWmg6Td5COwmXbIuL6BQ/D4vuMnQzBApom8pYK1KkUAHGZ5fQd3pvlkud+M4PM
	8ZytiIoMJp7uviCwdgMuauA93eZO/wmH58tG/IQnq6yw4I8M8iaocLVhYRVSNX/P
	J+7K1WO0v5m+Prd/oMIm2mX7HpYMc4nW736SRV4nw0HR4FcesptTbZAEigFIzccO
	4ORPJrmuY3YLiDd60uyZd/IHXGzFLlBzZvbkrEFNqNba0n8K27mQACfiEBRBI3m5
	pFc0OA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4s2wx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 09:28:34 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b59be340dbso2831330c88.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 01:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117313; x=1796722113; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=;
        b=G9Brhwdz67MWOsCmp6K1Bft2wuGZ/iExGWjFsqBPiQGglcyc3TvS/b0oY0y8Wrmn1O
         jpXo4pJ77MSgzDO8jakEwxoDNMM/zuD0ft5Pgh21ki9IWh75n3M1aHxhFM0X0RcgALQa
         xCpR3Qy1VMQRhl7bsCHu8lThBDpxye6y2bZMmjxL3almcuFY5ArvRV4Yud9RknS6HaEm
         +I5mRXgqW0hwZgTmaSKqMs1QQgu3KzKq0joj7w13Davj1grfYIxlHQZcXeG12Dr6TTAf
         MmQroA68j6fIMR1iH5royjtM/wBlPgwGwkG8blk9ZMuXx2d0ubeCq48LhpKe+A1kHdnd
         ZZZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117313; x=1796722113;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=;
        b=EAEYyH3GYYz+Z4Z4CAD5c8+Fx5GgbX21IsPJM6mItwQ7Zib0xV3w1t0d2jfPk90QiF
         kRhQFFOFGhLmlafPqgGjvTZ1Xos1l8IkMTB+0+vmf/eEOhHPWZgBHQPspV8wFwwj7ZA5
         LkbSwKsJggY47reQzyQpM28ourP+VX8rqeSUTjEjgBlLwcharZgyuswDmeJ4GJnYOlCo
         Y3SwGzbzwXvXmfZ04GPWRm3j5W8oeyVopN5y0q+Qg6JZxrQkLwWptI4cBMHItamKTv4l
         uSOuzQ75B9G+qQ6UC1BvYEtNHGbsecfs6vUeI9bz4bLkeL+GcOMPP8TVAo9AAAzK+CwE
         jPUw==
X-Gm-Message-State: APuU4Z+ygSHBtNDvEoa7K8BaII0N332MmjBVQH7Kxf9Es9r8q9Mxon+T
	/TvB+xlrnvDBjHtA5lKSRb6TDfQXh8TU0y2fyjKtu2Kp1MxsDwRWf3QDW1kMAaAVaIwJ6bJjUs0
	IVfMAONp/MKBxQWMGdnDrr4wmfxTL4nWVrkTUcw76xy3BSSwMseKEIWV8vQLg/hyeXHXaDSsVn3
	qCzf8=
X-Gm-Gg: AZFdTZe3Dy9RFqsG7h7tsNwgduKObH8TStMC92RUSAxC24p3B0G/p7UkAzIupMuFDpt
	l67E8eRqk0CYpP4NojUgWleLblGCD+rJdid35iTzlweHg5WOVZw7Zd9roGUBE0xfEsuu1Hou28V
	/6dIOozac6HQSharzuhstStQAelVsk2lZm7q9E4ODO/G55IKDZ3k4hX9Yz9UjF7x1f887AzgZ6X
	1QW9t7udUvXV19i5uU13azjmcrEPr8aeF4qzbpY4l/h0OFPjDNvKUE/Fvbd9nQFn9nvrJTvoSFO
	jCYrok1FiM9zwWqHiEq8us8U/d73AjO2ugq1OeG3zcjLrIxm9TCnlX2jVwMSzKv4EMRPJAeZ+d4
	HCRVbsuCxdQYjtmMtIH27rxnKASx5jlbT5132bUu0qeePhDNj8aoUBjKi/8d9J6Ky3Dp+97NyVx
	LF8ikxzWi4rSVZa7/VP98da8pVBjJYa2cSr03+u676DEep
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr33954051c88.5.1796117313142;
        Tue, 01 Dec 2026 01:28:33 -0800 (PST)
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr33954032c88.5.1796117312598;
        Tue, 01 Dec 2026 01:28:32 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:a43f:8809:44d9:c69b? ([2403:6200:8872:d30d:a43f:8809:44d9:c69b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm84175007c88.12.2026.12.01.01.28.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:28:32 -0800 (PST)
Message-ID: <7571bc8a-2394-4597-8474-99b63d82aced@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:28:28 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
 <sashiko-outbox-242850@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-242850@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX/hHAjcSSY8U9
 Lvk6U/7vKxwAjCIW6/SYqopyx9RxX+/5noBZ8SgmrlYPxzDSpLzqHpE4M3XYWy1y/CWOBSpVV4I
 C5AvjgMLR0wspcGoPeqxBmORsM4bYX2YeKt1DRsf4mH/RAjTR80229GborjHjXz4KBS7f46sgE9
 Vid1hk0rgt50RaZSnNkVNchZQYTl2XylB8Zy7hGGxqSnLe9cmEX2qhpKCMwDPOrjmVPsejIoG9c
 gq7D4sq52yFfGBcbJUIT7Xggoj/+2BWTPix10br1vUQ1/iuHS/m+1cv6ZTewVZXLQBEP7x4Wl4L
 ADYMkuGDRGeR/ruK6W9rDRavbejoxbNHZV4WvnaKaTCXUZ2AbI3R4sLu22+W2v7pG3kETDbl0rQ
 gLL8Su3+2Yesdc40gmkfeuTsmGwKowTTCzUuA/54ThlRoKC4nVaO20iLv/fmNDjvbAX4c2N5DyB
 IyHPc8hjIOD74rrCM3A==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e9342 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=ILJRSiF5bNiaQORTvYkA:9 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX2/mA7EPCQtJp
 VYM9+MorFRyc2y6o2rb4e7afRGQGYV65pqphvsJ/pVr00G7mO7aQNwp8MrCR5MquasMoK9JlZcn
 rfv4udyxVVWUELRC8K+XfCn9LoohVhQ=
X-Proofpoint-GUID: ZFDjq5h-lrpmGfe4Kqt7mQ11yavNsylA
X-Proofpoint-ORIG-GUID: ZFDjq5h-lrpmGfe4Kqt7mQ11yavNsylA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010037

On 01/12/2026 09:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm64: dts: qcom: undocumented lontium,lt9611uxd compatible on
>   hdmi-bridge@41
> - [High] arm64: dts: qcom: unconditional mdss_dsi0 enablement for
>   optional hat breaks DP

False positive, the hat is not considered currently optional

> - [Medium] arm64: dts: qcom: undocumented mdss_dp0 enablement with
>   unused sleep pinctrl

I should make DP separate.

> - [Medium] arm64: dts: qcom: swapped vdd-supply and vcc-supply on
>   hdmi-bridge@41

False positive. I see o schematic for example VDD being sourced from
VREG_1P2 which is output of VREG_3P3 which is from VREG_SYS.


Best regards,
Krzysztof
