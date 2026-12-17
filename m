Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514076;
	b=jXRaHE/eVVSzEV8+msezioskZZTQusqymbGDU3DmCUwG7ug62sml9i6ayILZtvyDFsXn
	 i4twiciVlH2seYNZLKbJue48sXJeaoE728NvusZ124g07dH0VGqpWaHjEH3yDUFNWOKhB
	 SUIQqVgCJifFQjCHy/5dnrJqRUe5mJxiHD2Js2NOe4L+cj6pSkJoZLTkI0oNMPPL7f+S0
	 EwZwsXjyZ+S6Pa+w0+6+L1rJh8cAyY/SsXgdnbjGzlA/hGb7DLzkl/WJMeQZe+wmv20x2
	 nW70S/eKnUT9zytEiOnnmCqKrSuQLWVLrOuF3Q5IEuupn9O+QNGrgfarMTgrj0H4imw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=;
	b=wg6yXe7WJKDhMv2WOac/4Jeu6+xfY6+qUK6tFWEi3ey0S6ylEBPkZGWgvWfwPQlZACEh
	 iiAVaiQCu2g+sn5VmyK2Vk26FpuLthorQzmm0U6Sc8Kl+PasoibKYsxbvalWvBzjMNOg2
	 S6wL+zRsU19CcquFEthX8KmihaGJmpv7lb9KRgTR/aUiiCK/VTyG82kdjB4k7mpGMD80R
	 ZdYxKqlYQsPx+WbFnhBVwW3l3w0HVSq8SnigMB92obUau/HzrUkORerpMZ1eeXPqdzh2W
	 s0/iGRplm91cQt+6chQb/QY6BjcTSvyXVkzxjpZY2kX/qNBl6ErPCszPplAd6jDav7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VhFn/d4F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AjoDaAJ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE914606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE914606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhFn/d4F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AjoDaAJ0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbva453555
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:27:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=; b=VhFn/d4FbLDt1dCw
	Wp3uD9ytfok/fXDkXMdyP/EY5JjZtcCcvOIJQB75uMDK5KcSVugzZ3d7zA7TkwBI
	V9OSdnO08OPycyKQQyiZawfNTNu2syjiROEYeVvYu7EUPVrU7jIgkuOlTfuPIVL6
	//9BSHZONbYajsk8He4TpemNYQNIKxDT2cB/qLbTXAF3uiBcUmoAlrzf4Xl9Te5p
	h/9fNZ648RYTHAOZ2L3Nwd/8bdRIa/KV6+KUNMBk1a2Adac2MLQBDtwR6+fPRNky
	lHMQKTTFM+RYgwpmeHuIt1ieic4tQQpwWkz37ktivxrjnaJ/irs2q8VDqL0UXhgA
	tu95Vw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sb85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:27:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so552226b3a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514074; x=1798118874; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=;
        b=AjoDaAJ03T1xAnf46nW5MnSoN4RvHX0FfP2ZQpH0JFafbUZ311uz3N7daKQ5iEHkD9
         oBkuE5NeVCFS9khyIdC6/t2beEzJq8iBIjNRB9RXgKS5qsnhnEahQnYoMKD4YIXkUAvf
         SFzgzf9Ddi6Nw04BGz5IoMJqPMTn8Im4B8/zaeuRa1jnOSQ/KiHEooFRHs73DD8fpE//
         fcTecrpfcB15Dj7+OHFtdo/wIv6n4oh+9tinjhyCc2QFeil4hXSEg50Udyf6OC3dAe4Y
         m/SwVPL9bkqaE0Fubhjwrl/ytPRZXoks2rJgRzUnNZ4APte4TphJASgwfAei8baakYp6
         87+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514074; x=1798118874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=;
        b=GjOgUtM68uChqvGlMJBSkspO5UL8LMAVRvEg8uTJzXguhahAQ4Td6PylkU4dUVwIlv
         7YSE5LDwKZiG6jAG0HBzUNjT7GjQVc5uQDhzkNmzUMhqyZ270kSZidDnw+y37zhd/aSl
         kuWP1IDmsPS+4e2oYsRnNnPbryzIjA361ewOpmHZct2peo/SHOhfUzqVrgNdxdoTHURS
         PGR/qoKcRUSbnvWK2pjjdi1Dic/Un7/1T5j8d7iagws91XJ+rNqukx/bQLtsRvfFAETc
         96DsLpq6plDBxPRq0QE4bhA4yBCEg3sRLssykee+51aduRWmtUH8ggPA8ajoZ3mVbLws
         563w==
X-Gm-Message-State: AB4q+uFMfb8e0gqirO7ookJPFNGzvDVILm4WR7B9hWvZg+WkU8+J0oNU
	rTVO4cBGF33M3uiOQBx0bc0bvvP0H49sPajQRS6w00dLPJLFtfdrVy5wT1a2MSlD/8Cjw3yzh6l
	WP7MW8UFgGNW5wEmQnCEdJNFYwE0GSNZhXALoi4Tr1G2zDLq8Zs/Xq5vQqzzIVQvXwkbsAQpLz4
	G0wxw=
