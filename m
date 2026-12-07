Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632808;
	b=RKKN5592u2tZCc8F70qcKPw7loPQT8SciIPcHqBo/o8/ULzTQdnSJ+yjh61FfxWRFmWA
	 i4sqJcvk4+gu+WwPB7qqCApyrjRsi9MtIW6cwy60V8Ad75Az8nUnsiaqTuUPlmt7igL0r
	 Els3eEJf87Io8eOyJIe8g2jTKd1cXSHR2hJZIcYfTCdPvZ1+4waQ40YyMzYEhwVlf+ItK
	 lSBqRpWRpgajP6z23842xPI4JiulNF+QYFZ3jkS/KlHnFY1xwgNonOWWrCGY2hwHWyxmt
	 pHp2TAPXK1dPW+fobBnckbm4r6ZRsfNQ0QNqATJLIYqN3amahIfR5AL3IwtBr4nToIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
	b=IvJzA5Iz+NjZ6ufVQWrk4Xj4PjeF9PdbD1R85FfnUDSLBkeDmRxhGebZSG0iteGzLCvq
	 0dfQ8nh1vCSXa5CKlslWlnMr+/OShm46i12jBiu2VF1ARuBK5t3BWPIiPEAxIFS/6zmqg
	 32zYB+RZe+lEq3qY1UyYXqcuvWKMzIYef60mPgXWXeUft+S3pkV71bcUMWsmH/F3HqGkc
	 p65c8DGAp9V/NdKmEDjBWpyiGPP9NVJUin3t9MnM7MhzhQyUSSka19WW0TjhwLemqnpd6
	 jXgdvR0Feakihx2kGHZp4ibBRG9/MXJuoDZlw2MUpR2XGK2jRycRQbdJkOd/q4Petpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmaMErKP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJu3V3Bv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6DF606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmaMErKP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJu3V3Bv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jubx2321785
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 08:40:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=; b=mmaMErKPnGKVWRyR
	uX7tUyObi1hckd+H8gtGOMH9NrLYvKbWxkBSjNAGVLI8yyzEnOzPNFrWO8K9DJB4
	uYQkPGI3A1raWBTmI/Lhk6dwjjRxrYZWHkTJpNJpFr0xt5na9c6RgL9IiQh2Z/SU
	wXmtBggCtpj2aVYBnMJrJYUxHCEcl8+MNvZY5Wte6Pa/3piU6XB/pCEseFzKQQPC
	0ScHQw/FwkqZ5PK5KddTdxPmaa4q2XzYCH7Q17d58MtmdT/5W+qHirLvEY1ZFkTg
	wqRvcyPksAqGz9kj7+6XTOn9JIT9YCu+43pltFserYBktvch/Of81lFF8LLBU+Rv
	Lu3PYQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6j38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 08:40:06 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso673981b3a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632806; x=1797237606; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
        b=UJu3V3BvLAtJ2J9J577NAVMbt8Ooxj+WcHbQA1P8x5iFfA6MrgRi8MqFFdsCOwgvWR
         AFD5AEFfnSGWQbHpK0kyjZP+VYdPvJnJnksVax4U6iOWNBq9NaL74ZCdVzpJSBZV5Xde
         SGmh7g/hxnJI9WdNgplnE7ekdxmYzJP5bnVHQRKvuV9anLXSx1y30QnaGXgayaI7XylE
         6QlyxKy9FZMcL/xCearZOZ/QdJnatkk+yOEXoNjyczZ73cISi9ByCOK50JINL/twB/j2
         Di38B2IINgcKe6i3t//lk7/u02pI1h5ApDIILCqZSQ5+d2Lt+QPCiE0nww1lrBLG/X5J
         76lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632806; x=1797237606;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
        b=1Z103A20QWYtg/0Y6qQb5RGymKHh0HqBBXRFlYiN2Loc2qBpZtG3y3xjE/fKlOC1xd
         jtvcPdz+Ei7tCqnIwXJ/6hGnPidVXjTIg9OnZyOxNPn4OmM+yPn2t4s1VbwLiN8Ggi+N
         OnLJSTcX0WSAMQDVCuS+ncFr5QZjfVyVyMR4MvW6mCiKKIy2xdiKmeMH+WKHjFuLHtu+
         zhl2/1qmgmGDX2HaWRmjPCHnOaSBL1biFuZnUDOz+gplC7fpOJZ90a8UIgBm4fFWyMx8
         GvMrN98GUW/GaJgkhNDmxbV/A/bXV2AzxsxzgtJN7ADubzzQy82bYNPLO5Dx2ptZvWtr
         YwAw==
