Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633283;
	b=EREDqTJ9eVikLVkEE7IPPqoqZehVxoZIsomQYKSFavrPDTSpOe0BknLBjr5fiFRJu7JN
	 dq6diNnt8g8/pUZnb7uPMS7y7ZtUOqLdcB6yvnHu8gHqtPkh9/ny7KQ2hW7fJJir0FpCa
	 FGgEcbP5l2I/Nsfh7wtTfcerYWqJJeTS5XMlJ2GCbn/pvzUEIa07N69QdikZfqd5pehdG
	 o9PmHQ13IQA5d7ljhVZAltxYNPE1FwZBUPxomZjVJ1GVKihWOrsISlPZZ97wdATlQnynq
	 zEMYIHmmtEjSkR4vnr0TWXJeNVVXYEYO26XR3N3qDxeDxrMX69ViOygN6K/r/YWDAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
	b=Fuwe3mY8v7EaVDayQoed4FqOMAyI+thY693LTBuxjghiiQFlApfKOaRb7ajSBUweIShd
	 jPrDTB9MJPnf4bmYVUqgqpa5ixwRuxRsBkF6BVBNUmWEjWDrLyqZOklHRVM9oo7xN+INm
	 lfb4k5fkDC66TNa3E3A0NUzpYM5Ei83hlUb100/62OXYBuylgrS6LnZblp2LSVmZsK3cf
	 SI9/C2E1dGTQds+UAqUtY9UcHw26KK3gk0+Xq+LSmMSoCNu01AvuWqXKjq5JIosaKGMAz
	 W0FKHK++LantyU7QtFFcAPHlyiDzKolainHugQVx9iE834w8lVc13LVlW/DJKlqGh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZirtcz+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMGVDyk4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F064606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F064606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZirtcz+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMGVDyk4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1kL2543430
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 08:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=; b=HZirtcz+b1o4cjWr
	m2RPE6PVcbIKEnpAjKXRJf9x/e4GMHWZS35F7hzmBAlruhdwJcR0udaDQVMAJHl/
	Yf6Ng14pEp8AGWJHAqTNY1RPMklJR20qEndwmrnz/u/ppoDUpcJGePgTDTrQ7lb4
	LRzm7hLh+p+WQF19VhSks6DafcxZfm2nCeNGueqC9fP1726D+YcRKL3v6lMQKXQe
	2XYJ5akqC8yAAYX/iDNJxjBY1/EI1zHYZBkdoR1caIWnG/auGUnnJzbPquN7emAa
	44UQIpAzmImVmxvmxGcNky7tuPG9ma0nwkhVT/VbvRHKU6awAfpM7TUi/Dg/1j4g
	cFrI0A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtppg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 08:48:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2723781a91.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796633281; x=1797238081; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
        b=AMGVDyk4msL0+NKvQIp5sKneLK0DAKdcgVtuef/06IHfPlGuJxIGuNo8SaTFzHkBb1
         hyXkr362T2TbSygxDT1twEKFtRFdqZge7efgTl5f/W8GA6sXIpolvjyiI4hGqamUCBtC
         xD48ufayZryZ4FyT9abp5MzrQD5f6NiYV3DjdsIAJeiNkzCJ39Ftsl/azwDED/LydDZp
         wAJ0Y/2iyR9tBUmRX8D/kQqwGzmWXNnR2jeMKGYb5GM1s14NH6UnM2UM45u3UEAlXZsK
         iHfyXiuLubfTyHJuVQqkbsFa8X4Bwff2NmzkcQn8KdAZVFpvEKt1LWcglgPBdqr0Rp60
         uLzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633281; x=1797238081;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
        b=vdIVFAUJNbL66Ttxn4GDfr93iIpu5VWpwLAlQI1pqPFq/oRcfvxOIjsNsuuP8B02Q9
         349iUz02en0Y2d7956lIB7+pra0rLjw5YefXzUH/1KhuUTDMXm3SSgv+d/DcVcZbtXIo
         iepRGwTZ0JVMZblSI8No/F4od+7S1hJXJo3iMLo+TtQfz+IMILcRm2WFN5GT29I7iLJp
         HR5sMCRlRjYGiibTrG2QaTWQhMJdb+dPvZ1yivG9WHzN7fQJrlPHpPWVezbujtdhLk+E
         mDPTb6UoTPk/9c0TpkTiUig62daKtudtXJsfggrTuaJeO4iLnmTPEEZa12Es26XDbpBd
         H8cw==
X-Gm-Message-State: AB4q+uESO52/VIIJCUiM0rdU5pIwsSnzDqB92vczVSnoFfR3lip1Blhk
	5Z65E/OMV6x/Sr8o3wtJtfyz4NpVw4ImurO/KpZI0GFu4tzA5cvh1pngKc4Cva0Xe9juCv5CsV3
	CJqGvfGtwDzvPQHGKhRfq710DyyM5UkCNxNhFGXJGJFnUi9A5F3jMC2SRLA9kGRbeJEuh4Qy1u+
	IdkmU=
