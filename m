Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439355;
	b=ihzMqAtDsCCdxBevHhj6MhJ1wHMsZrwOMLkBuXH3ZByWMBaU0yqduvI9UTprcOVx2mea
	 SYnaDncKnO3A+XsYzk0uCKbcJ0rtYIVHx3IQhwVyGrQbzjk9/sxVHYiElixBp0POKgWvi
	 xMGwcpFhs0JpprctEZvJSBwVtBXEdGEjVsUCFjLbsx6Vdwy6UJq8JjqeetyhVhxH++U8x
	 W6IABV3rkaucSMft6nq4JPNNqzPlbOow3I1Me/tmtCoy+0evzp0oYXnZ+LNy46hv/pNd7
	 vhduA130WMug6rBVTOTFjk7LijyKt5997Bme0EbZqRyHXj70jxEIOqCRp+a8eF+G8DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
	b=u+rXzK0iQ0DnDLu9jP69Q6V6SigxOaEYIeAFZVi6oLPJYmKvcAN0soSoQoSljCIrVTKW
	 +qm0ndgjAX83DA0lYXEGYZ5iVEyeuxAPKHi7EA8+B2Cl5qcxH99TDZvini2BCJEC4dtwW
	 4t56vrGLKYGZLWBGp758JGkVPzNEOVijZFH5HlEpsRREmQ3Y+ZLknySYEENcKcDaPR7lc
	 zbwKjnemmYu5yjnUZ9DfKpn8io9bCguMDDReWQcE7u6Qv1Cjo0GCuL3Eeze1EBKUKmRfz
	 qSV6HEZjQENjUsdYfNPokzWnP+peQtvW9pam5zqDLJPdERc770G4lk0+dvwXNHnl0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lnd01/Gk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hR9SizxG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63581606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63581606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnd01/Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hR9SizxG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3owpK4046305
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:29:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=; b=lnd01/Gkg12Yh8Va
	Nq9YHy3bwcaMqSoIGGyXKv65XuxV/j7jZkdYeD74Ceo6yzMcx3gMHnriOBkNoUPs
	h/81FWvK11aBeJ/tz1l/2VLdKta76m5MD69I9XEKtfgX25JqtNMkqctz8eaPHIDb
	3uKoBA89L9MbsDZNLTI+JZ6xkEMaoVzWBxq6E5sZNMCeE7fawHJ28yQRHwyxEqqV
	AGqaUC7rV4JuWJhHKnvmZVoVJdHaZdFxY+VN8Cw5FZI2bjxoFMtA3yCi9aVyFvPg
	7ZEt+ytet27DxQopoXZzGRhSFPGhJTXkaZ8RGM2Ho5FI7yzgBcRojbNjA40wsYel
	s8c4Vg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns45qq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:29:14 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso3983177b3a.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 22:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439353; x=1799044153; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
        b=hR9SizxGnNNK9WWQmSCe65sELpj37hdn3qJIluOqw1ka7zB5GyobPG4AeruwRhakb4
         ozP+PhZY5DEEf/V1j4+4yDDel6lNXJm664IqPQM0heL9ndFrjwasgJEIjHOyz6hO6Ppt
         ++O9nPd5LgwlhB1dioFtYbMIsoxfKTkahd+WQK0ITntRwhpdEVvTYLqdZgAStna2ZoWu
         tQFd5k/FJsaHy3tTYzV6McU31wA8ERSKBJ9SDxCT+KLxPBMCzUDd8vSqFfPufSWlgBdu
         b5BMyz4aFSSab7r94F+DFxIQEA1m7XDL6tyGsNs1WSuDgr3A42RQUPhUiga2IonoZ5sE
         7hiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439353; x=1799044153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
        b=NQamX0JJwHqxNwoY2Zv73r5U/oePeaGKkNQN7lZgex6z6fWfQz+OPex8RW3VDcK0KR
         4IQ6gHZJmmRtG+dSWzcN5MiKbUOkf3S4YgsTToAWpcIH7h5qi5X778YNeDIKLQyuSJno
         2eYTQ4yf2PZOU7MulL+X7/Tc+ghrNLF1KwGiscstGOjMkYtcU4D8u4WR+xYu9XdeTi7g
         XadrsG/oiwMocL4rHhTesHt5anCwY1E+7tryrU5H9x8zZUhik4UKhAAiT3fCCHXOZ+vZ
         lALyjLvhAnc7zjsQbcdElHts3iKuHhK1aTZd6sc2Sspt5/BMDADa4w0IfKWNXPTNbPow
         6uig==
X-Gm-Message-State: AB4q+uEcTQbyp4xq51snFNDRO+jIs05RTxkdXhCW5o/bqzwOrmdsa9wP
	ZcGXoeia8H5JqlKeGWqHOjee4sKkIrlxHhLJvHj6ufdiMQXVSL7I8RqZEDbYKRNxEPS41NzD9CR
	cZwiLttj7FBfgnTmwApxmy1upFPYG2FUJGJt/xuoOfGcqpjffZoz3zvaWw2uQP3/2ybuZRQ9kWM
	pca+w=
