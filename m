Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825384;
	b=lSWGM3fSvDLcmdKOpYcCyWGgJYBnVNsI/F6mM/0lU+ktKXcYhACKcPXN9/EJQ/Kh+Fq3
	 RraXMXYAL2Z33+e9umsu66EHDy12sMLopW+H922g1fcafrgcBsnBOU2zyyp5suMh4bWIk
	 Luehk+fsMJrPQ/YLoD0/+37CaiGMpm/HLoBB6Bk63kenw+tOH12GMdPXKLAo1SO8Z0/DM
	 3/s4vCqJ4NGEcua26G+TfRTuZUCYCF60UEafmjN7z3P8WtUe/opNIECkuGr602+EZ8el4
	 PYl7BwKB99/jt5ZidOVzkAIG6/d2Ft3cyWCnw0KjB7g+qIDpEDPs4cZtrytXCmMofjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
	b=nb5z6k+c2hDGGHr4aZw2LIccP5DfpL2oMSzvoYh1LI92U20bQeRSmuW5caqLD2owzcjn
	 o+VoXo+03XyLvwJAEYS7a8aVg8LBc4nkU93VAkTLC9J6POa4IsIa0/RsLX3nYcRM+lzaj
	 bot0/fV1FzWrXKG9aoeFVdwwSNRAbiKtgfQ+DeI2GpfX4cKoDg1HuU8MU8QEzZHlKRnPW
	 04xjeBmShm4BMBaMV72n2uQDVJCLRPZBSOZUGx6G1DT2LXtnZl+NNWhWCheJgzT0rB51O
	 GZxY3jBuNMV4IVMquj3QqNPKk6UDg42qL5Vk72CXxkGVIY70UmqAULO18BMXusxpDqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N482ACTZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bj1Sht/i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FFC606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N482ACTZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bj1Sht/i
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0up6Y1509563
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:56:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OQKrIL84X8gOWL6M7HwYauNW
	o0SvAhWdkuzyerdrqf0=; b=N482ACTZyVXWM/NSKJp5OTr9YxUeDJtK4Z41NZYA
	COypQFhb9F+h0Q3/b5RZs1nMO0yAd4BgvJypKUvVlWDinpAAkl/cJynHrUgmj+6x
	p0F+J51ITIsnkwVutMhtjtxc7qHnVSMRITKiB5VcjWKTCBDkkJa9uX+5age5WB73
	ALMBe0cN15kvyLAHO2My5hLelLh0QxHU0CEf2gHBu/bXhdRsch9s8mvVdhgbXq2A
	O+dg+kKJ7i6bO1KX8/EXDtR0UT3ghsFz+7qgTzx9RYMN0UHSP5Holnrh0n4+kQct
	PMHJvcdEhLOEX4+7Fhlu3JOWrPAgK7uIJsgiaObvZ2P0bw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrvrjh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:56:22 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67bdee091feso4467697d50.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 19:56:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825382; cv=none;
        d=google.com; s=arc-20260327;
        b=e5tS89DFYIl57zZntXz6ulOAAjmxr4Mohbcqkxe7ZGVqFrxbPsyzYIrjM4GNDj6aCE
         o+tD7RvhiHgQ5n7MQWcHfW72bbtRA+gfWsmhN28wSZ7wkiJW4kyVj2ON0/J+9gmpFN59
         hEtK3/+XeD0HNQ55MZvM1pnxoOE9hrPZ/Log7jIt8MK2kVYA0vDx/2dpBTPJvijwO+95
         0knaYsmPM5UYfdjYIlTc9r6iqR8AbHeswWvoyyrrtVA/k5iOEQAOEqfZOW4FBRU7AI0r
         moEI7pOgIhN7M8bPxozzgIeSajzpiFh4A5Y9uEynJsT2MJFYlLCe9/ni2TcXPi1Voj43
         sgkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=VFCgDkOcx2Cmag5RziXh5c0fVF4G1t8VbMBRYrpf180QqZbmolSSgdCv17EJ7o39x4
         yJ7Bj6JPFEppHBzxgks5PVsl3P6JdY2pqd1HRwx4pBFrKIC0rp2l1s1wUAybByI5h7PY
         yNMyGyFQ9ga5V8oGAl59ZYck2Z2UeO8tkDNV8jCfC6cSY5tARv+SuOJAniY8APKWb+gO
         Pzv5PRleKfCxTscPpx02JdvQVtlcl9nr6sxaHPNy4gdSKpU6MpNqhLzigqwhxJm50cBr
         DWpzJfyiX2kPAmLQLzFJRyjyohXY2wo16Y9qWnaIbcwA/SP1dWLcxeof0nxAGl++7LPY
         HKKQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825382; x=1798430182; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        b=bj1Sht/imczz4GNfn2PMJYvxytdzE/4ZFJe04xmW2/RdFV7CGqvEEYrSFnStyoa7Cy
         1V5iKnqrLnJ9J5pu0PMey2SfQHpWN0mkCcqi3QaLxQtBnu31XoZP7fEZF3yObm9BmY5n
         O6GSBjWLGQurspFrian1Gu4bA20n4nCpk0vGKgC7oHNSNRLJEhziqLd6ftmHE74r770u
         JZQbdH3JV2xwCmTvfDdzu3cFMoTsL/S6Ky+29qkxPcuobV6/ljJtjV+gBvz3tYoszFpI
         jvVW0Hxfmv1lzwk7pZ+AmkpgxWc38IJNNMt0tguNHh38lqXa0gl7r/6apnoGaKpfFhrn
         5IRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825382; x=1798430182;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        b=CxVIGfvf0E5Mntgi6wQ5qiVrOf42jS3VcbKV4hUUscGsXWzEXCBz64MKUrDHB95B45
         yYjScM8qDEQKgYXyyLjY9b0LEbV2wWBwLxOeFw2/AsS5qU409izjXUzx5xwa/e8M3gX3
         NcxZpR9blbKPnjG75U1ObezjfHYzH1qpurPHK7CdtWmdQkQVr1W4vMgZkY62OZ5F0B+T
         FZOgBeLD1Nyeav7r/42mP34Wt4+SK+oeOa3aG/BIVuUgmtznenXDs3LvwJOKAJwJYxbt
         HLGu5WLwme+CGl8w/tKei3Nk6s3NZKlThp1fDyHMjIinV/Y8HUKChY5a5E2lexRqqT0I
         Sslw==
