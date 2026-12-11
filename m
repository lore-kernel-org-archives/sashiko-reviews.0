Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970916;
	b=jyjLL/BlWWs9ZVFLIgbYW/OSS+pTDeZXqrl69fgHJeGVXSqz9mCetJ2+qQwKdVpKk1Io
	 171ISce0I19ZZ+8wb2t2mQSOen3O5pEK8/f3+yqXD6vzWlmLwSwivTcbQnLIg4itwH6qO
	 AdyfeKzrnThUQTGKxBRbDVXQLVscxsrih2qah0Ir6iBBjs4Pdkgi6qWmVjIiH7MFlwa05
	 VLOHqnK2Sa9hQDLPBAiiKemWwh8MjCBLfvS4zbYzgzzQWP6DNyskHaA8bokXafcKboeCf
	 f8I/SVMqW3EyI+1Lb61De+826RMO0B6AeF8Ygkjm6nZtlfb1y6a/u68IlSheyOZ9j3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qBv28kFZz1cswPZWkA84uZb5zIwdiOS/1urIKAHFtrA=;
	b=vP1UCv03fOb+bnG87dLG+Ms2njAeFYxp0e4l80IBz+Vo0Dlu+leeMk4KlNuGcE9bB477
	 ZIae+6ZWTi8anKGkncgXKCLFXRnrzMxVT9CO/Sy6wKWvf+z4w1YzAx2zgxOyaG17fNqYH
	 6oKeO+1SMRVwxmqYKGqbAd4j5dLKKilwNv+Hj6DtturtiIBPaYZu7sgNrQmFWsQzWw5nV
	 dtwq6rK9BMAxDgbdBcat0L1WchQabkTX/fGux5IYPo/He+PIxS4aqpMNBuWdE9cKY8VHm
	 zyJ/+DZWnXiqJ3xF9Cxj/GQ0CDld1U5Uy1c0Gn/Ax0EoxqzpWV1J/Gevokma7cBjRFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j53Pdruh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJyZMAgi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5E1606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j53Pdruh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJyZMAgi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u6Sk2975164
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 06:35:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBv28kFZz1cswPZWkA84uZb5zIwdiOS/1urIKAHFtrA=; b=j53PdruhIxVZhQ4i
	lhjF3L43a36TZK1FWDH58n6uyvrBEKqnFckKRHxCwQbx8mExTrua2i4NyF0HXVsj
	C4oPtEFUZa8rGwRNq/kQsTfRBWv+RgLZ/AqDybVQxSPsgxdpXQeEth3RiH3dU48Y
	Wta0iyHFkWLNR+9w7XV7gbhnkPVpz/EX+RDmeRUmSvQV1QpbWUXKaxOK+FoZtp/R
	Kp7cfXNk+/C/yBOFx3OCQXEuANzF3e/xT+Pb0caL4TadJfsHeKXG5O1NRe10Da8/
	W5pvJ1nAmrwHBlyiqTUQRm7ojhzNkcPlSP461OqHWpevM2Ynjrv5s51nsPxWaWMo
	sTtA5w==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hda24d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 06:35:14 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67de1a8a5e7so943935d50.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 22:35:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796970914; cv=none;
        d=google.com; s=arc-20260327;
        b=Bi0nllzmelgF6QupBQvKSJntv+z4xw7orlwzBCG9rgscDWYqJ3K4HTD9OhFwLGjiIw
         T7iBT4DVunVDr6mcUpTo+bltcPxgVoyTbYrpRzXFy9Qxedxj/xuWwJyPKNLqGN1vIq0n
         BZBKAhWLIhPplTmJMNB/Z6iGAdKOM1XwUDKCipmSppESWyQ+9dZQ16vL/VSTAQ5WoS3U
         lwmFCjtaqMm6BWLJwJUiLv+eUCJY9tiiNUF+/HlOOB29z11n1MR44RBO2k6z8FZzYdMb
         lqQFk/n1S6fHZQ76cT7rXl5YyaV7a+GpnOq0QUvf4nhHHTXHarWJFEFK5GI+MWCRC28f
         FNlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qBv28kFZz1cswPZWkA84uZb5zIwdiOS/1urIKAHFtrA=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=sU820UKprpg0mlD6Qdg8roE+YLNdtPyorcFkMxnC4qeIX39c/+YAzpI3jW8JRU3jBq
         8ziiU1CNpUSv8n1g1c3ACE+FSw014i5spWdG2AXtgn8DX5FI7Ix2yypXnoSULhaKjmZP
         2Phh2ivd/nqpEsXzQoUMc+sU5nrtIbyl5m+efZHQoVceBixMhaSKwtS1rHym6QgBfXCS
         9asGFJgA2tSf8tJNcnU/tGuFsqYMAH9eQOcdyzRkDvO32IueSalP0CXsHnPNpIH95Yfd
         O7v5nvotfxBQgDdv+AIm43eBwrN9HXCTXS156kOB/n/bXgrqB8hsb6LO7eI5Y3roMjr4
         gbAw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970914; x=1797575714; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qBv28kFZz1cswPZWkA84uZb5zIwdiOS/1urIKAHFtrA=;
        b=iJyZMAgij3lKVJRLxQipBHbpzzh9zKKcpB5fCP7Yjcrw/YTFTFm7I4IPBhDR0YxXW9
         onbGAChrNwlGZgC1YtwFHnR8AiseC6zGiu6Cum9VqF8Zitoc/fIuayQmwQ6AnMYa6V6j
         0zPv1rqRnM26EmbW49ZOj8WvvwWm7LO/TthozakrZ+4TGstOLjlgt6LEi/jqoBRsooB0
         Yp+vzjIVR5E93iWqpwnJY7oCerTUTAua5M9M0k+QKDuJTCvxiVnFHHbdVRrHZAs75c5W
         IUvevBlpCDDxKvxdBtJU1/cKan4QDd35Tavze/2QgB95g/BQAoZtWE/xfFuWdbQPrgWh
         bwtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970914; x=1797575714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBv28kFZz1cswPZWkA84uZb5zIwdiOS/1urIKAHFtrA=;
        b=fLTxV/Y2tCDiN2y5BcNdh+VU3pbVuW6qACzMd8rHshKT25HEJL6Hoh5yVS6z2Vo8Tl
         t3RrS1Qf33eCXdkg/epaAe0HlpBpY0kmRwtxGEoORWjR2nNqID1DIy+9uvH8tz5/+/ua
         opKQblHF6mz4a6nk8kBpYAVqq7G9GF+mQHh30PWVVM4aKFT4goOq1ZrxrYrLzuQ7OVrF
         NlISug6slHiBIQNLBuuIoy6u4XJVC201cyJboAajDL4jX80b7E6FJHjq3QnCXjOV5yEW
         TRm0rhyfM3OJlLOKzqjMbRKjS/4R6vvRIbXSqbuefnn6mj+TD9+bnkJhfs8vgGAAEvXJ
         D1Pg==
