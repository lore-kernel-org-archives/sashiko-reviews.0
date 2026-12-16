Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430863;
	b=vo3Z6eHQydpoh3h7KlCAMry6lEkj8hUUSAbk4XreMkP+H69ocOL0Qgx5eemchxEDBT70
	 FiSfxPpT20hk+FA8x0/w6Ae6SLhcJSPJwNIpHlJWe0BUeDhx0QORoC/63nUZ1eNQmusah
	 n/F3fl6AkS2mS8rVdg9HK5oaeeVysY6pfbk+F4e0ueIwRGcUR9L68TeFaI5genE0+zqO2
	 cpZDVqUYyY9tILoZw2wwEzp+pS0pWBEc7cIEecPCSApP7MbziazHYEOGVEELWHA3O6agA
	 bjbR2xjH87lK1Ka7m7NPIvBXSnNqR9Ke4hEBLSAq5s6eDaxErYrW/+klQyFSbS6vQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
	b=3WechnlzD/v2KKwNMYxaYQJZ0/XMVjlRA0hn//A0k/G1tCTv9bT7CZ8EH3nqb1XstMwj
	 xfzJULMowtkTMpUQeFDoxkfdFxUkAvo51iQ2x4ODQeXK0dxURkmU8obALVU8Lc6YY4/YI
	 jiSBTlUcNZSfPZn19qYxU6UdNuONNC/7jv2gC4SF46vhD3m2LOc6QScVTLa5DvIzdLN8o
	 7TS2lsa40nX6fW51XxjIdg/PimfypuigFDI84BW5d6uPmt7sJbaFzEXdPrkRWkwiNNZu1
	 hdKO/JLfCPikfQB3KL6rDTU7XfqPDlFhV22fl6+FL/n2/KoKdPsqp6SwpJIA/3kwJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4HiDFY5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26728606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26728606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4HiDFY5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3NG102206
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZS5yrHVEQsOqi1+x8ysWBNKZ
	1RTdNsWwVzQIHG0UUbM=; b=OegcquEQaNTh4agdRt5bx7bgui8PBjUbnCQsqA1B
	2qVbZKxrjD8GJD7tfDusC5iFgKAFfBg6t1gfqU8sxo5iMyrpd1PyjzElWCYADNtb
	vvQSvStj17oIWuFK2T08d3XxCg1LNoZm8BjwW9WPRqXDkwssQRuLa2i5T1q9T5wv
	j9h4hUqrwZiG6Dv/yUpM3jyoDWsvXmBTl9PwRHBMwMu/9vM3bLtWQr2KQRxw/whE
	9fkXcmzsbhvt4Xkg5HIE4OGV8RGOzUQLb+Rx/WWAPmigCnR6kgHFcDOPEYc2eaDR
	QrL6dyruatiVQFTT3o5oGGxnSMTa+WS7TbGvK5Nbd809wQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrsca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:21:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55effa881b1so28464641cf.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430861; x=1798035661; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=B4HiDFY5W43JUuD6jv8/19wJj5mHMyOwH5OJK26ILKyLQQXINN9sBKz0cR9qA2p4MR
         R1H71zR+p+OULAzeAabCpMm2f4bFDGnSklDel5WynKzNHEjZnDcLw+KeftFWuIZVaCrg
         S8EPJPe77t66VERWb/TdKbVojo26zf/hACe9BWiz4xPKNazQuX0QeHgLG+iMNLITO5ko
         5Ci7ziEpahFn316KcvVQOWPyyTCpyy51sWOP9Wo95HnCCMUhv0uOdIkcNdfXBOznRmCv
         LnvgWSfme5nVysVUct5a8f9WX17wpXpd/uX8yzpadQT07+6JWFHGJtjm+c86iDyLru8h
         hghQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430861; x=1798035661;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=nQr/OYiqFq+ATqyghhz3K6d5BrKPnT4czNaMaK06tmLwptB2E0cqKva5+l9Kvjzlpc
         jD1L7VN1kZFM+X4cA/V4eladoGYvtKngqWTAgUOFPBMGoiMgp/8WJRyfPdCp+0BtPBVE
         qraezdI7p6dpB7mwx9C4W3N9qIC/YoHOryl38iOhhD1lueDqqpcbiRbSXIJ7A2cMABwe
         0sZWOy9EG08O5PLGNHcIZ0NpDRCtXCfrV1x8yDiNjtqOl9xnqfNQuu4Q7CJcPwsaHPcM
         90t2Y7yOoDblMVDI5M5Fbx6jx3M7nh+g32Rp4zXtJNXTlSeViogBfjKvxl/Yzr2qwSJl
         ockA==
X-Forwarded-Encrypted: i=1; AL+hErFj0Rqwc8c7TDCyOMLi2bj2ysnkI6FjiULTHbaSdtArnksXof6+9LNNISRtXYqTCPRsyDk2wjvAk8MPFLdT/DM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFd12/1Wp0KXDH/8NTAlHdJ/m3ZR2/YVZMnz+O8VRsHddBA+q51
	L0+9hJmPc0daOb6TFyMPB5k7RjKSNTgtK2FUxJKRadK2X2rGJfuNmrF2bjAaKowQMZiHBmgBWiy
	qiko/sp7qYDGJpFAD20IcEWY+7mZXdT5/Sqmcpt/pVAN+eO4kBEQ4nbsbSzWsZUxz+0kfq2M=