X-Gm-Message-State: AB4q+uGUPhZXxlCYRQOxe4722HqdtuYjAcqj1MjX/f/EqBdJCugEoP9C
	xTbSOjFiOertc5+bz+q1ZQcGQGCaraNodc7ZTpvuGNZntAvbAPltKScXv7i2Ldf+3UFyUwu5h0O
	tfv4OkW/g00A19Q+BZQ/HzGVIFuWvo0J5EQe3WbbcmQqcF0V6ZMA/+lqW5eLbi3YgktXzj+k9tn
	TZPmD96FLoYx10pxT3Z5LK2rOtqnAW8jj7R6NI1LG+nW+SWqxnU1sFWGx3If0=
X-Gm-Gg: AZFdTZeXUBWidv8jBvKExL0Gu9ORZ90t0FQzyGmx+XHj2Op80jVo7o0Za0/VEBKsKGw
	Vxz9bLIQPr1oUm+CBpbnBrDuFyXrCzObEpwDAsS/qXjqz4lq4ULkMg2JQpSzWgHBPpiIPDcBVF9
	i7pcQuFXVF86I5vJzAvHkTz/vy0YRTuRW0JYLrqID2PAZ8+ug64rjTJ/rtM+YXC46Yrykd
X-Received: by 2002:a05:690e:1447:b0:681:f1f5:8f42 with SMTP id 956f58d0204a3-681f1f5a333mr737391d50.87.1797825381663;
        Sun, 20 Dec 2026 19:56:21 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:681:f1f5:8f42 with SMTP id
 956f58d0204a3-681f1f5a333mr737375d50.87.1797825381162; Sun, 20 Dec 2026
 19:56:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com> <sashiko-outbox-276960@kernel.org>
