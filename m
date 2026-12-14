Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242760;
	b=VOZau2NR3UNPDS5DBNxubSg6QXgDTdexgyVR4Z8rOhi6p0LvMF/p8RZY0HWhH0b5oY+b
	 eYW8BdbZ03IpCSzOUy8r7AmziyYMR9XHVgkSMQ5RYg4gp9NQ0DyXdZp1wayAounrpe7uT
	 Q3eQifjk9g2AO7at8lvoKHSzBp7mYbv+SDL85RO/ZYfdb68T3nEWz+7X1GCNhzqWJ9Zub
	 2RSw23hR9b47yvS3myq/kgaTpAEBBtW/4WSSWxePVXw9X9XgzSKEX6NYZXhY5bvEuRfLs
	 BsbjGLZsVD9DIFPh8BbPqNAX8RVqmHO6Ewk4yeauFmYvBRah5me2adajv1nBXYun9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=;
	b=pXaPILdxZ0a4DirAYb3+ryDX1XMPBnZrdgad1QqKAlWkCv8hQR3OntjoI9Lh42p0g5Bb
	 vrPOVkQUVe40vTyFLf7P85D8z1LJPzIZP0jnugtLnwtPlHR3tsR6dZzSfOBNjENm1zGTE
	 4E7KzLuS14rQMrpX2Z3ixttS2s2AkvITpeFH4Io1NF6HCZ5wHAUHmhsRjU1hyRQ2XM5vM
	 us52bd3KXdnOcjGlRGGGcSXv6jxTFBH83OHTyTKdGdl+YV2Q8pi+xKnbTk0IrEY21stbY
	 GGZJWz/wTxH3/Pv81Z9UaLgRRhn7DGE25UuG1M0fzvpNKnVttZT8IiofVz0WpRpMq3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F6FPlDB2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HayldJdn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB35606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F6FPlDB2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HayldJdn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9uqCX1404623
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=; b=F6FPlDB2bnfbWZIO
	mWdPeSvND3t6PID6l2kyVD6N8RJKC5oFJaXa/COTDu4dWRO1fKHSKJkUf50ylR79
	4IFTaWHQSa2gywv4sItPlF7XrCs7+vqsW32jzobEsPjCKbc1HZKQ+9lGi8zN3w3k
	bzMbDSgJ8YF1x+kCtTCSu67mzNW61S/gd31KsNm0F5DQ05SswgKCer+Dk4i5nA46
	UiITDoLP1azRrvjTLiaiB6+H9Z0UBf74K+ihw8Uu5cKPlXE/wZ9P275N1QKcra4P
	sMC0vVKk+NP5m2QZs2ctfa/qhziAdNs4XpqzatuoZw5aGNXnwRh3dBh/9JJeg1bT
	Pe9j0w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9881bk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:05:59 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e798e36558so1597927b3a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 02:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242759; x=1797847559; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=;
        b=HayldJdnwbbRdGDyLxE8d+DDxpZPNp0r+oeDrg0o38srPbftt8Qv4YAxXy06/loubN
         bDJuI5+pUvzlKr7qW5n74/Jc89fXE89jUnFkNwEPR8KW2qmbI0mr/IPRAiD5/NUshPqQ
         bE/ZScZeah6sl3NWVhKsM1YfENBUUxX+blwfiI1VxSkbOpXedMpYdcjy7uxhPbEs64rK
         +mWgYIxkOsCaBYk4u2i9JQqekpPXjtaG6Ui4ole0oXOgoLklk99cx7fOnfmis/xsDCRH
         9aGXGUl/GkU+KnCVJ4NsUs5e6idrO+E2UCTeC4840ZkddFC+4ABJ8vFRlKNnp8/wOJQb
         2h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242759; x=1797847559;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=;
        b=CGUx7oobKqoRk33W0lGnJAuLimmR58isNLiybGC/pHeGe6w7SSko3Pkrn9yUgjEAf2
         wIH2WVy/RIcXuZlg3+RSsph0zydQ2jbdfRlKVVRlWjqxSMSeql5QXXzlV6sK6SiPSoeB
         UnpzurVVt1OGTMUMwh/rm9+lFalItymFsuKPF6hNhyoqCZnqVKnD42WzHzz5W6rx3Tvt
         N0QefkpDV7ZjQQIJEWh8SsQigSrYzpe2ASzPKKIEsWECbwgM+4V1r8ebnekOSshHyRP1
         Nt+igO3VsIk9Fe+XkNOKKnBljdri8srt0t0newiKl6R4/8jb8XGIm2RaicTXauZiv2mr
         bvlQ==
X-Gm-Message-State: AB4q+uFXuTrMrFp9ef5IkCYGNS/OxvA2Ub0VE1ADn0jGfPfEY5q8DjOq
	LECkWOZTikqKKAtxVq2KjcjXeYL/2qaJ8wEqrui9Mhm/SzL38EgakSRP2JbEEeLIBOlid7DTrbV
	ywezo7Ee+lB+szO90bXd4mAPbnq5/UvsJ/SsC7kSY3D6wDczw3Da52TmK9bkxStJ+eMoZmJdptn
	tUczg=
X-Gm-Gg: AZFdTZdBnAL1OVCTlESHnogTl5+fdzt3idqnqX9xsbn2ObnkuORzxJ27fP4vKl79tP6
	lTvRUjf35a6cES/t6vjcSCIc9RT1URHGWw9dQikwN1IQFtzwFsmtOE2/l9s57zDC/lU30SHs32b
	2WNp4o8MCNSQK6OQ9lQf++XzOXJ5/qATd8g3yQRV8Kx4yg8xEiRZ/yKo5g2x7OEsi+nVUQhNFjc
	pBT+uvQkoaGtC2uAcMnzPD5mVEDe9wtAK6N5GO8MT3pzLzsSoLC6KbSyPSrJTd/DDnggQsgqQ5G
	vqImMYMqz2aRp+GnFynQ+XJsRoymc0sBcyQkCDBpGmn2XWDYcAZuorIRQoSG+JVJ3wNMLR+w5wJ
	ufIb943Acqdl34gKui60sru5kpm74kE7zrtat9PjlPYVY8U7mrRQH1b7Xa7aDrvZVhEI0bXG0Qh
	zuWCV6yuk=
