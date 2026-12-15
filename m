Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331177;
	b=mLLSX9n1hA1uYQS/mLqZgP6wG5KYkSaToEykABMJ1MpiHe8c6qEyxq7xIMDKUoxwvfvC
	 VQMq/0QOaiIZHn9dpJT4PDZiZcQ4XVSyBfLFV3jJwMYgs+MbrL7TMdvgmajREH3N4RYdX
	 U2BUtjwppJF0JVjd1mfcrSnfI+FY6QmyphRdt0vzBPNJDCXwZmE5Ho08QXGbswBRYrFDi
	 TgNKZ0NsM+NQfpSTkEZ9zE60eUcLRM5nOh8aL4AuZFXp2eABOs3Xry4KhBjEg1pwjsfvA
	 d0PzfSKkpOqeQZf/M8BQrVgrWMof/K3OEUeZGjPU/5MZHpWi4NodqNcMPfc5oV0Kzmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=;
	b=Ng2ASq44WHJfTjRyXMflIoo8y3d1BGCisBdTDizdhKhyj38gWbPgKE54uhSsUeV0ePDI
	 rqkJA6HHlwwRWfeNDb1cURtSoLYyrg5tsrcKMcD+CQ67bKRy2JqE7WxjbopHPWQgb5mAY
	 pOrOa1sJNNfuZHCWSNpvyMVp2Myn1lkg8cUTRshc0URBLhKIbkB5yDbL0vkfNWGl5bT0Z
	 zL6+McRI+jhPDdEx4DjhXfNzZfHJn6RkPG3f/Ig9V82MwASfnKvMvXmBODT3YCvSDIxo5
	 WNzLEnp4Ysq0UR+xW7GtDmJLCeF1fMS7FZxjBf1D1JfRvVXJfG2PTmsnaleLFW29Y+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIvkRKbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ER/GlCx9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358E7606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIvkRKbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER/GlCx9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LAP2726361
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:39:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=; b=XIvkRKbZQ61FqgVi
	p1gYkQhgBiNpd1R0HuIUuuoZzPh/hNPVw6nzqXEmPgmnNk9rDK/oXwULwTipPshm
	W1kqODiJCSAH0E42gKXg4VFikHMEiqsrvyVoDQyFnEKuBFGPnoiDPHpWudZ4ElwW
	LyEo3+vIdMYTIbBN7dZwCgi3KA2NxymqDZQHrio7KID+UhkJ5N09EDiI/oGTY2Sg
	Pi0Afuts8WhRxPDk7jrtTQbC5JyZkjVw/W1Bbe0M+O5S/eFngzYFV+wpRof56f80
	h2VQ2Odl4FwPizP8Hpyub1HTcENOYW9UEVGx26jR/Dup3lxUu3HYk4mI1OSx4l2D
	1d+umw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht8vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:39:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so717199a91.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331175; x=1797935975; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=;
        b=ER/GlCx9xljnUzhuvb2aK/BYg+jxSaJ42jf27h9MYMRM9YBA2WXcWzM2kWVc19uiOl
         or3tX5Im2Gcyhpd2i0RxGxWfza3I+RHCpSO79RwWVAR3gGxIwUQPZBLLhkzA8T9JRxKC
         mZounOcU0iIUF3zn51+4juJhlmQ3X0CoGRjOThIpCo4Jh18FTOKOsaMj6G7E0CNq6NgK
         rV6TJn0aBM5xwBRGEdLu+nGK6Mvl+vpAKZ3JTiJvgUy/LzTYIJlgPAG3UhDzO+oJhRlA
         i+yQxtYuVfEndoj0MtaSTEK2kiPiFTkh4PJu+aR14TYnPSyU7hUqxSWZjWJ9FN9RuH3T
         94tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331175; x=1797935975;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=;
        b=D2TtGRJlkVc0JlV7Wff5dpqwxerIX/Z5OFtZR+yvs1G79IGSQu9L4Nyw0n2lb1CK5B
         8JR1yMtKufXyInTtCFsqVWsy4jNyKQd3iItJlhrE+QRW4veuTUXcCRSBKyJQH4dWm/Se
         xK6caz1T/xxt5ZW/zMUxxlcmxYiLQU1n4ugTnKdCAOXdnFXlv/k2tHoclDdygOkRcMOm
         3wX6v3GTkDVdWSA+wXjBCz4b8J8DkOatWH0X/ERvysZvdjXYKohp+raIl4ChSiKMxdl0
         pI1wWVdUjc7NTqyjbRbJi3yLcta4vFHPmvc0qgpyplntOcl5tR7dkPpbxGNJ5ktXXyuc
         cVLw==
X-Gm-Message-State: AB4q+uHntfRsmx6m+ZbErHegiM07dYjcFRkcWPTYJ5DDzD7wSHF9XvUR
	LPLu3tX1mc0SsCnwxZEA/iKsGh4dVITNxsDpu1+7tcn48ef4KAS9zCEzXq0sGCZc2+NGkjD17kN
	y7k9zvtOt2U3E1AQMNz9slqDgFHsXyLqJwOlAe1+2gJUt+JOw+iIIq46EdyGujWPZ84Gjxroquh
	/awko=