X-Gm-Gg: AZFdTZfeRxIZG4BvG32C/WkP1ztGoLaRVNh0x8QDLTv9xR3Xn6rYFbJ9mLdhqg/tW5Q
	Rxs+4uzJtpPBdaABg4YfJBr207wmp7bVxSXK01sWDjq3+fa3aN/KsjUwFjqmmbBmsy+6JtY8bXs
	yesSryjiM5fRE6BrzTEHoWl5lzG2yYMxmJlphN1vcbtf/0XfMU8OKKdTqwbMkgeSe7q1vLbOKqP
	VmeiGzu+lI2iyaFQEV8DZ/AcArRS6BuGuo2tko2mUDRdbClpLKACK6tDraxTNrQlTxlk+LbZCf+
	yWlWCyCCWQ0CtN272MEqLbVvTX2GNfIRnMCxwI+I24FFsNInxJYHM/i33oKFlMNzI095p9mLBIN
	r+C5IaWYnG2xAhnt+yKiIzigYWsjNLX0w5fbdXhqLeLpIEUwfzOeYntcxLFBfIQOkkKotDaLk8b
	PFMsEt2BiW4hKRFDdT7TPHpbHv1VrETeyzRQ==
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b5e0537a12mr8402745a91.1.1796633280876;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b5e0537a12mr8402723a91.1.1796633280404;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1341ef1d2sm1738085b3a.8.2026.12.07.00.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Message-ID: <81493247-8102-49fd-8e55-91a8d78cfec2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:47:54 +0100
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
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253340@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253340@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXw7XvA++E3CcB
 4rFj5wq4zEmanQa1OAXBnl3RyaoXGL7+J+Tsh4iS04dlD9yAMM8O+dAIJgzQoLEG7EbhSjgKdsu
 ++sE4OiYdvvjEZFsCGAylPOgVNKPz875QJ+rNTR0tKP7BEegmYzE+J4ukvUocRgWuOiOEQAopom
 g5TM2YlPQ8SSidPfh40Aj7mN/zUwEPo8z4w60/DXMyXPgJg7V5y09owz1wNaCArM7Tpas0dqFHP
 we9uisnrJeEU7FQtNsMCb2ytx1Nja3Wy2LYVbEZRf3/1q2QgXQHYk8iymDOExdtr6Hx3XfJr5bR
 hVthWWGyGbCdVGT++qm+egtarsAd5Zj5/sBgH98Z5KEQ5iVrlcko6DC2zRRGIEp+bBjcppPiuwk
 OoExkh3qDf31TtWS+A7uBAO3nuS3s1aM2C4cI/Nz+UeRg8e+R88h1pLcDzu+bNPl/XL6Xo+Wft5
 VVO4S+bvSEHm9Wo6fdQ==
X-Proofpoint-GUID: VpwlvultA0eqQ9OmoAyoTzrorY8AH_kP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX/98YHoKAnZu6
 jS6wwTTPQaWLCqBx55+UyiwdKGRVNCrZsbI+bI1vgKCM/9aey3Zh1P/zLD/QFmdWCSVngLoUED2
 wD2Ufa97YCTyVj97GJLmP3cPoonKPcg=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b1672c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CSO7eA40MHfkX17a4eQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: VpwlvultA0eqQ9OmoAyoTzrorY8AH_kP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: leak OPP vote on error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: ignored dev_pm_opp_set_rate() error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> --
> 
> commit 9449dbb5b148ba1908675275afe1569fadbaf3aa
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Add support for PM OPP table
> 
> This commit wires up PM OPP table support for the MSM HDMI driver using
> the "extp" clock, replacing clk_set_rate() with dev_pm_opp_set_rate() in
> msm_hdmi_clk_prepare() and dropping the OPP vote in
> msm_hdmi_clk_unprepare().
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 760d4721b2015..655ca0598eea9 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> [Severity: Medium]
> Should msm_hdmi_clk_prepare() return ret here instead of falling through
> when dev_pm_opp_set_rate() fails?
> 
> If OPP lookup or required-opps scaling fails, ret is overwritten by
> clk_prepare_enable() and msm_hdmi_bridge_atomic_pre_enable() proceeds to
> power up the HDMI PHY and enable HDMI TX without the required domain
> voltage corner or pixel clock rate.
> 

No, that's not a fatal error.

>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
> 
> [Severity: Medium]
> Does the error path for clk_prepare_enable() leak the OPP vote set by
> dev_pm_opp_set_rate()?
> 
> When clk_prepare_enable() fails, msm_hdmi_clk_prepare() returns without
> calling dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL), and the
> err_clk_prepare path in msm_hdmi_bridge_atomic_pre_enable() does not call
> msm_hdmi_clk_unprepare().
> 
> Because HPD holds a runtime PM reference (and genpd restores cached
> performance states on runtime resume anyway), the shared domain rail stays
> pinned at an elevated voltage corner while HDMI is off.

ack

> 
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
>>  }
> 
> [Severity: Medium]
> Can this trigger an unbalanced clk_disable_unprepare() on hdmi->extp_clk?
> 
> msm_hdmi_bridge_atomic_post_disable() calls msm_hdmi_clk_unprepare()
> outside its if (hdmi->power_on) check:
> 

Pre-existing issue

Best regards,
Krzysztof
