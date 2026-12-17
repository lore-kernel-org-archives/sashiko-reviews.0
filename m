Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500995;
	b=bbGLVFayKb6dJ4h3Mzo2wZiOYUemJ18MzDzW4/4sjqHwzNrwiJgeoB4Wi54ImI90fNAG
	 pp20zQkatF3uRqdJBLbLM6KdO/guy2I7bpH4fa5I5rp7hIlQb3lIhYlWF4oY/yx0oEo6m
	 jatDBM3peiXw9xLxlEXcX5HALKimjomk1kaGU5g4UvrL13ocKvvQb2Bb2xK5wqYrsnXp/
	 7J2dvg1wxX91tKlcn/ieGicVZjxKBJ9UOXHkK15mgpDlecB92fE7vTXa8PPmDsQNGOUo7
	 bERI2qL5W+HR8s7hf1ZAm1VsRqi23gAOCU+F4gcBxhYCqLmnBxuHQf4ZBXWAApcGahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=;
	b=OC0w46KN5OGqlmWPVJ3d6+dFshcDiPp+49WCzbqKODXSy74aTMITX6h85OtKu+KzPxQ0
	 KdRexRU5aLT3t3XyUqFNlNluPYNn9md7o8R/4XswcL9tZqPe3arPc3TgBHIm7sJsu9ArI
	 6rer67/SjqKbRQvS1enH5KwHYSlRRwII0UySShbqJ8hKHmELof4YP6R3Ekv4nsd5HXsf/
	 tVFbmQDQwQLd16EdBHLlKUjrUmsHksFOklQA4SrsCCb+167/DAKPbr+Q91ym5XALmhYsU
	 GeXJn7YdEPv6+NQqxmjn25ikmkd45E2SWz2/u3fRCMTTGWx9tB4kEnSeiYbZLDEjf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXckhV2h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abEwtAqm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E43C606A691
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E43C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXckhV2h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abEwtAqm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2Kx4071219
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:49:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=; b=OXckhV2hvQhdFi4J
	sqf/vKpNDupjf+y03pGNDDGyXu23K/a4IfZLNr1OXgAaAmDWwAfsJVM1aAnaz/SH
	V7m9B75SSKUHv13p558DP0U+lMJS2ebK9o6zVFSzDSO8q24zoUkhHbLsQ7tEn2VW
	hvDptozqxeUlmm6/RO8/RRVCPTzwZNEjd5YZAeXnvwhriJDFbyxUaj5r8QHrOEA5
	x0xY35M5Mt922uGk8haYF7W/ro0LuPp4tcuq8T30YBlZXQ56JpSaLesqPEib3wcP
	Ni4UK1gmeZfvtfUDpD+EUpfaLaOP7/F14dgoG/Q4Yx/iZMApUTfE1JprkoCnDCSL
	j0Zd3g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4d6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:49:53 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso693473b3a.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500993; x=1798105793; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=;
        b=abEwtAqmvRZy2eLNOvkrBWGSlkdnPbYBkI19FoLn1Dxuqb1VD9Tb4BtU9U0UAiD3Hz
         bF4zGn4z9D9e9ObJbqeOCWz91rnb0n4PE8PcH0N3ZL0YbPSLgM1KvODQtbIH/Zj/C7cH
         if0nuu6vQ8doJ79atzQU+znhAHHhfsg0Qelpg1Ztr1jMyBT4rBG+cQ6cXwcIPwHsigUw
         BZcFFr7sliGhcBtX1ePsXYWIYYTUJFDlsjB1sny0xulaAfLvxQAE3IHFHGoF3vSMrAMu
         J5QV1yMoNfk9zKn+3hFU9NMLtcMdvlyMr6jj5WQTQWyoN45PQmBLVLSCx9B7uFt0Hnfo
         tPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500993; x=1798105793;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=;
        b=UVA4mhZGCnJHAKnJso0Njk9OAyFYKAQhqQCx9Niisy0wuDGVC1jZ7UWg9OqUlUEnmf
         997d5bO6eFtYbb6XTEx55w2tLsTB6tiK4gsHxpRQv2I1XG0vgjHgNngR1uB0x0Bicgdv
         jgYi9b/30sMqv5DjTivTKwyaU/9SfTx6Gibb+tcJnoSfsJzJltEphIofynX0hgHYGpIn
         fvzTdw+fCNJR08TSJTebFFfmnIqnUeDVF4ic1P2HD3mj2tacZQ4sXjYB17IccPNiAQi5
         ACh7k0lA4YjyR4RPbPLbE8bNcA61EdXdUgFm09oAEYx/v5cw6CV2YilJ+1kOezAuOA/S
         gnzg==