X-Gm-Message-State: APuU4Z86FtEf49Ydv30rx3rbQVOhxUHKYmWvwM+iffvf7cvcnf1NVWFL
	hsHbl8mFsoFd4ZRuI3zwgU/AEFj81badGh51+9OGLLMjCow9bMZpTw1yHtDePSpmUmwhj7DCeDP
	BaTXb0LFtyyt4w9bhHW7kPGLao6scu+j9LF7Q3fwNn0mMdhSiIpVcoJMOJjPJRqhypjqZsH45kH
	NR+Gk=
X-Gm-Gg: AZFdTZcL7HzoNLsAwhKu9DodWVWy3ZKpxbowrdPF5Bm1my5A0il3qg5xLIV1uOsL2nA
	KkIaE1QR1fL4NIESb1R1oZyaHVHNBc0yWTy1WGVR95LxTq7EjITeSRbQuc5qAI6+ur+aj5T98nI
	PbieZHVWMrFKnBAdZyn8X5aNLqY8maOlpfjeM7uCQhKOv3G/Q6feAJuzsuIlJMT+quQXCMBE3Cm
	MFf5TqFyb4FWTIB7aa//PQd5usI25PzpPdIyBycUZQ0IApOXEGdWseJDqJTHCSqnZrtLNIBzO1k
	38oIZaoTfKyairMGUFe4RKexmubFWUmtFhza8vx+ft8+wNSFEP82CCAuJgbXtbIGSoTMM7PwSDI
	bbSv7f6ppsPCKD2foqxPOTfc0Wlfavt+LXEvXN/lJiZy5UQLfWssZ86C5YEJGZv43tLsW5nS+7+
	lcVOnt38SK6eSQAXGvET9/LROmbObCxLRhOg==
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr7752602b3a.48.1796632806256;
        Mon, 07 Dec 2026 00:40:06 -0800 (PST)
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr7752573b3a.48.1796632805701;
        Mon, 07 Dec 2026 00:40:05 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1c8744120sm1169647b3a.28.2026.12.07.00.40.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:40:05 -0800 (PST)
Message-ID: <aac4cd33-3cb7-499f-bf50-1f2f989d48db@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:40:00 +0100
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
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253352@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253352@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX7K9inIHZK7du
 oS5tAHH/ViAS96ot65Bl3ubxstTT1URiLZKXZ6nQCoIMhwyVVC01qGgJGQOLkZ6/aix1IHGvLSL
 dma1P5caG98yzXpBTBs8VyTXncwwCkl89c5fCHMEOooN2AN8vU13HUj5wRK6IvkITW9Phe+XQU5
 ziRs0qia0D/m+zsS9LIuCWkpHoIC0VSa9uryFAROldGRSFgOREToJ40zLHlw6JT5zudPflfLc3p
 WQ0ESelK9ArmyU1RjSC4Sq0TEuAIf6sX/WoPqTg+3AAfJqY48jrSdkjCPTYAMZaTBViERCFjWAX
 TbvOKQpzvnnNxfDqduTKU48/5jaKXrG5o+X+o8Y+9RaqgWXnNEEa6Ma8Y7iHVPNVa4B8Te4XA9V
 BK1/VeNFRfhiM7rm2xqHI/pIEakqi1zMFdQN2vVzp8Toe4OOcExk2I05d+O6WS2DVR+jpZVDtGS
 +3pLmXCvWf7n62NHdjg==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1670e6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bdjvBMNitCbdsxW9qTIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXyR4dhvxSs/cs
 eGWUmV/VOmq71Y0y5Mh26F2Ax0JfJa+yKRQTWU2Z670Cisu0dRPJEp324XAote3xlY961K7MI5x
 5Mkxn3na5eKiGesE38Lms0qNvAagyvg=