X-Gm-Gg: AZFdTZcCGT2vJUaxILuffNYpEiTuiwmjBgGN7dCHlJA99rrq94FiwT+dspFOF4+/9l5
	UnBiQ1TD67jgG4IU8ZcK+y6+2xhjwxgOv6X03SwkWrgP2/g0Ywq7Rl5x2RYswQ5xPoUWgKS8tYr
	MlckQljLnGmm9+QXAj1JR3aovvpwfO/0A5Wq+vN+MgSXDIBiwiZPvZQi09DYHVUWG24zI7Okje5
	RgcqP4jip335yOdSp4/2V81x58dJlp1g1RAGz4kWKxXI0OthOPWuUfWGMYw7Gw1QJDCLSdriePF
	bWOpxlbXcE6oSioFMnpxJqqqY+dv0WQ+KLfB/rvYK4nWWjwUv7Mr6laB+ek4jRqB5yCC0ORi7Wq
	MOAwVggxX2mZQg7sngdp0ZOjk/LBwSQAxl5OmfsR28sOGCvr8bCt5tn9ivHQNT5jIaRBtTzXN+G
	XDXrgHFKZXMfKyxDVU6TJvzMrrmb9erfZSSREWkcFgFN+6ah/GXvHuFO6J5SfXqfdjdQKwwneu
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913411cf.25.1797430861069;
        Wed, 16 Dec 2026 06:21:01 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913001cf.25.1797430860553;
        Wed, 16 Dec 2026 06:21:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de99526csm6833351fa.27.2026.12.16.06.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:20:59 -0800 (PST)
Date: Wed, 16 Dec 2026 16:20:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maxime Ripard <mripard@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the
 panel node
Message-ID: <2cvgwo74v2wnrfei7ndicl5of2aexvcrq5hmwwxu5jo2tz6ntm@puxt3ndl27tu>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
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
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b229e4e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=vi0JG3hCgOGJNKvf3Z4A:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 4oJQsG6bjqWlLvtAWUZxbVuWY1kfry4_
X-Proofpoint-ORIG-GUID: 4oJQsG6bjqWlLvtAWUZxbVuWY1kfry4_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX1ZRdBigC0XCj
 VbbLSrqLOC0JK+jsZevkfxwLTlngIfuhTv3k6bmmQjEhwMXRBhJjhB7zyvlu27YMoVp28pDWaJP
 xljKXYKsOKyEG3+W5bTDVqxGm7bsUK98WHMcxGu+CbS7nAXU5qNvyEWAf9ov83WXmkVDAVgcIuD
 ol+9XKJbalDCac9r/T80ClfH2RMlGTOSmlJI49C5xxZKlVYPOvA1RXClPb6QhQz/FHa+TzR1dfh
 YF+cpow3Gd+6gA2yfononcY+j8Hgs2Em6KvfowJoptWDZ20TNk4uFkXhaFsygIp6EveKiIMfUHi
 uRa++L2yHDhvU5HXchdyrESdlf/GVmPeSb3vJG8v00chHDAAOssL7i3q8gZeoVLrX+1BpuP1y9r
 Jxp4flt3QPRsNg7oRZVNdqK9IreyZOrRvZe1wd6+4ldf9c96nx0ZSSEHo6jLsz8tUHAg1ETIH+X
 sS9vi336hCdpgSSRumQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXy8gPDxfufs+6
 iQXvLqxAiEFfjRI36BuhpwcOiEUukFP1T7NrtNUzmfA+mv2QzIrB8d9teKMe9AKYdHxE5FCc8/o
 ketCzCjLb9g4kUknLb1MPptlW9yWadw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Sun, Nov 01, 2026 at 09:34:06PM +0100, Romain TISSERAND wrote:
> sun6i_dsi_attach() only accepts the panel once the DRM device is
> registered, and returns -EPROBE_DEFER until then. By that time the
> connector can no longer get a "panel orientation" property: it has to be
> attached before registration. The fbdev emulation is also set up from the
> hotplug event of the attach, so it gets no rotation hint either.
> 
> As a result the rotation property of a DSI panel on these SoCs is ignored:
> on the PocketGo S30 (A33, 320x480 panel mounted for landscape use,
> rotation = <270>) the console and the boot splash stay in portrait.

I think, the sun6i DSI driver is susceptible to a binding order issue.
There is no guarantee about the time when the panel driver is actually
probed (and thus the panel is available). As you have the hardware,
could you possibly rework the way sun6i handles the DSI panels?

The issue (please correct me if I'm wrong)
- sun6i registers a DSI host
- it proceeds to bind all components,
- once all components are bound, the DRM device is created.
- If the sun4i is loaded way before the panel driver, the kernel might
  attempt modesetting, making the panel not in sync with the kernel
  assumptions.

Suggested fix:
- Move binding of the DSI component to the attach callback of the DSI
  Host (and unbinding to the detach). This way, the panel is always
  probed before the DRM device is created, the atomic callbacks always
  can access the panel and handle preparing/unpreparing/etc.

- Check that we don't have sunXi upstream devices where the DSI host is
  enabled, but there is no panel/bridge underneath. If they exist, you
  need to handle that (e.g. by omitting the DSI component or by forcebly
  binding it from probe).

> 
> The panel is a child node of the DSI host, so read its orientation from
> the device tree when binding, before the device is registered, and set it
> on the connector then.

This works, but it makes it hard to add support for DSI bridges (or stop
using the DSI panels directly).

> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>

-- 
With best wishes
Dmitry
