Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850139;
	b=h41LzJ5dIV/7e4Ux5BD0+5EcJOY/fvaW3GhfKR6hB2xVuw/usN6YZQLzocm6553IVPM/
	 zhvevCi7SxFQ/MC2ikedAxmW90xfYVihsDdHHhgFVLQFmVaf2H9kIHkhGe5T6hOcwBYHY
	 jxef7SwAzuSBbwhUAnHU6vB0jHo61Y5ga4H3Di+tdL/Eti8At4ru78llW64Qqa+gwDx4p
	 Wymwv3nOr7WmWaL5Fe1gYlrM2oAHs9l2XqBShjxEm6Mo8DAFpki4sWu/JD4a3OgjxvJ++
	 PfPNHQeLDq5Zjxw+GKPOU+H2+VJBVKceVtnqjc8Ngm/5wnFogtTe3fOdW86vyVy12xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850139;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=;
	b=4b0+7uF1k+EkL5H1BlTrPOcWv3jgOPvsEPQcza5v/+N/1TltkATrLdHpXKnkOb4ui71x
	 GszoYYxBv8+/sA1rgqOndz1pc6weBG5FbSgHZmYmsbwdUbLspkxg79HvDbvMBsMI18LDq
	 C4TfJtRaJODsmuVaMHerk82uqM+G+GyYZ/2bsYLyA6vpWcJNqekw9UgHtS6rAqZvCkgBE
	 t1rau1uPTlm8oX+Rg71zaYbK/EFLDne9ciyROVwEeXFPg7QL9WJun0yYzxXqcNOJuhTGL
	 cAkTZoyyjKPM1ggSW4gxI/golTHxUAqpC8lJN8lfip5MPXIPUxdPZEhqqcwp32rcTeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erolvCMM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ii9E+Z+r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E674B606A332
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E674B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erolvCMM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ii9E+Z+r
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nwwN3837512
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=; b=erolvCMMJ583DHzj
	EHh/UMzMDp1ogQJgZz/dHE7/zLnLRoPaFrmXbJZsU4hlLTVDpd8SqKXH224fLEtL
	JfCPhuqFfwc778PC4cf0duYCtp/9x/7JW/WoskUEEVL1b4Py7yLG1t/GsMPN57S3
	2r3JaxWDlxgpNETAs9ixBI6Za9GFI9G9fPuk3iA5pcsbhXREOXYyLLfGo/99czCw
	FbfTPDnb5S3Bnagwl4JqTJHq2Fjpn7W8jDG81zb7uKe1bx/PvgCadj3Xa+3xKucX
	PViXBc/79wyl5liJYaP1lRoZT79fK25wLYN2Q5mv53t73krGARchdvvWkB3ljhHG
	MlzVig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s070-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:48:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso3413891a91.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 02:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797850136; x=1798454936; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=;
        b=ii9E+Z+r/OlNw8nIw0t9zc/vNs2jg0mdL4UqNhmueJCys9t8rgALB+Yg7gH3lXG9vb
         Qyd6wRw30NecpZry13XlIrI5QHCXuzBzV7obdTEzWGlgLJmRBsgL8OX3RBgPF3KOSgAm
         /na6Tq/wgrcGkMLDKQicPszaO6XX/G3yCp7pAEvgwoahf4ax4GbdsfFReXZZuY8+lcmW
         mH6m+R+WOjNazQ+XRzsjlBogB7cdzfhdrwavSL4tPGp/68yoqvdKIOhiBGDRnqMRnPjD
         YAslCpWj2gCzqpNf6tQ2JZgjuR3FgBBPdicRpnx6V9RYKl1rWgQ1BxYkvl+xI4y8Ed/N
         SLbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850136; x=1798454936;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=;
        b=g3cw6KlwU9dzSvY3hQ/lF6hFOah3zI2cnC3FyiwAcsflYqkathGqCDNpOSFjhwsgQY
         0XccFFn8H+bo3Kw+euZIu+Q5h31t6FRInXm03hvKCaBAGiUeavpVNY1LF5mGEIOkbxYx
         EsSkg3XrMvqdAd9pFTEz9f30KEM0IjuW5skT60iaASrKISCgxcqhHnClUdsjmhUMzXX1
         4oO9zOa/R9CPxDY0K6kIyRcjDJQ/tASlYFT6RzOVkE34cWnBd/DjuPMeW8bbg8usdkw1
         c7lB/tBhxHbMdm44X5c6Ucfggfoc3q/sOsJa3Xg6tS/8+R4naZmOzqxr1zwX52jHJeG3
         4tog==