X-Gm-Message-State: APuU4Z9bT2SBDSg7IhRQzqOfGEpkno7OUl7r+omdw629MTBJ7CDFNQ9/
	nNbYDWAIgpreX769xaEPmMnk05oT21SQf9WywxSlgaYE7fViu+ufbBLVv1Obnak0EGKFzVaJFSm
	ck1O6cw5mdFkHhsYf3ZGpx1A0ZQQFQ+ljqwL3DQb64ArY4KqHdzO4XLnJmDMblKewUGEB0zzW+0
	IIwT0O8V0sYV98LbzeIbnes9a2Fr5gc8H/Q17lRW12Ay2oVe1NsTXtZMFBfsY=
X-Gm-Gg: AZFdTZcojOkfmyy+1j0xi2QXEd9YPX7tNwnvHxek89oq2AraXyK1hEaM38IRUuoF9HR
	4IEo0fEFcXFldBdcLnCf3OUia/iKyk8Is3lxCOHaPXY3MC2Vcj9Nx46rn6nT+Ya9wZaQd2rhQZV
	nTp6OcXud0c5bdAMfTmgq9gy7hiF8iUlCIv6yChgGRDcmg6bUCurOEzT+/HQ==
X-Received: by 2002:a05:690e:1689:b0:680:4714:d7f3 with SMTP id 956f58d0204a3-680500c871fmr1197025d50.49.1796970913608;
        Thu, 10 Dec 2026 22:35:13 -0800 (PST)
