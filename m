Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263042;
	b=d1Kq0V6r1n9fs1QeTheVKnScvcQ+zjJH2mdDO09DD+kwpSKoZTBhP1+sQQgdz50UBYHz
	 hIbNulJmjwGoeE4korn+sRQmg2YIRBMEli/EtwAm5bXqdFXEvI28ujeD6qRBde9PJvTp/
	 ovtd24h4SLh4jrkyG/Te194ZytT6f/9inl9ngySctoG/bVl3120sl6xl+NIENnrBl0noQ
	 svqbWRg8oEyurtOkRrYPz0sdbhvnqOHSQbWAEdhQgGuAkuodFG6kaJMJ/vSXDLjz9RvCr
	 70zLV/kaV2Lgr9CFxXq8wdTz+/3V1EgDEV8z5KjfrHcY1yQKhzMGQit1kqJmDoUHiTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=;
	b=YsyImYKcWo6Zwsy+uLO5PonW9PviFFB5WJ8szpfqFqs82d8ARnWV4EmwqhA7qbP2ZHWo
	 jvt+KJ2+dTBsCREqYs/Fcr48PQxgVg3ke2uuAIzKuZVewpoDKSZxY4dhQccg+MYJbs3rx
	 919URTkAbFdIZ/bUyPmOJWViqHIpkd/dA7r1natqXwSiEba3W1xhtSltz6WxcFHkLrrTI
	 bq5rwmVVLf2T6dOWGBu/YNz8932MifOQ2ZjlnTNniqDK3ZrSZWFsvCUr5iB1nvJEnlntA
	 P5xOy14YYUxOxZrgSYZrCxk4LAKlLfj2X7fTWqraBdGLlgTiWL3qx9RGUwUsS2Qf+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ge32Qbk6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ixxT8uOY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B29C606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B29C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ge32Qbk6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ixxT8uOY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk7Ve3114107
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=; b=ge32Qbk6Y16iAHyj
	Dr1D7rsy5EptNba41ebTPbk6RG6kR/eM4azUEcqwwufq7A0QAI/Q4ER73yvWwlLY
	be7tA8i04SeSezrWGufDcGvUj2aOjiL+vJEbyMJKgo2SKh1eDEHTdyfUxCqkvpql
	zJHwSOV1XaixvVXQ5f9pz+nyRiEbpMntAbYyz9SVmLcvHeqrqc6IscrFlImf85nS
	gBSe6G/BmCUw8w13SCYyEaITndEsYkGLPwYD2AcDS3K++I/oo/NugcJ+igahyVrP
	eRorQ12IAYonnabpz+hBup1SNMu5BgwmcTHkFHvla/Ucd6/LNHoI1Jqb+Ve2CR/u
	p8MjNw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgq2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:44:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05b674e3eso34172985ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263040; x=1797867840; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=;
        b=ixxT8uOYrea3JbPXDRLP90ygRMt/kmit9yV5xBfYxxmy190JZORkKRwpR4EculRDCH
         0ZRjcZcpK2rJ+r+HNXVRaTI/iQlhYsohZ2L6xb6p1kknP+2keqwgg/JS0e/LFHcIQQ2Z
         orBtC4vOtoCwwKQHKFnQ4Dbor4+glvKatG1YuKSfMwGSrAu0O9exTGDumm6YuTC2U6Lf
         aAiO8g99N3BN2fkp6izM2HtXufXG4ZVOsbXwIc9+niiGpn39ocDgnYDqCaWVhfx9//Te
         GqkAIS2kGA91Ocb8/7HFeObfWgzFS5l2jesMXAAbau6+2/XjJK1fKaPsFUy6IXgzxcJV
         nTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263040; x=1797867840;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=;
        b=pTMb+aiGX1z9nePzsX7W1XKzLldYmhmbA4mduyOGnhI5XYOP2YEoX73WY/OTnD6M+N
         MYrf9Un1BRC3kZC/hxTUdoXzwwDQu0FfHVVt2womYWYzYB6tg/+2PCVMcyawF+sPhA2q
         Rl9rl/wIg03/E7pRVTRpeUTzpqddykMr1y22pH1XRfWMAdCfbolH1FWmXti0w8N3tpW5
         wGIq90svNclTjWFQeu0Oa5KiBc4g/Y6x5W2lkcSUNdRj1g9anRKONSL8AgKhw52YUorM
         NHtXO+wNOV9YutcjUXbuYv+W5C0TferQqQ4hK8aJyJPK/ep84Zh0uTlGQwiilRqjj5jF
         d/xA==