X-Gm-Message-State: AB4q+uFAuMz+S8k6D+9JQctbPiTRmU+fppBLDlQ5/NRVj3C5+BmsoaP0
	426voGf2RnkA7nYvdcqH03L+DeDbhOPBg39uElULnB5IWr7y7X5e0Zh120ZeS1s5Zbtz/84Ch2I
	hNwDfYULRaAko9Cx4+J+GW8DOFMsSSVLDhR0oNI9r7EQIPiRLZSYTLkpXKG01nEtiUdJPV1lHBj
	Ox6A4=
X-Gm-Gg: AZFdTZf54jCzBs9FaF1bAKHKJsdVivvFxaLpROqET2a2sp4pJBBdlL9cFAz94K0acSJ
	rhMkBkf8cUw56asYu7YCkB6gUBNIlpxXfOfhJii3dOqH4HQAp5HdCi2mPcv6W+PbzJNQyRRh/EW
	QemaQo9f3QGUEJnSJti5cUSO9A2PfCmC3rm9ZWqDlYWgMktKDYik6oi2Beo8x/vHhi7arKJ18sk
	baAypRWyTadcUAykv45TYkEWaCYVkx1+7YzeZ++r1DTDscFBvuEUzaQSMMgWDkcfOpFak26+RfJ
	Dxfs0pyNK1W3HZZ+o32XPNd5GYDq8gFQsFXOlaso41oqm4WchsuoIt+CxB2DQ+jA49FH6ZZUs1t
	GjrueP0FjTK6HFtL7VkmeBeizKpzbg2D8sFsouMO5WZK9tQxm4scUpqm4CI+JI4KOseyGmjenRs
	0Fr0bDUpDh8ga3nBvtQX445dCMfjl6wknhN7JhG/2r
X-Received: by 2002:a17:90b:3b8b:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b9b6936af1mr6111587a91.34.1797850136387;
        Mon, 21 Dec 2026 02:48:56 -0800 (PST)
X-Received: by 2002:a17:90b:3b8b:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b9b6936af1mr6111572a91.34.1797850135815;
        Mon, 21 Dec 2026 02:48:55 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm5142084b3a.54.2026.12.21.02.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:48:55 -0800 (PST)
Date: Mon, 21 Dec 2026 18:48:50 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 6/9] drm/msm/a6xx: don't leak pwrup_reglist_bo
Message-ID: <aykEEvVHQ1JTAEsQ@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
 <sashiko-outbox-281341@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281341@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX/kKuhmtklhGO
 56TLX54NIqLTWNWsAfc5Frz0GGKBY6Rp5nfKBN+e9FtfkyDVS6YdDpCMrZhGcmePc7hiN/8Yooe
 cL0/Q5SDIImOgYr9PRYfF06kewDSidA=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b290419 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=iIFxUrQywUmhJ_FvgekA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: KFi_i6GJ-yWjT-wNq-Ay0mJseGVrPcs1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXxE7dQ8j2nQv1
 6+m6fKBD+jQJF9pAHjCr6sTgjVYZ+td1cxhKDflskFC6ARdH1YC/WPrdlw6rOwWWcMJ+OMruoog
 ym92z0BSXMl6L40b8LLUFNMyyKdJ5sHU4BiOPA9Tf2cqHb3KsqGmJF2PEBgo+0iZgpEC64IDXRb
 7Iz2/MVeHNuRsdcQNXpwfuDHE9DS8rhXduW/67bi/peM1cNTomCUy1AbcQJYqGs2AGt9rBVi07D
 fNO7a9ig17oOseNBopj0zxaVjfjidA+xvJD/twFy2quc8QiHa6t0Ox5iIr6DNhBMzkk82Q/cjRV
 GXJubPzjugLwCChkY9pfof+8N1LkEbBUWf8whNoxnZ133ub0BvRywQ14mJJkFUQPgqikXdyMQ+C
 bJ1rnD+c2oC3L/B8Qdm7mzc+UbCX9HjufubVF37BAL4Y9T7YP+eRa3+AV10lJpMEcGRxWvForod
 99nT86kbl+mrKpeBhZQ==