In-Reply-To: <sashiko-outbox-276960@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:56:10 +0800
X-Gm-Features: Aa3M54plkZVyVup88WRBlAGn9jVbiriGA-bMNo5tYySN5c4KwAsqrHG86DhQfFs
Message-ID: <CALEwO=mQiYGvRL3eLB2qauuOywDBMNUG=WwqcO-XSHqbNnGAdw@mail.gmail.com>
Subject: Re: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX8A0RJrxF7CaJ
 0/Eqo6/ubZV4DTSmzoJQYCMNFZZb9tbQi2kkZ3wBWofR9Qmzk3O1wruWzihDbYL+UgDRG8+8kPj
 G0JLTCRKEjKWtYHnaJRT2KnzDzfuU8kBGAnYnhD65tX6tVDhj3pL8c8O72EYyuDJVXt+9ZVT7I5
 j72qm0OaaYdE0NQ6fIaRvyVRGx30rh5+woUoGEkWPOUJ0ekn1mkHUhduYSCSrlSHooj+SVlb10g
 CYV2NkmvErmtOAtm1gxTY4yHa9j83HTxPmJk1Zg4006e8ORef6bxmd1Q9mULgysTw0kUxmXluq+
 PQOfs+RItgnhrFa30FFoznsgCdNp0GQvNc7YGpjRrH3Pn36fgwbLUt2mROjPgjRyKjGfqCY7r4U
 KhZxuj9M+u3uoDCzYKaJd9kZo6k/pjhNsTU8FYoZ2MN2+5EDdn78Yd4j586D8xPlkYPq3Hq6/Ol
 D2Q0/blnD+ROtv4XWkg==
X-Proofpoint-GUID: XuYXwq8h_aRrvO37ImLU-yqxEMczG6sU
X-Proofpoint-ORIG-GUID: XuYXwq8h_aRrvO37ImLU-yqxEMczG6sU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX9+oqpdfwkk0X
 yQDtiar0XAJoD4+5E5FEWoIO2vMFci7FpQ0N9L1D/6IFU3+6Y8BRlTOjTZX/cv6sKFXKdS+ibQj
 WnUVjAynHZhgFrU2W12G0BgKIEp5wvs=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28a366 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=-4ndunh-A4MTkG9X7SMA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1011 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011

On 12/18/2026 15:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: qcom: sgmii-eth-scmi: stale genpd vote left on
>   power_off()
> --
>
> commit fe4ef1a38786a8109af213f43c4805bc6c5cbdde
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: add SA8797P support
>
> This commit adds SA8797P support to the Qualcomm SCMI SGMII PHY driver
> with two performance domains ("serdes" and "serdes-5g") and a set_speed()
> op for scaling USXGMII bandwidth votes.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>> index 8d9218d9568de..e4e16f740c767 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
>> @@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
>>      if (!m)
>>              return -EINVAL;
>>
>> +    /*
>> +     * The SerDes is connected to a fixed-link switch port or to a PHY
>> +     * using a single host interface, so the mode never has to move to
>> +     * the other domain while powered on. Changing the mode within the
>> +     * same domain is still allowed.
>> +     */
>> +    if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
>> +            dev_err(dev, "cannot change performance domain while powered on\n");
>> +            return -EBUSY;
>> +    }
>> +
>>      priv->active_pd_idx = m->pd_idx;
>
> [Severity: Medium]
> Can switching priv->active_pd_idx while powered off leave a stale genpd
> performance vote on the previously active domain?
>
> qcom_dwmac_sgmii_phy_scmi_power_off() sets the active domain to
> QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL (SPEED_10) and calls
> pm_runtime_put_sync(dev) without clearing the genpd vote to 0, so
> genpd_runtime_suspend() saves that non-zero state in gpd_data->rpm_pstate.
>
> Because SA8797P attaches both "serdes" and "serdes-5g" with
> DL_FLAG_PM_RUNTIME links, the next power_on() resumes both domains and
> genpd_runtime_resume() restores gpd_data->rpm_pstate via SCMI level_set.
>
> After a cross-domain switch, this re-votes SPEED_10 (or the prior level if
> lowering failed) on the inactive domain on every future power_on(), since
> later power_off() calls only touch the new priv->active_pd_idx.  Even
> without switching domains, every power_on() sends a redundant SPEED_10 IPC.
>
> Dropping the genpd vote to 0 with dev_pm_genpd_set_performance_state()
> before pm_runtime_put_sync(dev) in power_off() would leave
> gpd_data->rpm_pstate at 0 and avoid both issues.
>

Yes. power_off() leaves SPEED_10 as the genpd vote, and since both
domains are resumed with the PHY device, the next power_on() restores
it on the old domain too. Level 0 is never sent to the firmware, so
that domain normally just stays at the minimum level and the only
effect is a redundant level_set(). If lowering the level had failed,
though, it would get back its old level.

I'll fix this in v2 by clearing the genpd vote to 0 in power_off()
after lowering the level. power_off() comes from patch 2, so the
change goes there. That also takes care of the domain switch case
here.

Best Regards,
Jichao Zhu
