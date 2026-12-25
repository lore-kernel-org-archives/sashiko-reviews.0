Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193016;
	b=B40Cu7uMMFIlHszqvrxtw1eblSSIVKV4wTzx6NEPlmc6xK3p9wU0TqIpOqIQbRU8ypp3
	 yl7KFiEzqH1waBALNJJFqX5YN0LM2gkkmxUamqzRfgELPQZ0b0yqQmP4ZfgAB1CR88+zG
	 QPXfUr5m8gDJ78jvOU3SdTHj5Hbrh/YjqJFI9vKlOLal0+1+pkQu5CFPiqlHHWwnDdfF2
	 FJ1jgrHigJVLU++uCASCMNRmD2I2VT5Svz7EmuuML5/A4VZTe7CldK4EkaIxBA41ZBQ3v
	 TWyBOUU5B/tk/3mpplmbx3K3hnaOe5vRXAZ1OrxdTz38OKKaa4KE6ODwQxWG73Ny6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=;
	b=nDkspxyXpaVPcbgTzL4zv/XLxm8WmHHTv32FRV/ycRl2lktudkOW2n2BeIjKsGVcz0sR
	 gXgWuhZJ1H9k5LmSqSZBntJ0pLdBhMh7nYjz6qfgFC8FBUnQRCi4zFK6R3V48YH93N5lZ
	 snhuKryR9RBkIH25GsveKZZayUu/bdwdGbAd/i/bEKS6BRFgD7yXtuHaHs02nahvDSQRg
	 N9FBRaAOdMr+dkP9X6xYyKVE+UGnJdJdvhnaFN3uNw2ukf439dlnU/H6q8aA0V75zyOc4
	 Gmb/JG7rlyGctiOp9AYyThL+MJhRo6+MEOlus8tNkKCaMWgYCh+YY9VuzMH4mQRsQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wx1sfrcK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN5RPQCV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B2C606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 10:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wx1sfrcK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN5RPQCV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86lNO1515631
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 10:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=; b=Wx1sfrcKxi7ej29Y
	t1tY4K7mkEbTJI0Fm39RyxbAmKs/PDkDDQV9UwzFvbtIusB2/RGSYn7xVQlcQjPK
	hMclHrmLyBgseYO9m4aCV1Mik7UCukiauidOmk8KhL4S5wdvTlsxr1xUAfRjYA+Q
	sL0pbwTPcykzk2KtHSWNgaEKGv2PlpKVfwak48ebz32XN4fRgZeNv37oBjZ7on4a
	++FEgFv4Z3AT8GYypWMcZ16SRkHbjVEjuDTk4JIISI0Q9se/vbvpz9usaNdp87YN
	4bpqxag5Ro5tiMU6IcSp7V98lx3aWrpiNAdepuf1OHH+KjeVu+4VqunN5FFlJGys
	lxJVRQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v0fvb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 10:03:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so2130261a91.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 02:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798193013; x=1798797813; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=;
        b=iN5RPQCVfiNSxwI5eQ19Wa/1SI0nx0NtQ2uJbHsJRRff9h8IG6VSfj0VK+u35xu4Tt
         X24psBObiuGyXF24FSbGvHSzNuIYD8QiwYp08tHvpIiORrYslMy/IbfB7+htFrzobBwV
         0bpb0PQbkAfX7yZ0PeoCYDmCIREyMN8NdF04FDPiZkUQDU6bKbwbHMB2krJZH5y/vh9z
         m56OCQcozSnoPmfWMAkj9YKifsusKiUsnE0984fwSHGbC/iDuU9VwAkOo1bAvU0qiKiI
         UsBDF0dt5GyMq9Kzv/f3AqNYprRS3X4+BkdgzSVW9YN9sifoftsZerxzHgQURAKGrvKS
         hb3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193013; x=1798797813;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=;
        b=J642fUrHdrLEVmI2N9ZQ6tU1Z1J8o0nEy4M9JVbr3QGdhJo0RZTHDIZexUsts8Ir/R
         IJM1jbRhhqnbj6djcnyxr+nyuhwXEfjbU5pgu+bxMYfmWznm0fsezuucMEERkycqzO2h
         JPmIfiWOe93QB/dmMhthWgCm8coy2uZzLU4EQbVLEpZsph/DPsT3x4tTqRc0DNGuHnF3
         PtyMAn45eisEr5l/PvE45MfjzSJIJh38SF0nc+z/LewhA8xjZPA2wOegwow8KN15b4Ry
         FjTa/pc7V5+m3SRhP527NP2J+fEHQsUCA+GR+4FlThEOxwuPlKy/XVI1refW7BlRoomq
         U6KA==
