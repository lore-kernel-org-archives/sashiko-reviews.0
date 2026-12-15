Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324729;
	b=taNng8hUc/ktMvJwocQJMAxVJGFIbLlgBA5bKYKM5TalSH7KmwjyIhMm9QJ6d0vuoHLN
	 60H93JzxNFspV4JM/zxmMzOcqcGye2zDbiefW47lYoSX1mXDkvKQQm5HSrsLnSftWvuRX
	 /H4R/LSxsmWqAjKdvToGVLQGnzxUGcWQUKnB0AB2LvmjRXT8YF5LP45v+j4LZxZmfLrgR
	 1Hm04yY8o6OUgpdXBq2mYLjTOSPM0MSjfGFBtgdJyfkoDQmuymRMOJ+ITQ/ciIg5R+Vkf
	 ZiRL9J/PlXEY/AFN0qmRgjodjk3Vk6ngOYknf98Pxz+1EjmXTwFoGL20ojZFpocrNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324729;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=;
	b=cOOfkj+oiJufAP2dghTZz5LWzAJ1c9t3x1ZrvwKX9B1LqwxSM6/w1EC2I6RohdFAO/nf
	 4gCbZIH8/FVl47QFAmOn0ClHEkZFi2yQNQyUGf3/q22V8Np/5NLA7fdt7igniiP64biOw
	 qPLkJpL6JxCSteUmhy747ZZTQ6r803t0Q85X4yW8JpNyJ1HPth7R96BB/3HojlxE/61F6
	 IY1jQPVmBAkP3yDBPJssyth/p3C6GCQmypbTQ17H4Kcu1APv2n1NjniSOJzshV297iPVD
	 +dWG88bhx40ssYj27pwRbp+KKnDdPOH+myrdASeQl92JTNb/V2Ztw5j6GLkQJ09G1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3lBDMGn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G6VoNFNQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BD3606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3lBDMGn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G6VoNFNQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53TDk145010
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:52:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=; b=j3lBDMGnNBbgvh/F
	CK1XrxyyIq/ytZMWDEiYTDm7hDHy/0vbhAETmE+oXJgBs+BOzEjfbrhDXgyZiSIE
	6jPVTUGysCuRH7Xa9t8DeUQ0Vf8slmP92HsTqtKpNatkB1igDevIc0XcFnVe/Pm/
	nwRbznljhExBaS+SBwlGvOhwwr2kDGcU8SIEhLdAgAkvI/kqNOXNJfjmPhw4lImz
	IbR8iWNvMa4BJpu3RfP+GN/kgUbnpMnPhFE1OZHAsiDr4EDyTgfbQwmT7/I6qGvT
	eRl9+fFdCcO/EwJxn59vxC29AkGwxpjfAT9P7/CX91cMu16ZCCO7jd7oWy9NGYn8
	wrYI4g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mguhk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:52:07 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so1177763eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 00:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324726; x=1797929526; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=;
        b=G6VoNFNQlW9QOJOUCpIJEN76FixUd2X21dgd1lNaQx0QuE70UfsTw71qeFdYsLIBhJ
         AxqeCmgh2MbQcg/gUTLsKMu9Pc4JNKY9Z4YvSImnWXdvT2OUHyE7yQl+zGrqYVQljaMG
         UyRJsOR2Gigz5myp/2dhUzapgHK4HAKOsrLl4ar3DqfHqWkiAOmNHLKw7OqJzLrFU0PS
         AZlj5lR/Mh4OBEMFVmkV6GFCZ/DPNeKh0+NwXTentdTQBzNXrLR8KHzFyeX1dHqtCRSD
         6E0r17VJ6MspVF1ntwHVdMihQCCGqg5me+xBc5fO/al4ewBaxgkPjsUbAkME+DZWzyaR
         Co7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324726; x=1797929526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=;
        b=sZ/0X+1xg82jgS5gZPDl3VZi+Rnh7kx7MtTrAR+qGK9kkewMfGmf1JkQfaNppTfSqL
         UXLBNR/cGGp//Uh8+LFN336GYAPwD7//2Qmp9t39PM4ZDvL2RGSAUrGfCUYwMyMJvMGg
         xzCK7yxPnxz+OuD+YHP1Xu7xdsxAs1I/1jSOez/Fc03776IZxDP1wmWTDhjY9cOJmySy
         /ubwl5eZ4Z+Aw+FJso2dYbcy7So6uhrj56kfJ0qf+BkWfJj4KOhQLhJ/jSbmzPgu/3T5
         tQ8YReIe6RZX6iHDC21u9UFna5cjG15UI9uq7O6R9ToR+aW8G+Cu+o1F0FI4uBQTXaEl
         EeMA==
