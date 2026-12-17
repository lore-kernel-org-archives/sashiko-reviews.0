Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514168;
	b=0sVBvsDztAhxOQTlK+7m3p/A0ajjGip85SQ0s14FhzYxdmzkFKq+I3xO13oU6kGiQnQE
	 Ou4vt45BCS02TZI9koM9FJ+hhaQY6C87FwDZr59cP/BZY8C+tYEbW5pb3AQbe4QJx+3Ay
	 vVuR+W13HNNyxh3qT/Q8wp84RIZzca3WwqVcoh8reUmIBw9q6P4I8/xvQ/Snu/bU4LJy7
	 +xTsWbkNgShu+mE996wOAmSqhHjvDa1lyHwjtSQSIe0koaDR7nx31JGfJsi6vCVbgbZwo
	 vYzYyl3adBmvCE3roO2S/sRt7pTkxvt5yKKqPEu/WmPzRdEq8xof5f8ZPPa0YsgTiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=;
	b=maav+dXLH8vYp7u8UmlrZv0AMjfAiRVkICefvCVGx+ZYaw65i0FP9Gt2M4oYkpobJY/h
	 3qRKe8PL9EkV40ZquNWgUNZQ7rE91h/KvhOz+tgncNiK32PmjgQMC998B2QLYbcc0JInF
	 Hbe/1z7b1+d/a/8puO5E716HN6ukhm9DqHvxNGxy5CkJRXQHz1HfLj8JFZXOEzTvUtRA2
	 DTLwvKoyPl9D0Ok3i81UrJePz4HQMkPSC/XDFGuQ52uy7jVqwKD9nzMU4sM/PEIzMDsAk
	 u6oVITZAoGBiceh00M99pbk3UcQJD+w4WpsCys6LGgLY/UB8QAn5j0JK20mrZEDZRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKzbyOpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j25KjJn1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE17606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKzbyOpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j25KjJn1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQeJp3295510
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=; b=UKzbyOpu4MymusAV
	rhB6GwUJ+mWCjpfzxuy1rRaTIINxE0i/kqo3Y8eWzqJxCtJ6JyZq+3JoVLt1ytQj
	zEDmNu+UYaFpbmqaTuKhCwOfAt3axsEjbXPKEtUc5ZTE5wMIFHe9waYxfFGprp1A
	zgoxDsmJJqSD4hh8NwBtY0exWfg5EjSLakFdb2RDqdXTcx24MLqbaF7dNyzF4B/T
	mIGF1qbKVEwwTqnVOp3+cTn7LhS4aH7iizRnimm255r4sWe8/H+SpgYbEirCG6On
	34q0VntAzVNLQgFYYwdyDHaFaHP/X/F9MGqWNJEhNGF68CmhLF5SY4WsxcSzy1oW
	OJjyZQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e43jm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:29:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so594899b3a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514166; x=1798118966; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=;
        b=j25KjJn1Fp6A24024xyMB/QYNUPPCH2hZFiLkiVIOSsa+uYyzpx3wYVgnAYN5F1JBg
         l86NB9/uanvK3CEvdrmd4ofelcjbzJxDtOiJGVS+Kiy++o5olMPEJ63kTDmiBn+6TrJs
         NSM6yPborFGBtMjB39Erhg/KsCmwuUoNusUbC36UB4LHpLY0qbx72OoGZkJS1iNSJJO0
         R3zbM1TbgfTIgRvbQGP5aZAJBXfdKwqNtpNayeJkrwlgZe/UUTrJWOa/cLHx8VC7QhGw
         Wq4VCwSMbtNo//NFwabza3kMcTQ3u45wotGDLC9PehEV3ALe8AUD+Zm0RBqVrBJA1jQn
         pOQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514166; x=1798118966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=;
        b=KZHr7VT8D1HKMr5EvinMYo9/P5fiEu/9pkogLq6aZr2mGmUt4LgyuM90wLquDWEEXP
         Jt67st1HUy/9mBszW4aa1S9skCKr/d0Ht6WgvNPw1byR6zqv4PY/MTtbrkRRwAiSNWPK
         2zORV4gPrwD4KgjLbP9ZghOs1BArutCdwpNpmy4cRcOXgO/kwixn3DXQbJQ//h7diu0c
         fpfmbLpB2BMW0mb3WaJ8Rm3quHkq0falCPHeSynaYwVmpdNgrEI430PVqobYwuoPd7RD
         1rPqI6dKdb9lmxMN3s+G6x8Iw5tYJIUdT1NExytyOL85kto32ckE6Ku+VvbZQEHAswmu
         WXTw==
X-Gm-Message-State: AB4q+uGzy1h8ZP6COfEvvGJsKJU5TLiY44InrE/tl3L1OeZmttcp3ePT
	QA9UKXhRrEi58mpqoUsDt9ui9utJHl2b+0wfgeMnXQw9PLj665ZPeZc0LcqzBs5ZSlSrejT1OZi
	EZFCdhOw1KkyN+lr7sQczZx/39cRaC9LIUVKnukxMFZHdUj8en0WYrLLoIsKMgX8G3Tk3BuJNBb
	d9Gnw=