X-Received: by 2002:a05:690e:1689:b0:680:4714:d7f3 with SMTP id
 956f58d0204a3-680500c871fmr1197003d50.49.1796970912924; Thu, 10 Dec 2026
 22:35:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
 <20261209-safety_fix-v2-2-4412819ed6ef@oss.qualcomm.com> <sashiko-outbox-261078@kernel.org>
In-Reply-To: <sashiko-outbox-261078@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:35:01 +0800
X-Gm-Features: Aa3M54q6fIPON7t_1HQKw7zNjsTYGn29zuEcOXCPOLyDGfua5zWYIxvGVzoRss0
Message-ID: <CAPTcHHS6zpkd92f3kELh66AMrpUyTkgsKpgRpW=uYX6MEQzMpw@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Fb5CI-sHyt7foCBoYA3vi8qWrF7ksKaw
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b99a2 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=JYzIRgkgoC-tBwJXw6cA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: Fb5CI-sHyt7foCBoYA3vi8qWrF7ksKaw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX4wYpv6enjOZs
 nA7mlOdemwQuLMgIkdVJlAAEG7YLypIc365f1fSmKm5W43jb3sZEYciyEzsL7tnuFda5GL6+VBH
 qcEetPcbwPQvn9fAuiUFl3J1qUQaTejEb8CYK2/gkorrzdIoO+vZcgiwqysQr/OKLZ2YeS9xK1l
 4XB5Ka0xIyhxQ+RFJrZ56xYMBH1xxcyKcYlcz0LNSogOvgPzRG6liPrnS+Vz/Oj3TsHP+BwaOF8
 rsPJVJ4p4OsJiDp9Ms98hWhwD3GWDYOAX1d3Q/nwR56cYExkBd0BkiXq8QNVRCGNxClJws2R/JV
 OK+5DirXRen2BhWfykDfXlVqLe9ynTo7hU3alFvVxWCmuHK3u8MnWyQ8zDvalfafH9njlFzr9ZE
 vcsgliJ6sTyaq+itKYynqzYMRxKW3RRg32xIMPRMlYz96TRPD6+2dfs/+lqwQI/9dJDWEsS25gR
 sRRYmTg2ty5k1JJvT6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX/yMxCgWNKyCC
 l4GQHx3jBWYUyp4c2RhXONw5Xeoxo6bLawd64nQRy+MGQ/liMccxSsMe5Yiirp6pXcOWIvOsVF0
 9zTS99C6zksrW11BUXxcNh4AT99TFJs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

