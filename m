Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353779;
	b=Xk0/D/OEGX0kYHINKN8luwsIrqaNL/OF7B3xx02HTD5jvj6bT9Txl+m3Q+eczalr5RO9
	 btyszOWRVgUqHjdhXWiuKGLeQRMG9LESs/4Z761q6O5muLEpOnNdgSZOEeLObho4OARb4
	 hVYqsStjvYoqJnDARKnoKKqTCY2mJUg8P+jDeD6Ga1ORBM8QPLXPZbX05Hr1YFSS6hrvl
	 WmuaxM5HuRaFhxP/eEGg0ny+d4/OTUk+IRKQwJBNowP7iXjLw77/BvdY7+O0XQ04Why8V
	 rPo9VSIwjOYye6d61ITPxEGQw4LoVkZLK/JsyRZIBBytiJp5NvkfTO99/47xdTe450w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kG8Lpuu7aC1LbhTpySlZjdZ4P53GWxg3pbb1FpquZmI=;
	b=zSbBtwAXLqsUzX3Tung/LvuKnjWTC0/knjDkHCmH1lMLNPbSH7byXYjSaMcOgTDuDNnq
	 HvT4N7beexlhrpO18EvTcnUAdGbccGPv6K5uomxj2xI3eFICYZ+6IP/Gu4s5hnQat/pAr
	 X94SYaZ3dqTiTH1UVUGtGFhDgS0OdBKMgTE7yDZP7ZZPWFUhAmai9E5dwzPzOqiXfsMbx
	 1FcHLBxbYbtjKdJ52gwAvZEPnwcGFWTxHATLkRvalL5cgsq4wzGKzSkckYxrKrM/KwOvM
	 +CRhGRwSgAYDlgNIIGuI1I58kSKj3OkGKYrWIaNtbXhF2Y5LtAB2fw1E5+r6DlqfW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XJ/9cehT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dI9nbYqf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE57E606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE57E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJ/9cehT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dI9nbYqf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1sNM3493753
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kG8Lpuu7aC1LbhTpySlZjdZ4
	P53GWxg3pbb1FpquZmI=; b=XJ/9cehTrbjIMx4bFl7G6jntIwh0pweH0cr6wwU1
	6465HVpKHXdYStSyVZjqqpX0ZoIEFzi+XItye7eLYlGWhRWdF9CIvzuK+JV/+niF
	nMbx5h2DAaExkF8l9CleU2K5Rk+UVVJj8Wy3jGT9gRLlbTujsSOh1F2AMJaRTw2J
	xsTuaOmxloPgjoVea6TPDLFmBEMUMdBJ/4OZ5rhX85zMtxWXgav7DGjJt7sWAu8l
	KJYgkSXEMM6NtGNF5lpX8OfGbGJGcKnnrHME804z5ajuSxDxV+9NIWeSmMVL67h8
	j4nH0PqXkMSv/qzaiIVshyIHse3+IWa7//KNFWzeaVs0DA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabhgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:56:17 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db39149cc5so181976137.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797353777; x=1797958577; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kG8Lpuu7aC1LbhTpySlZjdZ4P53GWxg3pbb1FpquZmI=;
        b=dI9nbYqf2vRMveCrPWEo5bhOcIb6Kj86RJfM0+0g44e2i+BC+wEy6QuZ8GZXwt/+VA
         9wyxe7zbOz1sxZMQV3pg7Rmppt8hNhbwxEtO9/jT0e3Fn1M7yFYRUSu6ny9MazyB3M7d
         fE+yPrLXs070I1h1f7fYJz4LBqFiKE34QRsYLG8mnGqW+cWB67TCv4AqdfF65hB3RM5M
         0fVbCJ2PTB6DdoHidAALXGoDyEuFi/9UybPmUfHCYEuFr9mt5Wg3GF4lxM0u8Gp+UE8x
         6cYiW1RggppsvQu+fQCMJBFGv/bdn3L3GK8KFmGV4C2XaPTxMl2Vlcxmtya45zV05sXF
         zLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353777; x=1797958577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kG8Lpuu7aC1LbhTpySlZjdZ4P53GWxg3pbb1FpquZmI=;
        b=phUT0DiChihqPZQfRPEWZj2WLXiTXcwfFMNIbI8Fr+0g/7Ec40vpXD4aVhi5X2NG1r
         E+z3vE/n4OBxPhNwbMsFTh+pZypJIQ5Odw3nOJdSeOVT9QyYCiYKMYF/V3DFHt59Wa/F
         EG6Apyh638TRj68NKKQ9GXkrXPEghGP653RjT7r7m1HqTG+wbW0CuYG0IWZ76bB2jUI5
         F50MOdxzvjr2KAh4KIrcZlPWYGSNYhTdpq44NslbzzCEqHRNoBF093hIEb8Jm3iFKNcv
         ICFri1OGdTkgGZDG13m1RB1hf7pGeP5sV5gBkzFQ2+264AKkERpGtC0yhgCp3qt3fWNd
         1CtA==
