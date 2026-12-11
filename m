Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997115;
	b=MUwEVDITVhIRQ96G33xMt47S7r7seJVwETiaDMcoNe17qZvqMnaSbX6ijP2oRdRLl0LA
	 U66NMnX26BYqYu6M91LI5dvFa8PzozL8oDJHNZVpsFbqb2vIXanDgNJ2HQ1jsz2JyR6JF
	 S0r1VX73LzhZQrAVUGKyhCNAVmMXpmZThlJ7Cr7Xe373oUMnvMUdunDx7BEZ041TCM/Jz
	 LXfhn2vqM1yBlGPphbyGfCIxssycSJodzkbM8OpUMwUqbC/Fawq8AyhLuef3q11yxyhRP
	 ob+PTf29WsF05hDlvHbdqvCl8xZidOV/04g/3Anqbp3mZPouPmysOpGxu3g8Q4xheWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JJzt0a4sxXXo/qK3dsSkHqv7ZvW73kHXiEqrGogvSNs=;
	b=qvF7fUj+gHb3MMRUD+722E6bphDwAW0nY8uz3CKOPLGgX1rTWuMUbglAT1AxNMgogkyD
	 rfiXrTR1Qf8Hy2JKplhdMyTKICUVq0xf+YRgCk8MI5TGkPVrfhm6UMxcIFoeNf17dGEzO
	 g/QT9YMhRiTZf+Q1N9LZ1UJ09kGBGMh/OBGvebfpe/InpD/6hkjvQMd7iYaNUEdmo4ncI
	 iMa4COBP+1CYiNCpzSRhhENwOf0P3h896I+GjrjF+iHkAAYmodXxWsEtw0JJMPtNCKmfm
	 I7I5vzZ1f6icss+gq3pYsjinm51xamH7K4fkffJ58QN2PWDGztTTq+5KQ/XM7L+f2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oc2N5NF5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd845F5n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F7C606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oc2N5NF5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd845F5n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVtR3513019
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JJzt0a4sxXXo/qK3dsSkHqv7ZvW73kHXiEqrGogvSNs=; b=oc2N5NF5CkYmiNV4
	ITXFDrNBx2Vk2xQyx0xjWEUeS8NIqZK62g6yHQcvVFokgEfBA2lFDdiDn8/XWse9
	KtrqTScq1rcUTMD4iqaa3jzcij9p1RJ6RfOkSkhq6jpwSyziofPenSSmSpyqsOBe
	759KqG8NE9wmzwfn4BOIQMaFMf93dSNnf6/Vth63/ZhPvLuqW/O2K3uyrHpSgN2l
	X8sozJYLdr1DQSXrYux98vWR3k/6j/AcYX9bHvKA3ECkhtTMyEimE4K7W4ftOrPY
	ZPh5kVAFB9I8Gmywb70QBHTEy0oXTYBrjqycjvGUfDlZvvaNimjwgk0KL1JtZeFU
	GMDy4Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbfyh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:51:53 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so1200163a12.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997112; x=1797601912; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJzt0a4sxXXo/qK3dsSkHqv7ZvW73kHXiEqrGogvSNs=;
        b=Jd845F5ncKp32T9KFDfochnDW3MqcyZjjq7egMeuv1GtdjzcVjjw5F9CIkB/JvLD1y
         MY08EH9BbPQegOX0XE+pb2It8P/WnUYT28zdDgu7785GuQID5Af8fLgU6+yqLccQyy7W
         A2cd40EXjZFnhDxv5VWqqLw+R/9rYKK6efTP3Eu1Z0x1ytyRysbVRk8GT9AC78m6+Xi8
         9NkfWYAJdDX00kADmXXAYE1pwSTmF+20KADrOY5mbPkC6zXdW1ZbSf0XRV2LGqn/0GeA
         7uhNoH0nCAwNJ+hbuuURADIHVtnP/ykelJiSw3PfomXe1SSjyNY+iM5jzJnMFtg9YkF1
         qScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997112; x=1797601912;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJzt0a4sxXXo/qK3dsSkHqv7ZvW73kHXiEqrGogvSNs=;
        b=SSggkns6T5YD8ynwMl4wckPCjCluIEwBcDGkYpk4VUKConU0dyfwnTMZmUE/tOK2Vx
         a107iPV3xo8+48q8r3sELORpo0XWHrKIFsjankYR7K44fZu5E4HhRR8xVanlqgXvBa6J
         LxNlXNwYUw8BIX6tdaZHH4t+IPOXCyM1SIf9pXWt150T0MLPcexO9Yy1huibWMDQbT04
         77yPY9knZGqIhkQIZUZNM0RLc5EbRlxKnmAPFFXPfD64EOBMU67LYgbSRunKHvluQSC6
         OxJFKTx6Twl1o+07oVy7Eqq8xjluM0Ptjq0xApKz/8ZDdPjRyX/6oCvRqv7t/6amSfQI
         gdOA==
