Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032498;
	b=Z7CN9AhfMmFTC2x7qun/d+VHT5y1lhB30hCGzTygiU0MpU7sTeEzYERT4Inu9K/U3Thw
	 6RmidhO7MXigE/2vQbOpjlbEoYLqSDTjVa3oaGCLQ6h3t34QvenHU8V9CRRYolNoF4O84
	 GD0bAr1yu5u/fVM6miL2tSEy7Oi3uAyCs2Wv6hpIcWKbsNEXGqqqrJhva7G5MuAdMxnKT
	 zZWq+X/z0fcYGWZ4LtnTV/BrJchOVHbsues8FKQpJHb7CArG8wpyOLe3348CHJt2GRaau
	 YU53U0v7PChua28wzrNFeZspQHFEiXvbcAm8Mhxxt9YhMQKGrrjKolwqT9f81KZ8/Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=;
	b=Fr4fsuNnXsmrQkuEk4iGV27zc7iTTGWUxZlLF8I7bay75X7RVL0t0InbfEsUDoAd3TB9
	 Dt2N2jRz3nZlAAGkR7mTrNySX3SaDCOiDoMc45glZlNrxwLGhpffTDWMU8rpsy9JxDikI
	 UvCW9qnFRm8gRNj2gWmkydVfIr4Be428dtThqzWtdAynEk23hvzrEPA/zBnYwWS/fzdnt
	 keU7wXiEmY2WZwG13NylpLOw80QTW1gdKjXcQAIXCcXroAEQ15dTESUTxdrY3hkR9Twoa
	 fIzKCgDwBykNFtqTnutwLKPYXcWie1JuFUDpt3h6VzZuCbzytcmj3sn/eSHeAp3TVLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kQ2Vxafb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CpdYSzVq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430A4606A335
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 09:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430A4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kQ2Vxafb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CpdYSzVq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Umps2283331
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 09:54:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=; b=kQ2Vxafb8smuAYKJ
	Z0PtSWbM9Y8PCrjHdNwSr5wVEzTceb7K+Ih+dmV13hdNmeOlhnBizO4Hxk+psOr0
	9Pp1FPAFhLjOJSrCrrpTVcvny6RVkuu+g8ccNZJ6Gj19s4eRukSZdbsqSJgovNqq
	UQCjRUDJGj5QRm9Vx6Ke/PqOpr9jjv1u3PAzAW5k3QZM8MgnodzYA4YFq4gajyXy
	1nc8q16ecRzUliGUK3BrVJOjSoflWOyEsdj7b58LaaRTHcGV9pC/HiTNIeuvyGxD
	jyvWQwxNoCP+rzuRs4CWQ+O/JWXvZxiPeVdO57uRVPn7S9W+Ajqr1b/l3BMZudTt
	F15/3Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrcg9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 09:54:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so9506891eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 01:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032497; x=1796637297; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=;
        b=CpdYSzVqx0GcIllxEfbcafV8IvBIxtuaD1FZ0BbeD8E+5bCGtjgBMuH6BNSeLbWehf
         2ISg6mXjat7NVcvdLB7YoA/HPrandtVcZ9brxAuKhgJGbuZx9xXpBUq7zJoA7AQOOavg
         esP1EHsEYw1j9bwF/N5y0RIsjbIOl4+fJszgLafENk6ljSygt7GX1vGv3WBPyn847gMt
         ALJqQmfkXSGldSbPn+RBM4PMxSDjEpd7n+fIgdZiUuA0BDiYcCn0Q4JLJn4z8xBpOII/
         /i3P7j7dGqkELSZwh5frS6fOx6pa6HeSzArP6nV1ciSgXoO2l8joUoTMsDkTLTgGBqfi
         l/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032497; x=1796637297;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=;
        b=MpucH3WWRtg/D/VOOd+XHjW5a9zEvHZXIwO7atKQJVR18b62WcpW4fF5WGc6T6tDXT
         M7Pi4cZ+R9VhbYGe/9e6bzD0k/RUS/FyCsIjIpq7YQ1jdNNVVBug9aQKdN9FkKtSMcso
         Pra4c1EBZ2PB5ZWXDdlj9QdRLnyy9a0xcuYJUhSgWyBWjrSLBg/6NS034F3IuvqHQ0Xs
         WXC/NdcJR1qAi4Uf7w4EShN5vsZ8puRdpFM3M+QC0aw+/BjheDaP2atJcYGoStyhhmr2
         w8J7vytCBYX8Giho5rlL8H95RSxnI/F4/QkSJfzLN4yzAa15ep5hkDPv4BIUVpjL4C38
         u9nQ==
X-Gm-Message-State: APuU4Z/r9hHYpiwTi3QY6qBeMH9Uy77Q4JbdvGTvNZeEaXbuu1Etd0NU
	g7bJNiR8P9AXjwZzQdKWwWdizALGAoD9vk11HWcxQMMIT5uBlsCAfiergbvU44iqDaLaaEjf0ZY
	I3/NZbSJR+dFP1Mf3htB82dlcxVQu/PEbZmX/WnmrsHJxmhC5Rh6evDqaHXti2LPds4yGmp7umg
	jUJbg=