X-Gm-Message-State: AB4q+uGqXfrLoBwPl9ZneMwD8KzmFgt8NFsjPFynsRQXH17RBKFkWHFI
	cC5+aZfQD7hUw3QFwBWTiCuNBVEOPkNMsmywEGC3Xi2Qb6HSuxgjZztsvngf687jRqL2anp3b55
	G/MZ7V29Z9yI59+Ciox1aoBHqblYx7XH7PRkcd5gxZyxUYTzT2DbCeSn6qVD37pZk/C9BPj9JMA
	YV8mU=
X-Gm-Gg: AZFdTZesigQYmCOpxBwR2Vvs15An2KEKitW7brgB/08gCA3mb33hdJsCOlRl+nZOQAv
	7F6sCtTSsm8Y+MWdwb+cUmPWzDzRLUfr972pPMgg7sPGqU+O5EjUjUXbRxu53BBCBZZ/r3jFVyj
	IqAhEAywFqqvJRqKRX0GSa8SUkHVv77F/cUI/e6hMJyfur6CumT8pxVWdrh/jmN2rctMOvxG+lO
	yQrXNjuKUaXCQMFNTpK/puTHuiYyAJth8hA0A1UuGYbZUrJPTF9ozYp/94Jql9rdR1DmOvFEv36
	MQi6AgInNeDGW1YXtKp7wWNy1ekDrmBNh4BSr8h1HfmFJ2OrMr3QuUfDALKCte2TFn+sNDMcDYm
	CsxJO6whhhXY6qj7y8YHRHQ4zMW9V9OvYYN9CPSKFlaWA5xvhbKbjzWjWPGF1M0Nwj1HYl3qsq1
	X0R/hJAnCscEzTE9il/mYlGWqHwYvswnt8HRIqAh3Gu4pBbsH8gakKc5tzZc3VcKDFKBYm4sB/
X-Received: by 2002:a05:6102:4421:b0:7db:1584:4987 with SMTP id ada2fe7eead31-7dbbf2c77admr1217668137.8.1797353776710;
        Tue, 15 Dec 2026 08:56:16 -0800 (PST)
X-Received: by 2002:a05:6102:4421:b0:7db:1584:4987 with SMTP id ada2fe7eead31-7dbbf2c77admr1217639137.8.1797353776185;
        Tue, 15 Dec 2026 08:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a76sm599349e87.43.2026.12.15.08.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:56:15 -0800 (PST)
Date: Tue, 15 Dec 2026 18:56:11 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3] dt-bindings: power: qcom,rpmhpd: drop duplicate
 defines
Message-ID: <z7vhzdf4enomk4v3gtdpopd7ni4bxayjxn6kvxof6phwnqctfy@e3agr2hni723>
References: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
 <sashiko-outbox-271023@kernel.org>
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
In-Reply-To: <sashiko-outbox-271023@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfXzW6G1xxMTkCl
 QIxce8u/GLQhBcl3787ei+WS2mlJ3csfwNj8bwrSM5gCMPQamJfpDI6cLCkscgPjDBY4FuRGKV2
 4GmEhs7q7H78pBCCJ0N8D2jxBIHw12k=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b217131 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=raaNJEsRUGMlEI5x2OMA:9 a=CjuIK1q_8ugA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 3n_j2mVTTwDhkC_iRvdoWZvP-x8RBrHt
X-Proofpoint-GUID: 3n_j2mVTTwDhkC_iRvdoWZvP-x8RBrHt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX0S1nLnb8/2gT
 61SmVGxC2ZndIn1gqTmjStAM3Y/Bdje5Yn0I+nCATb2VWlj2ejrTQN/4RCKUqPZt/KNIV+GPU6V
 01/5hnWffIukUkUBUmH8Eg1p15DMVqFzv6UxoxQ3XWqjarCkvZhQ2s+pbDQx9DzlaqZOsEz651N
 Kx6l/bozoHGHiAI+aGuq6FPNsfPGVew/LEloP8QfME59AIRT2AJFRRkGV+zT1TECX0t7erpO9BQ
 GtKURFtsyYDmndoO5c+Iay0zwtOIsKOzq0BgFYF+ic8vOqP/oByNA/2bxecZYQI4higRJKU0bZy
 +OyE54smvbY425gzHGxswS9YOWXtB0GN8uRuKXPKH3MitNp1qlp09taIpFXzVlhnb2wDRGdDVms
 du9E81Lyw8tA51jVzW6dSu38XLCgkaTffKsagw/Ia8RV1zFWn1MfopCOxL2vVaDia2njfA1Upip
 tVWn7VjpBRgLq9kw20g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150067

On Tue, Dec 15, 2026 at 03:56:32PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: qcom,rpmhpd: deleting SM8250-SM8550 macros
>   breaks source ABI

There is no ABI change, these defines are legacy and they are not used
by any DT anymore. The existing DTs were converted to RPMHPD_* values.

> --

-- 
With best wishes
Dmitry