On Thu, Dec 10, 2026 at 8:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] net: stmmac: phylink_start() races ahead of
>   stmmac_request_irq()
> - [Medium] net: stmmac: dwmac5_safety_feat_config() does not disable or
>   drain IRQs
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() silently deletes
>   XGMAC_DCEIE
> - [Medium] net: stmmac: unsynchronized safety register drain vs hardirq
>   handler
> - [Medium] net: stmmac: dwmac5_safety_feat_config() skips disable/drain
>   on zero cfg
> - [Low] net: stmmac: commit message contradicts diff and omits bundled
>   changes
> - [Low] net: stmmac: commit message misstates stmmac_hw_setup() drain
>   placement
> --
>
> commit 35d2f5886868593f842810d2604d841937345bfd
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> > net: stmmac: fix MAC safety IRQ storm before handler registration
> >
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt enables
> > and drain stale status registers when called with a zeroed safety_cfg.
> > Add such a call at the end of stmmac_hw_setup() before request_irq().
> > When called with NULL, skip disable/drain and re-enable all features
> > directly (the platform provides no per-feature config).
> >
> > Rework dwmac5_safety_feat_config() to return early if it is called with
> > a zeroed safety_cfg.
> >
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> [Severity: Low]
> Several functional changes in this patch are not mentioned in the commit
> message:
>
> - dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTR=
L
>   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS.
> - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
>   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_errors[=
]
>   exposes a new RXFCES ethtool -S counter.
> - XGMAC_DCEIE is deleted from dwxgmac2.h and dwxgmac3_safety_feat_config(=
).
> - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
>   netdev_dbg().
>
> Should these changes be split out or documented in the commit message?
>
Not sure if the commit message needs to document each of every detail
line changes, I don't think this should be the case, the commit should
mainly explain what the issue is and the high-level solution.
Please let me know if my understanding is correct. And all of those
detial changes are mentioned in the cover letter ChangeLog part.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 37e70b82c8b56..eb14250eb0eef 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,16 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (!safety_feat_cfg) {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     } else {
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     }
>
> [Severity: Medium]
> Does returning 0 here leave DWMAC5/GMAC4 safety interrupts armed and stal=
e
> fault status undrained before request_irq()?
>
> When stmmac_hw_setup() calls stmmac_safety_feat_configuration(priv, false=
),
> it passes an all-zero disable_cfg.  On DWMAC5/GMAC4 controllers (includin=
g
> qcom,sa8775p-ethqos, which uses the common sfty IRQ from 5c2215167d12
> ("net: stmmac: Add driver support for common safety IRQ")), this early
> return turns the disable-and-drain call into a no-op without masking
> MTL_ECC_INT_ENABLE or DMA_ECC_INT_ENABLE or draining the status registers=
.
>
I was thinking since the safety are disabled by default (not like
XGMAC, safety by default is enabled) for DWMAC5/GMAC4 controllers, so
no need to do disable/drain in stmmac_hw_setup() for DWMAC5/GMAC4
controllers.
But now the stmmac_safety_feat_configuration() will be called in each
link down/up cycle, so the disable and drain in link down and
re-enable in link up are needed for DWMAC5/GMAC4 as well.

> Passing an explicit bool enable parameter or adding a dedicated disable
> callback instead of overloading safety_feat_cfg (NULL vs all-zero) would
> also avoid having each implementation inspect every struct field.
>
dwxgmac3_safety_feat_config() is exactly the safety config API, so I
think using it to enable/disable is reasonable. NULL as enable-all is
a pre-existing design for all platforms. Non-Null but all-zero means
disable and drain is newly defined in this patch.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..5d74402d339e7 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
>
> [ ... ]
>
> > @@ -841,26 +843,106 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg,
> >                           unsigned int csr_clk_mhz)
> >  {
>
> [ ... ]
>
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable and drain FSM/DPP interrupt sources */
> > +             if (asp !=3D 0x4) {
> > +                     bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_C=
TRL) & XGMAC_RCWE);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +                     value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +                     writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +                     value |=3D XGMAC_DPP_DISABLE;
> > +                     writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_ST=
ATUS);
> > +                     if (w1c)
> > +                             writel(value, ioaddr + XGMAC_MAC_DPP_FSM_=
INT_STATUS);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS=
);
> > +                     writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             }
>
> [Severity: Medium]
> Can draining the safety status registers here race with the hardirq safet=
y
> handler?
>
> stmmac_mac_link_down(), stmmac_mac_link_up() (with non-NULL
> plat->safety_feat_cfg), and stmmac_resume() -> stmmac_hw_setup() call
> dwxgmac3_safety_feat_config() in process context while safety IRQs are
> registered and active, with no IRQ-safe lock serializing against
> stmmac_safety_interrupt() or stmmac_interrupt():
>
> CPU0                                CPU1 (<hardirq>)
> stmmac_mac_link_down()              stmmac_safety_interrupt()
>   dwxgmac3_safety_feat_config()       dwxgmac3_safety_feat_irq_status()
>     ...                                 readl(XGMAC_MTL_SAFETY_INT_STATUS=
)
>     /* clears detail status */          /* sees uncorrectable error */
>     readl(XGMAC_MTL_ECC_INT_STATUS)
>     writel(..., XGMAC_MTL_ECC_INT_STATUS)
>                                         dwxgmac3_handle_mtl_err()
>                                           readl(XGMAC_MTL_ECC_INT_STATUS)
>                                           /* reads 0, logs nothing */  <-=
-
>                                         return 1 -> stmmac_global_err()
>
> CPU1 can trigger a full adapter reset without logging the fault or updati=
ng
> priv->sstats.  On the same CPU, hardirq preemption between readl() and
> writel() on a W1C status register can also silently clear a newly asserte=
d
> error.  Serializing these register accesses with an IRQ-safe spinlock or
> synchronizing the safety IRQ before draining would prevent this.
>
Make sense, spinlock for safety is needed.

