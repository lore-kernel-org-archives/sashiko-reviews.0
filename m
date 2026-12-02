Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205262;
	b=Qjbma511QW25h4EgbCgig8ViWq1J42KPNQw+pAr+tB6TGSY3/FrmR18c9T1jT0vB1nfE
	 bw2U7R5AOjebgMzL1nMTT4fGdtTp8KKVyOTgBpouoqFy2lv6KX7H6XDCEbXmPK7outprm
	 pST9vWSGzzkry5bIpwlWj9eSOcL5ZYoJMTYWLdYQRnxdHvXFqLbGvmqPPrgY1vkLDcjs0
	 mNBH1kkAFc7HUtsY2htqvUaW2W8N0caDFplbLKXCDleY7guOfa75p+gw/DGey/ov/qnq/
	 GpuVMxIv7NwYPylKJzCWNyA/+zMV+WMvQ2uYODZOmScr7cn4ClfE/YFvrcDz7B/MXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=;
	b=bgF7bo60PN/9A+z7wfNkU3HCCWPA9tZQEoFiwyvucl/bAHvuCRn7Z3GnN+mkj5SoFFuZ
	 Y1iw22viFIGf4gf7Br+VUZFMGGzt0ZgvXD6nO8MBlupzRv8LjTVnNo9iH4ruXkvJU1LH7
	 vSDyiZwok+YrgnhQm2BdJiOZpvF5zWKFF1+EqNf2C2//uMQGgMxGsh0r/hTghuhHovnMg
	 G/i8KAwQ+cm+7jZDl4udx/U/Hn299Znkc1lMb2v8XxiMdPlH3T8XWykGFPOUUSZ+E4uoJ
	 67+erCD6Ehvt+UiodbQ+fQf8Yte/aYZTgjZPhTrJGyynqZO4S7rkosqdhcCBfQyfU9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7i5jGZ3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=juwV7VEV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14E5606A331
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 09:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14E5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7i5jGZ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=juwV7VEV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5iY3576222
	for <sashiko-reviews@lists.linux.dev>; Wed, 2 Dec 2026 09:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=; b=U7i5jGZ3x8QawSPa
	f3mLJbBIS6qhN7NikDokTZtykGGCkBG9mOH3RZOMCQj3cFvqcFUZ/wBWAX347xp0
	lmQqRSEFbw8UfgvPqw6F1M+nO+WguakwmTUzH4P/PQW6U2MuV7fkMS//ZAA82rlI
	pevL/SLTtQoDXpqsE5Q3de+0A/cC7lq4CTmn7OGsCAT2fPqj8pw47vCGzheWsXCk
	jIdmtWL0DfgCkwGMhaOkTGgEGHIumOBN+G0PE3s6eVVmkVs2zOuQY6/TVgOom2wy
	s6fLpgdqS568KwFJu9IcdsIhI3s98kl1U7al/pXZxFvSC9nlFdZMreSr/933UBmg
	vp6Ldw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj39ug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 09:54:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso9932308a91.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 01:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205260; x=1796810060; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=;
        b=juwV7VEV4vycf0rDx22IVWsupSEEHqgr/UPYp0oupmdUUaRBKlJdRUtHEr4Oq/z5Zq
         0M8clfYnozG/qoJBZfu7ZlW1g8AJrXbCuDzbtMfGdl55JC829DLYGNI5rvG1UZtwRand
         ptN2QsKU+T5xawLhAMhAnGnwRtbmPnHuRnNH2e4Z9W+wTm97sFdaGBSHkFkDUaoyVvP4
         zqAHa4VwT/OC6BTdfT45GU5K96T9iU1qBbXg/tqW1V6Yi4s6C90muQqGuovP8XwdlPAh
         yMioZMSh3kJXWb6m2FTQHV/xv66/kVxI3ngHi1UXPqsOP4zcpIQIHQjcyrQ5V3nqawuc
         zUQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205260; x=1796810060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=;
        b=pg/8HGrqf8VOSIXbnc6Luy5jaPzA7M6gt6ToZvMLMawttF/V/c+5I8Fw/gzLVf7Vgy
         wdXkEvF0zYGKOrjOKXDnwKNFB7t4Pkf0N7ZfDBkJ4WhNkWNS4BH8siolxKUzgWrPkQ39
         teYseWtHk8EsHUFn7HbryMpFpSlAcPoksVZJTwxXK3518ES9gm/7sALvPE4Ed3OGbH+y
         pfpeQaVPqhk3+Ky84i/0eO7712KtHmR9C/SwAdc+Ue/+8eZMR4r8/EnmEWGgXj8vCGjR
         vbXth5sXpRbVNcvMEJl1h1DqLmi5d5gnqcSvofQAbpPk5u36BKn+RiU181IyMejjoQLN
         xhTA==