X-Gm-Message-State: APuU4Z+JII4IgirgQGJdkCiYtmnmlgYs13Dzzv7oQo8oKMuI7OgXYifQ
	kMsCWVrm6Bn5ZqsBazDHifPxXQhElvTkXrdW/IwfwW6yfTviCRDH4qSHWExAG4dODCzZ5xppfL+
	WgdvoWjfAuGu9muLa8WagMdVD3FpJySXRXvLGFuRQFvx8qX141j7yu/XLRpsEUjrhF67/i0uzEo
	DiwqU=
X-Gm-Gg: AZFdTZcEw26Ou2v+mWNPLE6kauw21mYtMXeTwt7ZEkmkFm97DwkEliMCWqHvLiTbgM/
	J3CM28sdnT514PQ8OlHWTTYdLZ9T2gXRiPUqAJmsEc44R7FICd/uc1VT6oj0uwWowA21QiMan61
	9WQ9O/4o0T7uZf+oAYc2I8VuNM1Ne4rQsaJONnjFGW+WqDSA5DdeODjMhEe8TDmu8UOc46tRimi
	OURrTPNW16vso5n8JUCzLdhdIPnsJqUP1fG8l/FUGBlfcIjh0WZzK/N3uzLHAc5wShAVz0JDi82
	0Z1RhhyW85nccrEr4SuNoHOjZldQuIuaYgzrXb07Z6ykjbjV5fojHSbiuXyLo6/R+vl9+cWK4Bu
	NEZPh9Nb1/OYBuv9Kt4QZTWh2H22Mhcd7QzTraGmK3D6wE25qTC18d8i9+E1KAtSDnDe5l1qhYp
	8oOabZyzs=
X-Received: by 2002:a05:6a20:e291:b0:3f9:e8f1:6985 with SMTP id adf61e73a8af0-41f3197d20cmr3207485637.24.1796997111593;
        Fri, 11 Dec 2026 05:51:51 -0800 (PST)
X-Received: by 2002:a05:6a20:e291:b0:3f9:e8f1:6985 with SMTP id adf61e73a8af0-41f3197d20cmr3207455637.24.1796997110917;
        Fri, 11 Dec 2026 05:51:50 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce19620b8dcsm1599279a12.11.2026.12.11.05.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:51:50 -0800 (PST)
Message-ID: <d06af825-1ff9-4b6d-8128-0e687613c1f0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:21:47 +0530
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
 <sashiko-outbox-252407@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-252407@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qhgK_jbsgWthcMGx2_TXZ9HKeCTiS1fK
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bfff9 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZPGVtmcL1YISHL4oZPUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: qhgK_jbsgWthcMGx2_TXZ9HKeCTiS1fK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX7rMZZ7C6UDHu
 Fp7+q18VBw0ZD/0XyaVjQnuSzbKKWMY0uIx2vaLxy20umYrn23TGAm/vsLsoUkZLPeJbDNkwRVx
 O8qfgvNztYQYjcyng/lUR2deYBqIXFqbGgMDmk1q2o8LO+NUJytHqOPeCcaQNEJGOQjk2yDaneO
 /0CA5dbWpbrf8tMFAJz1pXWIROYRFWrDRMGyGr0gwRywsDbYx/ezVbGbMzu7xL/9pN2Gp/aPMfz
 sAK8nHhV6ihy5qmj/dbtvgXK1camWXtrKRJMNcwQ/dSZCgbhgqhMJh5pxupZX3WLK5sWZvEUyJc
 dYzTfE/SERVCuzx0OJ+PJUg2tSEp64MSEqphLf2jo5PEJ44nU5xneV8ZQSM0Np+Rh6rDm6khOcs
 t6VGc+auXrC1CHRozDgEgCVotg4zzf+z+gJKkXwyJMxQoozX34diM2ZZnVQee0UPU2NNltnoQjO
 olN6QmcI3DsKgH7k91Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXzZa6DMIKTNnE
 ra0IMjx2A9MW0k552nC+HxRRcyH5wAJ8ltFbglSt2aKReKWDvwFnA9qqbZYX5+3WsuWy3BWCmDJ
 4btFy73JqxrWQICCSX/Dubb+a94XMsc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