X-Gm-Message-State: AB4q+uHdRQyKkA5pW59aRO2o6Hp8rbxrz86nZKRZJL1AfUSES9Iniw3z
	m4wCWRTombWB873RTRhiHTBNrqQzAveYweEtdSY62yRlSykePaG26kxYLMzx+uzKqSVyA8OB8Fw
	sGcZNSMapspCBf4anjJiVuCmvuzHlSmTlHtpZ0Uu5aNXI6S/Mnsi/cca71DspNSiqQtUngCJKwE
	SGZBk=
X-Gm-Gg: AZFdTZdSzNNnU39pST6yFvMGqizj/zV7Yj68Kpt4pcH+4nmoMTV4CLjys07II5BSzsl
	W0YYQIEyaHCH9VWqXG6VmWOS4ctgpPlZvJ5HIH01EgS86MtljRN2wp5TtK9L7eXg4kDJAHi0Qtb
	puTLVaUNnA37FfvxegSwvAvRHKEOiDY2U8OI/g/V8hRxreOiMx1qpv8djZFV6Gm9tLffl58YCzl
	QuqyOhPohhr+dVrHdg5L/qKd+pLbGlo2zgPyobVEt63kS1B3V6j8j6GwkTYG3Kk+28GsIOGrMsn
	NzhiGTbgk+VZALOkcFyDWe6S+L29zuBppqZDl0hdADI/fx/AQxoz8djho1cXsDOBm5bJ6V0n88h
	mBG4O4uVFabX4gROZptdngReHtv+P+E9KgrP7JfT9cez8qV/EOT3MF4sfo7bqtwIojF3K9uWdwC
	1ttsWl1dWO+doWQCePZQWq9fOZRyv8SWXbnkntM9ib
X-Received: by 2002:a05:7300:8ba9:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389fc9756d3mr10878901eec.30.1797324726172;
        Tue, 15 Dec 2026 00:52:06 -0800 (PST)
X-Received: by 2002:a05:7300:8ba9:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389fc9756d3mr10878879eec.30.1797324725534;
        Tue, 15 Dec 2026 00:52:05 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm3002547eec.28.2026.12.15.00.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:52:05 -0800 (PST)
Date: Tue, 15 Dec 2026 16:52:00 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
Message-ID: <ayD_sKHHlL97UG0f@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
 <sashiko-outbox-270217@kernel.org>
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
In-Reply-To: <sashiko-outbox-270217@kernel.org>
X-Proofpoint-GUID: S4HxEJ1YuneJO_iIQNcRAzxSYEPnAgnc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfXyvGsbecxuXyP
 RlEIdtMoZds9ArlqNa3ZYE7bDPZpWtArNOLJrI/KEEP43WkP7uZmi3ahssG2gQMPSQclxmOF9Ra
 DdtJqCo1Zbdcsl6hLEukbqgVApQoqCLHLMQMBxMGSEA78FdmpUeiGQK2JC5MQf2cz2xDpWQbTW+
 BHUOhyZglcw1aipac90hiPp7DeuNF4T5rD+7uHIYDj1Xr2narKFEg9mEiNUeNtlClGV0g4wyYl7
 ITqDPbNbCp1X9GShuU0vPwFnoBW0lry4G27sE9So4jHDdfwyPGvCznRHMHcRnDd7QXmcG/rOzfM
 UxYqkax4IOFFJEKpnYnlqlVfeGKQLP7pWwNFiTX8g3Up8FW7FWEIGT6XoMUoyff4YHNg2Vmbf3K
 28K6Y7M29n09mvuUVpippy6QCdWEYBJUj2Knc0Qm5J3N3YMid8fNHr6nLMywnjlQ7cOggwLVvXB
 tiOtEDef0LCC12WKL6Q==
X-Proofpoint-ORIG-GUID: S4HxEJ1YuneJO_iIQNcRAzxSYEPnAgnc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX4iw5LcPTYtr2
 Acnuc5ByTJTyR1sexYafBIDZBykeUZgA8INiHfB88fU2VLTEqba1lGwyw1mvkPZeLPQNKraHBF0
 80osCI+osuMf6wOHNymHbybNTOx4VBQ=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20ffb7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=V9B4jxtMo4bz0mkpIjAA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On Tue, Dec 15, 2026 at 08:33:25AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm/a6xx: a6xx_destroy() frees BOs while worker and IRQ
