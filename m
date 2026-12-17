Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514022;
	b=3jl4flKjAiOnMjtS3y6EqKFb2HiD6h9pR+XyQHU8f4aAPcxAUe8dvG2P23++Jibh3l8T
	 /3lmC9bBdsYktqLM4IgIi8BOuh9r3uMa/laN7pr8EtUqVphZu1tKqM41zFmEU3KcNNGBh
	 cL1pjP1qW26xbw/Q+/MjRtT2lb3NvQLlwGRy9LOwNDRI+0hbXntr2gRb0V/hWUHtOS/cr
	 IesqpRxKGSlEWv3AdeFYe7/dgnqcbTtOi+B+HOy3SERhL2g00KJxpmOpuHW6oKxbW1JSi
	 AVig28Y4VS1I9H6MjTyx2R3t3i+SDSahQtLK5ptsfrHBlGg5ef6ILfbFEujDBX0SvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=;
	b=rCiFJDVhcC7xzgr7IFcVzEDvh5kSr3swQp3Gqb+xnTjBi+4BuNCHtzDbXhQAf3KlY+fh
	 EOOy+3yh4i/IznhnwF2kfFBzHqzpscppgFrVnNxsihAQDO75SW3jWSWNCMTaWQUrO8as5
	 CqkyHlxefwPZkhLvx/iUq6qntO0ekvBH6jpVWvtBRh03xoX7xL2B8Uc8uakpqVOY9nTGa
	 tRwakjnr73//rejHOniSKvA9n5svs0gmPeFkNGlFNW/G8sh7m41U2kj9O/HvEcXsyUCaS
	 xTMpamelqnORa7otS3RnDeeE16pN1eqR0LFJ9BzDeH254E81KJinvlm41kMKjrCiQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwS4WdfG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLAP0psm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B1B606A32E
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B1B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwS4WdfG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLAP0psm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQOw31322410
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:27:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=; b=MwS4WdfGqD+6873J
	VCr0h6szcyBE6D+SReQUEfwdl/pU6VtJew4QnU2u9zfSuSnIpx2KSwrsKanoA22V
	D+t1Q/6UT6ER3h0o0wIbS5P89KtaPixlpWig2qOMd9LMPsChOENfixwi0oHSlbmj
	szJ/2Oy3D9UWi5MYlcpg230ja2cBU8XK7YIN5S9i7VNz4zDOmCJnYaeqFIoRCgg8
	NuOf5igGQxJ7zDlrdqXUHvw7yVoIkbcIold6jIPV+sNbd+aVHmIWG7ovB2hYucOt
	hW72RB0fTNcDyM2gUKWD6bgWKE2Wx6WPYtvJbCCgvqfqXEXUWeRWyPFN9DQC90dp
	igIvqg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegw39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:27:00 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f5574bcc63so4431015ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514020; x=1798118820; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=;
        b=FLAP0psmOUjKRh8UGg+uEe+3TUhWop6AHhjydYhElh+7TbJ4CkroBHWGF8qHmOOfcY
         SkrrTvWkh9Z063LLAwj2MdvpYjKazFU8NPL/3yHFa/cg4pU/FrLxeO6vFniYgEc196Kl
         ZzX5D5rncWMrZmRIGloNTUElh3vjA1QCvk9+fbXNth02KHq16o9VMZUf3dYouyjSwwPR
         cW8AJB7a1Zoy3MNm3ZiBJKhAOvgQDV9sTyup18KBK5IxGiuAONcXCK4E5Qq6OfVbsZnb
         uS2XuA9Pr+Mzum1gGX5YqbIarAwqna0P8NjrR+dVXQ7gYPXAjXNTWwpBW/34mAm4Xh9n
         BOsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514020; x=1798118820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=;
        b=InvbVBiLHNfhIMpPNGV5HWplibcwsh75oAaM7WOklIUk+PrxmRWZLo6J9j7HdzelmP
         gTkOtK6p4s9svI9WwphqHKjwcHTsiOZu/KDxPdhtijLKt8aWim51iyslipY1PHGdYJDI
         LpgnPyP5fPhPp/5b/dImSSLOdcRtTkyi5yi2SCc6R90oOdF1as7Q/2Iw1dvNk5T8f9xt
         1sKEkJ3JOt9L2gbIguCKS2pf3ImCN0tBsuwNKz04C9U1gCdDbY/aUbPBnoVNxqbWqDrP
         vngMVXh3Sj/F00KlqofWRd9fWczIW3sgxInoGMnOWrfDCEOiBEccSvO81UeflG8k5Mr2
         +etQ==
X-Gm-Message-State: AB4q+uEvTcjOp4rOETanbwPJeaWGom9P9IuS2Etcvga3EYUKVxKM/JV1
	SLRTNNaPE7zhnmYt+zKb7oNFoaf/4Bze74149OusTUHsMskIjFAuIpEPIKRsi5v3Hp6wKVdgCU2
	Zn8V4ccwwTTGT4WcUBvRicWg/cI17FUvVH8wyVGDz0TaC3xcqQxWDy/Ym0s24m1Gz8E9BcM5anz
	ojzYU=
