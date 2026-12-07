Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630590;
	b=1+X41tkpV8mq9yjMh8/VVE/SyQYC1YZT5vdlVL3VDUUeXl+MrgqIMQFJZOZceFdGwvXF
	 c6MqVjZzzV6tArIN9MG4cXH5jFdOXpfRgXyOvp/JI6n3XeToTt8pYgZNoILXHla96q80A
	 rDKRdrnH8wI8524lwm2syUeO77YS5BHe2uCbD/sYGaDpZj8fLZ3IMbzef/J9qi+I8QTrF
	 bXZbjJH5k71NDxBK6LhJsqF5c8+WYZJI2M9UXgJAAZiepVb+D6VpO+n5s9LlXPuWKNiNC
	 QYZ+VDQFlN+Wdc9S1LlTEefyXUc5Hm98QjjNDJsKRWGiQ4SBQu84W8Ws2jQ/K6r3bNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
	b=UOEssBDqxnCOL2PyNSrArogZUvAKNyS/ukoCG0TkgdswOaW9er2Fj1HwEAhOh+lIoukR
	 up0KhfIpFlgDFZ4UB2RMCr08OlE7P40ngmkL0PLKX5Eb1KlR3V9Tie7uMyEO/w8ifhcwm
	 R15MnolP/WYWmo1QG67tCXKQdugkcFjevxJv0CepfTjNTJkGj4AOluBKySizu9K+rvZHm
	 l4h/aqVXCZUjpzAKclyZZGFZUfd4+iU5lhMmBvonHq/T3+AJ7DnIFmdSczeDeZhvdjNkE
	 a16zLRnbXtR6BnBYHUa5cgS6XmYaDd6AIIyduAyKSroy/RaPcvp7fs1sFvK1sXzEsoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDu8KrVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byfgpTEX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49918606A334
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49918606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDu8KrVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byfgpTEX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1v32372999
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 08:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=; b=IDu8KrVpLMpGa9zn
	T9QnGwqbYwFzrcHJX18p3VM/ZDGx9/dcste7YQBsyaGbT7IjF/GgwtEWrC6S5Swh
	woEhw/y1CswkjV0qJLQ22babG1Q56hoEdfnGOm0flBY/2WSII1RdVWlQceVuczun
	usy+iHSKksbdQU2x+lJV8M9NcFchctXEyfrmAh38hmgrOgvuJ9VwXsH6oWYYZ0ck
	/YRMT0nVoePgSYxUErULVEXQWzfzoaAoKw+bcKeJh4cfJwtkODcqwDrJZ7oI4nG0
	bZef9lqyFMgn4QHsYoqj2cMgqbqvmz2B2lTtCG3O04v8RbmioMMCzeUpjCzMO/Ns
	DmLjlw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6cge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 08:03:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4586865a91.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630588; x=1797235388; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
        b=byfgpTEX46Dhv0Fmuvj9jMz5HIYI/2zH5AfQDntNbPv8/ZpVCMDPlfcvqXULTNekEP
         ihuEyMWMndz0LMvGIb3DEISaBCoaMjg3kQlkPxyNf0TxB7Fvv65LxAy0RAAlgRuPnZDu
         1oKH48UoAOQiOThe1lVUz1WRACV3vAkNu+JYtpDvXsOLr50ldRxqOaoybBxKMHSYBu0L
         0ZH2zcPvh6N+0qlIjS6EzISM2Izl5leq+hnmLOoGFxzbciaMJlXRvNja+tuH5DjY7AhD
         LsTsCSDNB7rhB82lozvzbrrIT7LN3ePG2dLiwK5qMFXs1lNvAOYw829U1vVfsdmb4JGR
         bJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630588; x=1797235388;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
        b=lWLHKJ92KYbxqYLjtDKYr3aR2e8WEKUdBzsvwvd9njC4xIZN913AsVcD0cYsPRffUD
         75Nqe9qexoNDYJQ4TuniOFRMwDSR8XWbJSpq7OAlMfljL9IZQ3srwPP4vw3QHuFK4PYG
         TNll2J27CY/WWK+qZ8sBfWInmBzrP4Ojgt6js3ujCAZfJFAMRdIr4F8O+mOYwazIFfc7
         SF+QXkSiqtyApv/ZgS+NK+p6rxIHA45g2wqCz3xd5hW/4o7Q9idx3hvDq698e88jyLYQ
         IZYnVd6K6vSnGZwqqgR8aSwllJgzy24nXCcc3CGj/vUYV+ma7w6ls9ZmyWq4vwQKxLOU
         OxEw==
