Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531013;
	b=OH/HMOk5BJOakvSaxFGUiVWiSzjoAAsZBIEZqzAdJLpo1MB0+aWpa9PSiHsF1ptIUWsM
	 ACWb6ZpiN6b+kfMCu0/YG7fhzVUbEQ36oSobwk+mJ/qo2hN0XPS/y0kIZZC8NvjpLahng
	 tPmC1VjDDFtYJjXhaaK0MjNXFhJd4EaRzx5pxwrK/enh4pqlkYGUPmyWSafqe06G4VRR9
	 1DmcKKDpcXJ/vrpK75fDiSu31iXKsfRvx/ufrRgg0QLdVuSdBZazBWoocEG+MG23smEK1
	 8hXJE0EU6tDvekoRAuFOVHIzj0my7yZ9y8YBxnahF50zSw1phJ70SvqibAJLnXqfO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=;
	b=w70IFd/345Gda9xMWaif3yl6aMSYZcrLthnjOxnkVfTTTnIAA4w+TdpNvZflZ1b0XZDH
	 +OF/RzzB82e1xw/iWePUZQlaLQj/ZD2sHFMS9IEbzR0+bIipkb+hMQylrG2wLKhuTNEOR
	 9apAdaQIH/alhnfiWJXMOGqfO6Ly8P/H/NkNwTOPAy+tjQYMubqY5faEZE701bbqPki7X
	 gueEhj5Sky4VT1ukYNlxuQQUwE6xm1aMfnIcbWFRKqNrCjMVmXArMs4vtopslPe3r45nF
	 2tdd7AlUtB1wLVQ9gNQJNFKkPKDA70sUymD7LMijXJEl14pw0SHmYQmwmovxg8jQXQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5ynpZeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MI9y8evo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D57606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 07:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5ynpZeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MI9y8evo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kZnf2405465
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 07:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=; b=L5ynpZeb4w4jVcvi
	CVbA1fR0zJu1ZZ/HytBfFhaG/iMTGf6OngNdUIvWcfhOkE5I4nOYQhR4wqVeCrku
	Z19Cpo8YH/w1UE0t0UA94WZnG0+9O1LOv8bUxgbqUoRHuhqUEpC9ZZPj8uLmSaUi
	rBtiGA9h2lIT4kZcHEq1etwDBlDZ9VNzF1FVvCSHES36ZTmEEy86AZxUUbbhFv5s
	QC6F0Ur326ngD5SQHjFqRWucNykIvYDqJx3BFrDtqbWCYplmfMg45UkuXr4ZEUYd
	Slt7CzpzQFFBZYqvCpxpDRUluQ4ENmllnozzB/No3wKWDA/6QjFvQZPGHIjKqDZU
	++S7ww==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qhk8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 07:56:51 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso6807745a91.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 23:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798531011; x=1799135811; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=;
        b=MI9y8evoFQd5zrcQQ8PZ0m7gY4/iKYufuYPraCEbZAoxNv+FMR16jwALk3P5QqZ33o
         YcQxrHxzbdIpK2z0Ulffe+pEiFztF9SSxMmQMyN98OOo3PdXSXy2uInaaNZKLi2cXLzv
         lu4l/dZv8FCoeMTPJgvh8SbfogaeseT0qIt0FRC8RtR++Uqu2kn3ut/gbHCiGwcwClHW
         4voLab48JqCkK5AFjP61WGOMRObiDIlunZn3b57BS08oWAZPqZwYc5qWY2YXCKBhQY++
         wCd/JqTn8UcqdCLJHxvY7gxOaGU9kI7+biHdClSv2c0boRfoIaZjBkRt0hFxvRniARab
         7SPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531011; x=1799135811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=;
        b=RKkJHhqZEJ+NrILBQ+OspjR8/uL3xGlJWa55gguP/vRpQBHRHIfHOh9Y2q4ef3rFyt
         0p012voKHRyL9k7DLwauG761DTbF3ZSp/XvrROBjh+GYuTays5jSwXnXh1u1M3t5C7yc
         YgqKwYK5zOvfaKYqsGmcZBowXAoqOArYVJ+1xDUWHw4QHaPIVN0HM2VQ+ujTqQNSYwlL
         yoW5FRV8xIxfUGjTbKUddgf2+gwyLF+ZaK8LWtLicnYn+NGdWuzYRN9bYfM/XVeyeo16
         S82z6XYmhmPbqhMn3cB0gCH33XQuKrTwKJrbbacPpdE0CdzFJkFq6LcrEptZM+zhuzDi
         AZTA==
