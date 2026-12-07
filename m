Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635241;
	b=0rSlMNIvDAdGXVxfIA5xp2XHZ2AWh3vYsCGQXqj9/P0c3YlwVVT9IlvubhIZoQfAEYuz
	 5CgEcBsVBDjEpTR6sr88RD8NIXnENfaS/Y7wg9h2Y4jJgQZthEw7DaZvwELKv5Q87BH68
	 p03J30KODTjU/SkLM6gwtp5SO8O+kgLSHZgnczuiIleKHp5eZaA7Qr0HryZdO9Y6Xlh/O
	 uzjUjtxsZz3Lt2MUBwBIiXg4Z+5LXP5kXeStcT77zID39sosH3bzKGs5EhnEwO1sEXHAg
	 OnhGRD30VpJy1ZPy5XSXz0GbcC9FLzPp7vvQdkbpxB/8sKahfF9s5NSYLgYMOObu0SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
	b=w/+t7Zlte4NqfSB5R2hhFimYXZ5nrBIc4j5YqoUtalDO6mwC3uweT8clXbDGDwdiUUnD
	 iSJPqLi34gkXpvUMkzsv8XWzoxMB49jbVYnnCM7qC26IEFpmOIqAvcKf3hoggLldgNsVa
	 rOanskFIAPUH71y3gGTG/sUa/z/Evo1U1nyLGnt2uq8vYOPaSgnKZhhjv/DSQanQskFsi
	 7CeU+akXuHQn3QY+3EFdnEMLIamJeW8LUr468cuZTFVNrWaKLEugKC9XsNCszGY1XKq5n
	 GcUOWuOyPSz9LS+bVs779OoKkgW4qG2vIsh4q2G7zufk0U7XwFSXitBqCVcRjaY7lCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZNqX9Rq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhxNDD85;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F88B606A334
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F88B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZNqX9Rq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhxNDD85
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kT9K333873
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 09:20:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=; b=DZNqX9RqN5mx1iha
	WDuaJN6f5CgQdiZGftms8zOrJr/ekj6jSMYhC6idHpEHntAn3jQW2tASjD+gWR8U
	LjmAH1I1Nob4oifk1t2EAzqgrV13/XvSoIjPmD5J+NcNguW+lEYAAMWC2ifCAYKj
	EPYqTnAqDeilobeMBUZcpSNIWOipUsjPe/L5g1ZwdsTREFatsdHmKfgqPU6Xp5d5
	9W0qle/X1nDliPfQklZU+M4IqP8WxByrC6jqa+KVi2QbYNyhYr/kDNNXo9M+bBWy
	3gFPevfYt909CxLB2sRGTm5W1Z4ehpWf57TB3lU73W0nLlJBmnatRKPfVVa82g8Y
	P1pztg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gsaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 09:20:39 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05b674e3eso30791185ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635239; x=1797240039; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
        b=QhxNDD85AL8Ilc84udvVUMiZS9Ig0U7xEiwibzUuKbGzm9PzFXWNYym0SpXDvi3THT
         3vDe04pN7tbMl/fv677TOJFefBpCDNYbpv6e1Ueipsk+WGaiZlGEg9YX3JLzQRu1FihG
         hlmmq2oo6lolAuMfmOVQoJr8bQzqMBlYR5IgcQwLGms5NkZovTDx1QeDSM87vkwNXfpD
         BqejYwiTLzByXFvy2y6F2Rf7IcDh13eQ8hkGdm9mspb65/M+uL4cDMVaoVNnmGGyDRAf
         Nhk43wxL3feEOKuYf60hkTLq152AwWtw7Nr82uafzkUHcRwbLIg22e+MxFOhkwoYhVtr
         j2fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635239; x=1797240039;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
        b=OzYrvFYFAoOxluZm/V/BU/qNlrmnP5JraVECuOKKtqhu78WQ4nnxdPJAsZYjK728TX
         sboRL/hMkh9T98Tx/JzePtUblHenfUCM8Ri2JsJjW8ECH8npSMk3grcQ4vnm0k3NgipA
         zq610WUvQhh+HAtDYtAp55AYikrFNGL4tL4v48Nk4RjUVQdiMCV/K/cG0CtMynE8x9LW
         +lEnbxydBSmfso9GjG+2fnTYjKnbdLLDcTyNlRKX6hoKcNLWqaW5hobLnNa/bn3AJbGb
         rdd0/9hV0LyFZb39T3hUB0fmO43Bl+PJU7Xu9uPsbdV8JxpaxvZvekLvAUYJKI1BOrii
         wASw==
