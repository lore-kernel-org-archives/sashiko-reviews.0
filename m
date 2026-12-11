Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978680;
	b=ac7fjuOZOSKMmLTNWpkoW5dd7IYagqNHdosB2taDTfLHtQ/q2OjbH+vlcoejaNv0gMiz
	 ajdtV4DBCLMU1yHhfAdnIsSISHAAGPcHOqrL1318zhhpSCAD6LtBpLMJ+m9KCgujtFJFW
	 Nkoi9X/oGqKtp5KOdUGv5+1/M5HBRlLESfqHtj043VM+BmiOn29+0lT+tBBJWMeYDrEqt
	 F4Mh9RvDtsI5HJCbvarpoBXScKBjvMGanJY9Lb9lciQ6+jERrLedWJsVoWJwz9zLiRKCV
	 Bh/vijq/y2z3AAnGmj9jXoORmxNKcwknEJatTYmtglcwcWUK7Cy85CELe0AhqEGFEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=;
	b=Pj4spXkTYOae+L0KKU1UY+u+S6B9UnQxFE0zN3C/O6nh5wI2APfL3gr/0bFjncDp0jFF
	 VY9+Q2eQ2sputFD6R8DhV+mNQHpv5r6+CQsz/8hmjThuEg1zq/6maZWYHGNn3DhFK9w27
	 K9IY1xa0hMsVSZ9Hoatvl6t6botLCsVlJLTstndl4S5KeDgivMEva9FXiY6Bkkg2EVKwR
	 TA2JMbt95QctmD1dDTktk6TsCUiEyHUTn934ywg+3oebbsFLjvn2a1P8MvuJfMzu4NCN0
	 iEmdo1Cuh1sJlCB87rwWuhz08wMRnfiGE6TQra89iO/35BP0s7teq9UAycGdPi+D1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLfAu1pM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9GWnCBz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B786B606A68A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B786B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLfAu1pM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9GWnCBz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u32T1847024
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=; b=cLfAu1pMjmZQFKqN
	D8KLjJwT7Y3YFcORqS/W9Gi31z6/MMrVCp6MoUpG4e4M3B7w+cmNu4e4a+IKKKhS
	yKMl1FYVoyJKChP4y3RuJ89IiGFIJ6gexv6zq+shq7KitAcZBTYWNqS0sa8n0Cld
	WVtjZj/NMQRZeukw73f2h+0wDKT9XnZLZPvBXmDJkJPGazohwCh7N/kuXp8GraQg
	SGdIslWFhaR2sXve06PAKaJ2KR+3swiB92wbVdR/dsfPSZ2wWjLgx/s6bGzyseCF
	qsrW/SCxnQwFAdnyPCJ4EPHRtHrd9ug3vkUnSiXMwGvqdL/zXuNnQOaCmMj9MoVd
	dKZy4w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9kkm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:44:38 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so388499a91.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978678; x=1797583478; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=;
        b=E9GWnCBzTlhjVXi6NBxt/oExqiLz0OFociu5dVbgTSbJYYm4uM/tyr+ySlaWWNYIrs
         GqLOQp1Yh/eElSKt+kigkwztCmdwbNFawrhGsCvFJchE575n1KOrC62VtDt1iR+9PBBU
         07LduP6X0BTyYzGDj56O/dmzr3t0Q/+Mbtblzb+eYwIr6fqbnpZFInB2zlzcumgk0U7H
         mS9hl5gkysq0xrC4UBNram8mrqD0duJE+EIsbFyBcZwzo3sSNLmFds+K0s3AKlsMTVX2
         nhpc8oILzUwQ1xx1ZVb6If+HXZfHQGkid+ieimraCkUMmE3IuYCg0YABWfTz0e+dQtoT
         UArA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978678; x=1797583478;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=;
        b=v2YZ00ev9Wj4Ot+HU/DK0L6IuFWv2x13qKirvOshah6mksY0h+bMx1YiSJaZ6e2toa
         U6oyg02qnlHCtybHHURja5gqiJPXqucOHPyL7RZIgqllXsu9GLXMMgjs67LKoJV+PmqF
         HANYuHQdLQRicWhAuSOKWU0KcBpKpxlpRLZ5aSlD4MiIRjd7dnapHbf6DFlUmpWT+SZo
         0QTRwbigpSb5KvWbqhgzthjS90DJTTGMcvbbH4ejiUnPOPy8ugZHVenAJoD7+JhBxIJV
         7++9AHg69qrr+9+iZFxqbNWAzMChWAMivuOHXF4UHEqV32nBSrn+oNVN3ExYQOhioqgB
         V5fw==
X-Gm-Message-State: AB4q+uGlFjAqMZXNA0hnBN9BK2E97DQ6gKzws7CqWcAoZNRPGA0+OFdo
	eooahBgrd9Gu7UYtPoDECQRagsbkQvmDx+nFiz5ug15pgkvlZhVL8GJOY6JcWP99fYTqw8drKuL
	z0r5iUtO1BETqW+xdL3W7+lsBKIav9LIreeB21bMKYXgCAg9Q9CQFLvndY63I1i5bexwOOqn5zK
	Qej/LJbg==
