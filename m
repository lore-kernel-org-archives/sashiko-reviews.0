Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502073;
	b=U00pHKxKsoQhdyQrun15iV03A9MAkUnOUbf/F2RiF029c5j4V3aP5Lh9Yn3ytZM5wFpz
	 zEhE8VKMvzvykJ87Lpl4ZggyjPY8N1pfcRjI/OmRcxO5ElHuk1Arx7QicXE6nIVFyI3Ui
	 IgNZTkOvBVxQ6O60WaRX2guX4TyaERV7NXpfQQDGx7XaZYDfqtxsVf2+VzyXYP9EpehBQ
	 XccGsdJ96I8QLExZ1GCjwHryayQ1T25Qyb700YKQZ5JosH/rJJvLH8ju8fueH7JnQg+k3
	 D34WPbaiEDT/rW0RCZEw00DB+MlMczt5zn1+iRTvM7Qg+AP3lc19nI2XfNy52PcvqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
	b=0R0PEjLjY5J+zydbv9STYEC9t3FU9/HNuIDOL9kXS+75cK4X8NiULPlG8aTFM+XYGzfw
	 0qNAYxE3zkf53Z1wnKysiWm393W73DEgsn510aq0hvsnH3i0L102yiWvPAeOttUMbVWDo
	 awUX8UhSnp5U9Rnx6eUs5FdjVwKTl2hpYsqS196rRdwG0BmlkUf8HTf46w1dNSO1udoLy
	 Jn7zqojNfqs4M+7kM+8F7F/62QXrF8ezOTinYVSdSMZh3NEwsVAfoybuLJoMbGbvbw/A4
	 Pz7kNlyk4qGZ6NtYVyA8utaXFrwZB/N/uD3E70VFcSRaK5rz7YZNI2kveRrIlIA+BXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO3ln+iu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E44606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO3ln+iu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3242772845
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zP6jpxqVkqN5ENUEavkfyC2l
	oqF06d56JslS2gcK6lI=; b=cj9Uv6xcP7q9QFuIYCEp7rek9Sl+Br0ozOfda8Su
	KDxJ6o9ijbd8+5DM+WSMauaEmfolxqGz4flkdoE/cTFuA4aldmeqJKvXcmTBSJJ/
	i136yD84aZ5eFMON+dPrKkIHsWhgP0vuU9bzr7qY5cMaJHHUZBR5AMBkRNclmDtT
	upx2hobmoiM3jynQCAl2yIct5FIl7J/89Er1WZkN5IHFAKm8k4wMo51wG+a1I656
	LRyv+Sh5DY7P0sYTK7MvVFt4/1ALPA4YXjeAc6dE2n9KzNsZFoiWkimAwq1N8shf
	idx+L+TIIwuzPmKaYssCSyVsGtNcJIn4OMn/ixN1MnUG9g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3cmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:07:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so181737885a.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 02:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502071; x=1798106871; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
        b=YO3ln+iu6lhT91sHHEnZwZgrRDX/6PSM1GZTejh0oAnqdzb2ZgS7wnduzRlCu2NMyQ
         PdymwrTRI+2URujHiaoduxPING/HIbYMQcYCo/SZtWXSOFHuqA7NcxfAXOonU7YxRpC8
         C1wkk3Wz93UkExjaJX/iJePymGXt1s6rBXiRc67A24T4fbNOcLmnxrNEuz8E6MdRvcVT
         JtVMNZ9Zk587wEQ4FoFMhRTSgMxix42ZlElAKC+hcywsXkEwGbE/z7LLPEOudBORQGYz
         B5qRG+iRY2QlXte8LbEJH3XO+ptrmt2qQ3b7sPudrWbw+L0kx6J18Cb3ol8+ZnFegyHx
         9xPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502071; x=1798106871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
        b=rZmJPTdPzYPRJE+nwKvFzlVbnznOzRHY9qGD5L2zDZzHM/jaY9Vgg3lVJj+zwKMcKI
         hYgRNS7k4RVOj04DKAwQpUAQziA67SKTpx5gd4UqAxeRToQSHagPQrf0d9q7gWMnfD7a
         31rt9ajW1Blms+z5dlNKs528VfrHkkiOXuUMv4UakvvZBddMVX1zAjFZIqiZ8suDWeSI
         JuIEX0DJL503TqcuDF4/CRhg4cvahJ2x5Lq2C/IWGEWAM2zspojiY4xHGtjLYEH7BW9S
         wUqLGmuv7jVZwKzPR68BSjqgQeeSH9FnC1y9Cwgq6G1CtyjyaHytW00umgaA9eMUMR4e
         uDfA==