X-Gm-Message-State: AB4q+uFE+mGrY5qD8WFV5Ph8khSn540cgLBX6P2UMr8otS+wwLs0gVSt
	GMjUctbbeZbGW2ac3aJgXQKVjBkbp05UCRK5lqTFu2hh/Qs6Z0Clj1+A86C5FEE1cT9sq34SmKg
	lTvtj+MMJUTzTlsWWM2zyL6fGYoFuTcah/x3Duvn8XFCYXw47DuBCcFfxFkcEzZGJFzoAjr6fJz
	KfhYM=
X-Gm-Gg: AZFdTZcI3z+5MxF9mKifIr4ZAjUArfvODsVV0FPa7OY4am/1KdjdBqXb45WTUQW4qDu
	rTUT1GbgcdmZOpXmTGK2vqlsYNVhguaAERIWYUCyn8vSvsou8y6W1PLOTErJYP2ymYlA+pvpYRR
	fnUVbvf20jQ42kA87sBacMNljTObmsjz0IxZJpKxsT3z+HHeGX9euAz/M/DiwoUeayEH95k3UXu
	WTFeMS41ZtgjNXh2UgVwJait3OaBItoq4ELpTNWMlvXVimHzXuNTsgmeoYYzntDURMwga/5Jjaw
	ApL2CM5cdBms9L2rugg+8TWYS7SQ82QZyp1aFa2KXju1G51USaDDZYdITs+FAQc0tgXrC8roZuA
	hyQrspevwhmJfWmgEm4S09J9Avztvj+uVIoM5jhv0CGOIP1P0YeqfxHjcaaGIor8aZKLVmHvon2
	8XY2Yy2zSct+lMephTgX5kNX8ifoqXGlnIWA==
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f1ba12d51dmr96575555ad.18.1796635238827;
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f1ba12d51dmr96575345ad.18.1796635238384;
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798d2efsm45468345ad.73.2026.12.07.01.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Message-ID: <a0118a44-b1c3-4539-9107-6cd8247c4c4b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:20:33 +0100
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
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253356@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253356@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX9OiXYncEFUrD
 KaepgSmYJ19q3H0vsS5X+ej1eiIUhhdCMTsT2iIiW8b+SO0cjStiEY64jmV/Ox/4TSuMotztAzE
 cbvp3SOMKqj9Nz3+/oyeILEa0cDnNbVWiWgHBNpq5HRpJcMs3gEl5V2rpktw85aGS6SmjloaBCN
 Zo9UK3EIr6iGWbgt78V70bxxWFRgHwJkVPPJinpIcV/hYU7WKN5pLHaAeU4UbYtQ01Ze5fh4GhR
 EFWypCRM1fGETn53Lr1i4JR/DV+R3SfqZglVeeDk506X5YMstBL2eeefldacaRHq6c0Qe4yX92L
 hXmi7HUSJgVZq9P7rKdSVlnWtImPhh8Mwd6XqGZBdvWeJ/RTvJ677OnE9rLuV6bVmNfyIWKZ/E2
 /cWnPOVhaNATeqlDpJDRpg0WNQ7STxlSw81egUB9z/smVu7ITleAdtRUVyRl20gFz6fjx+6x7gP
 Vvfdq6tZN/RnnPVNxKg==
X-Proofpoint-ORIG-GUID: efj95G_XWKpy6AV_NS-sEk7qSR1a3aT5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXwRPSwZKhOYQp
 noQYPrLBSqPIA5FcD6W91qNxauRTB+YN4mFJQLhx6ndHljvoBNW3yqihoIuhcRxqnXqYGqqS7zl
 DbLjl2p0hkROc2w6cEP5Xaf3pCS+r/0=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b167a67 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=bnVPhv4hEBaIJJHQna8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: efj95G_XWKpy6AV_NS-sEk7qSR1a3aT5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On 07/12/2026 06:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] drm/msm/hdmi: phy_iface_clk rate conflicts with read-only Eliza
>   divider
> - [Medium] drm/msm/hdmi: mishandled negative dev_pm_opp_get_opp_count()
>   return
> - [Medium] drm/msm/hdmi: unlocked hdmi->power_on read and PHY/clk race
>   in mode check
> - [Medium] drm/msm/hdmi: clk_round_rate() skipped when hdmi->power_on is
>   false
> - [Medium] drm/msm/hdmi: OPP vote leaked on clk_prepare_enable() failure
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> - [Low] drm/msm/hdmi: incomplete commit message and mixed DPU1/HDMI
>   changes
> - [Low] drm/msm/hdmi: unused pll field added to struct hdmi_phy
> --

Ack on all, except pre-existing lack of return value for
msm_hdmi_bridge_atomic_pre_enable().


Best regards,
Krzysztof
