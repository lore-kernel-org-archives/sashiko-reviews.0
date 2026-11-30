Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026523;
	b=TGmbT2Uxe3suLkKInlwQHM7j8ixNRwDokoAjNY0XQrvQrGv4WS0LsYVy8WTJZZwnIcoP
	 xMAl2lrNMwhNTVw1dqh//7kd/vpuI596otvl6PFMzaYWgAkPtvWX45fJ+Ovp7im7ZNrHh
	 a7KQbMeXYFNIyCVEbFLRTDbA/E3Q82kAd0ZjY9jixg15RNfsyN0T4JDoDt/akS83hvSgQ
	 zSR9CjyZgBhKaJSbqYoVL3ots+DaO8bWPF4qWhY1LuFpkRO2JZCXfPGdmHy5QDGQXwZb4
	 MgakNXcF7/ngQ1Ru6p79fFhAsNrJ98aMfa4fNfsshhWNsDcNUNsdc+oTHdqm2/Zs9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=;
	b=WboVXSt1yx8Oom21rRDOf7CVCLjw/T0nJRvaqEnkTvEqWWP1Jy7L30144fJp9bC2jh2N
	 FY8L1H0S+BJKLdjR1ruWr2FNWbjeCo6aZSdt7lEu7FNxe3r3Gx9NPWjtLzEMs9T0O9FKV
	 HE9ADfZ302rIIhJVkn79oG4gVMfJGKKfaAz8ANROTcPvwwkjcW+1scZbNkU7OOmcRC0nJ
	 0NX+VaDVGuSv1WtHiQttXfmTot3QrqOcityc/j7idWC6v1vq/TsRAm3FdPKhO1y0xUWHn
	 zORhxAYA78tdyC3ZKLi+iQh2OhmaRBJlKzVsyMtDg3vd4zpEgHRVIhF+TmdYIgLmvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SA5ytZZC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLrbicMM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45D0606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 08:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45D0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SA5ytZZC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLrbicMM
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GHsn2653263
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 08:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=; b=SA5ytZZCmdmml02F
	B9HAEbwdEMtIpYXDhj3v4bgL3DPW1nGoUq4v+/KOdgH9RzdK32j5oYs9VJHpvvYr
	jChdIkW2+aulhjM/eSBsS9r2/x/wp1Nq+tF3qNfJ6o4/QidwigvOh5w9G9U6/Gs7
	71Qh2UWL3J26V4dTtLLjjc7UjWVi6mAGTjZ2MlVC7s/MQMurZlHKuRqvg8baYqZ3
	PEivId+jtuFfqXbtTmNCmaqlv5YqgEAUGcOOFYctWlMRzwMjYD7njevxtmULhlwF
	GMiRTuL9dGWyETLXRM6Iv2P0/z45v9rNAcp2yynl2hElCf8Mvae/swBw/UedCmkl
	MlGe8Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenmyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 08:15:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so668500a91.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 00:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026521; x=1796631321; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=;
        b=CLrbicMMjB6wu/0YhuSTu1Jm79/HoHL9OttmFCOnW5kohKKkVlfTVB1F2SUYx3pCAJ
         kPqXtzQCYvzE2LLruhO7KouQsgaBJUtvKOH5b1Di4EyzKMihjD7fdWbZVRgqVPjI3rEr
         1/PCTDOe4YPEwSQHYvG49/Sy8aH466Ev9Vy9OaXfYLC7Kf3QODz7JGTTp7Pd5twRBTJU
         XBZZg8cgKzRaQ4V5zNna06Jv7LwUsh47djDMzuQKeUuduBF5566kRJ4kaINDJ9sV36bf
         McQx5RGDqcN8ycSpYfKnZUyRYlnKj2fJsRAuMlGhD/PeYRVq0JbKTpJQaL5npsdCXil3
         SVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026521; x=1796631321;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=;
        b=thHBIuoTdMiHNrmObe0/yjuLaAYJm7g5gueAvXMiSYSdSfMOSwVhA1RbGGt0DIuFZ+
         p5gGWUEANmJAaRE/DPYcJERzjppNGmtjCD69fvXZxG1oYY/2hDt0dJmnKuVGiy4oz6KV
         p+9/mo4HBuQiZHTmPhmCgtn1CaNoB+mbOxFjuv6UXkSsEbkzosaVNcFSlgehqCPbX+5y
         gmSZw4awJvr6XMVy6yPvCkEIPybCJ1HWwRg0zJ3hDKastLYSx5ikf0rSLNC3z4o480r1
         r/WWGv21Eiu1O1SYpff/w9EFxU1Db0q+6XN0ke4vL9eHpI8XjdKUyMfGOFuVr+46cm1Z
         WUcQ==
