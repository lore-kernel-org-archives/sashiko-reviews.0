Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630916;
	b=sqrqyKI+LFqKp8CNijLpuM5TrjYV5Kmy5HXAvapZJilup3vqIBNBRhBnJ81KgpNdpsOL
	 dwPETG69FyvvknFkaBZOYxL+fZq52aitEbuiy+2Pj9JOsO2Hx3cPfLXD5YZ1ZPaSOkH8h
	 wsdWRAcydPvLCwm6ss3G1SNHghSEyotW6O0qpeD28eH7+oCykT0lJg1tZD9iCusS1PMcR
	 17r54RBkKrgfm4qmuFld+KgnpgCFEGPgf/WfQYIaf/g12UIrUnZCx5QDuLjv5kXSOkFAG
	 i0dafcVELNo0p+6HdO9kdnsrSZ8BkvvuNKocGSxyynI9cCUPH9BgEmBJFRelXLyzSGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
	b=PbnSaslcgQKRp/sMcejvoQQtBh+mDPODIttAox+h8YPyRXrDc6jlW0oxYgLQkOo4EVhg
	 sgqBU9184xVRILwlF7ubdwyGxjkg0JiYuOWBFA/IwnRLMBDbBMPh21tnQ7fcxMiH7HfK+
	 s590zWPY31DY5LoWTeMgo14pxQRFDgLAtSmuCfB2EbWc6CQa1QQ1VrFCs/xXH0cX5E+PQ
	 bri8qI1kqPKsqLlVQ9d9za57STsDCiLWgxtq2kTKPzm/Hj77muTvptTcPw/6E2nJl509s
	 YmUqhI2G/QCYU9JfrnnppE6dftELrWRhW288n+HQNI420CF8Nv0YTFvgev4IgoAUkJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9DkmZXU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pj9/gRvj";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2FF606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9DkmZXU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pj9/gRvj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jt8W2933014
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 08:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=; b=n9DkmZXUihHC4mYV
	w5l+xE86MEuuAK6ps8hGXii7Sa0nWVxK96tyYvTeSrbXUMylceO2j+RlxK43bLmt
	1eYzGKMuhFtaeqHf/C0/sMZW9UEEPckjaowILYqlbih9Rhjgf1LuUFi6qEHhZ/qj
	psQoxui/snhvu+iQGjmt0IeomqbkpgXoYDfA1vbyPMq07Vr4PGP5GoByXSKGisj7
	YE8T3I7nooWC969ZMtqa3t1CNXwt4A/oazaJpEZ84xn37UCgJfRrP9xTMsObgzgT
	Yv6XdwvLv2y1JPMvJYRIeYUpR904a6ZwltS8evqb/wgiGDZLeAr7Yd+ABz2za5QB
	QpuMVw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6h1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 08:08:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so26563985ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630914; x=1797235714; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
        b=Pj9/gRvjnBaccpvnNpNj0XA0PAIKB0n3oxFInTsB879oSJ2fudGUdbzfmdxTzTyv+U
         hDIbeBpL/VDY4w6jHDqzLofK6Js6XN5zRu7CzfQsI5qcoDR0zkQditxmh5AgsVV3M8mR
         ewmJRDF7I0HNCZ5xka2I+UUBjAlUEY434gDHs2zT/QHSA6GCAn/RjVM8KHt0JWnevxnO
         xA7Qh4YBzugtPCZzyDAbKcr3DkXC5PQ48rH+CW5hEVNeQ0U4s/QJeJDwbiSE+MsBMWZ+
         XiYkzxXhgsXpckNpxBtNpJ6n8imowK3XWZVZOljz5DZal0XsjeXuDep/GTHH09b/gtcR
         lMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630914; x=1797235714;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
        b=eKXOQhSbKOXLzKZXTd2grsHHhRNT9xOzF5EQV0yLTypO5otNjc4L/o277Morqm9fLy
         0/QlmhZDl61P3MyFKz80eVII+GunkVjMuJ4Cp+xjgdZeIgEoR318cO53+98GAuT9KGfk
         RU63NU6WlpqPIvxW6iOOltij5BNEhzsNMqlo/cRKp/wJo1HVW1pIQq9i+wbxrFKmRpYa
         3mPyxH5uYfuJ3MryduTSkqB2mGKXe0o6ovXsC1sPJIYVQg+g+h+nYK9ZM0x3fkh3SKIw
         0ZXNlfvWfK9F1W5zkiq6YN1NgeRIBVVFJE7df4xjEEDiYbU2Q5nbq/G+W5uC1M+PqQir
         Pphg==