X-Gm-Message-State: APuU4Z/yPJ/ek2F5LNjBAuj7nd4oLt1eLa/1n87BtQgZ17jY/fa2DSIT
	A9Pryl5wrYxAQ8XnRi45sKfUqdYswqJ7bjvYkBwt3uWZMccByIGQaMt62QVtsz0QjtLcF11v0Pp
	dTQYQrmhjbjXoEJDA3S4g8oN6UwsJg3U5sfOCxGnZ0i1n+xz+0W7A6NbPb5+Gr8FXLXEOpvCoun
	Qjwhc=
X-Gm-Gg: AZFdTZdl825Ig628MifHlnPHkVVG/BCYPuWoGmOmj2XPkTii5UHkpcX3Wx5FtAjRLTI
	XF9VI2NZXPqLGq2xDC5vhB/J5vq8RgqZBPy3ViHLO1v8Tss6bg697+vRxXwx/2lI2GGb8OX2Wn8
	Cb1Kc4POE0qw03Uadg/w6KMYDPU68/CXGnahKM3ZNVedtAMV0OH5HBZTP8ffTxlNDBIFhIYDHRa
	l8Hx3Jo/dqu5VK2W2ThOQyFBLIQInNdWcQu5rRe96FuLs1H3rv16mXxej1D9eS7lwtx70wTOYe2
	22c0b9hT/Y/XsmIlbd6QEvweeuHnJmwv/RFxf7KGFbXZXbC2U/nr71acDx28DhXpXsU3DObSLC/
	AsKLR0BaThszarCZOxI84FI9OV6PN+BL73vNdAIbPxmi2RKRH+ELqEy0oXjtF3QjbbI2v3jG1yj
	6M
X-Received: by 2002:a17:90b:5407:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b41cb3e5e0mr33237115a91.59.1796205260226;
        Wed, 02 Dec 2026 01:54:20 -0800 (PST)
X-Received: by 2002:a17:90b:5407:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b41cb3e5e0mr33237096a91.59.1796205259694;
        Wed, 02 Dec 2026 01:54:19 -0800 (PST)
Received: from [10.218.21.218] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fc28asm30978799a91.1.2026.12.02.01.54.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:54:19 -0800 (PST)
Message-ID: <da034018-57f7-439d-ba5a-9ee352a7a962@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:24:16 +0530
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
Subject: Re: [PATCH] soundwire: qcom: re-arm the controller interrupt after
 gating the clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261128-sdw-qcom-irq-v1-1-d053ac530faa@oss.qualcomm.com>
 <sashiko-outbox-238531@kernel.org>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-238531@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0feacc cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HexjhIYQqAW9S7oNM-sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: nCst50lSfD2e4nAXTObzg1vqSb4Ms57B
X-Proofpoint-ORIG-GUID: nCst50lSfD2e4nAXTObzg1vqSb4Ms57B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/It5+sXx8yKi
 IsQpnfd2dwleKlZB9DBPLPg+4wJIVoDD2ad0rPvxotTYUf5GAIgyRcInq4Vvl1JFv/5woKm6lpu
 KXfT4kjDNOURPEra3+jnbZxb7g0+6Kc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6XtD4wkZNRDq
 WouysunT2Qy/sf+NUJHRs/Mo8/6edNjE+fedXcYLX1ZAZKpp3pZdWw3ZIP6Wuk2teGx5n8o70C+
 f9XSVEL+SzI2+Sp3Z2CqZqy6JCxjXGoCORK8QdzJrWsbGd1pV/tbpJJwRrf3LK1qtGExAo/Wory
 //eGDk4BzjZZAWEJNyhLRgO9HuJqUuwxPNelPGYyVPNHn1CTJMtIWnEXhNc6gtyebCMIXbZy37O
 MXC2B0QB+d3h6c7DY5IOyUx5uHhroHGNY4E53fg8aXBRfqiixTls+QNkAu/UMukkNUX/I8EHu8R
 f7LdB39EoIg+3zb3TQZ422NtP2FLLmc3IziwDpG2kqAVCVskQV9LJD3Dl7QGuQPpiusUrDBtAYL
 OlDU5QNdkLgnWRWxIvmIRZF9eYWaHq36i+0lwSKLjs88NUdOvIB684EHznRNLNmuztJHr7qiWlV
 fbjrUAorPqyKgaAe6ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1011 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039



