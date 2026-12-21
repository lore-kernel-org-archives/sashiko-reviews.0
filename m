Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849372;
	b=J+QCLawruiPaKLqx7j5e0FUPsew8+5jmuMfglDVcmvYzsR2/P09tQjaPRpeWeUYKSWSd
	 spRP8uko7Jo/1vDqe/ZvCfiSSGsLOqn21vU+tXI74YpytAe187mVwTH/Y2tBtTxhwUO9F
	 jgz8cnOfea6kD4EOm+DJApI2vdL1j9Hl6zndA/4MxiZ7MKDDR+L3phN+8odc+1ckHsrp4
	 VMW9e6kcn8vRJa+dj9z9mlss7mGR3kuMI/obU3Nq3Up3Tu2nCDFyjjRtMBcb5ql0DEEQX
	 PTJEFVC80jOKqm9NdGuIYwIeuGJwEeceT3Bt9/hyKKoEhc03dC75E8SLKAfzJncZ+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dERigqoPEABufHjoaFIG4r36tawBsW81pN8+nUgAAk0=;
	b=HZ+Ics/ISKrDkrfvG4yYiL8oDxTSczTi4BJ+cLQnnwRCIYWuW3vqNtRXXFBCMvqiuPD4
	 z1iJBNclP8DVD8VjqSSCML0wzGVJvR++4ASW+O4H1MiHerNM+cnV2Jf401ALS17YC/8bj
	 QT2ieMya5ypnk4SpxEtAQ/L1o9X2B0VuVmnTHe/bSSDjJyBTLYjqfy5AjiKn2TC/QSXqA
	 Xvv8h+OGFihP8ihDl7GDwpsZFq5KG2b2cVI6DPat3spRETxFCpL66qwC6bW+nAQRw2qom
	 Ja1RRr0C/NDbVjD0CGhSDLlwMVaxCV3TksZZEcqHT31W0VQO168HgkX8xwYtCjPuBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq5WzF11;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNT3FlEj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A08606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq5WzF11;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNT3FlEj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhM32695732
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dERigqoPEABufHjoaFIG4r36tawBsW81pN8+nUgAAk0=; b=pq5WzF11oMlmc2/j
	xSbz/8N5/HgYXntVamYIp5JOpkhupRNPaRXhNYbn5Pn5RN56bi3H77gtKEvFbm9o
	Hls9cYbwupVkZRTlfIcurNBsl+IRVKdPJzr0+hwn1k7L+PuxD4vQmyJkNSun7pcg
	6NGPIDUVsrlfEiOCEf7O0zsM8YNnAHNX0RsnQzaHf+L8+AUWXRE5eM6JnYuFfWWC
	YU/gaSlfub6SKs/Nis8wIporkMDY8QfUOexI3oxcUZDZ+mEJGAEm0dEbripaBLRk
	tk5b0xDnKNL0/2Uc3iDDY4/qkisngbqedMR7GS4LZUQZ09N2wFkiXoqDe1GY0H7t
	OnU3Uw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jru0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:36:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2873163b3a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 02:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797849370; x=1798454170; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dERigqoPEABufHjoaFIG4r36tawBsW81pN8+nUgAAk0=;
        b=gNT3FlEjr1+I55j/lnU1N4MLb2t2wev7xw2kx8w3pDpNTOfDv2MQ3wo0/9VRKCkocW
         Odqht2YWaJBOIDZ2jIpC4N0Xg5+ZRdnoeRdi3Ejn818SEwYB1b9tRMEaE+EhBN+cWer3
         OQAndsDMFiHIyGlsriYcnPfVZzMSMieT1vDsgSs97NDjPfQBQH3/drh009sxf+R38YE2
         qwqRDuBQjocyB9SWyX7dpvoCOiDAO5yF0wokBgraMG5f7nRFKn93xzJiPZTeNhbp6fP+
         STWmUlBH4TF6qN/wRcI2hTOXvoNT5yoZK0SH2iKoKLallYI7h6w/D84tQTwt6kEwmHQZ
         TI+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849370; x=1798454170;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dERigqoPEABufHjoaFIG4r36tawBsW81pN8+nUgAAk0=;
        b=G1Zk08rjeRcN0A3sabJsO8VhN1KxanfxbHW5J3eMdEnISPnfSJezkcOx3IbCkvMqyT
         OPCtMGCFr0FKRQ74rNCzxuysCjB6ziHgfL/9Pum3AXLTnlNnlDDUNQQNsoIdxybLfSg4
         00vTLYf8GPObYVD+aiFaCH8qowVZ5UOTqQ/vI6cD9LmBS2RyjtXFFgiXPFJl5mOeYr6o
         JLMjFDAOxC0l03lDWZuA6vWMDDwb5gKUc5L789LYQpzXhvO3jTzKaCdBHX3jSfPOsDBy
         ccitoFOw9lYIIO6AyonsYV++/nEgzoXZCqORUeCaUGpRKeIb3MlDJlyrrZDZWjZEP54R
         EkKw==