X-Proofpoint-GUID: KFi_i6GJ-yWjT-wNq-Ay0mJseGVrPcs1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On Mon, Dec 21, 2026 at 09:30:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm: a6xx_ucode_unload() frees pwrup_reglist_bo racing
>   sel_worker()
> --
> 
> commit 96c14fa1286180c6cb9b55efde9832588477b772
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/a6xx: don't leak pwrup_reglist_bo
> 
> This commit frees pwrup_reglist_bo and clears pwrup_reglist_ptr and
> pwrup_reglist_emitted in a6xx_ucode_unload() so they are released on load
> failures and during GPU teardown.
> 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > index d419287c53f6b..6dc8a36d70487 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > @@ -1078,6 +1078,11 @@ static void a6xx_ucode_unload(struct msm_gpu *gpu)
> >  	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> >  	a6xx_gpu->shadow_bo = NULL;
> >  	a6xx_gpu->shadow = NULL;
> > +
> > +	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
> > +	a6xx_gpu->pwrup_reglist_bo = NULL;
> > +	a6xx_gpu->pwrup_reglist_ptr = NULL;
> > +	a6xx_gpu->pwrup_reglist_emitted = false;
> >  }
> >  
> >  static int a6xx_ucode_load(struct msm_gpu *gpu)
> 
> [Severity: Medium]
> Can freeing pwrup_reglist_bo here race with sel_worker() during GPU
> unbind?
> 
> a6xx_destroy() calls a6xx_ucode_unload() without holding gpu->lock or
> gpu->perfcntr_lock, and before adreno_gpu_cleanup() drains
> ring->sched.submit_wq via msm_ringbuffer_destroy() -> drm_sched_fini().
> 
> CPU0 (unbind)                     CPU1 (submit_wq)
>                                   sel_worker()
>                                     pm_runtime_get_if_active()
> msm_perfcntr_suspend_locked()
>   cancel_work(&stream->sel_work)
> a6xx_destroy()
>   a6xx_ucode_unload()
>     msm_gem_kernel_put(...)
>     pwrup_reglist_ptr = NULL
>                                     a6xx_perfcntr_configure()
>                                       lock = pwrup_reglist_ptr
>                                       lock->ifpc_list_len  <-- use-after-free
>   adreno_gpu_cleanup()
>     ... -> drm_sched_fini()
> 
> Because msm_perfcntr_suspend_locked() uses asynchronous cancel_work() and
> leaves perfcntrs->stream set, an already-running sel_worker() is not
> waited on.  Since gpu->needs_hw_init remains false across suspend and
> unbind, sel_worker() proceeds into a6xx_perfcntr_configure().
> 
> On A7xx and newer targets, a6xx_perfcntr_configure() then hits
> WARN_ON(!a6xx_gpu->pwrup_reglist_emitted) and dereferences or writes
> through pwrup_reglist_ptr, causing a NULL pointer dereference or
> use-after-free on unmapped vmalloc memory.
> 
> Synchronously cancelling perfcntr work before a6xx_ucode_unload() runs in
> a6xx_destroy() would close this race.
without release this memory pwrup_reglist_bo don't have this issue.
It should raise other patch to fix this.

Thanks，
Yuanjie
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=6
