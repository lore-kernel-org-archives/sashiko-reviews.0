Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993356;
	b=uVPfFgjFtWqmKSVhlTfrcx6OIYN0Uo66wjLv9GY8vjHdUUtdR4X1067ik6FRd+942ivJ
	 +hBi4N6y1tWsarbdjguINerggnXssulijdkzmqaZPHgy3CVNxGHUUqacFHHXzO13bWael
	 hC4K64EytnrhIu850t/04IREdZhZggp/nbmR59ONRFg//w0SBOmcXUYY5C/BmZMFBDOiH
	 Urfr6kznJj4EJFFI1fq+Iyy+URTUyyDf6Ui34OKgd00+zuqLLoR7zrpalMhXt6URizZyk
	 IYLoBkt1sQOWq8exyyL5NlFoFtGXbaJzWkTb+V/ABoIDHmpUjCNKOCaecAVmvuaG4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=;
	b=KfMbPsaZ0oBTTfLjLlhMWEKe12sEri5eO1vWCQkNEBAjhoeEYe+nuQelyiBRYB7eLzJH
	 mqyR37cheTCq4lF9N8c2uS7ZUJlomaeGXSodK+UCM16ky8V7Qq77k5MysWu1hfM+foQ7q
	 ZlBw11GagYTlAJBi+E+maUXaDpr+nXQM+63COVeSe2eST6a4PqKwIzqfDYdCOUyZ+6fH9
	 sZ8xFuEtoMpZOQVQ9he6E3fOfIRDDVRPh8cGa+UvjVTvwj/iVpcdT3QIiwPwDvE7eB7YP
	 YbZPivTYolu/ar35fLSaOcZclF3yu1xRsYLymmm4Ov3qD6YDveV+EBBhtko2Tektbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="anCXCE/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilTclEfx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278B5606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anCXCE/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilTclEfx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGAR3115490
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:49:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=; b=anCXCE/CY4QyeEKB
	gxPybZeLTnZnKv/YYfb3m74LqhF37P8/fWQKfqCsAgYXtNpO92xCvvgfhNhmUSYq
	bZEnRiiV9sZDFH1NL4vDlBDE0W6R7lECN0549HqhMUQeqNLe7XxFngwtRf2A7CFQ
	zdMXK8RX5iHsYL54IHXuUjP2Y597iS11uOLcmjnICk8t6+YdcjN16hxBONGUnNOS
	t8cZdrlaKfg7V+syRIKH3rKT7Elx2NwHHl6JFPUvkDb2csbEUb1KuRgrxeAofhgq
	sjUc1rik84JlxejKLqcVUvSurkC5WFr5X2j91R1Vp34KwIA6QVCTOuJFvTTlBCcQ
	0d+B3Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk1cq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:49:14 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso1145979b3a.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993353; x=1797598153; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=;
        b=ilTclEfxluFqfBiEDCTPra4O4hFZiaDUNrQqCzYYFRsmtJs0fN8t+12cAT+jlLuK+v
         dy6gtvhSUnJOQmsgZfISt6VFWpoJqs41ESoRrlaLNvv7J0yzOa8PRZTPZXTEx69steJq
         Ru9eLNieXfjdyiGkG9++WT7CmNPVU2JtoN0LZ6pVLkGfBTkrL4EVDzSEd3shj42WJSFk
         vMyhMS4vlvB+v0Tm5duRaESkgWd7Z18IIh6R3JHtAduLy46MpYU/TVuUl8Xxeue/Tlji
         Ba5ofeIhMdi44BKtOHBOXkLc2fzaJS2DL2CqqL7fMGVclXzFEgU3mPSEvsc0CGDl2vk6
         7d9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993353; x=1797598153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=;
        b=CpRZE59L76RxKDQpY31rRFbYPtEKISCgkmLsJLKXo8h63cZPbXWSC3+JkxT2EU+VvH
         SEkhZ4LzFtInejB4NIKIgINYC4RuyI8Kh0sr8pyim0tBMjNzdRBvF8SJCg/2YI8ZfZFL
         pAj448QIFZMh/z9xnrDn5p2mK3EGDkxjJZa3cgI0ChA0kmoCF/bmOIzyzsqnkk7XeKtA
         HoITavNNokVpnZOxn9zbml2vbaRTWLpWuh9CB1oevGIpGwm0F1gW0yru47oOE+FqZWx/
         3wWAK5zwtU1zPiOFkFcJh5YJUOia6cv+lAJDClUsYL/VSOtP+26swzq8GVkymm1H7g7G
         zufg==
X-Gm-Message-State: AB4q+uHAIWXJ6cm15R6s6VTy1o11Wk0RlExz0aj95rjGsV3UPLV2exO+
	3yBzCmCmebbyo8Veob61RDRCt0vUU8oEMsFF9RX/A1CK8uCKWZoUqGstHpIXsoMAgNdl+kBbvdj
	TUSvLYOSgJDf/Xx/kCijQKnC4nryKGFXj+sF3XKUEk/f9CALxdoLGrdCMcA5EysIeQdD1JaRYxq
	pvLcY=