X-Gm-Message-State: AB4q+uGChMLddqT5kNaoVqum5b25++11gV7VtRTNyiIFtzZT0+qc292R
	iZapm2TgQzqjmz6L8Y9/Dbw3e2pnPLGD43FoiBZATLppWs+d5xZLJIc1IjaGMJ4Aj74F+89AF2Z
	ATSQwgBXBQSFygrjYNsggzC2dm5IthOCShzhHBdemt3Y1Qt658aJk+wNdqM/GdNlo4UgsmwBX9a
	CSQc2ydP2O
X-Gm-Gg: AZFdTZd83oQli/58imUYNerZzg+IHGE695NGWh7gugm0VnVnQmkmKjg4LxhHa2QX0ZC
	wdkXcNWZ4kG3/ypiPJX2ooXup+LaAi9WIxGkdUO62VfDunqF19YzvX6SJPzoj/uNfDWuHTRiNns
	eBuM7jzNYTQuH2826hKd3TZp1jI4BBbD7tbpDd91Qohrh7o8IJGUe3WdxUL/KCRkku6Sx8ymUsd
	MiiJ0YO4axj12j8/v3JZpJI6v1zhNKyIPurnhP6aCCyxyzz5gsFJoTs56AH/o9h9qzo9gX5rWle
	1NtDrSsC0Yg8OGUUawiemurKhLiMTA+DnSR4kMI8dqlAtC7ctuomYqGlWRgAztnDOzOYWW2SgaJ
	Rs6EeCK+4xhS6ZOK3aFJ9OEn8Gokvi/FeaDAF+imz6APAZAPVfgoP7K0McJmYBRLOUciy9gYqlo
	chixjvnX9/lXtIDYOR+kyFeZ19JgRvIZSvX1y+JMY=
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr7287456a91.65.1798531010687;
        Mon, 28 Dec 2026 23:56:50 -0800 (PST)
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr7287437a91.65.1798531009987;
        Mon, 28 Dec 2026 23:56:49 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm27054919a91.1.2026.12.28.23.56.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:56:49 -0800 (PST)
Message-ID: <98b8b9c3-95ec-44a5-83e5-b2bf389d3e4d@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:56:46 +0800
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
Subject: Re: [PATCH v2] iommu/qcom: program the context banks on every attach
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261228-qcom-iommu-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com>
 <sashiko-outbox-290208@kernel.org>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290208@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b3367c3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ENebYK_4SnnK9wfjDYUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: RS31AG4XoBeX7o1lGncoFDLiUzzeaP4P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMSBTYWx0ZWRfX7xNPpYQwPLd7
 sNC3OqJf6KBHjLTi1q0NxcYMX27c9RkBqXAItxTRwFw02YRnzy7X10djgF0SE7O+E3NWRNbKtmB
 nRiApoqRrf97xKRvJs8woNcOM0lc+D1dx2A77+EtBNWTgqsf7QyaDW2D403pXvZSQUc4cV+fcxM
 h3AjAVN1ADGEu0A7Rf6CFfisK7LQfTeHJA5YtslAriPK8KEHHBXgKYm82iZqDilctIgEqsYVMQS
 z1oyI6DDkj144kOQwvJhBtAbajOOklw+ss9TtId8aQaIn1POD0K5j0djuHBTg6IZzUynyqnttUT
 7fyfXhyeMDhVuG+4XRNhKj0IGPK56KPcIPN47fISqBgtaLqukInFxcbT3UmWz93Zh8apt9Vg1dD
 aJHSbkW01H/PZkHA5KmWoqph+4xjxzzlB3dwHN3MzbjAA01JqLny0iIIWZvqXyDW0UTUinLKqbX
 FTsCLn3Vm/WVuy6ghWg==
X-Proofpoint-GUID: RS31AG4XoBeX7o1lGncoFDLiUzzeaP4P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMSBTYWx0ZWRfX3YxrFPG4NyRD
 +FDtYSQ4Ion72QS4pujNS7EiZDFSSx43fmBtvMOUknfI5X8H+S1hXRxq/53Vkmz5Sjx/VSDfWrI
 h9rtK7tBGvYbSOkOCALL9YQz2Z5UBkE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290031



On 12/28/2026 6:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] iommu/qcom: domain-wide TLB invalidation inside per-CB loop

