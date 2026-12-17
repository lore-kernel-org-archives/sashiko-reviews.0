Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492453;
	b=vRfX/jG95LfWtSVy8/PMKcmTMxUwa0m4QF5jvL/ibl+0DOQFAPXfyQIyU3L5e8p8Ej0N
	 zrOnfHbG77KvW65C15kAbo149d/0MIxhx5c3lH8rxriRanILtnLrRyaxLN2cG14n7GDvt
	 i/dEt0uICANsLchatSijZhx2xN9TyfY2C2t4MAFMx66Yy2xFoCPbfefTR/ZJI11dxtd43
	 bI0JSpp5ovw0Rqz+pZlvgWPGjxxCzRuYDYKquN+2G8SHvmmquXc+VLSCL2OTGONB9LUDo
	 psnHrJC2aWab0Ba2Df6k5Jxfbtyn5kvjOsMPFUsjtCP58bbPCsal8Ox0/8abmu8H4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=;
	b=RayQEvK3ADpBkhWpN0m/S43NA/mZunOsBQLBx9LeU4lR7/m8nMXP+/yiKmOyzuhRFMeY
	 Wyzk8UAgvWBCcQ6qgWuPPHtKo81d1z4uv3tP8Zy4RWmoM/9G/ZqZajPRxqecXTmFRO6Iw
	 HlxYt7qfeYJN1jxDOdK2qMxJEzFfxi0ixi+LErkJzui0qn5qHKvidw+t0rR0dSts0pLEA
	 iBSSRYR0ywvrb+99yH9lHbfdoY3Hx7xliOkNiT+lQrH5h6Ju8xpsZzYj2bJoqaHi29cEd
	 6i0gLPef5KzqYViXQibGRO8DsWNuErLpnRkQkxcv9ndrEEXYceKq3KCHkFBBbA8HWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGZg4BPg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fm1hrELc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22198606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGZg4BPg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fm1hrELc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bDMZ2229588
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=; b=CGZg4BPgAn/5U83A
	DYihjIH3hFWhH8K6BKV69IscJEosNb7jidlm8jQIccivZ9RR/J6ixDMIGTPB3vzk
	ly1daxRGPRnXGphGdrV3mjOatvZ5liN9OG/7ZbdyYOk4p3Fq4Kq3K8ybiaDEsBG9
	rDH2IH/M/aDPBZIv8imE58aR4hiOzLnUNWwB4tH6i6A4/Nxinh4InmjuQ8jJ+oDt
	MvaTZhWpq6cVRhcotGVXcBCM4HyQdNp2I3PcBXx8WcMIJ9HFo+w11lxCEeLQhfMI
	m6tE4CWHjIlF3vKAtUAkRJtb2yN1sHRiQ9+fr/EOR2Gk7eK8QUBFa0h6NuOo5u9u
	zDGcNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2qfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:27:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so437951a91.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492451; x=1798097251; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=;
        b=Fm1hrELchIGvd/+nJVDRxvHDhEwfyYU5SC0WIqQEA71EpvuVEcZjmQ15f/DXLT0ceX
         xHOlynWN+KW03azBZDFE1/i2d4oBjSICVxDnx8qWbky4/b7moU4GzZyAGDjvBuTKEZ1X
         7nCZlJZFHat/S5rdtx04b8Z7KhG8MHD8V0Jwqr2tF0bNV3DeDIhcUrbTn88TL1FBRbJc
         SoyakihYh1NbqrUfVoABWQhmw4yVF08huWsFStmxNIknoigX7moUSjuHCmhM1WQgqI9S
         +mXHyVcPppcAunVXuYae518d/3gaCDISrgRheYjJ+PUT7os/ctLZMHeLf1lyb2+i9gQO
         xq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492451; x=1798097251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=;
        b=zLm1yyRAezLtT+vSYc9N9sv76fWAJn9oPmIbeStXAGYi9Rsjksaz8xcVcpWeaM8Pf/
         Y+7XFgYI4J/v18/Ltz4wBd9aCOUxCQuVlHRSunTiWB7ZmkEEWMYQ+VrNuxXEw+5RUcf9
         EgAxlCBjjMjyZaoslgJNzYIpAs7ZCyG6Wq9TaUQPa0hHddTdaEwJRiSg+xPxGSjKuWbX
         mMWWBdUFjBZO2O1fCAnX64BOWQFgiVg2M5MHODEa+9qrEkbcnpNEdO3TyNBPQtacEsoI
         du9NFKGTza3SNvzYpNhW22CJu0GVJURAaIAUk4em1GvG+2Smd+5+yw7iE3BDF5b9XpYb
         5Aow==
X-Gm-Message-State: AB4q+uEzTAEnb/X9MNDSorcauVD/qQLop8arURaXEwk2uLiaPIPI38S2
	Kyzo0d80CN9WN0R2XN+Kqmz6vDiF6E1mEwfOlIEFWEpTQsftcOzVmQyTx5WuWT318hLzlovIcm5
	BAtxxS0CTaW1iISyjpW5U7ttb40gGJeBJGVXNmneMYuWITHBuqbZ3jFmkOtoHJqsWct41rZSPJx
	LlTcA=