X-Gm-Message-State: AB4q+uHu9daAFL0l3bT14PiitS0rgHGQyYAuMjJiiR1z6hGXtQuYq27V
	aY33zM+/ha5XhavJ+16w46USthmwL6a3qkC4fxhRow4MyUtiiOaJYAhjCLbQXPrk0grMC0tQmr1
	OxIo8GU90q2o24hjdF9k5RsVG8wZGhhYLyh0ynJiNMM0N3F0MMO8djiLoj3FunqheBmAf6Rc3aI
	IAN4c=
X-Gm-Gg: AZFdTZe1w1pO/pZF7f1s9WW85p+WEwtVw/pHnx1r5F2HNCfBozJmowdGLtJ1QYctI6v
	gzwoSl5BfIz/Lc2e/hAjfUFw+1UBkv3YPVIldXZPeHb1tnpE3i4NaeqgvpZLbt8vTKKZD52P3OB
	F0Mue61oFshCF8/bRFfF+S3qo/MBH1SByYyQW4CJ5A9k1g1zrdDoHwCpsOt+tEYLkfXQBY2RvDc
	d/EYRaD7l8/+dzoj8NIqV9mUPjWVyOfecxLtoLIPumfVSVMYml8E4JSlsVPkA7ShQsFoyIsWc1v
	XP862pDK4DNCl6Mq9c2vo6+TZTSpmjUxSq2eZiF6dfS6boAfikdsB51AJnsmcd1YeqrZ4CMSOnX
	ogtDAn2DGghkVh/MrRJnUB5At7FMUJQC/zQeDs4goViy4kxWH5g+tR7eKMm8PCZSDx0nkXZbKEA
	7XHaAPgmWguRlmcip/HLKhFJVxkg2bH/zUVUI74ZaE7nbT2e/JmOemwA==
X-Received: by 2002:a17:902:e890:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f559dc29f9mr3351175ad.33.1797500992926;
        Thu, 17 Dec 2026 01:49:52 -0800 (PST)
X-Received: by 2002:a17:902:e890:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f559dc29f9mr3350915ad.33.1797500992356;
        Thu, 17 Dec 2026 01:49:52 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm68753075ad.62.2026.12.17.01.49.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:49:51 -0800 (PST)
Message-ID: <ea90e59d-ee5b-47a6-bb24-31b71e681520@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:49:46 +0100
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
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 6/8] drm/msm/hdmi_phy_eliza: Add support for
 Synopsys-based HDMI phy on Eliza
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-6-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253364@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253364@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX0Pb3sCF5HYJK
 CBZLsrx3BNjpuEyxzrVJM83UHW1kZtbC3Gh2kr0hVMKD48lETzbJEGE/JrKgbnx6iY0NeoUMRzq
 YbOD/aowxNdmQtCQmWD//zp+6gO8f8zdT7UbTShpCxRP/bKptWZG3yBvXkoS0P8kOi3PWMrB96J
 Sf/Q10m0Dn8fgTRgT0A9VvUMZsKuxn4bPFnbAYtF/9i0qAmzqPbn2dplNVGnPcxjAduJw8oXgtq
 Kcb50T1H1bMfBLLrSYkhBYYTf3LFOWzN1dwkO8dRrM0IxtTq8vWfXRzWrTANdBKM/NFIABSTDoe
 CtdIwz9+hCw52O2byqam7PEkDrfc6nEMFZXa4VLnxmj/monzi1lRQ7R43CWUDjQBxfHbn8c0s66
 G1w7sFB9afgIHYH7jmglQ07/iCF0cD/Guoj1d1VN7LdgbmTkXE3eJS/52+II55/gq8DNiUXrpl6
 iTGVFDxgpOKs0/9n0Sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX4k3PZDhh64Ru
 cskq8NuTMB1MVzL9ODYS8vfU/vDXxtpGpuBueiETX3hH/kkzc3jPZyCnvgWuBJRHCem6w471NKz
 iM13vN79bDFG4O1GHzz7TqLgOVIH1X0=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b041 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=bkFztZMlw4BL1RjDk-sA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: NRFU_rZgBUuH_gubyntbJ0z_vxQjB98S