X-Gm-Message-State: AB4q+uGoHSecroq82SOd5M6yVcbif/HCwlmMDYUicrQv8Un1p1MR9Xra
	bjNK7VBUTEnLNLBJhL5SV2U5N9Arq1lvG6y+6uuvtt5xTE8OivR5yleznnPnX0pb+hPM9UPDHTM
	l/Kg0pns0ZhBPLLDVr+G5Ce4sHzSEP5CI+tl6tRkkGeDYYL0p10WZGC7j/8IN519euOJG2AK3Bm
	jVIuE=
X-Gm-Gg: AZFdTZeTNA+7QNpLlMSJJ2s0M+94tsthHe0wrqpmNj0NPj325Bs2iVcCblUmQqo6PnR
	4apFiDJitoKFjM2qod5YKaAmEIdCrVe19qpFjxkxhAZVm3s0INWJg6rPjegBVA8dMjDqet6LWSp
	SOmLVM67R0uZogG8a1/TrroCInB/3fcrzJgKUDmJFqH19kztWk78nTGNjEKV3kDqrkhMBpcSPNY
	Nmssm3vEsaFdkjpU4hSyA8/kRE59XiniSC3SzB5QTPZ8dIght4aFgq9JQhq1peeziS7xGG7lXDN
	UlX53as4VQmxyMp/MfVveRQwEmMjlaev6ktOVZmh1nGs+Sp61XHrxY0O+taxkEyNQ9UlN3HvSrK
	p+/qTOPKiXo57fQf9SPBr/qubjne0903fqB3DdibxbAXNrNr3+fZBdPNS2z8OBAkq2xZJils8VK
	ihZgGEDeNfIZvhXBbrzYyBD7zqTS0CTcwRIQncEdqG
X-Received: by 2002:a05:6a00:17a0:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8f2460f2033mr5463833b3a.44.1797849369791;
        Mon, 21 Dec 2026 02:36:09 -0800 (PST)
X-Received: by 2002:a05:6a00:17a0:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8f2460f2033mr5463811b3a.44.1797849369209;
        Mon, 21 Dec 2026 02:36:09 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm5195158b3a.16.2026.12.21.02.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:36:08 -0800 (PST)
Date: Mon, 21 Dec 2026 18:36:03 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 5/9] drm/msm/a6xx: free the ucode BOs when loading the
 GPU fails
Message-ID: <aykBEyMsLRJKWx9N@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-5-edc3853202f8@oss.qualcomm.com>
 <sashiko-outbox-281345@kernel.org>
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
In-Reply-To: <sashiko-outbox-281345@kernel.org>
X-Proofpoint-GUID: zJ3ldik2sAWJQjXF0CaA7NL5w_c-gw80
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX1na++xx/bILu
 DeL2EkJfYxvUYNoSBD3wCDs39AdDCPDTlJzD5Dn9CmTHXUbZjGbHwS5Ts6cfSJdSzbHQ3bEgjQY
 8JJLsAJmr6hj84O31HOBhXYZPr6CgHI=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b29011a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=TvrAYtA8GY3KMglWDfoA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=IoOABgeZipijB_acs4fv:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: zJ3ldik2sAWJQjXF0CaA7NL5w_c-gw80
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX8G0t2PrZdFot
 nJs7+aHzymq8pCoNobrOJAeuGNMxHY4M62u8vjLbnqfW3M5go5fXXBzq9PQyc+XhCua+DLPmiWf
 nIK0JQTNs70d2xf4iwldp/8oaxrRTBqlo01rFdNvyOObSGXJWJKyDJgkqJuxVaqVD3CSykoJQ2n
 8uuiyVBXvFnF9Fi9z5LyMjek4gvr/n/+TUJWTCj53PfTAOFN/MM8oyFjhme1mMIYQP+oJca92iC
 fTDDrwUxeUuxLNS97RI2vHF4++hjYb0e2bV07btUHJdcTK+QkY3J64pZ3Ea7d1ZLHQiVGsTKxkv
 K1q7cDkkgCTr08qXq1zHQm1uB328/6ZMbYT68OfYf+UcQJMO7xhm4VIfg61neF6b0j1M9b2OnlW
 ZHCnLyGiHmlKbCF+Y5NAZzFB/RqwfdKr7AYLEXhZL1TwnQzdkJcv/mmvrFioGPOfst6BvHvOrS6
 3RKorbrpKOxBe4KIYhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On Mon, Dec 21, 2026 at 09:33:38AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/msm/a6xx: adreno_load_gpu() unloads ucode while GPU may