X-Gm-Message-State: APuU4Z9Zt+5Ld07+9722l9w95bhHnvtljN+bv4OFnQS9LwiAh8yLA6D9
	JqQyBS5hdsXS2q+5FvgnTbamRDT3aIAZ082N0xknf0qGccDrSw95q6H4C2dtjJXUgCxFWLjZdq2
	28K7hy4T2oA3EPagpPSSnLDXhb0HPtVOx+5ybA15UbhCZjeQAhCi9hecbShAtx+H/iG90Kamb+Z
	rI4q1KRA==
X-Gm-Gg: AZFdTZcrAgIgoyb031wHeHzUCttJzrNwkuda8vnL+05PKeFUMxRVTalDK+cdXegNLCf
	auCEGW2SzP6J4wp9WmUt9ebtPn3TjxxDB7g8YJ4aSLH/CYHj1lTsAHqBe8OYuwLVdXBrL/W+Nz9
	4T6EnU+uNYUCMaNHPr8xNOsFJbdN0XVFew7WEgeT+GuNthU8cWvCfOjsGsWpxNAOZaQxrrHBwri
	yF/dTlZ57I4aNNma3gAL6LJW6DlL7imIUFW54HzywlASQXUmAa8v3fWNHPNPDeC6wiFdVzXA8ZT
	SCe1eZX4Mw5tzKy7EWn/01os5oRXkzY2UrlWD5kInlBQ8Q9fBBgkJskc2Z1XbzD2X9kDi9BGqCi
	hK92//HCaMP5+6pzfQ+F7ULF+0cXxfZ4zEuuQxRjhWsdzVlcZ6fu1pK62icAItfAxOvp4GnMdKp
	5L2H6thIqPuNPQKek+82BG85A+SunWzquudP2gpA==
X-Received: by 2002:a17:90b:4483:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr31370838a91.62.1796026520897;
        Mon, 30 Nov 2026 00:15:20 -0800 (PST)
X-Received: by 2002:a17:90b:4483:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr31370805a91.62.1796026520342;
        Mon, 30 Nov 2026 00:15:20 -0800 (PST)
Received: from [10.133.33.220] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b703530sm22964752a91.1.2026.11.30.00.15.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:15:19 -0800 (PST)
Message-ID: <087aac13-4f14-4e33-b670-e59095793b62@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:15:16 +0800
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
Subject: Re: [PATCH v2 8/8] coresight: tmc: add QECP owned TMC driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-8-dff9ae87327b@oss.qualcomm.com>
 <sashiko-outbox-240600@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-240600@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: b23724PBYeH8iiUxlvhF6O3yqkz1bsA6
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d3099 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1qvadx73M_pid3ve5u4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX8lUc9RNyGUV8
 MczaFL3oxqiKWy6hXo4x4OiUQKvjYfP+1cZa553+55nQj77Uqz2SJPxxAZhduVdy3Sm0LKezKxP
 gUWUnKGfNByibCrNKjTgtJtyUXgJ30Tbs8+BCId4fVuUpO3JArqIaBUUqvhRigMvb6ngDGLFOGR
 5jRpbr7J62sb1HPpl9MCo3+ELWtEcka7Kh3T9RWQ3SDCcKguWrbTd756yiDxnSrqSP/6VKefp7C
 Ld5vxA/+u/2nkAMCX4E+IP8Tobpp0j8yq7hMz6GcfQhgA9Ol/cz1b3+p6BWNg7Byn8jKiRhU5Wh
 YJ2k3aZENMG9PwZ8WMvVl4sAAUWDc/uanwZZffuA9Nch64ZO4//NEnFcqgNgUzqt/e8gMBSTKkW
 nunUJcVnl8qz628daNOUKDGAgAZD0TjsH1/FqiLr+CNPa3IEcYfHaAc4N/PnPfSkB0JGco1RsJE
 QoxyUlDgQAuMu/npZvg==
X-Proofpoint-GUID: b23724PBYeH8iiUxlvhF6O3yqkz1bsA6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX5XO/IwHA+T16
 tG5o7n+OQeJMs1KneO7Ikzl/hynx6rahE9RkCIrBPZAPA3KBmPlj5qxLRqS9tDEA8TLfZvkYc6u
 YFcLHlRv5RX85OqXCw8Raxiz6c1QuJY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032



On 11/30/2026 3:33 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] coresight: tmc-qdcp: refcnt leak and ETR resume in
>    tmc_qdcp_etr_disable_sink()
> - [Medium] coresight: tmc-qdcp: missing RWP >= RRP check in
>    tmc_qdcp_etr_hw_state_valid()

Both are valid comments, I will fix them in next version.

Thanks,
Jie