X-Gm-Gg: AZFdTZdpal9wJnS/G9sRYfWjqmeV7jy3lfQ7eV66BYfs87++Li67tP4BNLbTMEmh3om
	uP7T+7xCmRvbOS3nfgSxLDh5txs1mMHIrB5bVvkYSC/HUMsgWV/Po4SJw1KBIYVT6R3oBl6BBGb
	WEKIONjs9JsoQl7tdOSPOvhEPR+ZJmswe5kPfCzC24NDVJRW0ze0TEa53gPwpSUcGPfO1dSCmRP
	OIHdBOvzlUaY3NpBZg2yXzFok3ET5TI2j4qbI6ZmlscNBC4N0BFZlm7kCiiwv67dbnQ5bfssVYZ
	Z6VtaQanvEkD5z7AVrh4mfuyDKXZpFpJjoqZRcm9LHkTXI/BJmrLNmWGgt8RA272x+T1j006NEF
	I8tITOXIpEjq3jpe5xWBMaXWIAvLvyGaLBQQAfj4bkL/bDqCE/f5kwVEl9k20WGjvqtHS9Xjjjm
	1GI6FqiRXPBrYl
X-Received: by 2002:a05:6a00:1794:b0:8dd:a9c:d3ad with SMTP id d2e1a72fcca58-8f210617718mr1482908b3a.22.1797514073531;
        Thu, 17 Dec 2026 05:27:53 -0800 (PST)
X-Received: by 2002:a05:6a00:1794:b0:8dd:a9c:d3ad with SMTP id d2e1a72fcca58-8f210617718mr1482884b3a.22.1797514073011;
        Thu, 17 Dec 2026 05:27:53 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm8285522b3a.33.2026.12.17.05.27.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:27:52 -0800 (PST)
Message-ID: <f4c701b5-0223-4a2a-ba96-c17eb3d72c0c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:57:49 +0530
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
Subject: Re: [PATCH v9 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275304@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275304@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ppKTML-BZjEVKEcEJBHZ2C4Y4kitQcTk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX4hvBpHHvrqGf
 A1bMVktrV3koglHKdE+NJNy6MDsc7+3PcxajziIv64OjqBdGyMCH6JXcjwhvf5eDQU8Qa6/XNEB
 ScfYlddmL3BvcI2OcJZt+aCq+3Pg6A4=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23e35a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DcdidAxJ9b5bphO-np0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX7rhx3zsbSDJC
 87XzHLXitqi47Bs7+5E2e3Q6+Xq6JfOlRJGiOSZr/qRXrFMGTIoN7mLCx1MkEm1hLu7EDvZrHyV
 PtTiEFYIVcJ/MhkZeuufTfyKIpQFjo0MKerM3yYCOV55LD8uLYP3u41l17H/VJ/uO4pVPZi6G3v
 Kok0QoUwFAkkLOQmrJXKoogn89WNUFc5Cj2gbqM7KMc5/UWepZMrKa0HmlvzQzPQUp9booYACnR
 jjw/5hjGViHEGTUbpInByKxszdzEMzEiQ5WLmelcDlOE0kQUEcR+F+WWcrjfF13nk6U8Yzqy0fn
 ctT26H/CpPvo8wWVP41twtdOS6pxyT99kmk+JlJDe0H+ydzgn6SjIkG/EoNQH3gWhQ6qz8e5Tp/
 4+ZMytQqBLMfzfiYlphW5oQ3qiioFX65peebsHaNj+5CC7z2k4OmNEO5eWNzBDJVg+duH7IQmxC
 0aeBFjBllKxtnz6thgA==
X-Proofpoint-GUID: ppKTML-BZjEVKEcEJBHZ2C4Y4kitQcTk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170053


On 12/17/2026 6:41 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qualcomm: commit message contradicts pre_emphasis_hbr_rbr
>    diff
> --
>
> commit fdf1152778bd4c4596eccb9ed0752e25995c36c5
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
>
> This commit adds qmp_dp_v8_pre_emphasis_hbr_rbr and wires it into
> glymur_usb3dpphy_cfg as the pre_emphasis_hbr_rbr table.
>
>> Without the correct v8 pre-emphasis table the following issues can occur:
>> - Link training failures or instability at higher rates (HBR2/HBR3)
>> - Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
>>    mode entry/exit
> [Severity: Low]
> Is this description accurate for what the patch actually changes?
>
> qmp_combo_configure_dp_swing() only uses cfg->pre_emphasis_hbr_rbr when
> dp_opts->link_rate <= 2700 (RBR and HBR).  HBR2 and HBR3 take the else
> branch and use cfg->pre_emphasis_hbr3_hbr2, which is unchanged here.
>
> qmp_combo_configure_dp_swing() also writes pre_emphasis_cfg only to
> QPHY_TX_TX_EMP_POST1_LVL on qmp->dp_tx and qmp->dp_tx2, without touching
> LFPS signaling timing or USB3+DP combo mode entry/exit registers.
Addressed in V8