X-Proofpoint-GUID: NRFU_rZgBUuH_gubyntbJ0z_vxQjB98S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1011 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 07/12/2026 06:31, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 15 potential
> issues to consider:
> - [High] drm/msm/hdmi: premature platform_set_drvdata() in
>   msm_hdmi_phy_probe()
> - [High] drm/msm/hdmi: PLL registers not reprogrammed on re-enable at
>   same pixclock
> - [High] drm/msm/hdmi: negative s64 values passed to unsigned
>   DIV_ROUND_DOWN_ULL()
> - [High] drm/msm/hdmi: 64-bit divisors truncated to 32 bits in do_div()
>   and gcd()
> - [High] drm/msm/hdmi: wrong tx_clk_div and rxvcosel rounding in PLL
>   calculator
> - [High] drm/msm/hdmi: off-by-one multiplier overflows 16-bit quotient
>   register
> - [High] drm/msm/hdmi: inverted vco_freq band values in
>   hdmi_eliza_pll_calculator()
> - [Medium] drm/msm/hdmi: premature division truncates REF_CLK_HZ 38.4
>   MHz to 38 MHz
> - [Medium] drm/msm/hdmi: wrong tx_clk_div above 500 MHz in
>   hdmi_eliza_pll_calculator()
> - [Medium] drm/msm/hdmi: wrong mpll_lut entries for 27.027 MHz and 25.2
>   MHz
> - [Medium] drm/msm/hdmi: missing tx_clk_div read in
>   hdmi_eliza_pll_recalc_rate()
> - [Medium] drm/msm/hdmi: hdmi_eliza_phy_init() ignores SRAM and TX poll
>   timeouts
> - [Low] drm/msm/hdmi: commit message mismatches actual core PHY changes
> - [Low] drm/msm/hdmi: 32-bit overflow in pixclock * bpp in TX lane
>   configuration
> - [Low] drm/msm/hdmi: 32-bit overflow in hdmi_eliza_phy_tx_lane_config()


All ack, except few discussed below:

...