Agreed. v3 will be based on Dmitry's series [1], where
qcom_iommu_program_ctx() invalidates and syncs only the context bank
being programmed, after secure init of all banks.

> - [Medium] iommu/qcom: missing write barrier before enabling
>    ARM_SMMU_CB_SCTLR

Patch 4 of [1] makes qcom_iommu_fault() skip a NULL domain, so v3
drops this change. A handler already running during the switch can
still see the previous domain; that predates this patch.

> - [Medium] iommu/qcom: DMA bypass window widened by TLB sync in
>    qcom_iommu_init_domain()

Patch 13 of [1] halts the micro-MMU while context banks are
programmed on the instances that need it. On the others the bank is
still disabled while it is reprogrammed, as on a first attach.

> --
> 
> commit b528fcadb1051c3411603d6b183fee4b8c6dca2a
> Author: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> iommu/qcom: program the context banks on every attach
> 
> This commit changes qcom_iommu_init_domain() to reprogram the context
> banks, invalidate the TLB, and update ctx->domain on every attach to an
> already initialized domain, while keeping page table allocation on the
> first attach only.
> 
>> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> index 7ecbf659c6260..e194bca6c6576 100644
>> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> 
> [ ... ]
> 
>> @@ -251,6 +259,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
>>   	domain->geometry.force_aperture = true;
>>   
>> +program_ctx:
>>   	for (i = 0; i < fwspec->num_ids; i++) {
>>   		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
> 
> [ ... ]
> 
>> @@ -303,20 +312,27 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
>>   			reg |= ARM_SMMU_SCTLR_E;
>>   
>> -		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
>> +		/* The previous domain used the same ASIDs */
>> +		qcom_iommu_tlb_inv_context(qcom_domain);
> 
> [Severity: High]
> Can calling qcom_iommu_tlb_inv_context() inside the per-context-bank loop
> access later context banks before their secure configuration is restored?
> 
> qcom_iommu_tlb_inv_context() loops over all fwspec->num_ids banks and
> polls ARM_SMMU_CB_TLBSTATUS for up to 5 seconds each.  On a multi-bank
> device such as the msm8916 GPU, iteration 0 accesses the second bank
> before qcom_scm_restore_sec_cfg() runs, risking an abort or timeout.
> 
> This also bypasses the ctx->secured_ctx check on mixed devices, flushes
> later banks while the previous domain is still enabled on them, and scales
> as O(N^2) in invalidations and sync polls.  Invalidating and syncing only
> the current ctx inside the loop would avoid these issues.
> 
> [Severity: Medium]
> Does running qcom_iommu_tlb_inv_context() before re-enabling
> ARM_SMMU_CB_SCTLR widen a DMA bypass window during domain replacement?
> 
> Earlier in the loop, clearing ARM_SMMU_CB_SCTLR drops ARM_SMMU_SCTLR_M and
> puts the bank into 1:1 bypass mode.  Running the loop on re-attach while
> waiting on qcom_iommu_tlb_sync() widens this window during live switches
> like iommu_replace_group_handle(), letting DMA access arbitrary memory.
> 
>>   
>> +		/* A fault can be raised as soon as translation is on */
>>   		ctx->domain = domain;
>> +
>> +		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
> 
> [Severity: Medium]
> Can qcom_iommu_fault() still observe a NULL or stale ctx->domain despite
> reordering these lines?
> 
> iommu_writel() wraps writel_relaxed(), which has neither a compiler
> barrier nor a hardware write barrier on ARM/ARM64.  The MMIO write
> enabling ARM_SMMU_CB_SCTLR can become visible to the hardware before the
> store to ctx->domain is visible to another CPU handling a fault:
> 
> CPU0                              CPU1
> qcom_iommu_init_domain()
>    /* reordered ahead of store */
>    writel_relaxed(reg, CB_SCTLR)
>                                    qcom_iommu_fault()
>                                      readl_relaxed(CB_FSR)
>                                      report_iommu_fault(ctx->domain, ...)
>                                        domain->cookie_type <-- NULL deref
>    ctx->domain = domain;
> 
> qcom_iommu_fault() reads ARM_SMMU_CB_FSR via readl_relaxed() and passes
> ctx->domain without READ_ONCE() or a NULL check, so an immediate fault can
> hit a NULL pointer dereference or use-after-free.  Using WRITE_ONCE() with
> wmb() (or writel()) here and readl() with READ_ONCE() there orders this.
> 

-- 
Best Regards,
Yijie

