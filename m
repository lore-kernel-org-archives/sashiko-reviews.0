Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598347;
	b=Gm1oV4ihQFPbzw11wyloQ+vFviT5bTn0zPk8272gNrX+uX6Hrd88rM6A4ikDfkMVAtXU
	 lXP8npo4SzBjo+aHqe3zG/Oc3AQNTPAj+432EITvFeVjnwKhvGm2YwOCzO2Byl1yL+xIh
	 7ob3LSv80L8v6GKodKs+pl9Z/m4m8hLDp8+RDZsXBEeFeB6vy6UPDx/0K71RCo/0WoHhU
	 /Qwn52Nji+6aHipHCQJvjaWsbLIhLury2iopw+ZC5nxPEXhKiTuIYpKPCkywNddk1fc0w
	 QquYPuIZB+FZgo33KnjWvQeaRXXV2/YONB2EGSCFpjk05mfCsHRVqypnW8RA98YRpeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
	b=DexbNTOyj12TWBaHqp5BScxw3U8Zmb5GpYvA1tO4//SKE/tzBYZhe5Efn/N+AI5RCPb2
	 T55uhFC/r48lr7sQgCkgYol/xfk2cM3Tad9xWND9VmhxnZ/LjyOqe12yuWgHcL8BUGgcx
	 KYbMA6QScYxB/puvSgtqg5Ej+U+YhC256gHcLelHxfR815pwZLYTk05vyx7t0o+ZobMpf
	 L1wMwmQs0a00ETs3b0DnbUPODJqSrX/ziyJKhNCsqk885jT6T513/EPp4naD0EcFoeIVu
	 v3g2HXvRq5pBV2T2fqF6aECZnltCc1C4G2hobzyaMplvRoeb3uG0iso/P54czjJkJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAidjUmY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RabE966A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199D8606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 12:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAidjUmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RabE966A
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdiL471304
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 12:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=; b=oAidjUmYGyEOp+eA
	gDHxNNDHExBcRo6VX3K8M7BBSZkPHZZxVNhSWP5NTlXZ/FohfCe3rT3QgXbu6JGw
	ewD0kUaxtRrpGetRDdjdfs/mjFW/QY373cKTRVZY4sZBcV4ZK6XNxqnWlM7TorUc
	WqNaf8+wSrWROErDH7IGUZ91tBlXBz9/02Z8TTeGEobwEvzANs9CNltahtaqFKrK
	h3yEZr77oi+fJ8U1Ye/VUHRo6Mja3/LJo/cRdSsG0fYL5DCIoECyufPxH6wvMsZr
	mleaBaolHIzRk1e7I9Nbevm8lGjyC+ROZoVb2BCJH+w/D011CZNxgyo2Uzf4YsBE
	XC9cKQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa1en-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 12:52:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so17862675ad.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598338; x=1798203138; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
        b=RabE966ALfAZCr9npbSrWN2SuGJ0FKmfufjcDuOTBhca5KOUx5vYp5kDFMSlMWqJbP
         RHKaRu8LVknyn6O2yMsTNLAmh1PZNWkUhH0j2ZkvufiqNnpESIfrB2/DMhy33rtLvEjq
         Mjj00BAkuVhUl1u8KSpNvLdutYwwGKQVt486/PMOHMcBri7nxPWll5l0bCdkaBfOfhAd
         SR9XLIiOGp05ztRZq0dNpjploiN005kzHDEqgJvIGYL7q7S8zNwF1S129k/84mMZQWEU
         Xzdh1kz3Yl0xny79wKZ/ienQvDNdD2+e8x7Ch/VOTBY+SVbdtJyj+qPNLcL0vxnJfgif
         9HeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598338; x=1798203138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
        b=DAl0N/uMfm5mctRCRIoCDt3S9FthKC5dLN6a5eUg5TcwZ2frRdRcUR66DOtMhykp2K
         FrIA441TLUMvKw5S7EOjulEEyPNdZ+EnU2JO4xPi3XJDvpBG6nNVasoMxfyQ6cRCLIjI
         bdIr/iWvdwKn31Y0fdW3I8nyBbExhe6Auu0wvuxpi14ajHrkkcYMTpfH9huYuQVdymXt
         L9wT4T/CCVmszO1B2bNv86EkBOH/u4GFQO8FludYGhAspkmh1x8Mo+L1svoeMNzKHb20
         HyGXWIAupEOHQ8RQHhRs/1IB8u/M01KtzFeDBH/fVWSFEFNaVW9saJrVkXAWP2WdYsKy
         ys3w==
