Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910918;
	b=FMC2PWQzr0ztiH1EdoKvneLyQVOuUVCgHfEnZbnHI5IKv70mUsWPC+yIB//59bmBPhuX
	 /Jamhcfo2HROVQ0j2gm1utdD+u54cDI0USD+N0wdldT03zHyCzwXm3BbqxIyA14HugXkz
	 YRV+VmXy2NZD3vxQ0/1xy9nheC2UBpku30E+ebYha6nnqqJJBtdn/L09y1R04kkjwdo7I
	 GVTQvU8eNSMXjMI8LqRlgLA3zhhrxRM2Z5iKBjEPhr7QfbLMZdHUoK4DBjKRUvhFUje2b
	 Mj67NHpPlG7JLviiUXhQ4LeJnt9BixNesLDmx+jcoE30zD3MnoPYyDpqmoN9xbwG2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e0RGQ8Eei12ncDkhUS79jDtzdZUr0xB6fsUuJXWE3vI=;
	b=yhNiWt82sK+ViUUDMsqI6GWz9xfHW6g48hGtyFAJFJgmXU/Yde/gPB14ju5aY+jt6jXf
	 rra+YX5ownwfEVSVsI+7ub0Ev7kdtI4ejwNAZZhknhzM3lrJbs2plx+vI+i+c3hJVkWpI
	 GK9V+UT22jOm5gArfJhLMKD0cGxStdNtUgytMQdJY1Z0DMFkAj+xD2RohdWTa5HLdlnLw
	 LjT7QJvAwCkdeLe3JLw03L5CXvPSvqKsnkB1jbL2KDxcu2++WvDYlnx0812o8U8Ptb2UO
	 lwNWXiCKmKUos9ptN1N6DOqS5vBwr5GHlpxuMY1DrNGfFSkYt429/3SirDrQEY0RkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZV8twIGz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNPcIDAG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30DF606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZV8twIGz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNPcIDAG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJIdP2667661
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e0RGQ8Eei12ncDkhUS79jDtzdZUr0xB6fsUuJXWE3vI=; b=ZV8twIGz38HLV38+
	0fpYc0Oi3ExijaIC2XMZyJ1pmTnezF0PV/+wvr2+qUt4g2sisln4QEDTe9nd1LxG
	LzydmpjY/Y4seVpt37LZqpK+OHopWLM0hpQwhA1Uvgk/0BK0UmHbVYwYmBzGLzrq
	FoMkvBvpsTAGlSx7albMD5qqPN11vB0GsIwxOPqJQKk0RoEuLELrASG1nul5HOEj
	BUmVmb6WeA+h506LUsXjg3A7FbhB7ILK1OYv2aSaE0Awp2CSC5Ac49TejGxYbpB6
	rdyZN10fCH1od1WNvBtPE7XqKW/x7wpGrCMQJbdTn/C2jb53y44IPS6AGrPiaIDk
	S6um6A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0qt4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:55:16 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2770785a91.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 05:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910916; x=1797515716; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0RGQ8Eei12ncDkhUS79jDtzdZUr0xB6fsUuJXWE3vI=;
        b=DNPcIDAG4sgJGEVWSvTnKbas782FnWaRlUWQWq+rnbafIR3ZRyFTebDPBmkNFciNG0
         oeP2c7DnbfYGjSb2JYwnV+9LuEAT3xEwAlRIFEM5Az32x1iXDRFgEjJbSmfF7xEv94xd
         /mGH82AoopdZJ+O0y7GGkeiqG1lYeCOvzDV4sClkgR/ZzTmFX1asWRk6XS12BJPU0pVc
         4Q1mxPACtzeGNVLGikuQLdTwb3pqtEWagzAMj9iLVjBMVnO12tqAFAv42WoMzpC7E8GN
         yNmXq41R7empuFlCvYs97OhQrd7I7EVfAxd1hJBZFgDwMmj41ZWkuuyTZGSHW75V71hO
         GIqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910916; x=1797515716;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e0RGQ8Eei12ncDkhUS79jDtzdZUr0xB6fsUuJXWE3vI=;
        b=Mvy7OeJgiSm9YO018fjczZmbzjJsfc7qlFN3DVAbxhX1w4Bkd/tTZylTrfMSFqHmsI
         G4TTPeWKpEFWPtDexjfoMSpu16sdApLazsPXygMUWhAP0mqu3kHyI2hIh9tf+OHZqgjG
         bSFLzL8CBkHv/B8tDAYdZkC5W35PVINHFLYzjbU13BP2cf7P2c/0RoCnBS8MDbS6UDqx
         IEtBtPUeei08VyDHwOd5Uw+NgoQlxPCSqNQ7sjAO5KsNEtQQwk9Rk+3AqfE5nXNcR2Za
         c6NpmMVN5ga67eaKr/vvXClypk+intEMYz4F9OR8EhQQn6n1hoQf7vw/4GspPOEiy4TO
         QOhQ==