X-Gm-Gg: AZFdTZfusavsZKN8KyEwVM9YcW9TFRiMxrzVuO3dchJdqtINly+R2pQtabQlHr0oQzE
	sCqHwRfA82yCPGAmK9YkXfJ97MerfIgVMSeMzG2F6WOD9asPAuwKDNo6nF0eFvZU+ppz1WHIoK4
	TzcUrcvCM88nXP+vvhp+nK9Z2SMfivGUcNJ3koKC8lvWfW1+FmJdqj8Eiug46Y6+AgrSkGnVaDb
	q+u9nBzbQxJe8MLOJzmptQllbAb5K6Sa+AQeZA9MaR46/BUL0n7Su4IlhBhnTFNa5rYZqTAZJYT
	y6TviWgtbXd0XF5+8sdqWaVQuw7pvo5UjOgATySYGrkgpRUcoJ8mPXjvWC2Xce80hcQU7lKC2gP
	o7RnTzHQOXlNqU3Vugmag5mclol5G9nRGXiyMnqNBHGSWIY7vDlYL14D4K1Bp4S1Hg6+I2KnegD
	7A2+R+Rx4n5yRp
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr795529a91.29.1797492450863;
        Wed, 16 Dec 2026 23:27:30 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr795520a91.29.1797492450399;
        Wed, 16 Dec 2026 23:27:30 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm6079432a91.12.2026.12.16.23.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:27:30 -0800 (PST)
Message-ID: <5e588248-0220-42d6-8a59-f370b413e70c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:57:27 +0530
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
Subject: Re: [PATCH v8 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-5-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274621@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274621@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b238ee3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=n0iRbSeGS_r--hCsuG8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: iDp2lv6brgybVWghhB9Rk97SK2i-IMnY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX9n5itotFHW4B
 vTEqL0wyD62tiAa53tWuWoer0fFAnRxmK66/fhfTyOPLDGUE8tB5sprB6RfH1rnsyC9BieLXtcw
 VctUUYudrX3JXI6lPFpCaj6/ZBVC3kw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX26ag4E1ZnNAL
 BIZGD1rj69ceVB8MILKrVlpk0S6dOUNZlJtxmiYe3HukuogwUx2Dd+x6DxUnh+wutohGrX39S0e
 ukZ8XohR0qLJFy7Lc3MxZhjVU6Ci7n6J8y1/mUNcTfHkN3PVta3DfIiwPbAF0tP8Vyj6Rmd0YcU
 GKEGXRAIqnHlqbDjBTxCyxkYZ7pQ3pwRU8bSw7/C6SFELJ8S5l8sWfcubgr26X1xgdcahZOkTlF
 o2rDc1UWTGPyOzQG+zLWRPiQ0W5ibT5MBlIierHuNrfklBqjVwKzcPk0ltQb+OJLRIBwe/Kcwhc
 cIZ4Y1L81YTXIkNdxZLhq7qF0KIawSd1sIchxPWp31WjmAwb6DFKcobwa72Hg50XAp7VMG6ASKS
 XXuMS6Dv8+Yq34+RgtPr/U+YFp1RqSw+yHjQDY8/hmi3qjzkeiDz+uyac2i5hr2ei8+CEseyD7Y
 Z0F5qvogkS+Awg+S3pw==
X-Proofpoint-ORIG-GUID: iDp2lv6brgybVWghhB9Rk97SK2i-IMnY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029


On 12/17/2026 12:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: commit message claims all DP PHY configs
>    are populated
> --
>
> commit 96fd4ef6c565b0c8691b08774978748ca0d9362c
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>
> This commit adds dp_aux_cfg2 and dp_phy_cfg1 fields to struct qmp_phy_cfg
> along with named register-value constants, and populates them in the
> platform configuration tables.
>
>> Populate the new fields in all existing DP PHY cfg structures:
>> - V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
>>    sm8350, sm8475, sm8550, sm8650, sm8750, nord) use V456 constants
>> - Glymur (V8) uses V8 constants
> [Severity: Low]
> Does this actually populate all existing DP PHY cfg structures?  The three
> V3 DP PHY configs (sc7180_usb3dpphy_cfg, sdm845_usb3dpphy_cfg, and
> sm6350_usb3dpphy_cfg) are left without dp_aux_cfg2 or dp_phy_cfg1.
Nord is populated correct only.

sc7180, sdm845, and sm6350 are okay. All three use
qmp_v3_configure_dp_phy which hardcodes its own register values and
never calls qmp_combo_configure_dp_phy_common(), the only consumer of
dp_aux_cfg2 and dp_phy_cfg1. Setting those fields for V3 platforms would
be dead code with no hardware effect.

Thanks,
Nabige Aala
> This has no runtime impact since V3 platforms use qmp_v3_dp_aux_init() and
> qmp_v3_configure_dp_phy(), which do not read these fields, but the commit
> message could clarify that only V4/V5/V6 and V8 DP PHY configs are updated.
>