> --
> 
> commit 568910aefc42f8c1badeac3b8f837013fcf6546b
> Author: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> coresight: tmc: add QECP owned TMC driver
> 
> This commit adds a driver for CoreSight TMC ETR devices managed by the
> Qualcomm Embedded Co-Processor (QECP) firmware over the Qualcomm Debug
> Control Protocol (QDCP), and exports common TMC ETR helpers for it.
> 
>> diff --git a/drivers/hwtracing/coresight/coresight-tmc-qdcp.c b/drivers/hwtracing/coresight/coresight-tmc-qdcp.c
>> new file mode 100644
>> index 0000000000000..0c73d2834be28
>> --- /dev/null
>> +++ b/drivers/hwtracing/coresight/coresight-tmc-qdcp.c
> 
> [ ... ]
> 
>> +/*
>> + * The pointers come from the firmware, make sure they are inside a flat
>> + * buffer before using them as offsets. The scatter-gather sync already
>> + * rejects pointers outside of its table.
>> + */
>> +static bool tmc_qdcp_etr_hw_state_valid(struct etr_buf *etr_buf,
>> +					const struct tmc_etr_hw_state *state)
>> +{
>> +	u64 start = etr_buf->hwaddr, end = etr_buf->hwaddr + etr_buf->size;
>> +
>> +	if (etr_buf->mode != ETR_MODE_FLAT)
>> +		return true;
>> +
>> +	return state->rrp >= start && state->rrp < end &&
>> +	       state->rwp >= start && state->rwp < end;
>> +}
> 
> [Severity: Medium]
> Can tmc_qdcp_etr_hw_state_valid() accept state->rwp < state->rrp when
> TMC_STS_FULL is not set in state->sts?
> 
> If the firmware returns start <= state->rwp < state->rrp < end without
> TMC_STS_FULL, tmc_etr_sync_flat_buf() computes a negative etr_buf->len,
> passes the wrap check because etr_buf->offset + etr_buf->len equals
> rwp - etr_buf->hwaddr, and calls dma_sync_single_for_cpu() with a huge
> size_t:
> 
> drivers/hwtracing/coresight/coresight-tmc-etr.c:tmc_etr_sync_flat_buf() {
> 	...
> 	etr_buf->offset = rrp - etr_buf->hwaddr;
> 	if (etr_buf->full)
> 		etr_buf->len = etr_buf->size;
> 	else
> 		etr_buf->len = rwp - rrp;
> 
> 	if (etr_buf->offset + etr_buf->len > etr_buf->size)
> 		dma_sync_single_for_cpu(real_dev, flat_buf->daddr,
> 					etr_buf->size, DMA_FROM_DEVICE);
> 	else
> 		dma_sync_single_for_cpu(real_dev,
> 					flat_buf->daddr + etr_buf->offset,
> 					etr_buf->len, DMA_FROM_DEVICE);
> }
> 
> [ ... ]
> 
>> +static int tmc_qdcp_etr_disable_sink(struct coresight_device *csdev)
>> +{
>> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
>> +	struct tmc_qdcp_drvdata *qdata = to_tmc_qdcp(drvdata);
>> +	int ret;
>> +
>> +	mutex_lock(&qdata->lock);
>> +	if (drvdata->reading) {
>> +		mutex_unlock(&qdata->lock);
>> +		return -EBUSY;
>> +	}
>> +
>> +	csdev->refcnt--;
>> +	if (csdev->refcnt) {
>> +		mutex_unlock(&qdata->lock);
>> +		return -EBUSY;
>> +	}
>> +
>> +	/*
>> +	 * The path is torn down whatever is returned here. If the stop is not
>> +	 * confirmed, the buffer stays pinned and the stop is retried on the
>> +	 * next enable, read or removal.
>> +	 */
>> +	ret = tmc_qdcp_etr_disable_hw(qdata);
>> +	drvdata->pid = -1;
>> +	coresight_set_mode(csdev, CS_MODE_DISABLED);
>> +	mutex_unlock(&qdata->lock);
>> +
>> +	if (!ret)
>> +		dev_dbg(&csdev->dev, "TMC-ETR disabled\n");
>> +	return ret;
>> +}
> 
> [Severity: High]
> Does returning -EBUSY when drvdata->reading is true leak csdev->refcnt and
> leave csdev->mode set to CS_MODE_SYSFS?
> 
> When a trace source is disabled while the miscdevice is open for reading,
> coresight_disable_sysfs() ignores the return value from sink_ops->disable()
> and tears down the path.  Because tmc_qdcp_etr_disable_sink() returns before
> decrementing csdev->refcnt or setting csdev->mode to CS_MODE_DISABLED, closing
> the miscdevice in tmc_qdcp_etr_read_unprepare() sees CS_MODE_SYSFS and
> re-enables the ETR in firmware with drvdata->sysfs_buf instead of freeing the
> buffer.
> 