X-Gm-Message-State: AB4q+uEqjg3RCTbiS+Z3QDTn5mZqGiyskyUGdDL9nSYzn8Otue+swstn
	lHyDjw4KcSDD3U3d/wVudV01S41WQ1d/2FtdlWKIrcVcLbJPC29I5079iY5+REgRYF/yoI4SN6L
	nXbtsV6gWWr4UFeHO0uhIUUl+Y5MAPYKOHAkfzfE+zfJj25s4W8DRSiP/AUd0gAitVe0SanDbUJ
	IerFc=
X-Gm-Gg: AZFdTZcBg9IUWk49jQGl8ydQ26kTLRpL2ZZj82R1vtTcj2fHvYFAFdNTYjF5B/cN6/R
	w6MvrM4rYV6J14JE7GDfgU1QluGQg59PEpkGQQ4/Q+EJoM6LIlvOrWkmJ/4kmckuzV2a3NXRihl
	o1xE2F4OwxOrQjWLmvgKMXWbXY6XMQqwJHMLWWw1+qxKkBiaSDg/rkcm6+rNyRgXkTF8Z09Ccjj
	2gbPQUSMBFS669SoEWZbW08EopHnsjJ6lwakLsayELE35Jl7Zejn47uR4tbgr3d77XzbRTwAOlE
	U1pynYT82rz1EUwbNlC8++r8MigZ8rQ+NYOeSC+Y8uYea5YtWONViOrZOtJD4NmPvtxP0OffURE
	aO3+S0N7wCMSdqI/vtfcEhS8JJiEv5/vq5IUTmJsokwv55JqG5bphNA2gd7IHBzYHBr30JZrgdz
	0njMkpXHOS9H7hmtbH2TycvCxyn0gLH3+dTlDv+/X3DkIQW6lG/BQ9
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9006991a91.66.1798193013304;
        Fri, 25 Dec 2026 02:03:33 -0800 (PST)
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9006969a91.66.1798193012705;
        Fri, 25 Dec 2026 02:03:32 -0800 (PST)
Received: from [10.133.33.251] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm1455252a91.0.2026.12.25.02.03.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:03:32 -0800 (PST)
Message-ID: <50520411-53ba-486d-adb5-92e092a4ee21@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:03:29 +0800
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
Subject: Re: [PATCH] iommu/qcom: program the context banks on every attach
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
 <sashiko-outbox-287178@kernel.org>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-287178@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX/EqtB6eWZnGe
 M89tMbAfSoyvnQ9TzNMFBSuXBY3Q8zEMtZ7/pUCz3YCWbnmZx2dZR0AwMgR5pBpZyYEu8YKvhw2
 /QVXh/1lEx9s5UbiYe+l1U724eqCrXI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX+KwPQYDAMdj4
 R13NbhX3wnREQVCmpAYEJ5GLkp7VqkfbtCQPUvhNPyGs5s956FNcV07eBcI8P/D/JHkqYwgCHCD
 qqjFCdGy2dvswTcAvagZ+70Dd6gZADAk28BLxzy0l5E9jygMPfTtEfnW6uFuOVmZNFSo0mkBxt2
 t/p2C6dL2FBnUjb3z5MaLLW3TPpyOOQG3a5w33MngtrNw7ttSuCu4QPZQ14sk2USXLcA14FkKUh
 9zydG38DLyoS84P2z8VaxE8Mq5DhlICTcucB6psCf31iychrb9fkPxXFbPxOdErW12XaAK5Yndz
 sVWxMIqkgOZYMdNAH2ZjixMVG+FEZMmVzmGv0moh+YruetD/6xZ4OnUiSgATHnsv8ToFqld/TPj
 LeBM6/PxpLAanCQ+dgHmX4fyauq6qKR+AGe6/RU3EYwrJ1/9KcCUg2Qrbapo+czTobp3oKTkbLL
 ebj4mgKS0jFBakdaoEw==
X-Proofpoint-ORIG-GUID: mW4sHTzxNfmxv9aO6vTsfzYiM0hBeKze
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e3f76 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t7NBPV_DDdZHVMO5WvEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: mW4sHTzxNfmxv9aO6vTsfzYiM0hBeKze
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039