X-Gm-Gg: AZFdTZfxK+kZw+qj3Hgctu+1EiEQfE+eR7+10EY8qQoL0msDNHkkEetvnXxvQ/Gv8df
	exQNK6n6yxCdwhXTTx+1pibpPvKd0PF9oCFRVo413HZc/D4hbucQFnci5mjvS4HhTen5xqijhsV
	PhVCiP74s1z7grCQbtJUiBZMbHXkc8jQpVrYAl8KyAhfGERcsdMGPm9I/ZQc5xax/cEsfcxOzW4
	xwhrw0BDSWsJpCEALcWK9NcKw8JDVPVjPDibX8EK5BPvFqUEgnIS0T4G/VXRjFPR5+wk/8q8lYB
	akBc3QnU2H7m2QywFjXcgLSl/pwGC7c5xcXKBJlWTbXXhFYowjUGWcEMZ3IQFo/Gz7Z/52y5jdZ
	C4Ic2RIDZX8MC70NjpWGS+t5gsWFV/ITXE26szn9KZJLNZk6y8uZ+190YMc5hO629pCDVYhu4oH
	SUaw==
X-Received: by 2002:a17:902:fd88:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f47ba133b8mr25563295ad.53.1796993353491;
        Fri, 11 Dec 2026 04:49:13 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f47ba133b8mr25563055ad.53.1796993352886;
        Fri, 11 Dec 2026 04:49:12 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm17629245ad.20.2026.12.11.04.49.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:49:12 -0800 (PST)
Message-ID: <e0e67a48-e92d-447e-a905-f5083e4c4100@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:19:09 +0530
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
Subject: Re: [PATCH v7 05/11] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-5-f4fbde8755a0@oss.qualcomm.com>
 <sashiko-outbox-258479@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-258479@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX0bwxlfmzuYwQ
 dUTmJ8awgoA4JMGO0AY7LLcHga8uTQT5UVaZVsUiBcv+a+nAeDOh99KynDzcaPkdDfnpEkQnBsS
 +mKB3h2VQsD4UdkVEfiu+Qzrd/hVtLWXTZZ1kNInBUoLFG4aTM8lEMSAyPl8rLdMNKcK4wz+PGO
 4uGmSEH9WdqR9MGrWBvQv6GqKfcxNzDAzBiqlcJ8SDyq94As4LYeq+6IBmbuStuihb1FatzKYVa
 oQkOTmOSb3c3exGJg+9ESnXU8qH7GwIqcbXRYCvVCYBhiPGZ7ctRMIjGb+sYNyeSBiMLfV3l/+o
 TrJErwBNNLNi8syGi8OZqM16UgvKbzawwSUzgUqX1qcls8PDx6Ct0/HEuUvRcqPlkyUtmv4J0sM
 0qHFU4fIw3Zuxhn74JwjCro08bXwKip5+jQiozUMrTzlfTpADGpuE0pIEqayrGR05KkrBhWH85g
 g8OSf27uNnWNEf5H//w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXzl3Itv4NMaaI
 hEv020jnkqnfuzJxwVuPXU0BSsM67f9/VnvJ04GEP2DVmh6nrmzYbqD65xapn9KmAewkmdfGe6+
 ToK13OK1QFHhUhQiSeGz639AbzkEbMI=
X-Proofpoint-ORIG-GUID: Qau8Fk9g08Yvn5Sl91ecnCOzWb0MQG9S
X-Proofpoint-GUID: Qau8Fk9g08Yvn5Sl91ecnCOzWb0MQG9S
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf14a cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h53SZE0iG2GQ-XNIPOEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050


On 12/9/2026 3:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: commit message omits nord and misstates
>    updated DP cfgs
> --
>
> commit 4fbaaeab5220fa64b6928b3da1da8d3cd08d959a
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>
> This commit adds dp_aux_cfg2 and dp_phy_cfg1 fields to struct qmp_phy_cfg
> along with V456 and V8 register value constants, and populates them in
> platform configuration structures.
>
>> Populate the new fields in all existing DP PHY cfg structures:
>> - V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
>>    sm8350, sm8475, sm8550, sm8650, sm8750) use V456 constants
>> - Glymur (V8) uses V8 constants
> [Severity: Low]
> Does this description match the diff?  nord_usb3dpphy_cfg is also populated
> with the V456 constants, so nord is missing from the list of V456-based
> platforms.
>
> In addition, the three QMP v3 DP PHY cfg structures (sc7180_usb3dpphy_cfg,
> sdm845_usb3dpphy_cfg, and sm6350_usb3dpphy_cfg) are left unpopulated, rather
> than updating all existing DP PHY cfg structures.

Nord is populated correct only.

sc7180, sdm845, and sm6350 are okay. All three use 
qmp_v3_configure_dp_phy which hardcodes its own register values and 
never calls qmp_combo_configure_dp_phy_common(), the only consumer of 
dp_aux_cfg2 and dp_phy_cfg1. Setting those fields for V3 platforms would 
be dead code with no hardware effect.

Thanks,

Nabige Aala

>