X-Proofpoint-ORIG-GUID: HvQ76FjBuPvlwEQiC103b3thbsaywCU2
X-Proofpoint-GUID: HvQ76FjBuPvlwEQiC103b3thbsaywCU2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070024

On 07/12/2026 06:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: unbalanced clk and PHY deinit in
>   atomic_post_disable()
> - [Medium] drm/msm/hdmi: incomplete audio teardown and power_off() order
>   on clk error
> - [Medium] drm/msm/hdmi: err_clk_prepare skips audio cleanup and
>   busy-waits 20ms
> - [Medium] drm/msm/hdmi: unlocked PHY/clk setup and error path race with
>   HPD
> --
> 
> commit 86892c34f188ad6af13ebd5d7874064d19bec8f3
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Split PHY init from power up
> 
> This commit separates runtime PM power-on from extp_clk preparation in
> the MSM HDMI bridge driver and adds init/deinit callbacks to struct
> hdmi_phy_cfg so PHY initialization can run before configuring pixel
> clocks.
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 49587927e8a56..760d4721b2015 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
> 
>> @@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
>>  
>>  	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
>>  
>> -	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>> +	msm_hdmi_phy_init(phy, hdmi->pixclock);
>> +	/*
>> +	 * Re-parent clocks and set rates once phy is properly initialized.
>> +	 * OTOH, TX DATA on the phy should not be enabled before clocks are
>> +	 * configured.
>> +	 */
>> +	if (msm_hdmi_clk_prepare(bridge))
>> +		goto err_clk_prepare;
> 
> [Severity: Medium]
> Can msm_hdmi_phy_init() and msm_hdmi_clk_prepare() race with
> msm_hdmi_hpd_enable() now that they run outside hdmi->state_mutex?
> 
> Previously, clk_set_rate() and clk_prepare_enable() on hdmi->extp_clk
> ran inside msm_hdmi_power_on() under hdmi->state_mutex.  In a
> nonblocking atomic modeset commit, msm_hdmi_bridge_atomic_pre_enable()
> executes in commit_work without modeset locks, while
> drm_helper_probe_single_connector_modes() -> msm_hdmi_hpd_enable() can
> run concurrently:

Well, same was before - powerup() was called outside of lock, after
turning on the clocks, thus the exact same scenario could happen.

Logic is, I presume, that HPD should not come before power up. Same
here. No changes. I will re-order the code to match old style...