X-Gm-Gg: AZFdTZcQKnFbTdCpBGLj/EzNhXRP+0rCYJQPlv8zE1YKy2ye5cVe+UYwk9lbR1H9PmQ
	7oZpfzl4fTW9DE1AO/0CCj3i49pQaaA0689fKa9WD0EhPguWpVclYkh2nZ/VpEB1yEWPqRHeS0w
	pINfMEtZ3Hc/EVda7YaRstOOB9l7EMULhx5pNyZS0M7YWaXe1isNB2lOOkHgatOwriAqvmUwi9L
	tBeFGbJiGtDLUc6+zSrURGjZnjscF4PM97381lI6lK55yjvmOomAageljEZmw+UE8Ps/AkOxR/B
	qQpjocUYsg6/e2eDj3VhjKv16l2C7LqdH2Xf/+XmXx8+i5eXzCtfAJu4v+wu/IYZsIJxkxFWR5D
	01bkqnt125it3G86h2Q/AGwXOhUr4aFhd5vCT+skRXU+y5dWbbJ3YPk+QIXMm3nzvi8aN659iSh
	HAWRGG7NIw9A==
X-Received: by 2002:a17:90b:3988:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b93149760bmr1731642a91.25.1797331174872;
        Tue, 15 Dec 2026 02:39:34 -0800 (PST)
X-Received: by 2002:a17:90b:3988:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b93149760bmr1731630a91.25.1797331174386;
        Tue, 15 Dec 2026 02:39:34 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm3009138a91.0.2026.12.15.02.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:39:34 -0800 (PST)
Message-ID: <1b818d4a-9542-477a-bfda-3b129b25e4ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:29 +0530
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
Subject: Re: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
To: sashiko-reviews@lists.linux.dev, Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Matt Fleming <matt@codeblueprint.co.uk>,
        Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: linux-efi@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
 <sashiko-outbox-270365@kernel.org>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <sashiko-outbox-270365@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX1r+1c5ChEcAd
 ZQDhLlhz0WyySFnq/Q48j2a6V0K0oCeWmns14WoVaASK6AYI3LDKLf/0ZFSrXTZ5AZb9rY9S8Eb
 URkm3o7TQai72Ob6aSnE15nklDcr/wlyF7V3kEyWtpeoTXNph4JDkP8jInVBba2px1FJ90qPxXn
 5G2nUPsZGXiaO641Ne3q1Tg153YGBcik81ZGgHvHrG0qlAPmJYBub8hVwwzMG7rHq56lbQBHaf8
 7XUQxjbGKEG/vATSXGyZ3rnVElx4xfUQqUoClaEwl8Ax91K6j83a8iY3L3BWo+EM0a1edmKCX7X
 TurAxujFOTQIT6+mubeloRQOeJdEoL/ViR5mCHc8EjO9riC0t8iCl7QmtxoTXCyrWL6Rb6DPNK6
 CBqMusZxo2UOwBoLW1ouV/brN9xxQMQ1ObyjKAe77z115lc27dFm70423d8j11MZusQ2IgjsxgR
 EkGAmWnAyGKve3GgXqQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2118e7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=StPRuVblHE7eNt8ltwwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: oCU6L-lZ8uOtseoHDkGIssYoLgPvYnjY
X-Proofpoint-GUID: oCU6L-lZ8uOtseoHDkGIssYoLgPvYnjY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX4jXZiU4dp1UQ
 ztJZaIUJWunAemF++sk5YopY5OnsCKLHX32bW6DyOMdmbzsqxNMOz/PTPGTeIYei1XBGBj/g21Q
 Iug0k7dG/K0LrL20TDDs5Rkn7WLx+To=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042



On 15-12-2026 03:42 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] efi: efivars_unregister() tests void return value of down() in
>   if condition
> --
> 
> commit 315829066ce6299f8068eec5b0cc6ae249364bb8
> Author: Harshal Dev <harshal.dev@oss.qualcomm.com>
> 
> efi: efivars: Use uninterruptible down() in efivars_unregister()
> 
> This commit replaces down_interruptible() with down() in efivars_unregister()
> so that driver removal waits uninterruptibly for efivars_lock.
> 
>> diff --git a/drivers/firmware/efi/vars.c b/drivers/firmware/efi/vars.c
>> index f9c28fbdb26df..5771a09b060e4 100644
>> --- a/drivers/firmware/efi/vars.c
>> +++ b/drivers/firmware/efi/vars.c
>> @@ -105,7 +105,7 @@ int efivars_unregister(struct efivars *efivars)
>>  {
>>  	int rv;
>>  
>> -	if (down_interruptible(&efivars_lock))
>> +	if (down(&efivars_lock))
>>  		return -EINTR;
> 
> [Severity: High]
> Does this compile?  down() returns void, so testing it in an if condition
> breaks the build, and the return -EINTR branch is no longer reachable.
>

Silly mistake on my part, I will send a v2 to resolve this once I get an
opinion on this fix.

Regards,
Harshal
 