X-Gm-Message-State: AB4q+uGrQyJ+2ZePovTTuSPkR/JeSCpVd2p7x2g1Q90ROjiI7m4g+bu/
	WFi073aBaJoyEi6+rjp7K58DSISCNg6OCFC8311wM2znUpYagj6C/9ncSDmvgF+/VO00KdH4xKS
	98oMUYZrPEB+JGkAMrofTF7hPDI6LVEkTy5DHs6W1JUrwmdb/Tk9sTJ9dAL6jrHoc2BWU4TT6wl
	VYRxY=
X-Gm-Gg: AZFdTZdGkZksdSwNlJIgq1Y/VHCsnLu57PZBN1v38rT9kZAWM4UjtO27ilmCieq/D9F
	Anvr5EYkAL2FwqdujR1YIK4RP72+HucENXUBBXwitWljlgNtXGDACpV8y44MzBK9JjhmqNhRAMi
	PMC39wAKTJ7khVHkVZi5nG251C7aG7dDy5RH5i5leokTeI3j4ZpjYS8G5mRGiSh3Xfu2F4Bn+go
	vH/pLXlcROkeDH91R8tqn3VqUHvjzQivG7cGlwALOrsczlmwFdAkJvpp7HDYo/MJ6aC5Aqh46yA
	9QoZlHXs5fLoPHungOkdyUN3b/UpAAvJwmIen21VQ49X/LInBHcB+i//rk1JRsw5TY7c+8ZxKgW
	mQZlMmy7+m96W12etNjvjfQ4jxVn5pAbB4RC37pjsl2WzTnGaijqgiEhIn1Zn7bw/lOCnYnW0rD
	YrIcA=
X-Received: by 2002:a17:90b:1dce:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b86f55682dmr6424160a91.60.1796910915805;
        Thu, 10 Dec 2026 05:55:15 -0800 (PST)
X-Received: by 2002:a17:90b:1dce:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b86f55682dmr6424117a91.60.1796910915040;
        Thu, 10 Dec 2026 05:55:15 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d39914bsm4255086a91.9.2026.12.10.05.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:55:14 -0800 (PST)
Date: Thu, 10 Dec 2026 19:25:10 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rtc@vger.kernel.org,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
Message-ID: <pvmsny2pn7av7tecyb4ig4dbp54vyaschoes75xr2rgaspsj3u@7i23lspdhow6>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
 <sashiko-outbox-194313@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-194313@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX92031LJqUcqQ
 pQnpRUzJgJvYrXkvlfgnfnsZdYlBPfi9Z3KUqn7Ed4CWJNMOtyIB/q85RROEFLNjKGHpi5DyF7C
 v4oTiQDY59emW+LeWZHcdBaPaDtO5NK3WDW1t6ja0e1mHG2Rg0c6wAe0WL4sBiIxs2Tiuc0Kal4
 7LLjBugnB2RQjLHrdRwx4Be1Ym9JePPyxOkfjVFSF5U6RQH5C+Y8AnoFaIItt4xrpY0ECE2faYb
 c7TkXCAv0nptfuRobYa1vLyo0hUhsRXwNEajSvm/z6R8f9iYXSAZSRKiptD3sc2lNBWC7kZiZUl
 s/u1bMJe5DLVZt8MMjAmWctlzdFPBpdEV50hZ5O4HTmOaOWeFdScGAe0EF0c6mJQ631N927OQC4
 5fe9DwuPOr9UQ+yN0ofDuoPH9BwTfDKywtqsWBQws4aWenF08COS3zvpZJUXv9qkoZ+FImC1Knm
 KP8f592WHO6AcswajXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXxMlKtonSMQmA
 Plit9NTTaE7/lPIBL1pV5uFXxTm7rjUBVlFTsJ3azs4dBPnKaTMKm5UaV0Pq7nTwnRQGw2jUcd0
 qBMWjsXuJyG1N65ObH8IDvY11Z5KIL8=