X-Received: by 2002:a05:6a00:430b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8e93ab4f414mr3646318b3a.3.1797242759013;
        Mon, 14 Dec 2026 02:05:59 -0800 (PST)
X-Received: by 2002:a05:6a00:430b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8e93ab4f414mr3646291b3a.3.1797242758196;
        Mon, 14 Dec 2026 02:05:58 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eb6338a59csm2119963b3a.51.2026.12.14.02.05.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:05:57 -0800 (PST)
Message-ID: <f5421f60-969a-422c-99b7-303bebd70b80@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:35:55 +0530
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
Subject: Re: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <sashiko-outbox-250165@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-250165@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fbf87 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CC1n7DKhCdwKV4ccp1AA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: b-WHabJSNMZGPtoCt8tWBxFjLZOl1oEp
X-Proofpoint-ORIG-GUID: b-WHabJSNMZGPtoCt8tWBxFjLZOl1oEp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX8cBzd3psTREn
 npOhpzmep44PWbUJ1WquqwUImqo3N6jfdOzJerfZJPhGMaBeDbMSSOBGLxg499pePLHxSQEEbP7
 +T6+nZIZn5eGQ3SAxdVcRm7eaDbwM3CFXgw56UkCwCjpqlcjqz0OJQDEwmhYoJQ9YTxJcQVbDB/
 /1yLh1xcoxj9hpm86ADn6Qv5lZST7y8WR+DQGugKBRPTT18X8rMsWMWpF+frgZFK1SQvJrRRIXf
 Kf74xwW3IFAHz7lNaLW38YceVWNNUeL4h2yy7+WALfinGeqx4D57H3zWkeauIKeSxdwINgDW7Vc
 uyMD6Nxd28gA1O9EOHObuziASDEqhjofWpbBemRxvTQr3jjBJp6WGKdLEd+yIizwW8APdr9VyHU
 BJb8HM8gEvFz0nDCqisWBHa5maftLZmh5fZZ51yC8adQ5UB3om/k+NSOuAEcuGkzPTcWKSq+l5R
 sIxhGg4hqc7ej5ailRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX0DfzJP7EXlGl
 0E3u3nGY+OWbTWxPa21WZkK4g5W0NfJeD2z1p5k4UPB+z1SYhMROCwgf0DcYUv2JySRZ/ABL3JN
 NlRuy9GleXwyb8cfYRv6JxwKJdmnJVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140040


On 04-12-2026 09:41 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dmaengine: qcom: bam_dma: uncached RX FIFO reads when
>    callback_result is NULL
> - [Medium] dmaengine: qcom: bam_dma: dma_rmb() does not order MMIO
>    readl_relaxed()
> --
>
> commit cd588835da7396c54277f73b33e53000bbc1fb9a
> Author: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>
> dmaengine: qcom: bam_dma: report residue for completed RX transfers
>
> This commit adds bam_update_rx_result() to read hardware-written descriptor
> sizes from the RX FIFO on transfer completion and report the unused bytes as
> residue via callback_result.
>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index e62e411dc8f8b..b5d661b9af3df 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
> [ ... ]
>
>> +static void bam_update_rx_result(struct bam_chan *bchan,
>> +				 struct bam_async_desc *async_desc)
>> +{
>> +	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
>> +					    sizeof(struct bam_desc_hw));
>> +	u32 i;
>> +
>> +	if (async_desc->dir != DMA_DEV_TO_MEM)
>> +		return;
>> +
>> +	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
>> +	dma_rmb();
> [Severity: Medium]
> Is dma_rmb() sufficient to order FIFO reads after the readl_relaxed() of
> BAM_P_SW_OFSTS in process_channel_irqs()?
>
> As Documentation/memory-barriers.txt notes, dma_*() barriers do not order
> MMIO accesses.  On 32-bit ARMv7, dma_rmb() emits dmb(osh) instead of the
> dsb() used by readl(), allowing bchan->fifo_virt reads to see stale sizes
> and report a wrong residue to clients like BAM-DMUX.
>
> Also, because process_channel_irqs() calls bam_update_rx_result() inside
> the desc_list loop, the barrier runs once per completed descriptor instead
> of once per channel interrupt.  Using readl() for BAM_P_SW_OFSTS in
> process_channel_irqs() and removing dma_rmb() here addresses both.

Agreed. I will switch the BAM_P_SW_OFSTS read in process_channel_irqs()
to readl() and drop dma_rmb() in v2.

Thanks,
Vishnu

>
>> +
>> +	for (i = 0; i < async_desc->xfer_len; i++) {
>> +		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
>> +		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
>> +						 MAX_DESCRIPTORS].size);
> [Severity: Medium]
> Should bam_update_rx_result() return early when
> !async_desc->vd.tx.callback_result?
>
> bchan->fifo_virt is allocated with dma_alloc_wc(), so this loop does up to
> async_desc->xfer_len uncached reads in hardirq under bchan->vc.lock.
> Existing clients such as QCE crypto set only a plain callback, so
> vd->tx_result is discarded and every RX completion pays this latency hit.

Agreed, I will add this check in v2 so that clients using the plain
callback do not read the FIFO descriptors.

Thanks,
Vishnu

>