Hi,

On 12/6/2026 5:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] powercap: qcom: spel_get_max_energy_counter() returns U64_MAX,
>    printing -1
> - [Medium] powercap: qcom: unpolled 32-bit energy wraps missed and
>    hidden by U64_MAX
> - [Medium] powercap: qcom: spel_get_domain_limits() forces PL1 on all
>    domains
> - [Medium] powercap: qcom: spel_write_pl_data() disables limit on small
>    non-zero values
> - [Medium] powercap: qcom: spel_read_pl_data() ignores
>    POWER_LIMIT_ENABLE bit
> - [Low] powercap: qcom: commit message omits driver architecture context
> --
> 
> commit 27c9fc242efc3e52d0b94409cc2a59891fe940ac
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
>> powercap: qcom: Add SPEL powercap driver
>>
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems.
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through powercap sysfs interfaces.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> [Severity: Low]
> As reported by Daniel Lezcano on v3 [1], could the commit message be
> expanded to describe the driver's architecture?
> 
> This adds a 949-line driver, yet the changelog omits the three MMIO
> regions (config, constraints, nodes), unit exponent scaling, the Glymur
> hierarchy, PL1-PL4 capability discovery, firmware notification on
> time-window updates, 32-bit wraparound tracking, and hibernation support.

ACK