X-Proofpoint-ORIG-GUID: Ld_jsv7SqZPhvlR8RpZc2fxSLuoeNsLY
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1aaf44 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=yMhMjlubAAAA:8 a=VwQbUJbxAAAA:8 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8
 a=AoVSUlGLyKBQiAHhWGsA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: Ld_jsv7SqZPhvlR8RpZc2fxSLuoeNsLY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On Mon, Nov 02, 2026 at 11:06:18PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential issue(s) to consider:
> - [High] rtc: qcom-glink: permanent -EAGAIN wedge and races in qcom_rtc_glink_request()
> - [High] rtc: qcom-glink: UAF and ERR_PTR dereference on qcom_rtc_glink_probe() failure
> - [High] rtc: qcom-glink: u32 wrap-around in qcom_rtc_glink_get_alarm() and set_alarm()
> - [High] rtc: qcom-glink: indefinite probe deferral in qcom_rtc_glink_probe() with PDR
> - [Medium] rtc: qcom-glink: ignored status in qcom_rtc_glink_set_timer_value()
> - [Medium] rtc: qcom-glink: unbalanced device_init_wakeup() on probe error and remove
> - [Medium] rtc: qcom-glink: returning -EINVAL instead of -ETIME in qcom_rtc_glink_set_alarm()
> - [Medium] rtc: qcom-glink: premature client unregister in qcom_rtc_glink_remove()
> - [Medium] rtc: qcom-glink: wakeup race from deferring rtc_update_irq() to workqueue
> --
> 
> commit 3cad1ec82d81d9d80a30f2fc1c26ef5d59d6afbe
> Author: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> 
> rtc: qcom: rtc-glink: Add new driver to support alarms on Glymur & Hamoa boards
> 
> This commit adds the rtc-qcom-glink auxiliary driver under pmic_glink to
> support RTC time read/write operations and alarm notifications relayed by
> remote firmware on Qualcomm Glymur and Hamoa platforms.
> 
> Link: https://learn.microsoft.com/en-us/windows-hardware/drivers/bringup/acpi-defined-devices
> 
> > diff --git a/drivers/rtc/rtc-qcom-glink.c b/drivers/rtc/rtc-qcom-glink.c
> > new file mode 100644
> > index 0000000000000..b1394b08e28d2
> > --- /dev/null
> > +++ b/drivers/rtc/rtc-qcom-glink.c
> 
> [ ... ]
> 
> > +static int qcom_rtc_glink_request(struct qcom_rtc_glink *rtc_glink,
> > +				  void *data, size_t len)
> > +{
> > +	unsigned long flags;
> > +	bool timed_out = false;
> > +	int ret;
> > +
> > +	/*
> > +	 * Reinit the completion before request_pending becomes visible to
> > +	 * qcom_rtc_glink_pdr_notify(), so a concurrent SSR down-transition
> > +	 * can't complete() a stale completion that gets wiped out by
> > +	 * reinit_completion() right after.
> > +	 */
> > +	reinit_completion(&rtc_glink->ack);
> > +	rtc_glink->error = 0;
> > +	rtc_glink->resp_valid = false;
> > +
> > +	spin_lock_irqsave(&rtc_glink->state_lock, flags);
> > +	if (!rtc_glink->service_up || rtc_glink->timed_out) {
> > +		spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> > +		return !rtc_glink->service_up ? -ECONNRESET : -EAGAIN;
> > +	}
> > +	rtc_glink->request_pending = true;
> > +	spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> > +
> > +	ret = pmic_glink_send(rtc_glink->client, data, len);
> > +	if (!ret && !wait_for_completion_timeout(&rtc_glink->ack, HZ)) {
> > +		ret = -ETIMEDOUT;
> > +		timed_out = true;
> > +	}
> > +
> > +	spin_lock_irqsave(&rtc_glink->state_lock, flags);
> > +	rtc_glink->request_pending = false;
> > +	rtc_glink->timed_out |= timed_out;
> > +	spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> > +
> > +	return ret < 0 ? ret : rtc_glink->error;
> > +}
> 
> [Severity: High]
> As reported by Sashiko on v1 [1], can a timeout in qcom_rtc_glink_request()
> permanently wedge the driver into returning -EAGAIN for all subsequent RTC
> operations?
> 
> When wait_for_completion_timeout() expires, qcom_rtc_glink_request() sets
> rtc_glink->timed_out = true, and every later call to qcom_rtc_glink_request()
> immediately returns -EAGAIN while rtc_glink->timed_out remains set.
> rtc_glink->timed_out is only cleared in qcom_rtc_glink_callback() when a
> response arrives while !rtc_glink->request_pending, or in
> qcom_rtc_glink_pdr_notify() on a down-transition. If a request times out
> because the message was dropped by firmware and no late reply or SSR
> down-transition ever occurs (noting that Glymur sets pdr_available = false),
> won't rtc_glink->timed_out stay true forever?
> 
> In addition, neither qcom_rtc_glink_callback() nor qcom_rtc_glink_pdr_notify()
> clears rtc_glink->request_pending under state_lock. If the response or a PDR
> down-notification arrives on another CPU right after
> wait_for_completion_timeout() returns 0 and before qcom_rtc_glink_request()
> re-acquires state_lock:
> 
> CPU0                                  CPU1
> qcom_rtc_glink_request()
>   wait_for_completion_timeout() -> 0
>   timed_out = true;
>                                       qcom_rtc_glink_callback()
>                                         spin_lock_irqsave(&state_lock)
>                                         pending = rtc_glink->request_pending;
>                                         /* pending is true, consumes reply */
>                                         spin_unlock_irqrestore(&state_lock)
>   spin_lock_irqsave(&state_lock)
>   rtc_glink->request_pending = false;
>   rtc_glink->timed_out |= timed_out;
>   spin_unlock_irqrestore(&state_lock)
> 
> Because CPU1 already consumed the response while request_pending was still
> true, no further response will arrive to clear rtc_glink->timed_out. The same
> happens if qcom_rtc_glink_pdr_notify() runs with !up in that window and clears
> rtc_glink->timed_out before CPU0 sets rtc_glink->timed_out |= true.
> 
> Also, in the early exit path of qcom_rtc_glink_request():
> 
> 	if (!rtc_glink->service_up || rtc_glink->timed_out) {
> 		spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> 		return !rtc_glink->service_up ? -ECONNRESET : -EAGAIN;
> 	}
> 
> rtc_glink->service_up is re-read after dropping state_lock. If service_up was
> false under the lock and qcom_rtc_glink_pdr_notify() sets service_up = true
> before the return expression is evaluated, qcom_rtc_glink_request() returns
> -EAGAIN instead of -ECONNRESET, causing qcom_rtc_glink_probe() to fail with
> -ENODEV instead of -EPROBE_DEFER.

