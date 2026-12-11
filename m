Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982595;
	b=HDDS+cU1GJJJthlZto3SncFYtGCajsnzYjRhkE4H76X+m8efrgpZa1mSqntewjwgOIFO
	 BnRMdYMy4n0u26bPogQjA6Id/0fvCsq2KwIM+J33j4RfwFpC3yfV6bCazZUQub+Fl0vvN
	 s7x67LRa3rqhlg0ObmOCiO7627DJWwS7QIWIE0VIHjmzRUpKFqDNkYOlzt4ZlU4kW1uec
	 n/vFZ5G1zK7Uaa6SxdovyPFMFRQePbrGVdo6/F4U+xIPNmkGWwtkX4GFkeIunfTcDOt39
	 NpILedC1xYiyZMmFc/2rx96MnsFwD5ZXbQ2ZzpZBva7WdKmw5EHGUOXgdwRMq3DOVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
	b=p20FgJbcUj85lyjfoYRtRrtqd4zCGD9sqINzntCbma043FbiwgvpH5urp/whu2eVe2y+
	 SEnqXr53nzx47RxUZIA1cGbTOISJwIXP62NcVOcPpGNZqCcDAD11+faP1KSLCFc2516yL
	 Lp5JW+W1G/Pk0tXN7dOegEgM7n2XcfdezUBbdCpWk4WHB2mhaifJg51RGCH4C68bUFY5u
	 jIF6PutndToDvxBMlh+qiY/dqlOEleG0flywIx2OhjQWpHWi8iV5iLFUKIOSi5LHsY/R1
	 ZRZC0w/f9litF3EQNtJkNJWy+A/KHDyupA0qP8SQwx8nWnA+QDTrKT2ppr7OXau+Lww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsMZtQ70;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QY2RDeSZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C78606A698
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C78606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsMZtQ70;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QY2RDeSZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCNF3115204
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=; b=nsMZtQ70E5tJhSAi
	DfvMoM74W+jn47HeW96YVbpkvhZwZFgQW2NlWi2B7G0KQnXvo7+d1n7WR/Q+oyr4
	xQdnuMwAr49ptIlp13z1T4satMdiZ9VP1lMcTE8SEhsOXVgvSQJq/18J1rB+5lcZ
	o309ApVDtMfOBHU2zsaAgpKYSV12l1+CiUaYRyAPTqTksOAezFZWAFPJLXKW2kXu
	phgyHq4ciOsl/RigJoJ1kh1bjPOCGkjw8aaFUBB3e8zKHwbPIczxIcQYQVUTZEEN
	k/G0j0nlWqoipnKSmyDDGtSQ412k2TURttQrTtD8bj2RZUENEH3Dqj2NacED0O10
	+o4M9Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjfhk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:49:50 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so605850b3a.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 01:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982590; x=1797587390; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
        b=QY2RDeSZvT2Fn6UCwmSG90Hhi5leidA73e1fbuG3M7yb4WtPImlkZ2JIDhch8HBbsN
         oE71/6mFMF78xqKs9kPar/VXehvsGLu6LQs7Ciu+auuwznm6k/SJucBS/jUbQoBXkJ2e
         VAholrO4iV8hOLspt2VmADlhuwYBRkSYfsPIWhDpUZsCmoT+4NMYji42HeBr9n5T2ba5
         EsXX0LcyE+5ka3K0UppUwi6+mh5N3tDxui8iDT0OjqvYmRgLQihzF5SNnOlo4jUClW0Y
         J4/WOrT5oYTs+QfBxraYZlJqAo1VcRTRC03kaj/g8Ku1hvpsLc0nitevwCWFR+PPyGTt
         /8JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982590; x=1797587390;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
        b=0TDqKND9sem0n3Zw/yVeOwUb5MrblnUaIkiPeRQWYykDZaCL6zqrUHuSI+kd0rcZRG
         Z72IHXR3XaaIPxH2GUKw3X69Ai8KG9LvpLbE+6jXJ0zwHpGTrASFRYi+zaWI7qpEWpsT
         nkRXH7CycRlPLpM5vuAKW8dBcspHNIVBYgTm7+c03nwicyLVOWiEMr80hkXoUcXBo50d
         HwUpirMobUWOJVaRrpf3voEx7wNJeFBr4zVLkOZcrYEXnMlS5oKK+EB+6HE0JuPdG2jb
         w66gWSUMJJxAeQ2YtHkWf53pFwpSyjihaJ1AK17iA7V8bRTzW+fyKWN6bCdLpMPtJ5BU
         LZPQ==
