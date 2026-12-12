Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094739;
	b=oERkVBxf0DB0InVOm4sNHwdLp2xvJBFYMRp3OhptYNG2nA2xPHCnREqbRhtjm+3SzgPa
	 UvxBj5cjlpAUc5tpjdT/hqceW6pRUtJCupKktlB0Ahq5DpQ6yrHrFhAEr7QaTV0aFjDA9
	 4sCVoGF6ezgieFQ/vSJIHaWeyc/4+evWd0iBfqh3SDC7pGWyhj26IDFPBW/BAx1tQN4x4
	 rLfTdW4qX/OqtwVn6AnUThvM5pXjZbXvE5D4xPS6oHsLSraFzOCcjfbLeC+Mz4Dj8O+v7
	 loW+TISfC3CqDIMpcgEoxdouY6dzV0+Obu1SGUe7kgGhrEE68nXcLrs6z86YEKy14Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=;
	b=Pd8qARtfHkEQS2/D6pladgWk5MAxHqJ1O4aFts9EDrGau0Iwwb8+Z9vxQBb3d9tT/+s9
	 CH5utMcZTHzL+gMQCNqbcYxZTCCvohqJE6mIk8/2crrHZI9soWL/E8sCYIe7N8jK0HK+Y
	 CihveYCmOaZhPmI25807Upd19dHmwYCRdrzUJAJMMs/tvCNrzr183PmJ5BhlS9tyUSFct
	 ZXRtptBhrOumsoNZo09PfLtqqTczHPgn3FQYrH6M5EAUDT1WDb90agvUr6edxqPc3IaDn
	 tZlbka0WuygaXLgOdiisw3A6RUMPTrI8sgE2EVX5twW9ieo/MrUuepCbmtp/YRZ2iBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iPQoGDJu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln9fcqW6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A26606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iPQoGDJu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln9fcqW6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58aem733748
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:58:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=; b=iPQoGDJuR65ME8Q4
	JWLDwHMpl/g1SEjgtuYRvCG5WzdG6O4BJaBImXVUOr/t/WOK1pnwfOIl1Ii2yqRD
	mr6E9lPycXIp6m5IzOt2Ka8jmGiK3UpjuRjovA2TkaK6m+0919JNWtZdf4EQ4RER
	LFlSxp9679XNHrFgizoljLnXWyh5hgo9ifwLR/JSSm5Yi0v2i2oRYQUHKF935hJP
	OFoBokQGcoeZDpBQ0WwnbsZU2gA4pEM5bfY6gd498/gDVIWHZ/5I/p0j/UEV9rb8
	jktaO5vx6fSy+N4HK4ijIAqInIANGYr/PBQN23RxUDeHVpo9e505y9HcSSG2YuA1
	yeWSPw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqs3su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:58:52 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so1256144a12.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 08:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797094732; x=1797699532; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=;
        b=Ln9fcqW6B1jhc7vl7CZKzLUvs1mXHYU2QCMQDcUm3H6GzHQx2Pegf4HNrw+1gnroVM
         w0ta07byFe9IfDD+12lqc22SE0WkxjR9H+qhal/T5QOw7N9gg4Fp8R+6lYLwyY7MCC9Z
         cTettRdlYq0A4xtm1ds7cgY51BZKobkLMMx0lq5O1aJokEXydPKKLHwnRAtzXqAbV0fG
         merG3ck1isTSPbwiy6dWB8tJ4kVPGjRibYb6tI+wHqzNWx5/7aqW0dlUmFikRrw+/tdq
         5nsQRVSVjpAq3GadveLcS0sQI3s2KAIvHrPigdh1nh9W8VS2lcibldKYofsdSrx0dCwj
         akmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094732; x=1797699532;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vu04quFbJWEoT0FCMcNoyI0kskowM7QntTKKn+QHm+Y=;
        b=gNcgZQcq0AmN45qi/5yDCiMlPhVzqtqa34uaUzVuQw/ZhbWpn+UDNgRdqxsI3hyGyt
         kRVw0AVM4rahjgcW6BGhvQYiJiWCDrIods9j3PXZX2UhstblqFDlSbPMJqeZZa/wP6fr
         AbHyHQr47ysQ+IbbuW4tI56H1kP4Z2Co4ZBzrfF4XW4HqGxPxJTAgBOL4lfMwT1ee289
         SaJG95munRdmCY5ZdLV91ST5e1Sj/lAhzPZkQwfPG7ZG5gZmXfiCaaH5ayEcG7ENWRIc
         lrMKOLdiR4WG8tW1b4kO4ARFsX/1PGKZZu+cFxRCdnEugqDQ+v5osXaLsAHU8S7iHC+S
         9lXw==