> 
>> diff --git a/drivers/powercap/qcom/spel.c b/drivers/powercap/qcom/spel.c
>> new file mode 100644
>> index 0000000000000..56cf98bc54669
>> --- /dev/null
>> +++ b/drivers/powercap/qcom/spel.c
> 
> [ ... ]
> 
>> +	reg_addr = sp->constraint_base + offset;
>> +	value = readl(reg_addr);
>> +
>> +	switch (pl_op) {
>> +	case PL_LIMIT:
>> +		value = FIELD_GET(POWER_LIMIT_MASK, value);
>> +		if (xlate)
>> +			*data = spel_unit_xlate(sd, POWER_UNIT, value, 0);
>> +		else
>> +			*data = value;
>> +		break;
> 
> [Severity: Medium]
> Should spel_read_pl_data() check POWER_LIMIT_ENABLE before returning the
> power limit?
> 
> zone_ops omits get_enable (so sysfs always reports enabled as 1), and
> spel_write_pl_data() uses 0 to disable and non-zero to enable.  If
> POWER_LIMIT_ENABLE is clear while POWER_LIMIT_MASK is non-zero, reads
> report an active limit and saving/restoring it enables the constraint.
> 
> Returning 0 when !(value & POWER_LIMIT_ENABLE) would keep reads
> consistent with writes.

ACK

> [ ... ]
> 
>> +	switch (pl_op) {
>> +	case PL_LIMIT:
>> +		new_val = spel_unit_xlate(sd, POWER_UNIT, value, 1);
>> +		if (new_val > FIELD_MAX(POWER_LIMIT_MASK))
>> +			return -EINVAL;
>> +
>> +		FIELD_MODIFY(POWER_LIMIT_MASK, &reg_val, new_val);
>> +
>> +		/*
>> +		 * Enable/Disable PL based on the value:
>> +		 * - If value is 0, disable the PL (clear enable bit)
>> +		 * - If value is non-zero, enable the PL (set enable bit)
>> +		 */
>> +		FIELD_MODIFY(POWER_LIMIT_ENABLE, &reg_val, !!new_val);
>> +
>> +		writel(reg_val, reg_addr);
>> +		return 0;
> 
> [Severity: Medium]
> Can a small non-zero power limit silently disable hardware limiting here?
> 
> spel_unit_xlate() uses DIV_ROUND_CLOSEST_ULL(), so any non-zero microwatt
> value below half of one hardware quantum rounds down to new_val == 0.
> FIELD_MODIFY(POWER_LIMIT_ENABLE, &reg_val, !!new_val) then clears the
> enable bit and returns 0, removing the power cap instead of applying one.
> 
> When value is non-zero and new_val rounds to 0, returning -EINVAL or
> clamping new_val to 1 would avoid disabling the limit.

ACK

> 
> [ ... ]
> 
>> +static void spel_domain_sync_energy(struct spel_domain *sd)
>> +{
>> +	u32 value = readl(sd->status_reg);
>> +
>> +	/* The 32-bit counter wrapped since the last read; fold a full range in. */
>> +	if (value < sd->last_raw)
>> +		sd->cumulative_energy_uj +=
>> +			spel_unit_xlate(sd, ENERGY_UNIT, ENERGY_STATUS_MASK + 1ULL, 0);
>> +
>> +	sd->last_raw = value;
>> +}
> 
> [Severity: Medium]
> Can 32-bit energy counter wraps be silently dropped between reads?
> 
> Wrap detection only runs on demand during energy_uj reads or hibernation
> freeze, with no periodic polling.  If reads are spaced further apart than
> one 32-bit hardware wrap period, the missed wraps are permanently lost
> from cumulative_energy_uj.
> 
> Because spel_get_max_energy_counter() reports U64_MAX instead of the
> translated 32-bit hardware range, userspace pollers also cannot tell how
> often they need to sample to avoid missing wraps.

Removed energy counter wrapping logic from driver. Energy counter wrap 
is intentionally exposed via energy_uj + max_energy_range_uj (no 
software accumulator), consistent with how other powercap drivers 
already expose hardware energy counters.

> 
> [ ... ]
> 
>> +static int spel_get_max_energy_counter(struct powercap_zone *pcd_dev, u64 *energy)
>> +{
>> +	/*
>> +	 * energy_raw is a software accumulator that never wraps at the
>> +	 * hardware's 32-bit range; report the true u64 range instead of the
>> +	 * hardware wrap boundary.
>> +	 */
>> +	*energy = U64_MAX;
>> +
>> +	return 0;
>> +}
> 
> [Severity: High]
> Will returning U64_MAX make max_energy_range_uj print -1 to userspace?
> 
> powercap_sys.c formats the u64 result as a signed 64-bit integer:
> 
> drivers/powercap/powercap_sys.c:define_power_zone_show() {
> 	...
> 	if (power_zone->ops->get_##_attr) {
> 		if (!power_zone->ops->get_##_attr(power_zone, &value))
> 			len = sysfs_emit(buf, "%lld\n", value);
> 	}
> 	...
> }
> 
> Because U64_MAX has bit 63 set, every read of max_energy_range_uj emits
> "-1\n", breaking tools that parse it as an unsigned range.  Either
> powercap_sys.c needs to use %llu first, or this should return a value
> within S64_MAX (such as the translated 32-bit hardware range).

ACK, max_energy_range_uj will report actual hardware wrap boundary and 
will remove software accumulator and wrapping logic in driver.
> 
> [ ... ]
> 
>> +static int spel_get_domain_limits(struct spel_system *sp, enum spel_domain_type domain_id)
>> +{
>> +	/* Enable minimum one constraint, detect the rest from hardware capabilities. */
>> +	int limits = BIT(POWER_LIMIT1);
>> +
>> +	for (int i = 0; i < ARRAY_SIZE(constraints); i++) {
>> +		const struct spel_constraint_info *ci = &constraints[i];
>> +
>> +		if (ci->domain_id == domain_id && sp->pl_capabilities & ci->supported_mask)
>> +			limits |= BIT(ci->pl_id);
>> +	}
>> +
>> +	return limits;
>> +}
> 
> [Severity: Medium]
> Why is POWER_LIMIT1 unconditionally enabled on every domain?
> 
> constraints[] only defines registers for SPEL_DOMAIN_SYS and
> SPEL_DOMAIN_SOC, so forcing BIT(POWER_LIMIT1) exposes broken constraint_0
> (pl1) sysfs attributes on all 11 monitoring-only domains, where every
> read or write fails in get_pl_ops_offset() with -EOPNOTSUPP (-ENODATA).
> 
> For SPEL_DOMAIN_SYS and SPEL_DOMAIN_SOC, it also bypasses the BIT(0) and
> BIT(4) capability checks, causing sysfs handlers and hibernation
> freeze/restore to access PL1 registers even if hardware leaves those
> bits clear.
> 
> Initializing limits to 0 is supported by powercap_register_zone() when
> &constraint_ops is passed.

ACK

Thanks,
Manaf

> 
> [1] https://lore.kernel.org/r/92397fd7-e149-432c-9ec8-b2cd31af7f04@oss.qualcomm.com
> 