X-Gm-Message-State: AB4q+uFyWJBTPT08QQwEHmETBwH4QS4l7O9zGW+1/NAU1u1aco5MjnqM
	EUkW1XF1c3BldbjQojhZ8XLh+kpacTbE46FBwVZJ4USBnLA+/OAqgxuWtMpsLZ0AYKRnK13WNSo
	wj1NOfsxDpVKZyZiBp/E4EAgVtxbi0JK3jBtpAP9diH3TqGIJ64nTz0w5trq6s8xysmPOfL3Jp1
	GjlKw=
X-Gm-Gg: AZFdTZevPyS1y5PHmPitt3ygrmIBxoPayGbdAHz1yeR6DVZW2hUYXBPdh8L98pKCpJu
	v8dvOuFHYX5syJVDu63Gf10LsALQ/W+NwDzTSyC49xCcIa15Lk5Rhy+WG4u2v+W69SXa/ok3s2a
	0Uq9AIhrPjyO6tCUP2H7P5btN4C78OrS59cTP7uVCo+tTOCk27YkTgMLpp18jj2MRDDHUGUVB85
	RcEisQHzQSREaR8QAAe96Wd0EokMKspZGB7KJGImaqOyyohxktnb9M5c4obZcgEV2EyjAkDZ+5C
	LEwjTKsQOOiFJfvqeojyvksZTWHhYrbVTHQon45p7dQ2am2Rr9Z2Z6xYuNesHxA7QK729NQx+O2
	W8yxdsu9xujniKNsFfg4BsZf/AhT4Spgq3euk+C6AUHRjXwscKsfiwnU8tapOniWkrZw/pDA+YA
	Kf+w==
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8e7c69fd337mr2443171b3a.11.1796982589958;
        Fri, 11 Dec 2026 01:49:49 -0800 (PST)
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8e7c69fd337mr2443135b3a.11.1796982589253;
        Fri, 11 Dec 2026 01:49:49 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7eb6adec6sm1407513b3a.0.2026.12.11.01.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:49:48 -0800 (PST)
Message-ID: <4ef3edbb-8838-4c56-ab99-f2b283e5a949@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:19:44 +0530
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
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
 <sashiko-outbox-247631@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-247631@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfXy+rdPpeFTe1k
 garnHpic7RIjLAAnIIxAXO/ZkwoOioYx2LRxHG7Iw9p7muAyQZf/ogoNr+OvwFYfVmhHsISZLoe
 RM3AoAZCGm02iaRiCw1V8EcpNqNDucn75/DaPvQx97AjjcmAdtnQJ3mQBSzcVhnBaMqwEuMLonc
 YneYLBwcPwu/8kKzdRLttW8zAI1V7oF4D6zY4aOknfVxvQcvU7Wlf3Ob9iB2uz9ARoVf9M1TPgm
 6ZRtR8V5r+NJx3atIs2uKZ2FgqVAcwLZcIbdsiK9JfnkljJ1FYdwng/9EO0ppJVCp/dy3J3y7up
 EzFOwAbWGnMofezZcEfoIhxrBNEN8BaebC7O2AaIvK/rWG0l0NPjN7jr4raTxSrnIHY3f14vCtu
 BYS3R/V2QQ4haURxmUnKMaKjIKJMqQtA1I8aRquhLHnuL39H6kIHv4h0nppIYgos4uDyncRDjjc
 cmf2kqfzRZxovKY3nsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX+8aCiIpF5RA4
 41ya4cBzTvYVZ9mbkqyquyBnplc2QuIqG8XA1ucT7NJeVlv7ZR+y2MsJFk+0z+omFyy5+lh9TU0
 98fpNcyTO6HinCIR0iorT6mV32v+nCY=