On 12/24/2026 6:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] iommu/qcom: re-attach error frees live pgtbl_ops via
>    out_clear_iommu
> - [Medium] iommu/qcom: re-attach races with concurrent map/unmap and TLB
>    ops
> --
> 
> commit 4e67ed87582172d33f4a2caf05bd80e94295ef1a
> Author: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> iommu/qcom: program the context banks on every attach
> 
> This commit updates qcom_iommu_init_domain() so that re-attaching a device
> to an already initialized domain jumps to program_ctx to reprogram the
> context banks instead of returning early.
> 
>> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> index 7ecbf659c6260..8e93e98241503 100644
>> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> @@ -227,8 +227,19 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   	u32 reg;
>>   
>>   	mutex_lock(&qcom_domain->init_mutex);
>> -	if (qcom_domain->iommu)
>> -		goto out_unlock;
>> +	if (qcom_domain->iommu) {
>> +		if (qcom_domain->iommu != qcom_iommu ||
>> +		    qcom_domain->fwspec != fwspec)
>> +			goto out_unlock;
>> +
>> +		/*
>> +		 * The context banks may have been switched to another domain
>> +		 * since this one was set up: program them again.
>> +		 */
>> +		pgtbl_ops = qcom_domain->pgtbl_ops;
>> +		pgtbl_cfg = io_pgtable_ops_to_pgtable(pgtbl_ops)->cfg;
>> +		goto program_ctx;
>> +	}
>>   
>>   	pgtbl_cfg = (struct io_pgtable_cfg) {
>>   		.pgsize_bitmap	= domain->pgsize_bitmap,
> 
> [Severity: Medium]
> Can an error in the program_ctx loop free the domain's live page tables on
> re-attach?
> 
> If a qcom-iommu-ctx device is rebound via sysfs, its new ctx has secure_init
> set to false.  If qcom_scm_restore_sec_cfg() then fails on re-attach,
> out_clear_iommu frees the live pgtbl_ops and clears qcom_domain->iommu while
> leaving qcom_domain->pgtbl_ops dangling:
> 
> drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_init_domain() {
>      ...
> out_clear_iommu:
> 	free_io_pgtable_ops(pgtbl_ops);
> 	qcom_domain->iommu = NULL;
>      ...
> }

Yes, thanks. I will free the page tables and clear qcom_domain->iommu
only when this call allocated them. A failed re-attach then just returns
the error and leaves the domain and its mappings intact.

> 
> Subsequent qcom_iommu_unmap() calls then pass the !ops guard and hit a NULL
> pointer dereference on qcom_domain->iommu->dev, while qcom_iommu_map() hits
> a use-after-free on pgtbl_ops.  Factoring context bank programming into a
> separate helper avoids freeing live page tables on re-attach errors.
> 
>> @@ -251,6 +262,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
>>   	domain->geometry.force_aperture = true;
>>   
>> +program_ctx:
>>   	for (i = 0; i < fwspec->num_ids; i++) {
>>   		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
>>   
> 
> [Severity: Medium]
> What serializes reprogramming the context banks here against concurrent
> unmap or TLB maintenance on the same domain?
> 
> Because qcom_domain->pgtbl_ops is already published on re-attach, an
> asynchronous unmap or TLB flush can access the same ctx registers without
> holding init_mutex:

Yes, they can overlap. unmap() and the TLB callbacks only write the
invalidate and sync registers, not SCTLR, TTBR or MAIR. unmap() clears
the PTE before it invalidates, and on re-attach I will invalidate the
ASIDs before translation is turned back on.

I did not add a lock: iotlb_sync() and flush_iotlb_all() take none
today, and pgtbl_lock is per domain while domains share the context
banks.

> 
> CPU0                              CPU1
> qcom_iommu_init_domain()
>    mutex_lock(&init_mutex)
>    iommu_writel(ctx, SCTLR, 0)     qcom_iommu_unmap()
>    iommu_writeq(ctx, TTBR0, ...)     spin_lock_irqsave(&pgtbl_lock)
>                                      ops->unmap_pages(...)
>                                        qcom_iommu_tlb_inv_range_nosync()
>                                          iommu_writel(ctx, reg, addr)
>                                          <-- concurrent ctx MMIO
>    iommu_writel(ctx, SCTLR, reg)
> 
> In addition, falling through to qcom_domain->pgtbl_ops = pgtbl_ops performs
> a redundant plain store concurrent with unlocked plain loads of
> qcom_domain->pgtbl_ops in qcom_iommu_map() and qcom_iommu_unmap(), creating
> a data race.
> 

I will write pgtbl_ops only on the first attach, which removes the
redundant store.

-- 
Best Regards,
Yijie