> [ ... ]
>
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Why is XGMAC_DCEIE removed here?
>
> Step 1 clears XGMAC_DMA_ECC_INT_ENABLE to 0x0, and step 5 no longer sets
> XGMAC_DCEIE even when safety_cfg is NULL.  This permanently disables DMA
> Descriptor Cache correctable ECC error interrupts on all DWXGMAC/DWXLGMAC
> controllers with ASP support, even though DCES/DAMS/DUES remain in
> dwxgmac3_dma_errors[].
>
From qualcomm 8797 databook DCEIE(bit2) is not defined, but maybe it
is defined by other XGMAC platforms, will add it back.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..460c881743e04 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Does stmmac_mac_link_down() leave DWMAC5 safety checkers and interrupts
> enabled across link-down/up cycles?
>
> After stmmac_mac_link_up() enables MTL/DMA ECC interrupts, DPP, and FSM
> parity/timeout (including the 4s FSM active timer) via
> dwmac5_safety_feat_config(), calling stmmac_safety_feat_configuration(pri=
v,
> false) here passes a zeroed disable_cfg that dwmac5_safety_feat_config()
> ignores.  All safety checkers and interrupts remain active while the MAC =
is
> disabled and after stmmac_free_irq() during teardown.
>
As stated above, DWMAC5/GMAC4 also need to do drain and disable for a
zeroed disable_cfg instead of return directly.

> [ ... ]
>
> > @@ -1200,6 +1227,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: High]
> As reported by Lorenzo Bianconi on v1 [1], can phylink_start() race ahead=
 of
> stmmac_request_irq() and re-enable safety interrupts before the handler i=
s
> registered?
>
> __stmmac_open() calls phylink_start() before stmmac_request_irq(), and
> phylink_resolve() runs asynchronously without rtnl_lock():
>
> CPU0                                CPU1 (kworker)
> __stmmac_open()
>   stmmac_hw_setup()
>     /* masks and drains FuSa */
>   phylink_start()
>     queue_work(..., &pl->resolve)   phylink_resolve()
>   stmmac_vlan_restore()               phylink_link_up()
>                                         stmmac_mac_link_up()
>                                           stmmac_safety_feat_configuratio=
n(
>                                               priv, true)  <-- re-enables
>   stmmac_request_irq()                                         before IRQ
>
> On fixed-link or already-up links, this reopens the pre-registration safe=
ty
> IRQ storm that this patch aims to fix.  During stmmac_reset_subtask(),
> STMMAC_DOWN also stays set across dev_open(), so a safety IRQ firing befo=
re
> clear_bit(STMMAC_DOWN) hits the early return in stmmac_safety_interrupt()
> without clearing hardware status.  Requesting the IRQs before
> phylink_start() would close this window.
>
Good catch, the irq request should be moved before phylink_start(),
actually this is exactly what our downstream code does today, this
change also needs to be raised together in this patch.

> [ ... ]
>
> > @@ -3796,8 +3808,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
>
> [Severity: Low]
> The commit message states that the disable-and-drain call is added "at th=
e
> end of stmmac_hw_setup() before request_irq()", but this replaces the
> existing mid-function call before stmmac_mac_set(),
> stmmac_dma_operation_mode(), and stmmac_start_all_dma().  Either the call
> should be moved to the end of stmmac_hw_setup() or the commit message
> updated to match.
>
The commit message need to be corrected. The
stmmac_safety_feat_configuration() is called in stmmac_hw_setup()
before stmmac_mac_set and stmmac_dma_operation_mode.

pw-bot: cr

Best Regards,
Hongmei Xu
