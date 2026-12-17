Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515317;
	b=WXsB1IKxGeM7UIL+PXk1L9Fk1haRc5xLG11uhT5JJmTVVR9cjQwPjflwlJirOEYd8uSY
	 kJF7efqhu5IqW9pprjf5FHD+H7kXKcfHiAvzMxbj/Pxgr9eT4MqfMRtxkBh3b8E/rlnMN
	 h6qDujbmNjoZ3wFF7J8UKmtDlTrVmyBWAT4I/V7u/4JnPBdhMVCTKL5d0vUJ2x6epsrg6
	 tfP+qlzbloHa0yLDgwtp+//QHTEuP515kl8aFu6vD3noQfqcoWPEbgGBvsZTgLsnUpoOI
	 9ven2zBhRg67aBNytIzKjiNYOliHeVQRT96IBLlfOLRjAerLBabfwdnH1ethxu5i6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=;
	b=zip0opkYmeHWmZ/KOOu6jov1F+hdKQ0EtNUwd6MNLfEAtbUeJ2fM9aq7eQK76uIazELd
	 NqVhUJj1vRHRTbXv/kKqZtRg4txfNJSO1GBGyFFlBsjPqxO0G33xSTTXIa78qkSGoqU2Y
	 cQUlV4AqF+PF8yQbKEhXGYW4pHUUCBQax93CxgCcgjDlhg9h+MXmpbYuR/J0q7UdEAsol
	 8lQO/N8aOItg37dKUslGTsRwCvRO72WG+N2+ahPOILedZFDtI06nSfmQWSRgCqY8TZ4/g
	 lE5iTiSyhVefjGS1swZbiflWQOjWOnrf1RYmIz4nrCIncEEN69GbWe6xKUe6bkkDRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm3qotyn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JYIH+iGI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4E1606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm3qotyn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JYIH+iGI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR4tA3290145
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=; b=Xm3qotyny5GOWX7R
	G1bvARDIm3FyMLKnHmGocm/B+InwlSS/kx0kijKCSU9rIWpZ1zRb3ivOgB51jh3U
	uSnASA/WXmx2FtVVPQCvkPKk7au/dfQLCPIpd7f5sm9hTIxQN3bHJF4ShYXjh8Db
	nKxOy0vrwWqbCkaVdjvh0gP3/N02pILaoz3W0MTLYKqfZGVDgHsByZ7vDNiNIBqK
	yt939SoZG4xzHS09O8eP6RrHE9IFHBsFTeTwmCoMoHyr08fNPelRoA9ayzbE8AdP
	rekoWBb/qd2kWe9u12XIXzKB5zvDzCpWNa2MTnEWHg/EN/eRaV7nlkYJq0ikG6a6
	rmItfg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhf7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:48:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so7264435ad.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515315; x=1798120115; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=;
        b=JYIH+iGIVD8kegoZopDfkEAamBw80m26spcCr4J1gQ3zyGRHTS3OyPofQorUrfVx6W
         JPDnl8pZLeHPRZm6rN8shKFhAYPYQugCoQQrg2RL+1iOWbLjxEiK0NBuVVsRlkQ3nzxP
         SsRg61vM0x1qoFI9IuXKWlJzTli5q+qQA4mzIfIMPcriGbUqkklIuukFvFAGStBzxLG4
         5njNwhbgmpYiMA1VDn1PIAxWd3SekWYHH2/ZRfcwUQOKylGfjmjy6EWxiDI/482iP6nP
         NrvhRDXFs0ozfDj3lGQyC4tfHMLQJ2YqJAPzdpBOV5nZ+M17vP1sIwM9rvrM82lMruhD
         jjmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515315; x=1798120115;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=;
        b=i/zOVBHyJAZ2W8v0JzI6VoHTyzDd4K+JA6V6wcElw2+oBc7B2l31I/Ore/uBUQW7O5
         gfn019RbUTyVJxEWe7wcQjutAOzlbXPK58N4GLoQLPS1FjjGhPLqzD4WpVZYlrQe87oA
         fwxFoC1PLmDq2mi3Tr5JM9IaB+r+tX7V2oDQ0jS3zKRsA+vZaA7WrU/xVHP3NE4rGC5h
         /w7KU2CRfhe+dHuY9CPRSlUIepn1YnPrml1Kfz7wLoZjWoWnTp+KpUpNjyRmmAewwX6C
         kQMwunEGHq2MSwvLVf4xu0jZnDCY1Lxcu0u1tb88bgG8bRHjJQZTOe0Y9hT4PYUqiRQs
         RJpA==
