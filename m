Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432057;
	b=Zqkj663iU6yjNprRHaCHBCVQj7r35WzMMfEjEGFUyO5drNnccOyFzizFOV7dxslB8NkJ
	 09GEWXFvqmhcysvntMtiVEiZ7z3cBEXev936tt4yNg+r84/eWWbciIOGGkMQAiNKJ6Nx+
	 8BvvMkwTD62gLVhMlr4zWHbhoUklTablhkJJZqsfPwvCZT0LyyNKquQ8dfJpJEWSdZ/tP
	 ttB+wvehqFBpro97yUX+7Lpnw8iLC0dscEDOODOD1d6GD95EyiG1189ZRT6uv/RThQ8oj
	 1lvOIcs361jyhNvjxge3zHpy/Gk+GoMKI+7epgA/ZUfq/Oqs/uRJR9zMDb1cdrTR7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=;
	b=WekakmP7Mgc8jKC8keyIuu00+ESVRuf61XM84G7NsSI1oITYnAm8JVbjdMCRvON58+CM
	 AfjgY6rUdnM33MIrrgVqoRivk/MEZdaUHyECnjUsifwAUclU/Njcd61Fe5MNbrHYBLVpd
	 lAzZRA3LwHBZ5N8KTPt3rKTZ6BWFE6jP051KTIPJQhFjIDXNWHSmDz+z3KnnTd70ATsC9
	 scWWDchEYPn1T+ygNh15qu5Kvs0DujUTcY1G/1HB9SfChT0UCGNHlxsjdHzm5BYwKUto/
	 6O096kF7Ob62KWr6a0FQNBYRngr3IMnOK3ob65/Q3RXsS4VOjt3WJRIU9yZQhKQ18lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ox3/CMpJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dxNUDw0s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB235606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB235606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ox3/CMpJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dxNUDw0s
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb75N2935555
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=; b=ox3/CMpJMHXWgDyX
	Ty05yUbbtXjfZuNBw3TXM6hAFSdcSUaM71cU2smHomdPZLK/KwWyD4EyGDmMVcs/
	DHmcnYCy9/ds0r/ZaA68vyDHaV4xO1BdxSdMJIPFe49zqz4h3GYxToGN0tas1uQE
	CzhTGqJObC/6FVhaCMxgIzruY1i0Ts54QPd1vCI1KJ3FO4s2AiMxohyAde/MOrOD
	rMKMlBnx/Fw7qEs1n3y53uIqt7BUx59d+J5puiZwEJUAbzi8mBBTDcD3FZRkvE5a
	JWtXvKNqiDwfEmk5jUuELohwMuvOaz9Ma5OZaMRVZlsVhZagPPQylea58VaMuBkE
	1MTrBA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46hbv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:40:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so1303878b3a.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432054; x=1798036854; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=;
        b=dxNUDw0sjQfPMaQvKwXxsPPBQSgvDoPUTsSzSMfiRnoDAjHl81aLp2jTXzFIQo8lyJ
         gQyHPhMxbb+OTQ3V/uLesBLVeRsEHW1v7C2rR/qTiKJlV4mOfA8OzjATctMh1LsXT6Ud
         2pVwYf3gk4MIi8/sgi9fCSTJrFyJvkzsZKsQm0JvC3EdABtmjvdvnlrAmY8P5/d/gcut
         8hB3apZ77TO0+GN6tYrU/9LyDKTmcXwQO2i7EbR8bP3kz7Ku73Ktd9WCGsUm4JjoGrNc
         uEBy3stdjYxiIGIDAUm+SDVFbeCj4Dk24Mz4wdBYVtO5hbU4Pc7bodhxJ+d8WmPsd94C
         0wCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432054; x=1798036854;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=;
        b=oke9OSdS4a08HTcnOEvtxgyVoxn4l5R8KglyLRZWhUGyHEeS8zHp/TfkiJK3TJI7r4
         tRnc8WMjMzvo3huog7dNlXEFtZ7AgRjZtzfG6NI53yOctU/QBOMb8CSyv5N09bQkSvRA
         SFodygrboSuRrjB9/rpQNmy/T2PW/z/C4HGYjyk7BKUzYaKncqv6qBmu/W5Ng6A4H1qv
         TDANDMupgm///UWArqW34KxA1IKS4AfhSfPp/E+aj8rmHCOPLIMHl3fzmHgWFdPDGg2Z
         ceoR7S2J5q06DneWHzf9WoFoQT6xR3/je5nHAZJZVgRbuOmnJBEVkXu7/DcmWtv/DQv8
         ZVnQ==
X-Gm-Message-State: AB4q+uHRJqXbMZtajCgx782Xhw01NgAqS8U6sqZBVuQT6aPNk3Tw+Ein
	0MBbyqW0AM0smFR1YY16tnJzU2UgJPFAUpJSrLcHOE3i+qPD0QGFibJdNDbXGDTZ3jMTSAGKNx9
	elVJvWbrlhzWfIxl68ibqubs7Ze/vmE1mCY2/YIFLnkmZaAURxdKANJuROtCVJGdGdJALycMLNQ
	gUxBY=