X-Gm-Message-State: AB4q+uEXBcTZKwaASuHpOFXjqZoUixnrXff4zG/6hmZPFALKOtEigACC
	djSDo7CW7W+s8m0sp7Y8cjekxF9nOP7myMpj9L+2NWp9kFEEsrIt1g935NyJmuJbCTrbLtT8pGl
	hV92u9BJXpxm36g7LrrDFw46mtUQAd4zZfzPX1cetpfpC7mO0IyP9OAX2Vp7WhdTlzTIrDfg=
X-Gm-Gg: AZFdTZf/RYwAuf2zWFN/LdKcxWKwAe9B3WABQIClbJMnI+V2mS4bmyDfEBpH+ll3Yqd
	ouGRsrP6HNCrY1o7NtTWjnTlrxgkk/h83t9jTz1adCbtSL/f0vK0dqFO8dQMoGt4NmO/MWDzkTj
	IRm0SBquLkuSQ0m5ReEdBf7kgCcusOtBSfTPpnnTmih2BHuNIBt5CNkMIExWYVc67eX6LJTP3QL
	UQVfefBLB6mXXZ1uEyoGA/wRlf0X0V4RMOBHRzZyEd6rUeJ0HlAFpzU+z7PrQC78PPiPbeAphp0
	OmfJFjSwCgcoN6ZaybdP+R1PFIE6M9UKwOXfgphHI+sWWnmibe4dshY+kAiS6x9d/8H6S+gJQ/7
	Ot7iMA6cpyl/umPPEoLbl+9HhZrXcfbUsz7mLh4zmwkvrijB0XFYoeAvg18tJR9EbtaveYEIeWf
	jR3VtvBcYeZbedFUvY37Rn0MH25dirE4EldmXlE70gAAYHSFvyxbYWGAWwhLxTdTVi6SYBn9Dt
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr222779385a.23.1797502070698;
        Thu, 17 Dec 2026 02:07:50 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr222776285a.23.1797502070233;
        Thu, 17 Dec 2026 02:07:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de996a48sm11786991fa.28.2026.12.17.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:47 -0800 (PST)
Date: Thu, 17 Dec 2026 12:07:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org,
        conor+dt@kernel.org
Subject: Re: [PATCH v2 1/8] backlight: qcom-wled: fix string detection
 brightness on WLED5
Message-ID: <ocojukxbpeykpe7smmk7z44aeftdry54h5b7mtwmmrfuj5iv24@ncxgwf4x7ckm>
References: <20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com>
 <20261019-sm8150-display-card-v2-1-86c05068efc5@oss.qualcomm.com>
 <sashiko-outbox-177041@kernel.org>
 <20261028145953.GD3605912@google.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261028145953.GD3605912@google.com>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b477 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=9kEsh1pE3Zk3MPBAzk0A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: yYPuX1RzdbfhC_3dZLQhjvmY0jEIcPRx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX+wajsW0ino7p
 xJbw9YPsMZHjAj8nbIeYk9DwgYJfrWpxLywwTxeearweH+2cUICkUrLgWPl+34FraevG9Q+2kUw
 Qu5fvc8LxdMzfqyGJnqyBlu9iwL/khg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX64zuZmjdC0JH
 1CVscBBO38GsXw+VW7DP7p2c5Q8vlqIBXyUoyh2anzZmPs6C6mwSep3JJNwh4DKt6F53ytBMJJ7
 +vn99Ga3iO46Mv16a2uzhYTgNu6qjEO6jIBWdteWRNv7EYpOuYaQtWS2mP4ns6bLevIVntXsVTP
 BrQsPZyxCnTzHBZS25oGY6IJ3v9KGEmavyc8zrABXH1xTORuehWjR8XqcNrhmyJEKh7IGosCR5a
 x2Tedm89hJvKJ0MiYSexlS4oi3Tiv3mcXDB/EtEamoSPogPQwiSrTkShea/yTSe/IGz9L3gVDqI
 Q7CJkXzuUZBfMORxnX2761T7Vy64oAZbk8ixYXvbvofaa54+LhyccJz1KFg5kqBLhBU7uJ29PD8
 vsudkZPiPMOMoI3osRnLsMpHXdPzyUhIEb/dNSnKFiOjC/uam0x/nu1dFao5LvGdEz//WxhbwTf
 64lI9HH6ji6443hYk1A==
X-Proofpoint-ORIG-GUID: yYPuX1RzdbfhC_3dZLQhjvmY0jEIcPRx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On Wed, Oct 28, 2026 at 02:59:53PM +0000, Lee Jones wrote:
> On Mon, 19 Oct 2026, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> > - [Medium] backlight: qcom-wled: wled5_set_brightness() clamps 0 to low_limit on restore
> 
> This needs a response.
> 

Fixed in v3.

-- 
With best wishes
Dmitry