X-Gm-Message-State: AB4q+uGEcNby8oOcLW/Kzaxmw7Y+XiIQ1NrMF2dOPjKXuPHpqviFIQiE
	TbD5HSriCPQATzAsSX8BGdsVTa1BUbrEcbDAM6dlTMpcLv5Sz5RkerBIcRsD95MbJlq2qpG133D
	8BKPPqB4au/r1tqDN/bx5SEjNcOnKd5MvovnWku8/4u8aUXpuTfx39lXIHzdAFrfzQ/TZwcpZ4X
	rLK7I=
X-Gm-Gg: AZFdTZdxwVivn7uzGhnt1CzhteLk9uKdzENFL/AnKi8TJOkOBUUd+Yks3y5PJuyT+PV
	XnXUB41ZnXv6PVlZrO0uyH2PWVrcdTNfwX/OCEHZqQv63yjYyp050NDtKr0nmc8qxayKiFqyGZ5
	XAq/76C7RMeu+KYg1rZb3dJTm/+C4rA5eiW0yzNVaQ3d7qbw7mHde5VbaSl2lDzZdMtl6E3oP4T
	tqgG+H20bg7bJicG6eIDSoZMU9kdhnCKhj6eOON3AuIqC68CbabYMwXYK9cvyq5QMMFciDGzRyC
	7iJJ20idg7dqqnLBsooGG2pd4Sp+a2Ip9CQRLwEtb8Yh8qoIbue5GD2zLm1Sn9ol/jfjR9KL6az
	UtMDxiI0bNu7Gtp8HKTgUqczy3f+BALPQ0g9rU+WRG4y+eFzAzaxe6Mar1mPJoteDGQ9yDIqkdW
	EPUvjXKqMjy1NM
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr17561225ad.20.1797515315343;
        Thu, 17 Dec 2026 05:48:35 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr17560995ad.20.1797515314769;
        Thu, 17 Dec 2026 05:48:34 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm34261205ad.2.2026.12.17.05.48.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:48:34 -0800 (PST)