X-Gm-Gg: AZFdTZcg1l7Ai3dP+AglbRI8j1g4BUtkIsrL8y3YRLC4GvK8g5Ut7ZtvMQWJo/gUrrj
	sA7IBZ8QEDv6rzDPrpa/0SLyWl59tq3LfatIvU1UKAmD5jeQ0pKnaJjS7XiPITy3fxrJMM12vOy
	fS6aGOs/Q8PYq2hHJmEjSp15dnYFmXUrpsu8jPPGmlftXmyP24VNqINLWUdeVdWC/SVHz70eH37
	mkzDEo+bNWvi5hKFg5DftmL4P7K/TTHnfAJnJb2/wwXqOLh2tUzQcz4l42ciqx3W+hb347Y/4mm
	59vZPZZoKJitnEizC4eRdvxzz301M9Wtii/vf0NPxcU0wYo+aYA/vYhwqC3K31XZ6ofdScdnE7E
	8Eg+av4Xhe3wOEF6lQLwDDxVHKdBMXn7iN/Ea89vNNwA/ewSE9D/7HPQswWNM+e9HxAACv6zYO3
	SASMK6inlIh2vEnYa0ZQ==
X-Received: by 2002:a05:6a00:4605:b0:8e2:9858:6e88 with SMTP id d2e1a72fcca58-8f0a3af5710mr2485229b3a.43.1797432054149;
        Wed, 16 Dec 2026 06:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4605:b0:8e2:9858:6e88 with SMTP id d2e1a72fcca58-8f0a3af5710mr2485169b3a.43.1797432053499;
        Wed, 16 Dec 2026 06:40:53 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm5516235b3a.20.2026.12.16.06.40.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:40:53 -0800 (PST)
Message-ID: <b48a0b7f-7ab5-42cb-9565-d02eb0e95b1b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:10:49 +0530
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
Subject: Re: [PATCH v7 3/3] arm64: dts: qcom: glymur: Add SPEL node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
 <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
 <sashiko-outbox-273080@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-273080@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22a2f7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0gy3c1Q2rcq535x9TM4A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: XFrT0CcQhQv5-uSSrO0WFKGo6N0R6ueo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX5JKNdFETprJ2
 K1swa0k7OV3MARR67C9sm7A2nrbQpKSYSDkGUS+0JasId2JLV81fyoTaAePa7UQ+5s3ld1mAlNE
 Ua3BwU1nG+sef9OMmyr1CdWl169h4fw=
X-Proofpoint-ORIG-GUID: XFrT0CcQhQv5-uSSrO0WFKGo6N0R6ueo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX0zaJXeI8d3gs
 ohLOWdY1YCl2BaJ5WhnR+X4WyqSyOM9ytLjlrsd3DDcmmVGfQd0yW8LVsjiRoLlb7+o0cXchqNZ
 qBo+87ZQVd13CevLURBdIdxMRuFqDnhQRXArCel0X08D0kg3w+jl6yLlNTgwmhxUF9hb2nY5brC
 52TtrcQQ/J13iy0hMyGfbPzRqEQR/p2Ov9WemSQvsGBxEoAiOuc4XXAxnpVZdKrd4gKiqbf0m10
 Lb/UARRpYN7jADuw2L5qFG3ARWXKopySu3pfZ5Fb4uLJVcD1Kn24kpCLWL9vYu6LiKS21yj/Zd1
 cgDsY6yDzojGlYnxAnt1eaf1MhIwvFJcIEIAFetEYXWOtcljGAFV2j6nHSxZLUexc8U3dt4ncOn
 ExcNK0f2T0XRKntWqSM6NMiQZ7oQE4hbr+UcncHSUqP82b73AbdrVzeFnThPZKdolUk0B2arhUK
 khIXIplKsB8t8YHnz7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160058

Hi,

On 12/16/2026 7:09 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit 3-cluster Glymur
>    SPEL node
> --
> 
> commit d3fd4ee37cc6bf0b1b2674e07dd578f96f020955
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add SPEL node
> 
> This commit adds the power-limits@ef3b000 node with the qcom,glymur-spel
> compatible to glymur.dtsi for the Qualcomm SPEL power monitoring and
> limiting hardware.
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
> Should power-limits@ef3b000 be exposed unchanged to Mahua and Kalambo?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and deletes CPU
> cluster 2.  kalambo.dtsi includes mahua.dtsi, deletes CPU cluster 0, and
> remaps cpu6-cpu11 to cluster0 in cpu-map.
> 
> spel_probe() registers all three Glymur cluster zones (cl0, cl1, cl2) for
> qcom,glymur-spel, so Mahua exposes a nonexistent cl2 powercap zone.
> Kalambo exposes nonexistent cl0 and cl2 zones and reports its only active
> cluster under cl1 instead of cl0.
> 
> Adding a label to power-limits@ef3b000 in glymur.dtsi and either
> disabling it on Mahua and Kalambo or overriding it with SoC-specific
> compatibles matching their cluster topologies would avoid this.
> 

It is already addressed in 
https://lore.kernel.org/all/555093f9-f3d7-4553-83c6-c01e7e5a8364@oss.qualcomm.com/

Thanks,
Manaf