> 
> CPU0                                    CPU1
> msm_hdmi_bridge_atomic_pre_enable()
>   mutex_lock(&hdmi->state_mutex)
>   hdmi->power_on = true
>   mutex_unlock(&hdmi->state_mutex)
>   msm_hdmi_phy_init(phy, ...)
>                                         msm_hdmi_hpd_enable()
>                                           mutex_lock(&hdmi->state_mutex)
>   msm_hdmi_clk_prepare(bridge)
>                                           msm_hdmi_phy_reset(hdmi)
>                                             <-- PHY/PLL reset mid-setup
> 
> Because msm_hdmi_hpd_enable() asserts the PHY and PLL software reset for
> 100 ms, this can corrupt PHY/PLL configuration during bring-up.
> 
> Similarly, if msm_hdmi_hpd_disable() runs in this unlocked window before
> msm_hdmi_clk_prepare() fails, it observes hdmi->power_on == true and
> leaves REG_HDMI_CTRL enabled; err_clk_prepare then clears hdmi->power_on
> and drops runtime PM without calling msm_hdmi_set_mode(hdmi,
> hdmi->hpd_enabled), leaving REG_HDMI_CTRL enabled.
> 
>> +	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>>  	msm_hdmi_set_mode(hdmi, true);
>>  
>>  	if (hdmi->hdcp_ctrl)
>>  		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
>> +
>> +	return;
>> +
>> +err_clk_prepare:
>> +	msm_hdmi_phy_deinit(phy);
>> +	mutex_lock(&hdmi->state_mutex);
>> +
>> +	if (hdmi->power_on) {
>> +		power_off(bridge);
>> +		hdmi->power_on = false;
>> +		msm_hdmi_phy_resource_disable(phy);
>> +	}
>> +	mutex_unlock(&hdmi->state_mutex);
>>  }
> 
> [Severity: Medium]
> Does err_clk_prepare leave HDMI audio enabled and call power_off()
> before clearing hdmi->power_on?
> 
> msm_hdmi_audio_update(hdmi) was already called earlier while
> hdmi->power_on was true, enabling the audio engine and audio FIFO
> interrupts.  Clearing hdmi->power_on = false here without calling
> msm_hdmi_audio_update(hdmi) also causes the subsequent
> msm_hdmi_bridge_atomic_post_disable() to skip audio teardown.
> 
> Calling power_off(bridge) before setting hdmi->power_on = false also
> leaves hdmi->power_on true while runtime PM is dropped, letting
> concurrent ALSA callbacks access powered-off registers.  Clearing
> hdmi->power_on and calling msm_hdmi_audio_update(hdmi) before
> power_off(bridge) would match msm_hdmi_bridge_atomic_post_disable()
> after 0499f0576e44 ("drm/msm/hdmi_bridge: Correct poweroff/audio cleanup
> order in post_disable").
> 
> [Severity: Medium]
> Is calling power_off(bridge) here necessary when neither
> msm_hdmi_phy_powerup() nor msm_hdmi_set_mode(hdmi, true) has run?
> 
> power_off() executes a 20 ms mdelay(16 + 4) busy-wait intended to wait
> for a final vblank before calling pm_runtime_put().  Before this patch,
> an extp_clk enable failure called pm_runtime_put() directly without
> busy-waiting under hdmi->state_mutex or enabling HDMI audio.

ack

> 
> [ ... ]
> 
>> @@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
>>  	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
>>  
>>  	msm_hdmi_phy_powerdown(phy);
>> +	msm_hdmi_clk_unprepare(bridge);
>> +	msm_hdmi_phy_deinit(phy);
>>  
>>  	if (hdmi->power_on) {
>>  		hdmi->power_on = false;
> 
> [Severity: Medium]
> Can msm_hdmi_clk_unprepare() and msm_hdmi_phy_deinit() run unbalanced
> here when msm_hdmi_bridge_atomic_pre_enable() failed earlier?
> 
> Since atomic_pre_enable returns void, DRM core still calls
> msm_hdmi_bridge_atomic_post_disable() on teardown even if
> msm_hdmi_bridge_atomic_pre_enable() aborted in
> msm_hdmi_phy_resource_enable(), msm_hdmi_power_on(), or
> msm_hdmi_clk_prepare().  In those cases hdmi->power_on is false,
> hdmi->extp_clk was never enabled, and PHY resources are already disabled
> (with err_clk_prepare having already called msm_hdmi_phy_deinit()).
> 
> Running these calls outside if (hdmi->power_on) underflows
> hdmi->extp_clk with clk_disable_unprepare() warnings and invokes
> msm_hdmi_phy_deinit() on an unpowered PHY.  Moving
> msm_hdmi_phy_powerdown(), msm_hdmi_clk_unprepare(), and
> msm_hdmi_phy_deinit() inside if (hdmi->power_on) would keep teardown
> balanced.

pre-existing issue, actually

> 


Best regards,
Krzysztof