>   stay active
> - [Medium] drm/msm/a6xx: unlocked a6xx_ucode_unload() races with
>   a6xx_get_rptr()
> - [Low] drm/msm/a6xx: Fixes trailer cites unrelated pwrup_reglist_bo
>   commit
> - [Low] drm/msm/adreno: commit message and ucode_unload contract
>   mismatch
> --
> 
> commit 7b071732e7e3b2481179e71484f8f0f56cf71ff5
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> > drm/msm/a6xx: free the ucode BOs when loading the GPU fails
> >
> > a6xx_ucode_load() runs on every open of the device until
> > adreno_load_gpu() succeeds, so it is called again if anything after it
> > fails, e.g. hw_init. The SQE, AQE and shadow BOs are therefore only
> > allocated on the first attempt and kept until a6xx_destroy().
> >
> > Free them on failure instead, through a new optional ucode_unload hook
> > that adreno_load_gpu() calls when ucode_load or anything after it
> > fails, and use the same helper in a6xx_destroy(). A retry then starts
> > from scratch, which prepares for fixing the pwrup_reglist_bo leak.
> 
> [Severity: Low]
> Does adreno_load_gpu() actually call ucode_unload when ucode_load fails?
> 
> In adreno_load_gpu(), a failure from gpu->funcs->ucode_load() returns
> NULL directly without calling ucode_unload, relying on a6xx_ucode_load()
> to roll back its own allocations.  The new ucode_unload callback in
> struct msm_gpu_funcs also lacks a kernel-doc comment specifying that
> cleanup contract for future implementations.
> 
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> [Severity: Low]
> Does the Fixes tag point to the right commit?
> 
> Commit e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx
> targets") only added the pwrup_reglist_bo allocation, which
> a6xx_ucode_unload() does not free here.  If this is a preparatory patch,
> the Fixes tag can be dropped; if it is meant to fix ucode_load()
> retaining BOs after adreno_load_gpu() fails, commit 8ead96783163
> ("drm/msm/gpu: Move BO allocation out of hw_init") introduced that
> split.