>   are still active
> --
> 
> commit 98e6962edbf79e0cae21d36d98f3aeef899f82b1
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
> 
> This commit frees all preemption buffers and shuts down preempt_timer in
> a6xx_preempt_fini(), calls it alongside releasing pwrup_reglist_bo in
> a6xx_destroy(), and avoids re-allocating pwrup_reglist_bo in
> a6xx_ucode_load().
> 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > index 32d09626d379d..dfdcf6c99f0b4 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> 
> [ ... ]
> 
> > @@ -2364,6 +2367,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
> >  	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
> >  	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
> >  
> > +	a6xx_preempt_fini(gpu);
> > +
> >  	if (a6xx_gpu->sqe_bo) {
> >  		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
> >  		drm_gem_object_put(a6xx_gpu->sqe_bo);
> > @@ -2376,6 +2381,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
> >  
> >  	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> >  
> > +	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
> > +
> >  	a6xx_llc_slices_destroy(a6xx_gpu);
> >  
> >  	adreno_gpu_cleanup(adreno_gpu);
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> > index 1ce224a347cc2..35f6204f47619 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> > @@ -368,8 +368,18 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
> >  	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
> >  	int i;
> >  
> > -	for (i = 0; i < gpu->nr_rings; i++)
> > +	if (a6xx_gpu->preempt_timer.function)
> > +		timer_shutdown_sync(&a6xx_gpu->preempt_timer);
> > +
> > +	for (i = 0; i < gpu->nr_rings; i++) {
> >  		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
> > +		a6xx_gpu->preempt_bo[i] = NULL;
> > +		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
> > +		a6xx_gpu->preempt_smmu_bo[i] = NULL;
> > +	}
> > +
> > +	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
> > +	a6xx_gpu->preempt_postamble_bo = NULL;
> >  }
> >  
> >  void a6xx_preempt_init(struct msm_gpu *gpu)
> 
> [Severity: Medium]
> Can recover_worker() still access the freed preemption and pwrup_reglist
> BOs while a6xx_destroy() is tearing them down?
> 
> When a preemption is in flight at unbind, adreno_unbind() calls
> adreno_system_suspend(), which times out with -EBUSY, resumes the DRM
> scheduler, and still proceeds into a6xx_destroy() with the GPU active.
> timer_shutdown_sync() prevents preempt_timer from re-arming, but it does
> not flush gpu->recover_work or stop gpu->worker, which is only destroyed
> later in adreno_gpu_cleanup() -> msm_gpu_cleanup().


I think this is a separate, pre-existing issue rather than something introduced
by this patch. this should be fixed by other new patch.

Thanks,
Yuanjie


> CPU0                              CPU1
> adreno_unbind()
>   adreno_system_suspend() -> -EBUSY
>                                   <softirq: a6xx_preempt_timer()>
>                                     msm_trigger_recovery()
>                                       kthread_queue_work(recover_work)
>   a6xx_destroy()
>     a6xx_preempt_fini()
>       timer_shutdown_sync(...)
>       msm_gem_kernel_put(...)
>       preempt_bo[i] = NULL
>                                   recover_worker()
>                                     a6xx_recover()
>                                       ...
>                                       a6xx_preempt_record_reset()
>                                         preempt_bo[i]->size <-- NULL deref
>     adreno_gpu_cleanup()
>       msm_gpu_cleanup()
>         kthread_destroy_worker(...)
> 
> This causes a NULL pointer dereference on a6xx_gpu->preempt_bo[i]->size
> and use-after-free writes through the unmapped vmap pointers.
> 
> In addition, gpu->irq is registered with devm_request_irq() and stays
> enabled throughout a6xx_destroy(), so a6xx_preempt_irq() ->
> a6xx_preempt_trigger() can still dereference unmapped BO vmaps and
> program unmapped IOVAs into active CP hardware.  Because
> adreno_system_suspend() calls resume_scheduler() on -EBUSY, the DRM
> schedulers and ring hangcheck timers also remain active until
> msm_gpu_cleanup() tears down the rings.
> 
> Disabling gpu->irq and draining gpu->worker and the ring schedulers
> before freeing the BOs would close this teardown race.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com?part=4