X-Proofpoint-ORIG-GUID: tVNQdyc6PIN3vaPhqFRKNTa6l6_uDii9
X-Proofpoint-GUID: tVNQdyc6PIN3vaPhqFRKNTa6l6_uDii9
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bc73f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Syj-0YD8d6oUiSw4gtQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038


On 12/3/2026 4:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/msm/dpu: conflicting TOP0 IRQ bits for intf_6..intf_10 in
>    nord_intf
> - [Medium] drm/msm/dpu: conflicting intr_wb_done IRQ bit for WB_1 in
>    nord_wb
> --
>
> commit 709b4002519e598fd50a422d47d34116fa23e078
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm
> Nord SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..333eccb5c603a
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +static const struct dpu_wb_cfg nord_wb[] = {
>> +	{
>> +		.name = "wb_1", .id = WB_1,
>> +		.base = 0x64800, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 7,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	}, {
>> +		.name = "wb_2", .id = WB_2,
>> +		.base = 0x65000, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 6,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 4),
>> +	},
>> +};
> [Severity: Medium]
> Should wb_1 use MDP_SSPP_TOP0_INTR bit 1 instead of bit 3 for
> intr_wb_done?
Ack, It will be bit 1 instead of bit 3 as per IPCAT. I will update in 
the next revision.
> In drivers/gpu/drm/msm/registers/display/mdp5.xml (MDP5_IRQ), WB_1_DONE
> is bit 1 and WB_2_DONE is bit 4, while bit 3 is WD_TIMER_1_DONE.
>
> With bit 3 configured here, writeback completion on WB_1 will wait on
> the wrong IRQ status bit and time out once _dpu_kms_setup_displays()
> initializes writeback blocks other than WB_2.
>
> [ ... ]
>
>> +static const struct dpu_intf_cfg nord_intf[] = {
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_6", .id = INTF_6,
>> +		.base = 0x3a000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 22),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 23),
>> +	}, {
>> +		.name = "intf_7", .id = INTF_7,
>> +		.base = 0x3b000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 0),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 1),
>> +	}, {
>> +		.name = "intf_8", .id = INTF_8,
>> +		.base = 0x3c000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 4),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 7),
>> +	},
>> +};
> [Severity: Medium]
> Are the intr_underrun and intr_vsync IRQ indices for intf_6 through
> intf_10 correct for Nord hardware?
>
> In sibling multi-DP catalogs like dpu_12_2_glymur.h and dpu_8_4_sa8775p.h
> (which also omits INTF_5), MDP_SSPP_TOP0_INTR bits 22/23 belong to
> INTF_5, while INTF_6, INTF_7, and INTF_8 use bits 16/17, 18/19, and
> 12/13.

Ack, Glymur and SA8775P INTF's bits are correct only. We follow the same 
for Nord also.

I will correct it in the next revision,

Thanks,

Nabige

>
> Here intf_6 is placed in INTF_5's slot and intf_7 through intf_10 use
> MDP_SSPP_TOP0_INTR2 bits 0 through 7, which no other DPU catalog uses
> for interface interrupts.
>
> If these bits do not match the Nord interrupt map, VSYNC and underrun
> IRQs on intf_6 through intf_10 will never fire when secondary interfaces
> are used (such as for DP MST), causing vblank waits and
> dpu_encoder_phys_vid_wait_for_tx_complete() to fail with -ETIMEDOUT.
>