ACK. Will clear timed_out after a bounded cooldown instead of latching it
forever, and will drop the lock-free re-read of service_up.

> 
> > +
> > +static int qcom_rtc_glink_set_timer_value(struct qcom_rtc_glink *rtc_glink,
> > +					  u32 timer_id, u32 timer_value)
> > +{
> > +	struct qcom_rtc_glink_set_timer_req msg = {
> > +		.hdr.owner = cpu_to_le32(PMIC_GLINK_OWNER_RTC),
> > +		.hdr.type = cpu_to_le32(PMIC_GLINK_REQ_RESP),
> > +		.hdr.opcode = cpu_to_le32(RTC_GLINK_SET_TIMER_VALUE),
> > +		.timer_id = cpu_to_le32(timer_id),
> > +		.timer_value = cpu_to_le32(timer_value),
> > +	};
> > +
> > +	dev_dbg(rtc_glink->dev,
> > +		"TX opcode=0x%x timer_id=%u timer_value=%u\n",
> > +		RTC_GLINK_SET_TIMER_VALUE, timer_id, timer_value);
> > +	return qcom_rtc_glink_request(rtc_glink, &msg, sizeof(msg));
> > +}
> 
> [Severity: Medium]
> Does qcom_rtc_glink_set_timer_value() ignore firmware failure statuses
> returned in struct qcom_rtc_glink_timer_resp?
> 
> The comment above struct qcom_rtc_glink_timer_resp notes that for
> RTC_GLINK_SET_TIMER_VALUE, resp->value holds the pass/fail status. However, in
> qcom_rtc_glink_callback(), case RTC_GLINK_GET_TIMER_VALUE falls through to
> case RTC_GLINK_SET_TIMER_VALUE and unconditionally sets rtc_glink->error = 0:
> 
> 	case RTC_GLINK_GET_TIMER_VALUE:
> 		fallthrough;
> 	case RTC_GLINK_SET_TIMER_VALUE: {
> 		const struct qcom_rtc_glink_timer_resp *resp = data;
> 		...
> 		rtc_glink->resp_value = le32_to_cpu(resp->value);
> 		rtc_glink->resp_valid = true;
> 		rtc_glink->error = 0;
> 
> And qcom_rtc_glink_set_timer_value() returns qcom_rtc_glink_request() directly
> without inspecting rtc_glink->resp_value or verifying that the response opcode
> matched the pending request. Should RTC_GLINK_SET_TIMER_VALUE check
> le32_to_cpu(resp->value) and set rtc_glink->error = -EIO when non-zero, similar
> to RTC_GLINK_SET_REAL_TIME?

ACK. Will check resp->value on SET_TIMER_VALUE and surface -EIO on failure
instead of forcing success.

> 
> [ ... ]
> 
> > +static int qcom_rtc_glink_set_alarm(struct qcom_rtc_glink *rtc_glink,
> > +				    struct rtc_wkalrm *alarm)
> > +{
> > +	time64_t alarm_t = rtc_tm_to_time64(&alarm->time);
> > +	struct rtc_time now_tm;
> > +	time64_t now_real, secs_until_alarm;
> > +	u32 fw_current, fw_alarm;
> > +	int ret;
> > +
> > +	ret = qcom_rtc_glink_get_time(rtc_glink, &now_tm);
> > +	if (ret)
> > +		return ret;
> > +
> > +	now_real = rtc_tm_to_time64(&now_tm);
> > +	secs_until_alarm = alarm_t - now_real;
> > +	dev_dbg(rtc_glink->dev, "set_alarm: now_real=%lld alarm_t=%lld delta=%lld\n",
> > +		now_real, alarm_t, secs_until_alarm);
> > +
> > +	if (secs_until_alarm < 0)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Should qcom_rtc_glink_set_alarm() return -ETIME instead of -EINVAL when the
> alarm time has already passed?
> 
> In drivers/rtc/interface.c, __rtc_set_alarm() reads the current time, checks
> scheduled <= now, and then calls rtc->ops->set_alarm(). Because
> qcom_rtc_glink_set_alarm() performs another GLINK round-trip via
> qcom_rtc_glink_get_time(), the RTC second can tick past alarm_t during that
> IPC call.
> 
> The callers of __rtc_set_alarm() in drivers/rtc/interface.c
> (rtc_timer_enqueue(), rtc_timer_remove(), and rtc_timer_do_work()) check
> specifically for -ETIME to expire the timer immediately via rtc->irqwork.
> Returning -EINVAL causes rtc_timer_do_work() to drop the timer after retries
> without firing it, leaves the next timer unscheduled in rtc_timer_remove(),
> and fails 1-second UIE timers in rtc_timer_enqueue(). Also, if
> secs_until_alarm == 0 when alarm->enabled is true, programming fw_alarm =
> fw_current + 0 sets an alarm timestamp that expires before the remaining GLINK
> requests finish.

ACK. Will return -ETIME when the alarm time has already passed.

> 
> > +	if (secs_until_alarm > U32_MAX)
> > +		return -ERANGE;
> > +
> > +	ret = qcom_rtc_glink_get_timer_value(rtc_glink, QCOM_RTC_GLINK_TIME, &fw_current);
> > +	if (ret)
> > +		return ret;
> > +	if (fw_current == U32_MAX)
> > +		fw_current = 0;
> > +	fw_alarm = fw_current + (u32)secs_until_alarm;
> > +	dev_dbg(rtc_glink->dev, "set_alarm: fw_current=%u fw_alarm=%u\n", fw_current, fw_alarm);
> > +
> > +	ret = qcom_rtc_glink_set_alarm_en(rtc_glink, 0);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = qcom_rtc_glink_set_timer_value(rtc_glink, QCOM_RTC_GLINK_ALARM_TIME, fw_alarm);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return qcom_rtc_glink_set_alarm_en(rtc_glink, alarm->enabled);
> > +}
> > +
> > +static int qcom_rtc_glink_get_alarm(struct qcom_rtc_glink *rtc_glink,
> > +				    struct rtc_wkalrm *alarm)
> > +{
> > +	u32 fw_alarm_time, fw_current, alarm_en;
> > +	struct rtc_time now_tm;
> > +	time64_t now_real, secs_until_alarm, alarm_real;
> > +	int ret;
> > +
> > +	ret = qcom_rtc_glink_get_timer_value(rtc_glink, QCOM_RTC_GLINK_ALARM_TIME, &fw_alarm_time);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = qcom_rtc_glink_get_timer_value(rtc_glink, QCOM_RTC_GLINK_TIME, &fw_current);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = qcom_rtc_glink_get_timer_value(rtc_glink, QCOM_RTC_GLINK_ALARM_ENABLE, &alarm_en);
> > +	if (ret)
> > +		return ret;
> > +	if (fw_current == U32_MAX)
> > +		fw_current = 0;
> > +
> > +	ret = qcom_rtc_glink_get_time(rtc_glink, &now_tm);
> > +	if (ret)
> > +		return ret;
> > +
> > +	now_real = rtc_tm_to_time64(&now_tm);
> > +	secs_until_alarm = (u32)(fw_alarm_time - fw_current);
> > +	alarm_real = now_real + secs_until_alarm;
> > +	dev_dbg(rtc_glink->dev, "get_alarm: now_real=%lld fw_current=%u fw_alarm=%u delta=%lld\n",
> > +		now_real, fw_current, fw_alarm_time, secs_until_alarm);
> > +
> > +	rtc_time64_to_tm(alarm_real, &alarm->time);
> > +	alarm->enabled = !!alarm_en;
> > +	return 0;
> > +}
> 
> [Severity: High]
> What happens in qcom_rtc_glink_get_alarm() when fw_alarm_time is less than
> fw_current, such as at boot when no alarm has been programmed (fw_alarm_time
> is 0) or after an alarm has already expired?
> 
> Because secs_until_alarm is computed as:
> 
> 	secs_until_alarm = (u32)(fw_alarm_time - fw_current);
> 	alarm_real = now_real + secs_until_alarm;
> 
> any negative delta underflows in 32-bit unsigned arithmetic and wraps to a
> timestamp roughly 136 years in the future (exceeding rtc->range_max). During
> devm_rtc_register_device(), __devm_rtc_register_device() calls
> __rtc_read_alarm() and rtc_initialize_alarm(), which relies on comparing the
> alarm time against now to ignore already-expired alarms. Wrapping expired
> alarms into the future defeats that check and enqueues stale alarms into
> rtc->timerqueue.
> 
> Conversely, in qcom_rtc_glink_set_alarm(), fw_alarm = fw_current +
> (u32)secs_until_alarm can overflow 32 bits or land on the U32_MAX sentinel
> when secs_until_alarm >= U32_MAX - fw_current.
> 

ACK. Will compute secs_until_alarm as a signed 64-bit delta to avoid the
unsigned wraparound.

> > +
> > +static void qcom_rtc_glink_alarm_work(struct work_struct *work)
> > +{
> > +	struct qcom_rtc_glink *rtc_glink =
> > +		container_of(work, struct qcom_rtc_glink, alarm_work);
> > +
> > +	/*
> > +	 * The glink client is registered, and can receive an unsolicited
> > +	 * ALARM_EXPIRED, before the RTC device exists - e.g. if the board
> > +	 * booted because of a previously armed alarm.
> > +	 */
> > +	if (!rtc_glink->rtc)
> > +		return;
> > +
> > +	rtc_lock(rtc_glink->rtc);
> > +	rtc_update_irq(rtc_glink->rtc, 1, RTC_IRQF | RTC_AF);
> > +	rtc_unlock(rtc_glink->rtc);
> > +}
> > +
> > +static void qcom_rtc_glink_callback(const void *data, size_t len, void *priv)
> > +{
> > +	struct qcom_rtc_glink *rtc_glink = priv;
> > +	const struct pmic_glink_hdr *hdr = data;
> > +	unsigned long flags;
> > +	bool pending;
> > +
> > +	if (len < sizeof(*hdr))
> > +		return;
> > +
> > +	dev_dbg(rtc_glink->dev,
> > +		"RX opcode=0x%x type=0x%x owner=0x%x len=%zu\n",
> > +		le32_to_cpu(hdr->opcode), le32_to_cpu(hdr->type),
> > +		le32_to_cpu(hdr->owner), len);
> > +
> > +	if (le32_to_cpu(hdr->opcode) == RTC_GLINK_ALARM_EXPIRED) {
> > +		schedule_work(&rtc_glink->alarm_work);
> > +		return;
> > +	}
> 
> [Severity: Medium]
> Can deferring rtc_update_irq() to qcom_rtc_glink_alarm_work() race with system
> suspend when RTC_GLINK_ALARM_EXPIRED arrives during suspend entry or
> suspend-to-idle?
> 
> The GLINK RX callback runs from the IPCC interrupt handler
> (qcom_ipcc_irq_fn() -> qcom_glink_smem_intr() -> qcom_glink_native_rx() ->
> pmic_glink_rpmsg_callback() -> qcom_rtc_glink_callback()), and none of the
> underlying IPCC, GLINK, or pmic_glink layers activate a wakeup source. When
> qcom_rtc_glink_callback() only calls schedule_work(&rtc_glink->alarm_work) and
> returns from the interrupt handler, pm_stay_awake(rtc->dev.parent) inside
> rtc_update_irq() is not called until alarm_work gets scheduled and acquires
> rtc_lock(rtc_glink->rtc) (which is also held by rtc_suspend() during
> dpm_suspend()).
> 
> Since rtc_update_irq() is safe to call from hardirq context, checks
> IS_ERR_OR_NULL(rtc), calls pm_stay_awake(rtc->dev.parent) immediately, and
> schedules rtc->irqwork (which takes rtc->ops_lock itself), could
> qcom_rtc_glink_callback() call rtc_update_irq() directly instead of bouncing
> through alarm_work?
> 

ACK. Will call pm_wakeup_event() before scheduling alarm_work so suspend can't
race the deferred IRQ.

> [ ... ]
> 
> > +static int qcom_rtc_glink_probe(struct auxiliary_device *adev,
> > +				const struct auxiliary_device_id *id)
> > +{
> 
> [ ... ]
> 
> > +	pmic_glink_client_register(rtc_glink->client);
> > +
> > +	ret = qcom_rtc_glink_get_time(rtc_glink, &tm);
> > +	if (ret) {
> > +		pmic_glink_client_unregister(rtc_glink->client);
> > +		if (ret == -ECONNRESET)
> > +			return -EPROBE_DEFER;
> > +		return dev_err_probe(dev, -ENODEV,
> > +				     "RTC GLINK firmware is not available\n");
> > +	}
> 
> [Severity: High]
> On PDR-enabled platforms such as Hamoa (X1E80100), can returning -EPROBE_DEFER
> here when ret == -ECONNRESET leave the driver permanently on the deferred
> probe list?
> 
> In drivers/soc/qcom/pmic_glink.c, pmic_glink_probe() registers the rtc-glink
> auxiliary device before pdr_add_lookup() completes and before __pmic_glink is
> set, so pg->client_state is initially 0 and qcom_rtc_glink_get_time() returns
> -ECONNRESET. On Hamoa (PMIC_RTR_ADSP_APPS), pg->pdr_available is true, so
> pg->pdr_state only transitions to SERVREG_SERVICE_STATE_UP asynchronously in
> pmic_glink_pdr_callback() from a QMI worker thread. Because
> pmic_glink_pdr_callback() only notifies registered clients and does not bind a
> device, it does not trigger driver_deferred_probe_trigger(). If
> pmic_glink_pdr_callback() runs after device probing has settled, what will
> re-trigger probing of qcom_rtc_glink_probe()?
> 

ACK. Will retry get_time() from a self-rearming delayed work instead of
returning -EPROBE_DEFER.

> > + +	device_init_wakeup(dev, true);
> 
> [Severity: Medium]
> Does calling unmanaged device_init_wakeup(dev, true) here leak the wakeup
> source on probe failure or when the driver is unbound in
> qcom_rtc_glink_remove()?
> 
> Neither the error paths below nor qcom_rtc_glink_remove() call
> device_init_wakeup(dev, false). Should this use devm_device_init_wakeup(dev)
> instead?
> 

ACK. Will enable/disable wakeup symmetrically on every probe error path and in
remove().

> > + +	rtc_glink->rtc = devm_rtc_allocate_device(dev); +	if
> > (IS_ERR(rtc_glink->rtc)) { +
> > pmic_glink_client_unregister(rtc_glink->client); +		return
> > PTR_ERR(rtc_glink->rtc); +	} + +	rtc_glink->rtc->ops =
> > &qcom_rtc_glink_rtc_ops; +	rtc_glink->rtc->range_min = 0; +
> > rtc_glink->rtc->range_max = U32_MAX; + +	return
> > devm_rtc_register_device(rtc_glink->rtc); +}
> 
> [Severity: High]
> As reported by Sashiko on v1 [2], can a probe failure after
> pmic_glink_client_register() cause a use-after-free or an ERR_PTR dereference
> in qcom_rtc_glink_alarm_work()?
> 
> Once pmic_glink_client_register() has been called, qcom_rtc_glink_callback()
> can receive an unsolicited RTC_GLINK_ALARM_EXPIRED message and schedule
> rtc_glink->alarm_work:
> 
> 1. None of the error paths after pmic_glink_client_register()
>    (qcom_rtc_glink_get_time(), devm_rtc_allocate_device(), or
>    devm_rtc_register_device()) cancel rtc_glink->alarm_work before devres
>    frees rtc_glink.
> 
> 2. If devm_rtc_allocate_device() fails, rtc_glink->rtc is assigned the ERR_PTR
>    before the IS_ERR() check and before pmic_glink_client_unregister() is
>    called. Because qcom_rtc_glink_alarm_work() only checks if
>    (!rtc_glink->rtc), a concurrent work execution will pass that check and
>    dereference the ERR_PTR in rtc_lock(rtc_glink->rtc).
> 
> 3. If devm_rtc_register_device() fails, pmic_glink_client_unregister() is not
>    called at all. Because devm_pmic_glink_client_alloc() was registered before
>    devm_rtc_allocate_device(), devres releases rtc_glink->rtc before removing
>    the GLINK client, leaving rtc_glink->rtc as a non-NULL dangling pointer
>    while callbacks and alarm_work can still run.
> 

ACK. Will hold the allocated RTC device in a local pointer and only publish it
to rtc_glink->rtc once IS_ERR() has been checked.

> > + +static void qcom_rtc_glink_remove(struct auxiliary_device *adev) +{ +
> > struct qcom_rtc_glink *rtc_glink = dev_get_drvdata(&adev->dev); + +
> > pmic_glink_client_unregister(rtc_glink->client); +
> > cancel_work_sync(&rtc_glink->alarm_work); +}
> 
> [Severity: Medium]
> In qcom_rtc_glink_remove(), pmic_glink_client_unregister() is called before
> devres unregisters rtc_glink->rtc, and without clearing rtc_glink->service_up.
> 
> If an RTC operation or rtc->irqwork (scheduled by qcom_rtc_glink_alarm_work()
> via rtc_update_irq()) runs while the RTC device is still registered, won't it
> see rtc_glink->service_up == true, send a GLINK request whose response can
> never arrive, block for HZ until timeout, and cause rtc_timer_do_work() to
> bail out on -ETIMEDOUT without calling pm_relax(rtc->dev.parent)?

ACK. Will force-complete any pending request under state_lock before
unregistering the client.

> 
> [1] https://lore.kernel.org/r/20260806210934.485441F000E9@smtp.kernel.org
> [2] https://lore.kernel.org/r/20260806210934.485441F000E9@smtp.kernel.org
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com?part=2