X-Gm-Message-State: AB4q+uGvN3oM0h05cYZft34D5PYF0KkHSxPSVHkMNHNS37/UZaqWTPaZ
	vgX+ygO6ZH4nB3dq/BnRDYGV3jAoX/WEm6gj1IfIs/XzOj9n0app4I/kVFIx3wyxp45+rfVblqi
	kX4xxeY0uU7JCRbpDdNVna0HY2BRz40rJhlrGJ8NaDhpMHsX14rCM3FaGZCJDWrDThzxSvajcw7
	1VaU8=
X-Gm-Gg: AZFdTZc/yVgPkEPnwueFdagu589Y/voF/zTO+f/oyQZQlMpJJ//6r8wZMnnvAwkUUVK
	VghdgAT3Wl8aDXSGG+cOehkAY/vuKSd299VknN0L/96Art+/uCnPzCBv1C03xSlsaqeOLf7NfP/
	GD9U6BnL8dKu3Mz376tBTveKLwu1YcpBCytuqq12TRghhRMi+G3U+JdFff+XreUlDf2u2UZ0Yqx
	JhYMMltVOwVXDPJ6q40tIYJA1jtZM+hJXjPpqW3Z70+45GSmBMKdgXcUI1Nxjpxqm4PL1U13wBW
	P4edaxPrT/OT/DQKgr+Y6nVIbU0z38y6EODPgKnnHZSv313M2dl0pROz4hsz/26JAArLjtQDluC
	P8px/1lqp3ei51UXcI6vxRieDL33jKF0qax9PS2NLc1PaoIVMfD7JrNs5MEkc0+xbLMVesU8OKX
	NblId+EJbq4ip1ghcZJ4Uv4EzXyRlBR2wOUQ==
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr8873803a91.36.1796630587778;
        Mon, 07 Dec 2026 00:03:07 -0800 (PST)
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr8873781a91.36.1796630587221;
        Mon, 07 Dec 2026 00:03:07 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm21764002a91.15.2026.12.07.00.03.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:03:06 -0800 (PST)
Message-ID: <36af6e5e-05c8-4d4b-a605-4f24e0b44326@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:03:01 +0100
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
Subject: Re: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253335@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253335@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX9QwwbEnytKPn
 VnVfIIo+92Nx3Tlo+ii2n041po+CY+XsryqBUZ/GX8Smhwm0KCtUxDFjzK0uWGA/ixdIcwTbQOw
 P2dsdTeU9C+r99tlwPv+2y16FI4ex9A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX+vpVDIuGETtP
 GFcGV17In8hD3IRydjcafJ02UFkikXjjMiDNZ011Q1thIbf4gpgCEUrZaL99VR9XoQxLIfzOJrD
 RqqCffT0L5AQkWqp+QuHR7Y3GJQ0jZ3W1CYKt0l7rU+SF33idT4vMqXFu/dYyjmUaLQ2EIaB//g
 jU7hYLVi+tt5q2HX8iUvgGLHsmerBlkGhV5JJpWIXrx6qC3Q+KUCWpZLZ375mRrK5Ztek13VEFp
 kdDA34ZEXQqpuoWcPUB2xQUT43GbccBk+fi/kRjAgMsnxp+UdMGOcC9xPV22F8QLeujwSwO7QQx
 UNCET+DtiTL4fhoRr/dWa729MxlI1B51q8CcTNhqj+bY/LgQ9qhUyebReTXZEsnclHTjVpx7VHO
 od/BLSDK3loZY4ZmhK1AJmWVx0l95h6EgBOH2C8OC2g1uoRcHWZqFVh2WKsnldDJ92D0/AftEFe
 WUCqqnT3sH/3ROjK1Mw==
X-Proofpoint-ORIG-GUID: mx-NIvwLLvZ23ZM_Xf-a6dnF3xoHJ7yC
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b16683d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EgrYWVfEfLk4fcDcKN0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: mx-NIvwLLvZ23ZM_Xf-a6dnF3xoHJ7yC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: display/msm: non-canonical property order in HDMI
>   binding

ack

> - [Low] dt-bindings: display/msm: incomplete HDMI graph and style issues
>   in example

ack

> - [Low] dt-bindings: display/msm: commit message omits HDMI PHY and
>   OPP/PD changes

PHY is not part of TX.


Best regards,
Krzysztof