X-Gm-Gg: AZFdTZd5rNYPE2faPaxR9IyxUIhUZnC+gRrPwcJvROHnbdmHX55SsoDCnATBiLF1eDz
	UDvoX68ehCYVDGFb8grSLecMCzsXoTD8f3S/W7hHjgkXwenV958D6gjRjb2di7OKflqmHrIcTEr
	lg2+TUQ7FWcZtTKbOZS6coe1go1m1HbTOelYch3I8aF2rkDNFSjxqnKPyzdh9HHP6cdw/UpEdJd
	Y5saA8RTwnK2hm0P5Akq7axaYF0JU5fcLXeq9zAcELX/AttQmcNTmDvTWsheAbtrD3ONQDJuPxs
	5CAPnYJpSWYAOoubHoS9eHOWrTDLM8C2G/rxhs+QNl26PP7hnmA4QHxPC8coq6Izr5m11iX1jkc
	Mgu9z8LrTqwMoGsNStEHgE+arfaS637u2pW8LtvsL/zlBOvCLYf1bxKAACD90w0qbBg4m9JCGWJ
	iXgBXgIX44Hl838p+m8SSbTml14Fh/y6uYkeZgcKxmMQ==
X-Received: by 2002:a17:90b:35d2:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b8ba86f7ccmr1342220a91.60.1796978678213;
        Fri, 11 Dec 2026 00:44:38 -0800 (PST)
X-Received: by 2002:a17:90b:35d2:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b8ba86f7ccmr1342210a91.60.1796978677694;
        Fri, 11 Dec 2026 00:44:37 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm2489386a91.8.2026.12.11.00.44.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:44:37 -0800 (PST)
Message-ID: <540532c2-98e6-4c2c-ae36-ef7ea85d1941@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:44:31 +0800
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
Subject: Re: [PATCH v21 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211082115.3718471-1-songwei.chai@oss.qualcomm.com>
 <20261211082115.3718471-8-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-262889@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-262889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX6HhhmskoB1CK
 K8UZMuJ4xH2iAW+SkwE6ElJ5rpolVm3wAdRinHaQG9IYmJLknLMPLzz0NzfvDqM2MCL03tzQl68
 /J1Iiv0PijB5TVMMEyznKjjOeLeRyv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfXy8Q1M3FQIAHA
 /QVf+stjjFo5U3lFSUF5ZaCYHLWraa8ffxZraGzTgAUu3RdbRF89jUWdHorlhQgPe1MkC1yz88+
 G4/FZJdKU2ICs41P1ueNEhtWp5BeXdfHnRPASiVPNNjVBQVSrtVFkWOXXxxWpruwquhVoWEWr/l
 Hl1CUhZWtcRdUL7lGjnTzCmvUm/rX4nn2C74UTQ/LqgZ3r9bEWunCuqTO8iovf/BjqRu0905GcC
 Nvo+RLJgwp3W4WR2d/WYeMFUFiilXiOwH6bNEp3PgcU2xZcT14PY5YcyZq7FGABmebxIWXk0N4D
 NWa0S0vZlYQ1WaetfK9Bj+cLF8lIBI1Nkt1AwfNRGQs9brBN/8ms4gAO1d0ueg0RLVeHW14LVHT
 iG+RpjgO231HKgwtgiuyrT8HRQvv+o9YL2HRIHQvRzMvb+D5CpyZVjAkeZXjvxaHWwvDeXsMxEY
 l1nyucss8jdNg8HXXog==
X-Proofpoint-ORIG-GUID: m9uLtQe2zScmewvicDkInlWT-wu1LluK
X-Proofpoint-GUID: m9uLtQe2zScmewvicDkInlWT-wu1LluK
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bb7f6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIXfx2tL4FwGucmeWb8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034


On 12/11/2026 4:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] qcom-tgu: tgu_set_dev_caps() collapses DEVID2 timer/counter
>    fields into counts
> --
>
> commit ed4a6a91467710f7f8fed592909bb3a8b8a2dcb3
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add timer/counter functionality for TGU
>
> This commit adds per-step timer and counter sysfs attributes and register
> programming to the Qualcomm TGU driver, discovering the number of available
> timers and counters from CORESIGHT_DEVID2.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index 520d1fd3f26a8..a0896fa338e3d 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>>   		num_condition_select = TGU_MAX_CONDITION_SELECT;
>>   	}
>>   	drvdata->num_condition_select = num_condition_select;
>> +
>> +	devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
>> +
>> +	if (TGU_DEVID2_TIMER0(devid2))
>> +		num_timers++;
>> +	if (TGU_DEVID2_TIMER1(devid2))
>> +		num_timers++;
>> +
>> +	if (TGU_DEVID2_COUNTER0(devid2))
>> +		num_counters++;
>> +	if (TGU_DEVID2_COUNTER1(devid2))
>> +		num_counters++;
>> +
>> +	drvdata->num_timer = num_timers;
>> +	drvdata->num_counter = num_counters;
>>   }
> [Severity: Low]
> Can collapsing the per-slot DEVID2 fields into num_timer and num_counter
> program the wrong register when only timer 1 or counter 1 is present?
>
> If CORESIGHT_DEVID2 has TGU_DEVID2_TIMER0 == 0 and TGU_DEVID2_TIMER1 != 0,
> drvdata->num_timer becomes 1 and the slot index is lost. tgu_node_visible()
> then exposes reg0 instead of reg1, and tgu_write_all_hw_regs() writes
> TIMER_OFFSET(step, 0) while leaving TIMER_OFFSET(step, 1) unprogrammed.
>
> Tracking implemented slots with a bitmask, or explicitly enforcing dense
> slot numbering if hardware guarantees it, would avoid silently misrouting
> sparse configurations.


Clarification: There is no hardware configuration where TIMER1/COUNTER1 
is present without TIMER0/COUNTER0, so this comment does not apply.


>