X-Gm-Message-State: AB4q+uHhmZEj7Qkc/ByC4pMblTUgNLYeVJxG/pFbTW+Mz7WIxdlkWb4u
	eDB5++oD7u/nFXTHt16MOoiw72PlwfpD6gTsOvHnU8WDlZuadvXwIiiRWcZjG9vbEu7jUMfBs8p
	MZgxkIEuzKOlOsf5zuf+4NwMc01WoypLJVThEXNmg/HuN6pNfO/iF/qTnx0qQl5lhibZoRcFteF
	75Q6M=
X-Gm-Gg: AZFdTZfJtlrTbGPyLCD8wtaCaI3zoqPvHl1YYYo3Ty9T6k6A3gmYLy/seRPILHf22bE
	HWEmTV+EOB0XA97g6nfooMSCD/L3JmopWQHUUcJvfSGPu+156gMFo81YWtwAVZxk6xlRIsH6WAh
	yyUA9aOqMJCAJOM9KNfB78h0htrDvFlc9kOr5tjtv047oHmTkN4iWImY7GPuyR8GNyCMpikgip+
	6us0jj7PE/mYcSiJnApBzqymDUS/8QUOkR4sF1GsLDvIcoFSc2tRMdZp5pN7+jg+4REfJA2nLvh
	DbvVyqj3XzCkMLX35gWY06gDzvc+kpuz3xKzGGlrLym1UKkp9bdqmLOD3VLVgv5ZX1PdsKwLMbL
	HnBbtUWyF8DjwHllcwA8bOkKZ5OMRtadhIDW1LccGaLbAI00eBlCASpc5kY0aaQWjZ59y2Nzzu6
	xJgpNY
X-Received: by 2002:a17:903:3550:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f4a9299ce9mr11396445ad.18.1797094731879;
        Sat, 12 Dec 2026 08:58:51 -0800 (PST)
X-Received: by 2002:a17:903:3550:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f4a9299ce9mr11396345ad.18.1797094731424;
        Sat, 12 Dec 2026 08:58:51 -0800 (PST)
Received: from [192.168.1.166] ([106.222.228.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm5642595ad.64.2026.12.12.08.58.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 08:58:51 -0800 (PST)
Message-ID: <47e0cfa6-a2a9-46a8-aa12-18de0e65c3df@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 22:28:48 +0530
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
Subject: Re: [PATCH v3 3/3] soundwire: qcom: force runtime suspend across
 system sleep
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
 <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
 <sashiko-outbox-265716@kernel.org>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-265716@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mhsBEVpQXU26O2NKN-UyAst06OzMkf51
X-Proofpoint-ORIG-GUID: mhsBEVpQXU26O2NKN-UyAst06OzMkf51
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d7d4c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=4gVs7nS4fONKYS4wha9u/g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=cURIEVlYHIL2ZgOgXpAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NyBTYWx0ZWRfX6bOK7CS9/Xyr
 +boE/8nQBrawYOLWJxq33bFNskzi6PFEGHb4GFH0up2NA05gdb3pZG5mHaQCrk6kgEP+NxBsR7m
 Gfz6sFezysqE1WnozhcM78ATPyPnV5Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NyBTYWx0ZWRfX3qG0yd4eoEGn
 8+1Jr9X08BvKQ5uhAicuWN/pSZJdHWS0P7E99ZE02yx5qFzDescqYBpvvLIwNcsRku++YVpI82M
 jVAmGVD8TWp/AM2Oh+VDJrwyzGNzU4B5O5tmADigUH7YFB2UyfRM+omXt+iiuPwh6oyYwcfMylD
 GWcM0Hk9FRyqyzhjcaVDN89PWlOxqNjv5Qy29iPmRZSjztVGDN7oFLG1x3lAdGXe+Gk4mkbuTzb
 RwxFSmBO0A8cgFWjiABFk5WoJ3SNmGYunrgfM1Ud7IJldFT/qG7LvRjk2tHnBmrR4MCCL6qwqHG
 AxHThKinSJF8Rj/QVwsJcfWgUnIHXP5DCyRq02oAuVAwdGkKNlu4tBji7JmZN3v/fWxjESvv0QD
 fgplSeJrnRKVWl/51lCtvjJhHruubO0GcKH5ZV8IpZeaIqPa0z++6+EefnUhhg2LYLuhpyXCkGC
 ypA9oNr5P1Io3sQs09A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120067



On 12-12-2026 20:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] soundwire: qcom: swrm_suspend() skips active dependent if
>    primary suspended
> - [Medium] soundwire: qcom: swrm_suspend() TOCTOU race with wake IRQ
>    before suspend_late
> - [Medium] soundwire: qcom: unclocked peer MMIO when dependent
>    swrm_resume() fails
> - [Medium] soundwire: qcom: TOCTOU race in swrm_resume() unmasks
>    wake_irq while active
> - [Medium] soundwire: qcom: race on clock_stop_not_supported in
>    swrm_suspend()
> - [Medium] soundwire: qcom: wake IRQ double-disable race in
>    swrm_resume()
> - [Medium] soundwire: qcom: slave irq stays enabled during
>    swrm_suspend()

I'm reviewing Sashiko's findings and will address them in v4.

--Gopi