X-Gm-Gg: AZFdTZf12EZrCXGWfuemvQ0TNKW24XEjXlVjU6gBoOQtBJ7uvQRKMEUEUbMdxQqCTY0
	wgp14NudtUkq0BS8Jdf74/7ceC4WxBNLiYflgCmyO5n6Rdw9l9rPcI8uOh47iuVSdPkDaeC2DIg
	6doQ/B4TPIoA0HiYGadZBE7+ONNfM4CGy8FpZr3bXSpzfRByJwuCdSR7j56bZL6XiI2Ps7wf4kP
	mm5uWKCT1gU908JDOkuZz5SL7yMhKc0j9OS3thEt6FGr53j0E6GBDJkNXgkmDR/V+dCNSxfPVLR
	sxLp0rZDNQcpEbUeIXA7hMlTYJg5RFpDvEUrk0PQCWQPMN5bCBEfXappC6MlwGQgA4CLgI0Hd/e
	qjRsNnBof827ueVaT0hkYviuZYs2Agk7zjRESSTXS2KpFaJFp1nsoNujf4zOsLN2UwVNOT6pTuz
	kqeSzlaVPRHQaO
X-Received: by 2002:a05:6a00:1794:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f2106263damr1452396b3a.38.1797514166177;
        Thu, 17 Dec 2026 05:29:26 -0800 (PST)
X-Received: by 2002:a05:6a00:1794:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f2106263damr1452381b3a.38.1797514165670;
        Thu, 17 Dec 2026 05:29:25 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8357050b3a.53.2026.12.17.05.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:29:25 -0800 (PST)
Message-ID: <e21df51b-2d36-466e-8cba-cf9c5d8986f5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:59:22 +0530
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
Subject: Re: [PATCH v9 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275292@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275292@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e3b7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gzLnNH_8mKbfO9uZ4OYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: btXXioruL8BWG_ro4fJZRByhgPaG6Vzm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX/MWjuWUgQhoU
 LeKZG0HPOdSYdPThtYx84Pmxk0/uhilUBV1gJU3vyNM7HhRIffBzBULUjmmv/p/66JcusW8juUa
 4Im9UNv4a9532dMjuPcFOM64Fjl+EPM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX7HrPZhyfHIUh
 xl9K7F3/qfDx0s85w1SGO0UUvzuCtgJ6aLFLq/gIQAUFOSp1+iJZh8BVylh3p+CMmPRmuZcMOMi
 WUA7IcmleTHqZyiSNEU6cG+4C+xT3EoF5m2OKHlpg1udzG1rAieBHlAmwt5FyIru9h2G8v9ZL/i
 GldNNmDp1IgZzVtg06TqhwOnm1N0d6bj7SwK0n8d1A8SQDUhgLgnY0YSCY3Day7xhlQqmpeFfNx
 FVKF0vLvN0fk5h35Ib4HPpJjLbSGgkLHVn/FyozOTx8NXsqHA8DXT8ajpJabHEq1uVzJYjIz/u0
 TgtZdyuI8OR2ZjPy3pvx/q2L9L+A2IKabl8o+Jw6QhledcGIeJAmhM3+WeSOMJT8exzVjaapKU6
 FfeozsLf6HCfHyjU7eIAyBjAjOv3UfnebAZcTkopktRA1/3GEmZ3l/8JzWpXxxyr5dyGjDuCMhn
 T/1RFHfAftO9l0gKI1Q==
X-Proofpoint-ORIG-GUID: btXXioruL8BWG_ro4fJZRByhgPaG6Vzm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053


On 12/17/2026 6:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qcom: qmp-combo: wrong caller updated in
>    qmp_v4_configure_dp_phy()
> --
>
> commit 774dce9c998e70c2e2a218fac3732c51764ece20
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>
> This commit extracts the shared DisplayPort PHY initialization sequence into
> qmp_combo_configure_dp_phy_common() and updates qmp_v456_configure_dp_phy()
> and qmp_v4_configure_dp_phy() to call it.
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
> Was this change meant for qmp_v8_configure_dp_phy() instead of
> qmp_v4_configure_dp_phy()?
>
> The commit message says qmp_v8_configure_dp_phy() is updated to call
> qmp_combo_configure_dp_phy_common() directly, but qmp_v8_configure_dp_phy()
> still calls qmp_v456_configure_dp_phy().
>
> Bypassing qmp_v456_configure_dp_phy() here skips writing 0x19 to
> QSERDES_DP_PHY_CFG and polling QPHY_DP_PHY_STATUS for BIT(0) and BIT(1) on
> all v4/v5/v6 platforms, leaving TX driver and bias programming before link
> clock enable.
>
> At the same time, qmp_v8_configure_dp_phy() continues running that
> v4/v5/v6-specific tail instead of calling qmp_combo_configure_dp_phy_common().

I have addressed this in V8. The change is correct only. polling 
behaviour is preserved.

Thanks,

Nabige Aala

>