X-Gm-Message-State: AB4q+uEZkJiAto5/groTGSizym43CNuPBqhjS5UqsO1ifcjaMLTpr5cX
	L9xNSQEH1cVoUG/LbzY8uhEmNtA0++SWMjKsdhqtBi7zOXTcNj6X0FIcuktRsaLvIoTehks9IY4
	lt1u1fzx+Du+kD1VsjN0l6kkWz8BT1mY84M1uGxv43v1sfaWgZQNOr53104pk7Ms0UzM6OIDxEH
	OEKPHYKXsg
X-Gm-Gg: AZFdTZfI8Xe5m0iU78vvAi4dJRnt7Suejofojk/hy5vflo6PFkuYVGR61fKZ5OoCXui
	YuFAtCLFmx0wbJ16nj+MpsnEkaxSJ6Xiu2jDI/6ST6l/VAOjw2F2mvKYNvxOZDWuB/lYcCihr5A
	W4slZ/yaiQdhl4QdAwtH0g7ryeiZxXz25M7iD2FToU5m3NMwhSxq07sRmQx7ubm6tZ6Tps2P8vZ
	wwFSH3+lA541kSgL6c7uaSA1EXbphrfLG1j2XCuOD+IylCs0Eywaw7CwcADDPirdDhI4V5xzMgc
	Jp8dxJLsePjT9v3+XAIt88MvWD56GzR4VacYNjVf55hIzz2jgi8IiU0JmELuNLJXi3yZWu+DZUQ
	dElbX/izVBRW/yh2QIHr1RJ4d6dWOpVbb54nJ0T4xq5pD5ERvEVPRjDYRh1XOUxYEFy/ffStv47
	1P42f3ZNwDzIkgrXQIdK7j3NfKGRy0
X-Received: by 2002:a17:903:18c:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f49f389e47mr56455315ad.3.1797263040070;
        Mon, 14 Dec 2026 07:44:00 -0800 (PST)
X-Received: by 2002:a17:903:18c:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f49f389e47mr56455105ad.3.1797263039447;
        Mon, 14 Dec 2026 07:43:59 -0800 (PST)