X-Gm-Gg: AZFdTZdWTZ7QnolpX40FRHRbATWK/nNm3eMYGGtQZTPq3FJIx0j/62S13XPyU2bZh9f
	q+4R/4EylfGlDBqZ8QqC4BftJlGSd4iYSUWuV1KOkXo3UyG8Ghok4qt2atyrrgmlilAQWrxgbal
	LybSgtZWVLTk8l/86DNKGviAKYMdcDUhi1eYJ64pZ4Q0BhTPjZPJg3zj8PImpltTRGC8Hw9eJWK
	9WVTs/4UiXuMf4n/D90p5sTcOwl0M3CouPvNmf57x/EOpP4P2YMHXZbGF40S8b1YBMN6YSQAMJh
	HrMxPK0tY3/Yt46UQsr2maenQx1EUOZiCqep3acNv8wesoSCqN5lxF1XV5pTxBDxqjeXTSv6pbQ
	3IXo/gQTrqYzGlJ2VVpmGCjGj6odvquZcXT/4VIDgzdKM/5o3NzmOk9RTuIx6WluIXzeCBVinJT
	qLxx4xD936m6w2WA==
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id d2e1a72fcca58-8f274dc257cmr14861612b3a.35.1798439353164;
        Sun, 27 Dec 2026 22:29:13 -0800 (PST)
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id d2e1a72fcca58-8f274dc257cmr14861594b3a.35.1798439352691;
        Sun, 27 Dec 2026 22:29:12 -0800 (PST)
Received: from [172.20.10.2] ([223.238.173.212])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm19397308b3a.34.2026.12.27.22.29.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:29:12 -0800 (PST)
Message-ID: <acaa4ad3-c214-414b-802f-3f9171aa1b11@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:59:08 +0530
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
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra: Raise CPU critical trips
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
 <sashiko-outbox-287205@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-287205@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX4ewiQv7VTuln
 dBmT87JZa2tXt2OOMec0r8x+RlyxbwZpPrb3vrYrbQu/10sL0SSkeLqRQMdgCufrrbIdX4vZJPf
 9gyfTTanwSuR07/n41aryMZzGbXJ1XE=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b3201ba cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=XeaSKY+7kKrXejqdByupuA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W-4vq97FnXmicDQ6cmAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: gs6YYKLAmzE6qKvHDrrAFKO50O8QSkfP
X-Proofpoint-ORIG-GUID: gs6YYKLAmzE6qKvHDrrAFKO50O8QSkfP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfXyaJjSx+D8nc5
 y9XybfiV6mTQe4zIpsN0U5Zl8oTwV0GQTq2PsmhebpSkrF/IEzDCkCI+qf0id8L2vL7PY7c88YS
 hzf7tY79yFDJr+EV2rXxfBoD+Sn+isCrERveGxgp70Yrlx/0CVyubNUu1H1W1JGcJDweNRyoB5R
 QE0ItaLsXOhi8qsUsHB3RLHD6OZfXKXkzbXjzuLyapTB+rTPHM/xqDn694k6fwWUGzgIHPdjNzK
 Ld8sV0iZJkBNxvB+bBprGov+mRc1SxByxvW3uGSEbKHjc4f3X4gcub+nbJnnPyzORH4rwKzJJAo
 egPqP7NvnM6fpq7H4tOCDugmw6Nh+3Eq+4wzCM6dES1WVGrfUjT1tAuBppA/zjbLEL33YV/Wbzi
 BgncJCH0vU1jJT1fejaKlDit+JhPIV1BjqSxGWabF5kU8vNLwXGk0x/+Su20z+kgBPL8uUTyegy
 X8U9QZ4o0eXj+6PmJGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024



On 12/24/2026 4:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: shikra: missing Fixes trailer for critical
>    trip fix
> --
> 
> commit 7afef4c7b601f11cde94365a00fa7e1bb956280d
> Author: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> 
>> arm64: dts: qcom: shikra: Raise CPU critical trips
>>
>> Shikra CPU thermal protection is split across firmware, Linux and
>> hardware. Firmware owns the CPU and CPUSS mitigation steps at 115 C and
>> 117 C, while hardware shutdown remains the last-resort cutoff at 120 C.
>>
>> The platform thermal design leaves Linux as the graceful software shutdown
>> path at 118 C. Keeping the CPU and CPUSS critical trips at 115 C makes
>> Linux treat the first firmware mitigation point as fatal and can shut the
>> system down before firmware completes its mitigation sequence.
>>
>> Move the CPU and CPUSS critical trips to the 118 C Linux shutdown
>> threshold so firmware mitigation can run first while Linux still shuts
>> down before the hardware cutoff.
>>
>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> 
> [Severity: Low]
> This looks like a bug fix for the CPU and CPUSS thermal trips introduced
> at 115 C, which can trigger a premature Linux shutdown before firmware
> mitigation completes.  Should this include:

This is not a bug fix, The change is intended to align the Linux 
critical trip with the platform shutdown threshold.

> 
>    Fixes: adf87a37cfc9 ("arm64: dts: qcom: shikra: Enable TSENS and thermal zones")
> 