> [ ... ]
> 
>> +static const struct hdmi_pll_eliza_mpll mpll_lut[] = {
>> +	{ 25200000, { MPLL(0xb0, 0xe525, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
>> +	{ 27000000, { MPLL(0xc0, 0x8000, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
>> +	{ 27027000, { MPLL(0xc0, 0x9ccc, 4, 1, 5, 2, 0, 3, 0xb, 0x12) }, },
> 
> [Severity: Medium]
> Are the mpll_lut[] entries for 27.027 MHz and 25.2 MHz programmed with the
> wrong divider parameters?
> 
> The 27027000 Hz entry sets remainder = 4 with denominator = 1 (remainder >=
> denominator); denominator should be 5 for exact 27.027 MHz, otherwise
> hdmi_eliza_pll_recalc_rate() reports 27027011 Hz, outside the +/- 1 Hz
> tolerance in msm_hdmi_bridge_tmds_char_rate_valid().  The 25200000 Hz entry
> encodes 25174822 Hz (25.2 MHz / 1.001) instead of 25200000 Hz (which is
> exact at multiplier = 0xb2, quotient = 0).

These are taken from downstream which took them from PLL calculator.
hdmi_eliza_pll_recalc_rate() might be as well wrong, because I reverse
engineered it a bit trying.


> 
> [ ... ]
> 
>> +	/* expon = floor(log2(4.999999e9/base_rate)) */
>> +	utemp = 4.999999e9;
>> +
>> +	do_div(utemp, base_rate);
>> +	expon = fls64(utemp) - 1;
> 
> [Severity: High]
> Can do_div() and DIV_ROUND_UP_ULL() silently truncate 64-bit divisors to 32
> bits here and later in hdmi_eliza_pll_calculator()?

ack, kbuild robot also found it now.

> 
> Even on 64-bit architectures, do_div() casts its divisor to uint32_t.  For
> any non-LUT pixel clock >= 429.497 MHz, base_rate and bit_rate exceed
> U32_MAX, so do_div(utemp, base_rate) and the later DIV_ROUND_UP_ULL() calls
> dividing by bit_rate and base_rate truncate the divisor and cause the
> calculation to fail with -EINVAL or overflow.
> 
> In addition, aux1 is 38400000000 (> U32_MAX), so gcd(aux1, aux2) exceeds
> U32_MAX for common non-LUT modes such as 25.175 MHz or 40 MHz and is
> truncated by DIV_ROUND_UP_ULL() (and on 32-bit builds, gcd() itself
> truncates 36-bit aux1 and aux2 to unsigned long).  Using div64_u64() /
> DIV64_U64_ROUND_UP() and avoiding the redundant 1000x scaling of aux1 and
> aux2 avoids the truncation.
> 
> [ ... ]
> 
>> +	/* multiplier = 2*(floor(bit_rate) * 2**expon / ref_clk_int) -16) */
>> +	multiplier = DIV_ROUND_UP_ULL(vco_freq, ref_clk_int);
>> +	multiplier = 2 * (multiplier - 16 - 1);
>> +	cfg->multiplier = multiplier;
> 
> [Severity: High]
> Does computing multiplier with ceil - 1 undercount by one integer step when
> vco_freq is an exact multiple of ref_clk_int?
> 
> For a non-LUT rate like 144 MHz (vco_freq = 2.88 GHz = 75 * 38.4 MHz),
> DIV_ROUND_UP_ULL() returns 75 and subtracting 1 yields multiplier = 0x74
> instead of 0x76.  That produces cfg->quotient = 0x10000, which
> hdmi_eliza_pll_configure_pll() silently truncates to 0x0000 across the two
> 8-bit registers, leaving the PLL output off by ~1.3%.  Floor division via
> div_u64(vco_freq, ref_clk_int) without subtracting 1 avoids this.

I think fixed, but honestly its all slop guessing from some random
broken Python code. I don't have even reference manual for this.

> 
>> +	/* f_rx_vco = bit_rate * 2**floor(log2(6e9/bit_rate)); */
>> +	utemp = 6e9;
>> +	f_rx_vco = DIV_ROUND_UP_ULL(utemp, bit_rate);
>> +	f_rx_vco = ilog2(f_rx_vco);
>> +	f_rx_vco = bit_rate * (1UL << f_rx_vco);
> 
> [Severity: High]
> Does ceiling division in the f_rx_vco calculation misprogram cfg->rxvcosel
> for non-LUT rates in [400 MHz, 500 MHz]?
> 
> For rates in (300 MHz, 600 MHz), 6e9 / bit_rate is in (1, 2), so
> DIV_ROUND_UP_ULL() rounds it up to 2 instead of flooring to 1 as the comment
> specifies.  Between 400 MHz and 500 MHz this doubles f_rx_vco above 5 GHz
> and selects rxvcosel = 4 instead of 3 (compare 495 MHz in mpll_lut[], which
> uses rxvcosel = 3).
> 
> [ ... ]
> 
>> +	/* tx_clk_div = log2(round(vco_freq/base_rate) * 2) */
>> +	utemp = DIV_ROUND_UP_ULL(vco_freq, base_rate);
>> +	cfg->tx_clk_div = ilog2(utemp * 2);
> 
> [Severity: Medium]
> Does DIV_ROUND_UP_ULL(vco_freq, base_rate) compute the wrong tx_clk_div for
> non-LUT pixel clocks above 500 MHz?
> 
> When rate > 499.9999 MHz, expon is -1 and vco_freq / base_rate is 0.5, which
> DIV_ROUND_UP_ULL() rounds up to 1, giving tx_clk_div = 1 instead of 0
> (compare 594 MHz in mpll_lut[]) and halving the output pixel clock.  Setting
> cfg->tx_clk_div = expon + 1 directly avoids this.
> 
>> +	/*
>> +	 * FIXME: For rate 198000000, LUT has vco_freq 2 but calculator gives 3
>> +	 * FIXME: For rate 198000000 and many others, LUT has cp_prop_holder 11,
>> +	 * but calculator gives 12
>> +	 */
>> +	utemp = 3.389e9;
>> +	utemp2 = 5e9;
>> +	if (vco_freq <= utemp) {
>> +		cfg->vco_freq = 2;
>> +	} else if (vco_freq < utemp2) {
>> +		cfg->vco_freq = 3;
> 
> [Severity: High]
> Are the cfg->vco_freq band values inverted here?
> 
> Across all 21 entries of mpll_lut[], VCO frequencies <= 3.389 GHz use
> vco_freq = 3 and VCO frequencies between 3.389 GHz and 5 GHz use
> vco_freq = 2, the opposite of what hdmi_eliza_pll_calculator() assigns.
> This also explains the FIXME above for 198 MHz.

Who knows which one is correct. LUT table or code - both generated by
random broken AI slop tool...


....

> 
>> +static unsigned long hdmi_eliza_pll_recalc_rate(struct clk_hw *hw,
>> +					       unsigned long parent_rate)
>> +{
>> +	struct hdmi_pll_eliza *pll = hw_clk_to_pll(hw);
>> +	struct hdmi_phy *phy = pll_get_phy(pll);
>> +	u64 rate;
>> +
>> +	pll->cfg.multiplier = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_3) << 8;
>> +	pll->cfg.multiplier += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_2);
>> +
>> +	pll->cfg.quotient = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_7) << 8;
>> +	pll->cfg.quotient += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_6);
>> +
>> +	pll->cfg.remainder = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_9) << 8;
>> +	pll->cfg.remainder += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_8);
>> +
>> +	pll->cfg.denominator = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_5) << 8;
>> +	pll->cfg.denominator += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_4);
>> +
>> +	if (!pll->cfg.denominator)
>> +		return 0;
>> +
>> +	rate = hdmi_eliza_pll_vco_freq(REF_CLK_HZ, pll->cfg.multiplier,
>> +				       pll->cfg.quotient, pll->cfg.remainder,
>> +				       pll->cfg.denominator);
>> +
>> +	/* rate = vco_freq * 2 / (10 * 2^tx_clk_div) */
>> +	rate *= 2;
>> +	do_div(rate, 10);
>> +	rate >>= pll->cfg.tx_clk_div;
> 
> [Severity: Medium]
> Should hdmi_eliza_pll_recalc_rate() read REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_1
> instead of shifting by the cached pll->cfg.tx_clk_div?

Denominator guarantees that except when bootloader would set something
which won't happen, but anyway I can fix this.

> 

...

> 
> [Severity: Medium]
> Should hdmi_eliza_phy_init() propagate -ETIMEDOUT from SRAM and TX ready
> polling instead of discarding it?
> 
> Because struct hdmi_phy_cfg::init and msm_hdmi_phy_init() return void,
> msm_hdmi_bridge_atomic_pre_enable() cannot detect a PHY initialization
> timeout and proceeds to prepare clocks, power up TX lanes, and enable HDMI
> mode instead of unwinding.

Bigger rework. TODO.

Best regards,
Krzysztof