X-Gm-Gg: AZFdTZewGZEgEoyLX3fpnbmKuYV67oxB1SyzumEJpqukAFproLnI4mE5u7N9wLbMI24
	hn8aOdz7YsI97CUj5g3M6gQo2xpZpuNoZVfZ14eqdV8QKzbKSkf43Tya2MAvv9+adlCWUsKPIxr
	MyVhik4KfjBT0agA9dgoUVjCcYE4ieTXDqWGzeZKDLONWnXg4Yt+weqR774Bnn3wt/vW3XBuDvf
	zWbPfrTxp5qC0Ew4ULhRtVcORWAmAyQ2QdAiShzaagHRcwb7HAlZFfMcA4epEa0/20IVH9UxOym
	SCnGAiy3InnZdvg8dpFC49uBHqDDGIVQApyEh/hY6PW8VQ64Irqam/mdnnujH7r0b4E68UXQQ2g
	m2lbQiPLcL8zH5ss+Wdgf509yLWapGkiG8nu2QjRJbCsH0gGbR470C9kGuy1IKo0E8VzpmglmOq
	XFybyrTKDADUXCOzZ6q6qiSUg4KA8kRA==
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id 5a478bee46e88-3856c5b58e2mr33664834eec.3.1796032496720;
        Mon, 30 Nov 2026 01:54:56 -0800 (PST)
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id 5a478bee46e88-3856c5b58e2mr33664812eec.3.1796032496238;
        Mon, 30 Nov 2026 01:54:56 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm120069491eec.10.2026.11.30.01.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:54:55 -0800 (PST)
Date: Mon, 30 Nov 2026 17:54:51 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Message-ID: <aw1H6y5sBSYNLKpV@YUANJIEY2.ap.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-2-c335387de1bb@oss.qualcomm.com>
 <sashiko-outbox-240554@kernel.org>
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
In-Reply-To: <sashiko-outbox-240554@kernel.org>
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d47f1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=TIWTH00guw6TKiPFQyUA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: B1sWrUESfTYCK8GjWMg0lPVHugYhTJLq
X-Proofpoint-ORIG-GUID: B1sWrUESfTYCK8GjWMg0lPVHugYhTJLq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5R1vZRytZe25
 2Tt6mrkBcepQRjTDAnt+V1W8+o7GlEse4PEtyatzfEj+k3K/3rfSWIvp1ah04QMuy6Ue/yvsUTx
 7xdknxsgAgRBgKFYFB7KUjzspvF5CNg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1gvKBP0zqqRY
 upkStiYXXyW3dgipqMFHWVSAnuBP6dk5P8NbWmPHJ49KZhFpRtKtEsAilBEVxbJLso86qnKIZeD
 N+NVgpkb6TBksR+ddlTw/chqcU8En1jiYiNxIKCk0qRnATp2GTxBMsfCIdYGSVHRktrQuMwvFOu
 l9VEuFkVX3MsvE9JHpsIhZUGhju0AF1lJwh0azFKRjydzPus5XrarVHdz9xRCtx7zndvE/hEqIe
 CNZPRt64wm0ej1U8spZhQpdahbhkONDc5reL7r9e/Nz+E/xUImTL6Y4h7J4lskqUcp3KCTG5pR5
 dS+hj5LrCksIKL9XYbjdUztdzMl+fzYyZgZSRSR4WCZsdswVrMaSVs2zeiabZ4D7CzCCSszmihN
 w7GKTzQhXv42n2i5pDQWWC2eBvGhfrWUiz80MpEgbWJ0iBCtBSb4WfMiVT1a9Zpg/TXHdsGRSEX
 lBL9zVPI4+H4XU3W/sA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1011 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300039

On Mon, Nov 30, 2026 at 07:09:11AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/msm/dp: use-after-free of dp->aux after
>   msm_dp_display_remove()
> --
> 
> commit ffc44dc305e10f09be11226df97e5b2a91916044
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
> 
> This commit stops calling of_dp_aux_depopulate_bus() in
> msm_dp_display_unbind() so that eDP AUX bus teardown is left to the devm
> action registered at probe time.
> 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> > index c0c150e2c5758..895174e047312 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_display.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> > @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
> >  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
> >  	struct msm_drm_private *priv = dev_get_drvdata(master);
> >  
> > -	of_dp_aux_depopulate_bus(dp->aux);
> > -
> >  	msm_dp_aux_unregister(dp->aux);
> >  	dp->drm_dev = NULL;
> >  	dp->aux->drm_dev = NULL;
> 
> [Severity: High]
> Does deferring AUX bus depopulation to the devm action cause a
> use-after-free of dp->aux during msm_dp_display_remove()?
> 
> When the platform device is removed, msm_dp_display_remove() runs before
> devres_release_all():
> 
> drivers/gpu/drm/msm/dp/dp_display.c:msm_dp_display_remove() {
> 	struct msm_dp_display_private *dp = dev_get_dp_display_private(&pdev->dev);
> 
> 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
> 	msm_dp_display_deinit_sub_modules(dp);
> 	platform_set_drvdata(pdev, NULL);
> }
> 
> msm_dp_display_deinit_sub_modules() calls msm_dp_aux_put(dp->aux), which
> destroys aux->mutex and calls devm_kfree(aux->dev, aux).  When
> devres_release_all() then runs the devm_of_dp_aux_populate_bus() cleanup
> action, of_dp_aux_depopulate_bus_void(dp->aux) dereferences aux->dev from
> the already-freed dp->aux and tears down the child AUX endpoint device
> after dp->aux and aux->mutex have been destroyed.
I mentioned this issue in the cover letter. this can be reproduce by
rmmod msm. will fix in other patch.

Thanks,
Yuanjie

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com?part=2