On 28-11-2026 13:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] soundwire: qcom: pending CLK_STOP_FINISHED_V2 replay in
>    swrm_runtime_suspend()
> --
> 
> commit 650a30f5b562334bca4f136e5ca1ea065589e930
> Author: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> 
> soundwire: qcom: re-arm the controller interrupt after gating the clock
> 
> This commit re-enables the SoundWire controller IRQ at the end of
> swrm_runtime_suspend() after gating hclk and removes the corresponding
> enable_irq() from swrm_runtime_resume() so that peripheral alerts can
> wake the controller while the clock is stopped.
> 
>> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
>> index a4cb62897192e..05ef7bb2c5f7f 100644
>> --- a/drivers/soundwire/qcom.c
>> +++ b/drivers/soundwire/qcom.c
> [ ... ]
>> @@ -1893,6 +1892,8 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
>>   
>>   	usleep_range(300, 305);
>>   
>> +	enable_irq(ctrl->irq);
>> +
>>   	if (ctrl->wake_irq > 0) {
>>   		if (irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
>>   			enable_irq(ctrl->wake_irq);
> 
> [Severity: High]
> Can calling enable_irq(ctrl->irq) here replay a pending
> SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 interrupt and pulse ctrl->hclk
> while the bus is in Clock Stop Mode 0?
> 
> swrm_runtime_suspend() only masks SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET
> in SWRM_REG_INTERRUPT_CPU_EN, leaving
> SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 enabled, and ctrl->irq is
> requested with IRQF_TRIGGER_RISING.  When sdw_bus_clk_stop() broadcasts
> ClockStopNow, SWRM_INTERRUPT_STATUS_SPECIAL_CMD_ID_FINISHED wakes
> qcom_swrm_irq_handler() and completes ctrl->broadcast, while
> CLK_STOP_FINISHED_V2 can assert at the frame boundary after
> disable_irq(ctrl->irq) and before clk_disable_unprepare(ctrl->hclk)
> finishes gating the clock:
> 
> CPU0                              CPU1
> swrm_runtime_suspend()            qcom_swrm_irq_handler()
>    sdw_bus_clk_stop()
>                                      complete(&ctrl->broadcast)
>                                      ...
>    disable_irq(ctrl->irq)
>                                    <hardirq: CLK_STOP_FINISHED_V2>
>                                      handle_fasteoi_irq()
>                                        /* sets IRQS_PENDING, masks line */
>    clk_disable_unprepare(ctrl->hclk)
>    usleep_range(300, 305)
>    enable_irq(ctrl->irq)
>      check_irq_resend()
>                                    qcom_swrm_irq_handler()
>                                      clk_prepare_enable(ctrl->hclk)
>                                      /* CLK_STOP_FINISHED_V2 is a no-op */
>                                      clk_disable_unprepare(ctrl->hclk)
>                                        <-- pulses bus clock while stopped
> 
> Because SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 is a no-op in
> qcom_swrm_irq_handler() and does not resume the controller, the replayed
> handler toggles ctrl->hclk on and off without a clock-stop exit or entry
> sequence.  On platforms such as x1e80100 and glymur where hclk is the
> SoundWire bus clock itself, pulsing the clock while peripherals are in
> clock stop corrupts peripheral state and causes subsequent clock-stop
> exit failures (bus clash, parity errors, AUTO_ENUM_FAILED).
> 
> Masking SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 alongside
> SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET in SWRM_REG_INTERRUPT_CPU_EN
> before issuing sdw_bus_clk_stop() (or leaving only SLAVE_PEND_IRQ
> enabled during clock stop) would prevent CLK_STOP_FINISHED_V2 from being
> latched while ctrl->irq is disabled.
> 

Thanks for the review. The resend path itself is valid, but it still 
requires an interrupt to remain pending across the disable_irq() / 
enable_irq() window.

I don't see CLK_STOP_FINISHED_V2 as that interrupt. Nothing in the 
driver requests a controller clock stop. The only clock-control writes 
are SWRM_MCP_BUS_CLK_START and SWRM_V2_0_CLK_CTRL_CLK_START, and every 
call site writes them to start the clock, so I don't see where a 
CLK_STOP_FINISHED_V2 completion would be generated.

The one interrupt the clock-stop flow does raise, 
SPECIAL_CMD_ID_FINISHED, is already serviced and cleared before 
disable_irq() is reached, since sdw_bus_clk_stop() waits for that 
completion before continuing.

This also matches what I observed in testing and debug logs. Across six 
clock-stop transitions on three controllers, I only saw 
SPECIAL_CMD_ID_FINISHED immediately before clock gating and did not 
observe any CLK_STOP_FINISHED_V2 occurrences. Based on that, I don't see 
a pending interrupt source that would trigger the replay sequence described.