X-Gm-Message-State: AB4q+uEOdFBMO4vECtb7x11nFuO8Z7S7GjF0UqY0FwAu5C3CBM+uI7Yr
	g9js/TL/Q5wNwHO9kFidccJkFLtSFEQxdc9H04c/VF9rZxiqjDgf/27gn6G51kGMfYP34/z+KOa
	FVp67PkgJypT/rTVCEsbOM4acXP36xGR/cjmhhr8YR1vtXiULdXYCMHDV6fM34e/bLXy/0ngspz
	Mj7a8=
X-Gm-Gg: AZFdTZfC0Fz5qx6He8ohbwlacX2+KWD143VgBiE7Q5L2HCF7/Z6PZFledV2hK7gX3+V
	Z+5UWYfFxY6a0nufGdSkh5tE5D7c8RJe13RnK7KM+zgNBZj30I+tz1mDb4ifVEHot0fwF6Edy7D
	vRKw169Jdb0NbwZEvqfgxstq34/BfXbKuNNox+8TBvBFGFoRp8z4VpgM8JD4cWQPT7Rb4Y9x9J/
	k1wkiHCLUuJ8ofLScU8+owOpvprZ7ug8+XGZTD0Ygm5Tjw3nf2ScQMkRdCu3ptUaYsklLVwiV5X
	I71A7oH/GHC815QCa3ZcMfWUPViU64VdP9UqFBY/NGpNTR/BKdMRArF9rHc1MRYyuc1Bq4xz5/H
	1KEPJxzTdI+BS/o6fT+jYCXVolqbDe1nRdVEAj5KZG84ov7pgUS6ux4AoZlRhwsZqG5qNppgDfB
	4iuEE4ANqqvaKvbaE9tqHTJ8qFvdSi2fIkfA==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr102631905ad.56.1796630913873;
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr102631685ad.56.1796630913401;
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79427c8sm45440665ad.56.2026.12.07.00.08.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Message-ID: <ad5c6f48-b1d0-484a-be7d-1414c97ae6f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:08:28 +0100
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
Subject: Re: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add
 Eliza HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253329@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253329@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX8MVJYCjxoUzZ
 12Ox3VAO/MKHG3RxBY+hB4oxuuMxLvdtNAK3jicgrDiRuz/VD6mkJYlUaSROVkcyThTV1qYogru
 ad5gIArex2gXvoixIyFpp5vq7SBNPCE=
X-Proofpoint-ORIG-GUID: 4HqIOr61LB4Wft7wGLvoIXWZ3H8qc1or
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX98PYWFlTNOVc
 vd4b1gjUW0Js5qbBgR/8gKSxAOV39QT7e76Ww+Nb9F/0avuVQV28CC32wBGRVgvngKFvv+KTGsU
 VBUhw7gjV/83w2LvL1+zBAcW4Wgii40yydzyPzWc1vDGSjKC4F5EV7njQwqNcAFXlZaNLVhV0RT
 RHZgE4yBbd0FSfyxCcyIwEbm1pD5P7NeC3tAQKkcUNI2E9+NC7tPgGxDSX5fpgQZuBxFsjBnL5a
 2f2ORyBKfVP76viptbzMvDrQqBFsaFaGnYPCH8RSDLYdw01H/8LC5LmlCbbHktDU3m77APfKmxI
 /9Vj7aRelVtfncee5H2ukq9M64uRb2j/JlJTUoKXjGRsPe0lco19IpTGI9dzetcIP9oHTEfgRNi
 3toI5oaiG3g3GJMsr0GrObNxxycSlr+hYzKij7mtNCj8S2pph/eefGaw0ITSFCKjU0D6hdox1kd
 47kiHbG3eADqxXdEYcQ==
X-Proofpoint-GUID: 4HqIOr61LB4Wft7wGLvoIXWZ3H8qc1or
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b166982 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=2i8_vcDzwtLybd9NXN0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022

On 07/12/2026 06:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: phy: commit subject prefix display/msm mismatches
>   binding path
> - [Low] dt-bindings: phy: inconsistent property ordering across schema
>   sections
> - [Low] dt-bindings: phy: outdated maintainer email address for Rob
>   Clark
> --

ack


Best regards,
Krzysztof