Fixes tag: will change to 8ead96783163 ("drm/msm/gpu: Move BO
allocation out of hw_init").

> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > index 32d09626d379d..d419287c53f6b 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > @@ -1058,47 +1058,65 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
> >  	return ret;
> >  }
> >  
> > -static int a6xx_ucode_load(struct msm_gpu *gpu)
> > +static void a6xx_ucode_unload(struct msm_gpu *gpu)
> >  {
> >  	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
> >  	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
> >  
> > -	if (!a6xx_gpu->sqe_bo) {
> > -		a6xx_gpu->sqe_bo = adreno_fw_create_bo(gpu,
> > -			adreno_gpu->fw[ADRENO_FW_SQE], &a6xx_gpu->sqe_iova);
> > +	if (a6xx_gpu->sqe_bo) {
> > +		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
> > +		drm_gem_object_put(a6xx_gpu->sqe_bo);
> > +		a6xx_gpu->sqe_bo = NULL;
> > +	}
> >  
> > -		if (IS_ERR(a6xx_gpu->sqe_bo)) {
> > -			int ret = PTR_ERR(a6xx_gpu->sqe_bo);
> > +	if (a6xx_gpu->aqe_bo) {
> > +		msm_gem_unpin_iova(a6xx_gpu->aqe_bo, gpu->vm);
> > +		drm_gem_object_put(a6xx_gpu->aqe_bo);
> > +		a6xx_gpu->aqe_bo = NULL;
> > +	}
> >  
> > -			a6xx_gpu->sqe_bo = NULL;
> > -			DRM_DEV_ERROR(&gpu->pdev->dev,
> > -				"Could not allocate SQE ucode: %d\n", ret);
> > +	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> > +	a6xx_gpu->shadow_bo = NULL;
> > +	a6xx_gpu->shadow = NULL;
> > +}
> 
> [Severity: Medium]
> Can a6xx_ucode_unload() race with a6xx_get_rptr() and cause a NULL
> pointer dereference or use-after-free on a6xx_gpu->shadow?
> 
> If an SMMU context fault fires during msm_gpu_hw_init() after SQE
> starts, the threaded fault handler blocks on gpu->lock in
> msm_gpu_fault_crashstate_capture().  When hw_init() fails,
> adreno_load_gpu() unlocks gpu->lock and calls a6xx_ucode_unload()
> without holding it:
> 
> CPU0                                CPU1 (SMMU fault IRQ thread)
> adreno_load_gpu()
>   mutex_lock(&gpu->lock)
>   msm_gpu_hw_init()
>     /* SQE starts, SMMU fault */    msm_gpu_fault_crashstate_capture()
>     ...                               mutex_lock(&gpu->lock)  /* blocks */
>     return -EINVAL
>   mutex_unlock(&gpu->lock)
>                                       /* acquires gpu->lock */
>   pm_runtime_put_sync_suspend(...)
>   pm_runtime_disable(...)
>   a6xx_ucode_unload()
>     msm_gem_kernel_put(shadow_bo)
>     a6xx_gpu->shadow = NULL
>                                       msm_gpu_crashstate_capture()
>                                         ...
>                                         a6xx_get_rptr()
>                                           a6xx_gpu->shadow[ring->id]
>                                             <-- NULL pointer dereference
> 
> a6xx_get_rptr() checks hw_apriv and has_whereami rather than whether
> a6xx_gpu->shadow is valid:
> 
> drivers/gpu/drm/msm/adreno/a6xx_gpu.c:a6xx_get_rptr() {
>     ...
> 	if (adreno_gpu->base.hw_apriv || a6xx_gpu->has_whereami)
> 		return a6xx_gpu->shadow[ring->id];
>     ...
> }
> 
> Because msm_gpu_fault_crashstate_capture() still captures state when
> submit is NULL and a6xx_ucode_unload() leaves hw_apriv and has_whereami
> set, this causes a NULL pointer dereference (or a use-after-free if
> msm_gem_kernel_put() runs concurrently).  Holding gpu->lock across
> ucode_unload() and checking a6xx_gpu->shadow in a6xx_get_rptr() would
> avoid the race.

If the fault thread gets gpu->lock first, crashstate capture
completes while shadow is still valid, and ucode_unload() runs
afterwards. That case is fine.
If adreno_load_gpu() gets gpu->lock first, ucode_unload() frees
shadow_bo and clears a6xx_gpu->shadow. The fault thread then
takes the lock and a6xx_get_rptr() still dereferences the NULL
shadow.
this is a pre-existing issue.

Thanks,
Yuanjie

> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
> > index eb96a2b35518b..f3e4395b4e142 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_device.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
> > @@ -133,6 +133,8 @@ struct msm_gpu *adreno_load_gpu(struct drm_device *dev)
> >  	pm_runtime_put_sync_suspend(&pdev->dev);
> >  err_disable_rpm:
> >  	pm_runtime_disable(&pdev->dev);
> > +	if (gpu->funcs->ucode_unload)
> > +		gpu->funcs->ucode_unload(gpu);
> >  
> >  	return NULL;
> >  }
> 
> [Severity: Medium]
> Can adreno_load_gpu() unload the ucode BOs while the GPU is still
> powered on and running?
> 
> If runtime suspend is blocked on the GPU device (for example via sysfs
> power/control set to "on", which increments usage_count),
> pm_runtime_put_sync_suspend() returns 0 without suspending and
> pm_runtime_disable() leaves the GPU active.
> 
> When msm_gpu_hw_init() fails after starting SQE, a6xx_ucode_unload()
> then unmaps sqe_bo, aqe_bo and shadow_bo from gpu->vm and sets
> a6xx_gpu->shadow to NULL while hardware is still running.  A live GPU
> access to those unmapped IOVAs triggers an SMMU fault, which runs
> msm_gpu_fault_crashstate_capture() -> a6xx_get_rptr() and hits a NULL
> pointer dereference on a6xx_gpu->shadow[ring->id].  Ensuring the GPU is
> actually suspended or halted before calling ucode_unload() would prevent
> unmapping active buffers.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=5