X-Gm-Message-State: AB4q+uFzMvMq8zXxroZAmLBcg17A9y+szOI7uW7kBbCLqjEfgyl1XnBA
	uHaQbLLweu9jkauBInO1PCWVh3SQiSJ285BrwOUCT5jYNzDaaGlI4Av6FsEfgJ5gjtytcFgkwEB
	NzpMGRTIJ2y1Pib2S9JKfTrhPbukfHjO7WYApCXWHnlCMrqawWdHizTUQSj1I2S9EyBwYf0qByl
	4oVUc=
X-Gm-Gg: AZFdTZf3UAF3+LbWGTQ8xZBEA5dmS6gEFFatiEbjHZl8E3OfL1PlPgDbYHDmKDaIN01
	AZK1hIWp7dTSreKutysq4T3KXJlhxxHHqp1ABpmkbDzr1eZvpRE+BHJeW6uWXWYa64kEYeUNpgV
	foMs7Nu4a51ARMh6emIISWkJ7EjsOXY+/tFxoKpLlRgeq+sTSCh9E3G//V8SshTQVb6fyk+Mhg6
	nTqiIktpdxXGLyXII7ckVNxgwflQ/6i2Hg/FGkRES9MR5t9aMsXii8rHnWaGo2YrbICs6D0cXu2
	zaZww3FgNpKbOHApIac9IQmndg/opnuzYmk7jDVD4F/GAnYWeJCNzwcCkiz8+DqsDuksrxr4bIU
	xENTWEhHeOULGpT0NXskpEKLKyYIJx/wAGy2atGTFGtdnUar07db0IGytsB+mk4motZGp9kpRkL
	bLPDs912Iw/27L
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id d9443c01a7336-2f548b6c1ebmr50073085ad.12.1797598338109;
        Fri, 18 Dec 2026 04:52:18 -0800 (PST)
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id d9443c01a7336-2f548b6c1ebmr50072795ad.12.1797598337554;
        Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f552f15d2bsm37985895ad.42.2026.12.18.04.52.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Message-ID: <fee94ef8-99d1-432a-871f-f61c388e412e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:22:12 +0530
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
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
 <sashiko-outbox-277668@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277668@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX9XT4iYA9HzPu
 3zNl6Nx3GnxDjG89AvTBYHDTVG17QkYyBDyXut52wq4fNnR/WCqIOfMs9PNAyl95oQJ9XKK+6WD
 pUbKMq2QgH8RCd84d9vUiVEj5/niGR0=
X-Proofpoint-GUID: uc6-t8ra1NIfp2r0IxK69hUPgd78QUi5
X-Proofpoint-ORIG-GUID: uc6-t8ra1NIfp2r0IxK69hUPgd78QUi5
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b252c82 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xelnLfajIjBKtwFMPtAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX59lyM0E/wwi1
 tc6HoTWxupoX7WKMOAn69wozO8b/Ae4JG0lGoABPFPDQQS4DcBd9VRLELsfhJYJt7z5i2I/Epf2
 boBaL+tawRacCMpUiz5FRX/tL2/r8PkS8ijVyzM2B/YnjMYQjtcgkywPqxeU7S+jnabQf88NpG5
 tG8lctNUAIJOISNNBmj09U7MHJgKMTyiUeupzklT6m9enTeUF06741vMZGLF+a2U/b/hVJXxo12
 QM4Oi2TRvmiu7bLRs/xCnSGGHj8McG7tCr5mVRfGyC+n6XgfCMKsTFZFZbUGrhdoyRLv6c5k92e
 bkapmC/h5O1Z42eh6vVusqMgRNO4i7In+rp7KnqVZKtOEGIJCde4zsWTuH/UUyNYZSLOBYYZZO5
 VLm+CiMr2LWGH73KCsXFheB+7uBzsMVYq2dywuY+bDo+C+HmV8PMhhvys+E9tgjlgUKErKe9oRP
 MKTejpOf070/t5kdWBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051


On 12/18/2026 6:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm/dpu: intf_9 and intf_10 intr_underrun use INTR2
>    instead of INTR
> --
>
> commit 8e1c78f79fe8c524e5d42657a960a878bbfb69b6
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm Nord
> SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..17dc873e959d9
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 6),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	},
>> +};
> [Severity: Medium]
> As reported by Konrad Dybcio on v5 [1], should intr_underrun for intf_9 and
> intf_10 use MDP_SSPP_TOP0_INTR instead of MDP_SSPP_TOP0_INTR2?
>
> All other interfaces in nord_intf[] pair intr_underrun and intr_vsync on
> adjacent bits of MDP_SSPP_TOP0_INTR.  With MDP_SSPP_TOP0_INTR2, enabling
> intf_9 or intf_10 registers the underrun IRQ on the wrong bank, missing real
> underruns and risking spurious underrun callbacks.

Ack, I will update this in the next patch.

Thanks,

Nabige Aala

>
> [1] https://lore.kernel.org/r/dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com
>