X-Gm-Gg: AZFdTZcAjubnByqLydBdxCfKdx9kY/HifstlVgYP4NPyMpL8hqfamh9lYDclbH/1+78
	5vmC2rzbwUjpZnDqSJD/KEYhIg5U6nQ1V3utJdTjaBhC76VBEN4uJS9XWaHmwkYjIFjYNuZYVNv
	eVCUAxzmGbqxTrc5JKIc6NXMBXo0bHkasfGk16ofUoHVJcEi18QS2N8A9Kxr6nY4lXL5D9HZXDk
	FNYSdtcXhyUabvz/iw47n9VX8huHxGAq3FIWUVUUkUGMscmqrJlYiTuojy/02GdVGN3RSlibe2x
	ua947ApkvAM56FrYYXV/8q74Qu2gdGZtO4MKbDtIsfubsRVdP8k4KLC7bxVX17oX/A1NIRNaeF5
	C8hwO9kpEzdfpcybx1m84Lw2GiXnBFDH1YXXCaRN8N8ygAsjGO0FiptUGHvnHPM5OGlKq1vxUg1
	odyusT/ec2uo8d
X-Received: by 2002:a17:90b:33d2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b970171497mr1556167a91.34.1797514020276;
        Thu, 17 Dec 2026 05:27:00 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b970171497mr1556146a91.34.1797514019783;
        Thu, 17 Dec 2026 05:26:59 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm6996963a91.6.2026.12.17.05.26.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:26:59 -0800 (PST)
Message-ID: <c917b696-7f73-4a4e-882f-78c9fd836c19@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:56:56 +0530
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
Subject: Re: [PATCH v9 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-5-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275294@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275294@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX295Xq7UG6dHh
 CDIu20x/z/icbC17A0sn4CedrujFsxYUw6hWVcbGDtb6DzWeiBtpZD++WfFB0iYvbeT7ACX2aMb
 GImVn1puRIa47w3jWZvJg7jxXL9SaDc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX0F0OBgb+D3fu
 mXQzkW69LfkXjHCYkUoauUe50WhjC1+DWIzuJsQzsFgsO4XZI+AW3EBKoWD1dLO2OshiB2DJ+89
 QogCWrzVt5zlmLW58lDGxDO2MwJg8wL5aOLmPKLeVVHKpynWF6YbN1LA5hLSOCEclMXKSKlSTAm
 PJ/Yg9njPNixX+iaSPSqf9PiHLmYWvNDzzyaiTrDprrMV3GRW7MfwzKpm6l8HwwbeDi1R/m46iT
 VSVmue4A2ztYriWmEareWf1+zc3TjkcrykC8MWrGcxwRa2I9HtFuqP3hi5YbMQCnxyO2WMMT9Ji
 mFELTUYeRzfR86IrPdbtPfVo9+KVdgqqKxr4eUnTKY37UyDvJ5hLZyskWwi8MoPu/3pkBB4zspc
 V/fUb1mKJL7SxJAP/Mr4VF6xHX+TvRqTBQrlG7lQijXvAVEqnw/VuKyZJIbZ64G9kO13ffWP53U
 wzbJTmHeFOyaz33l/Vw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23e324 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h53SZE0iG2GQ-XNIPOEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: DgNasKCuygqrRD4bsg4dRFvHT-S0FnWU
X-Proofpoint-ORIG-GUID: DgNasKCuygqrRD4bsg4dRFvHT-S0FnWU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053


On 12/17/2026 6:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: commit message falsely claims all DP PHY
>    cfgs populated
> --
>
> commit 3cf78a12b9980e575af5ebfb1dc7fffb6239beb5
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>
> This commit adds dp_aux_cfg2 and dp_phy_cfg1 fields to struct qmp_phy_cfg
> along with V456 and V8 register constants, and initializes them in the V456
> and Glymur DP PHY configurations.
>
>> Populate the new fields in all existing DP PHY cfg structures:
> [Severity: Low]
> Should this say V456 and V8 DP PHY cfg structures rather than all existing
> ones?  sc7180_usb3dpphy_cfg, sdm845_usb3dpphy_cfg, and sm6350_usb3dpphy_cfg
> are also DP PHY configs and are left unset since the V3 DP callbacks do not
> use dp_aux_cfg2 or dp_phy_cfg1.
As I have already addressed in the v8.
sc7180, sdm845, and sm6350 are okay. All three use
qmp_v3_configure_dp_phy which hardcodes its own register values and
never calls qmp_combo_configure_dp_phy_common(), the only consumer of
dp_aux_cfg2 and dp_phy_cfg1. Setting those fields for V3 platforms would
be dead code with no hardware effect.
>