Message-ID: <b52ca9ca-db34-42f3-8903-5b2281b38f47@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:18:31 +0530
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
Subject: Re: [PATCH v9 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-9-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275331@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275331@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e834 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TdW5Hz8T9F494yQMZf8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXyer7rpO1DWM5
 ABlWdvKEO/5b92JGtdgBSY9alROArz6yQ1hvfaw+sQcRcPa4SduLSJWY2V/XpBN5Aof4e1Sn+AK
 l+J1qxZTeNDDaghWjj+QLVWeALWEeEY=
X-Proofpoint-ORIG-GUID: u1uUAsacbPvhy5LaHYRILzzcjVZKa_YJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1Zq4U2+fMy1H
 xnBmsz8LdTLzJeQ4FTwTTFASeYRICh1+2ydJnhAIKwgat2Bv0jKa8xzVcL9zHpMXQEQipJrzsY1
 1sLP2OZvyGr7+hH8QjGgXeQdLuTEa3DuXzbyCylrVLM3Yr05vrSCSB9EY22KI1NP5BW6lY9Mt0P
 +2Iga6fF0tu4ZGquflBnfPZuTxi4Ppxknn/byBIgcg1X4nAo4M1km0qx09uqudym2x10jLj7YXx
 AJX9hSRvGbI/MNl1FI7m2TTv8hCg/Nou8vCp7UWo6/YdrjwrbdGjNizerJJSyAlk6fjrveY4gPx
 C8TSzLKt86dIHjj54iU+KugSCm6oXHdnBJM55BbO4qZs0tIj27gg4Za+YrLVBIixLsmRSIeQi0k
 702d7qJlOu3GlphC5grbwKtzvYVFok59Um4oQyPGXGrj++hJH1giH0jmmKhQdRrPxtTM9FqiMmS
 mMg8RUCoLijAbzpDDGg==
X-Proofpoint-GUID: u1uUAsacbPvhy5LaHYRILzzcjVZKa_YJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054


On 12/17/2026 6:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] phy: qcom-qmp-combo: ignored -EINVAL in
>    qmp_combo_dp_power_on() wedges DP PHY
> - [Low] phy: qcom-qmp-combo: redundant EMP_POST1_LVL write in
>    qmp_v8_configure_dp_tx()
> - [Low] phy: qcom-qmp-combo: duplicate swing lookup in
>    qmp_v8_dp_drv_lvl()
> --
>
> commit 79c72a79058819245e29b2a1499dfbf261eecbbe
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
>
> This commit adds per-link-rate auxless setup/silence and LFPS period
> settings for Glymur DP, introduces qmp_v8_dp_drv_lvl() to look up and
> validate LN0/LN1 drive levels from the swing table, and adds a
> qmp_v8_configure_dp_tx() callback to update those drive levels during link
> training.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index f7473765f0163..f00ef2db23703 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -3926,23 +3927,84 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
>>   	qmp_combo_configure_dp_swing(qmp);
>>   }
>>   
>> +static int qmp_v8_dp_drv_lvl(struct qmp_combo *qmp, u8 *lvl)
>> +{
>> +	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
>> +	const struct qmp_phy_cfg *cfg = qmp->cfg;
>> +	unsigned int v_level = 0, p_level = 0;
>> +	u8 ln_drv_lvl;
>> +	int i;
>> +
>> +	for (i = 0; i < dp_opts->lanes; i++) {
>> +		v_level = max(v_level, dp_opts->voltage[i]);
>> +		p_level = max(p_level, dp_opts->pre[i]);
>> +	}
>> +
>> +	if (dp_opts->link_rate <= 2700)
>> +		ln_drv_lvl = (*cfg->swing_hbr_rbr)[v_level][p_level];
>> +	else
>> +		ln_drv_lvl = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
>> +
>> +	if (ln_drv_lvl == 0xFF)
>> +		return -EINVAL;
>> +
>> +	*lvl = ln_drv_lvl & DP_PHY_TXn_TX_DRV_LVL_MASK;
>> +	return 0;
>> +}
> [Severity: Low]
> Could this share the swing-table lookup with qmp_combo_configure_dp_swing()?
>
> qmp_v8_dp_drv_lvl() repeats the lane-max loop and link_rate <= 2700 table
> selection from qmp_combo_configure_dp_swing() with a slightly different
> 0xFF sentinel check, and qmp_v8_configure_dp_tx() ends up running both
> back-to-back.  A small shared helper to resolve and validate the swing and
> pre-emphasis entries would avoid the duplication and keep the sentinel
> checks consistent.
The two functions serve different hardware blocks — coupling them into a 
shared helper would obscure that distinction.
>> +
>> +static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
>> +{
>> +	const struct qmp_phy_cfg *cfg = qmp->cfg;
>> +	u8 ln_drv_lvl;
>> +
>> +	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
>> +		return;
>> +
>> +	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
>> +	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
>> +
>> +	qmp_combo_configure_dp_swing(qmp);
>> +
>> +	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
>> +	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
>> +}
> [Severity: Low]
> Are the two 0x2b writes to QPHY_TX_TX_EMP_POST1_LVL needed here?
>
> Because qmp_v8_dp_drv_lvl() has already verified that the swing table entry
> is not 0xFF, qmp_combo_configure_dp_swing() will never take its early
> -EINVAL return and immediately overwrites QPHY_TX_TX_EMP_POST1_LVL on both
> dp_tx and dp_tx2.  Unlike qmp_v4_configure_dp_tx(), these writes cannot act
> as a fallback and produce a transient write to live TX pre-emphasis
> registers without any documented hardware requirement.
The pre-writes establish a known state before the MUX enable bits are 
set, matching the same defensive sequencing as qmp_v4_configure_dp_tx().
>> +
>>   static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
>>   {
>>   	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
>>   	unsigned long pixel_freq;
>> +	u32 auxless_setup, auxless_silence, lfps_period;
>> +	u8 ln_drv_lvl;
>> +	int ret;
>> +
>> +	ret = qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl);
>> +	if (ret)
>> +		return ret;
> [Severity: Medium]
> Can returning -EINVAL here wedge DP mainlink bringup when qmp->dp_opts
> contains an invalid voltage/pre-emphasis pair?
>
> qmp_combo_dp_configure() unconditionally copies dp_opts into qmp->dp_opts
> and returns 0 even when qmp_v8_configure_dp_tx() silently bails out on
> qmp_v8_dp_drv_lvl().  Later, qmp_combo_dp_power_on() ignores the -EINVAL
> returned from cfg->configure_dp_phy(qmp), sets qmp->dp_powered_on = true,
> and returns 0 without having configured the clocks or started the PLL.
>
> In the MSM DP driver, msm_dp_link_parse_vx_px() reads raw 2-bit v_level and
> p_level from sink DPCD during a DP_TEST_LINK_PHY_TEST_PATTERN request
> without clamping v_level + p_level <= 3, and msm_dp_ctrl_set_vx_px() stores
> them in ctrl->phy_opts.dp via phy_configure().  On subsequent bringup,
> msm_dp_ctrl_enable_mainlink_clocks() reuses ctrl->phy_opts without clearing
> voltage[]/pre[], calls phy_configure() and phy_power_on(), and then fails
> in msm_dp_ctrl_link_clk_enable() before link training can reset the levels,
> leaving DP bringup wedged across retries and replugs.
>
> Validating voltage[]/pre[] in qmp_combo_dp_configure() before updating
> qmp->dp_opts, and propagating errors from cfg->configure_dp_phy() in
> qmp_combo_dp_power_on(), would prevent invalid levels from stranding the
> PHY.

A compliant sink will never request an out-of-range v_level + p_level 
combination, so this is a pre-existing protocol violation scenario 
unrelated to this patch.

Thanks,

Nabige Aala

>