Received: from [10.133.33.43] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm49507395ad.25.2026.12.14.07.43.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:43:59 -0800 (PST)
Message-ID: <22f9e072-bde8-461e-b997-15daa1d80f4d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 23:43:56 +0800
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
Subject: Re: [PATCH v4 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: sashiko-reviews@lists.linux.dev
Cc: linux-rtc@vger.kernel.org,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-2-0de36b8ff895@oss.qualcomm.com>
 <sashiko-outbox-267793@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-267793@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Z0NK7uDXcME3K4db4Wq0z9mad8JUlyEx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX+nw1a5RQ296Z
 REqfm/KqO6dhdoLB31wUfdf99+Z7Eeit+EYucLXyOBVBMVz6Empe5oz19zIacCN0iVs0mDDYV1a
 H8x/pbcNm0r2Pei7qL8mxhZt2975n75ZPJu7MTTzuGqTQ5nknfOOyRp30XUj/9rTDJMGEtVu9Ln
 dkt83wcpDH6tbCj6vnLtP4PpyOSmsY8rXp2VlMNCVW6CzkiQsgl0dZBDjkxJhXj7tFZiOjMcvhV
 v3ZIzqB0TlW6uxIOjnVgVJRZX5+yyP3SheKRXD2qC2TPDjYbaqUNV5oxuQU/lQtSgbM0bRRgOhx
 h+C07jItBVv1G9LPn0nIHmwbHfvx4LxCHV1GMnfDpCIxTavAVDvOcXBYUG82OvyPUtS0P1F6DA4
 pVoNJ4zh+cujUHcRkyVglaN7OVtUg+dPtJGYK0JIvOxwtWBrgSJQ8K0C8hQEz+tQZBoFOpOQyi2
 Ln/+Vuf9wXacaE/NpsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9cSNUQivyo2a
 yVBxlKVO59gijcUFYU+0+sCVFZJSRjAG0kkf2LxmjI0Wp3nD9qWSOSH+E7StackfBFq3qhVOtTr
 29YGoBYJ2lnzS66mTyWsFrJoSZfgWVE=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200ec1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BS3yry8h4jeDpEB8kd0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Z0NK7uDXcME3K4db4Wq0z9mad8JUlyEx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062



On 12/14/2026 12:25 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] soc: qcom: unscoped __free(kfree) in switch in
>   pmic_glink_gio_callback()
> - [Low] soc: qcom: timeout-completion race in pmic_glink_gio_wait_ack()
> --
> 
> commit 149ffc5df73b06299e194bf1e8fd1507d4301013
> Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> 
> soc: qcom: pmic_glink: Add GIO pmic_glink instance
> 
> This commit adds the pmic_glink.gio auxiliary driver to expose SoCCP GIO
> register reads, writes, and alerts over PMIC GLINK, and enables the GIO
> auxiliary device on Glymur.
> 
>> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
>> new file mode 100644
>> index 0000000000000..ccc0b9a54ca2f
>> --- /dev/null
>> +++ b/drivers/soc/qcom/pmic_glink_gio.c
>> @@ -0,0 +1,523 @@
> 
> [ ... ]
> 
>> +static int pmic_glink_gio_wait_ack(struct pmic_glink_gio *pgio)
>> +{
>> +	unsigned long left;
>> +	int ret;
>> +
>> +	left = wait_for_completion_timeout(&pgio->ack, PMIC_GLINK_SEND_TIMEOUT);
>> +
>> +	scoped_guard(spinlock_irqsave, &pgio->lock) {
>> +		ret = pgio->ack_error;
>> +		pmic_glink_gio_reset_transaction(pgio);
>> +	}
> 
> [ ... ]
> 
>> +	if (!left) {
>> +		dev_err(pgio->dev,
>> +			"GIO transaction timed out, response may still be in flight\n");
>> +		return -ETIMEDOUT;
>> +	}
>> +
>> +	return ret;
>> +}
> 
> [Severity: Low]
> Can pmic_glink_gio_wait_ack() return -ETIMEDOUT even after the transaction
> has already completed?
> 
> CPU0                                CPU1
> pmic_glink_gio_wait_ack()
>   wait_for_completion_timeout() -> 0
>                                     pmic_glink_gio_callback()
>                                       spin_lock_irqsave(&pgio->lock)
>                                       memcpy(pgio->buf, rx_resp->data, ...)
>                                       pmic_glink_gio_complete_transaction()
>                                         pgio->pending = false
>                                       spin_unlock_irqrestore(&pgio->lock)
>   spin_lock_irqsave(&pgio->lock)
>   ret = pgio->ack_error
>   pmic_glink_gio_reset_transaction()
>   spin_unlock_irqrestore(&pgio->lock)
>   if (!left)
>     return -ETIMEDOUT  <-- discards completed result
> 
> When wait_for_completion_timeout() returns 0, pgio->pending stays true until
> pgio->lock is acquired, so a racing callback can still copy the response
> into pgio->buf and clear pgio->pending.  Checking only !left then logs a
> timeout and returns -ETIMEDOUT instead of the completion result.
> 
> Recording timed_out = !left && pgio->pending under pgio->lock before
> resetting the transaction and testing timed_out would report the actual
> outcome.
> 
> [ ... ]
> 
>> +	switch (opcode) {
> 
> [ ... ]
> 
>> +	case GIO_OPCODE_ALERT_IND:
> 
> [ ... ]
> 
>> +		struct gio_alert_work *alert_work __free(kfree) =
>> +				kmalloc_obj(*alert_work, GFP_ATOMIC);
>> +		if (!alert_work)
>> +			return;
> 
> [ ... ]
> 
>> +		break;
>> +	default:
>> +		break;
>> +	}
> 
> [Severity: High]
> Does declaring alert_work with __free(kfree) directly inside the switch
> block break the default: branch?
> 
> Because case GIO_OPCODE_ALERT_IND: has no enclosing braces, default: falls
> inside alert_work's scope and jumps past its initialization.  This fails to
> compile under Clang, and under GCC calls kfree() on an uninitialized stack
> pointer when an unrecognized opcode arrives.
> 
> Wrapping the GIO_OPCODE_ALERT_IND case body in braces (or moving alert
> handling into a helper) confines alert_work to that case.
> 
I will fix this HIGH severity comment, as well as other LOW severity
comments in the other patches

Thanks
Fenglin
