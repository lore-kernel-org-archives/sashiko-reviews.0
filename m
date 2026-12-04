Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375094;
	b=z6ai7RmTp84yUYTk/fDH4K/AKWLUzlmRKjoZYu1RMYRf9CJOiI2KEuMT030Km48mun0o
	 O2WTIfYnRs0syNdHT+IcctBV97VWp9bDIktqM9Oy8xqG8tdJg2Ia81aOdTg13ofRUNo6G
	 eo1CKX5fNumSyVUFqPx6kNlDlz6xRT2pi/zq51gmupjeITL8MqNYUVx9hG9JJQMXShR7C
	 0JOSHbGbRkLB0O7Z9Q+sXkBpEoQm2zWC+m8zEtUt3S4fGJ3dGmh5pX/PqqQMWwA4lXai4
	 D0VuKgtXdh6qzVb5CssNp3E/aJoq6RfkRqJFxQ65J4OkMGwBouokAo4Pu+2beCGaMVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=;
	b=f51QnwwoOcTKWTJCcDYEg64YIQ6Q+XPwMgzhqVNgkhN/cOZ7DcmYEI1oWpmukrsIvdzf
	 Bcq9UVISGZ3qDFqzh3Hz1WCOBVvCKi35MDzomebD4qyTJCDGRS3ujTlJbKEAwmrmyRYxM
	 EzMs1Tlktxwe4oxTplKpTEis5KxZq86LGZ5ZS0eZWXkxORw7/TS0N6RuAok/SR69VM/4m
	 vDKGivgAnGxGUs+MHUkWF+DoY0kccQylT+gI/3rkw0h0vEhz2/YhhEPOZmPd693nfzi2H
	 pk5lFbqHf2Ls3ErxKsYMVkLeycl2GrEvA2mmsEOmAKXe0XNXMibFsCNCPUGJ0MVaL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N+rQYaij;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BE9+01xK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AEB606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 09:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AEB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N+rQYaij;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BE9+01xK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IbGk2079575
	for <sashiko-reviews@lists.linux.dev>; Fri, 4 Dec 2026 09:04:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=; b=N+rQYaijSlxNK/IA
	BuSxEb6eC97Vve34MQJHpXEDfIb0XDtOWtKWWNMw6+NbCmWhO2gYDYb3uqwIskLu
	C9zKVR9AmkvLtcvSujrAquoVhdyjb4wF1GPjf9OeDDO2aaimO02mgnTLG1yzt4TM
	6giTpA65gvbf4M0za3dmcGWRl0xf28EJ+pUNva6qElQNzwhN4YBG4GsZqFc5zEUK
	3mrbcgFRKVopPiBgxBms00GquovDetzIhs61Al6d0Vij3d2aVtLO44wrQHL6Pkn/
	+CtExurkt9qbv+n98h/a6Ox27V9hdNo0M5A1m8QzlhsqAtj9yMDN2/BetbuwWJuz
	5v3SkQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgp4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 09:04:52 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so588847b3a.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 01:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796375092; x=1796979892; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=;
        b=BE9+01xKIWLWz/U7XWIWWE1+Eb2pDqbvirsJnEn+l4PfSaY2x5Cx4A3syKdMHZRM7A
         +vFhsZP+WK2jkodpPyby0VE5pRn7ORczlJt2ZBXdgOL7ZGPyK+iU0SEwXlgm3qhkAL7T
         Ntw/FL2UWVuHPioqnkrkCP5MBZTsRiZ4jPVp09zVesjEWAVv6G0ehjettQL1PjH3jPkV
         sBBCI7TuIzO6TaGR9DNRh16dqt+htKjrLm8rujAjg2hsr85TvDPR90M62MYqNhsjNQyd
         YpoRIQ6QaEB586T2P5T5TWmh94DF1APSLLBYa7GNOUOeTrpAK8DZ37XnljbzJV4BxERB
         /TaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375092; x=1796979892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=;
        b=yODypU2CnWuaUgIOCohDGf8JuBTYgjx4MTSBKqLCBa4u8L9UWVtfbBMrFbT+GfTZv3
         7muFstXcnM35mUcuDWnokuALQtOc5K+GBvJOH+mI/YCd2yz+duzS9/VZ/fOL7VNO7TDc
         laRjCB1QAzdF1La+mzYD5JFkPvbZ97q1r3DnpgeFOfzYxSTxi4Ek+bCiAEg+vyvYTf02
         Moz73USOogxCTHpTekOOrorzX33LWPUAxSSj3i26lOfUFvjupW8U35KTKlrkLij8VAvw
         ZHi6a6U0wlao+jjjz9GSbO6XAhdEMD2YF3PUJ5b/orqd7CG8ajl/rrIvS96rZJf/C8yI
         e+Iw==
X-Gm-Message-State: APuU4Z+qt1LKHUZ8QWjewRDQLrxUFEK60djWUpiVWh+uQ2B4Gn3fLAo6
	Bd0kbzfZV4HtcBCnC6WvgQPLSuT90Rg+pH7xIvuk6tijYta/fsAnUD5QDASMAE6Nq0FF6d2acIs
	LHFiohExxftiVIs2boHwJLY1rLQyahNhOvQTm2GhTWeChZ4grCCVxKRXkGh5RKnwyeF55MYiGL7
	XdsxM=
X-Gm-Gg: AZFdTZe7Jwd9hukb/++ELhjHNzvWXJ1tWK65tYV2fci9DmtLEIwjT+eJMTxuImJVF3K
	gG/m28z2XJjE+vcl6tbcKAgo7AeRrckRrcKzyGGszShBYF1KJK9XVn0TdcQNu5DAUglBzNgHKGw
	VMEGPBOc8C6QtC2tUSra4bg511H+LsrCez8YIHzpBSe1fluq/Hp3o5C1T/nv7vL1uSLDzTJIt4I
	d/Ic1blSRPPVlTsJiMLSctVAd+Wqou7la4YA4MQD7Ntda9pcs/C8xxOaCtYerOrleVcUDXfm+B9
	ehrWY9VSnPQTcIonAI7FaHtX+kK6jw2JT3+On/53h1EzP2A0HrPwRioYDGhOLCk7G9fdq8PwuRa
	EFNmmruZ8/yBBmR+vpzs3OdyD9Gj7feTNVUtVCAcNqyy6rlAoGoYaTyftqoOsk6JAO7lGfKGQki
	65Ig==
X-Received: by 2002:a17:90b:58c6:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b5e06a0844mr1089460a91.27.1796375091549;
        Fri, 04 Dec 2026 01:04:51 -0800 (PST)
X-Received: by 2002:a17:90b:58c6:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b5e06a0844mr1089433a91.27.1796375090997;
        Fri, 04 Dec 2026 01:04:50 -0800 (PST)
Received: from [192.168.1.26] ([76.167.124.216])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm8673526a91.15.2026.12.04.01.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:04:50 -0800 (PST)
Message-ID: <bf2085a9-a863-4d3d-9351-d5195f3664f0@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 01:04:49 -0800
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
Subject: Re: [PATCH v8 3/4] ALSA: usb-audio: qcom: tag sideband endpoints
 before ring allocation
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v8-3-aad08c457d7e@oss.qualcomm.com>
 <sashiko-outbox-244376@kernel.org>
Content-Language: en-US
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-244376@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b128234 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=jLiqPQF7yFVFeg7DRIoZ9g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UzKP638_H5QIpOIJUdQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX4vZgU3GsveCW
 Bhdowo+sGshHeNqLFiYuxz6bgvze6caL7LOm8IVGfWxHM8PR+RUqVANnKee3zhZRQjBpdeFWtka
 28rMIYdYk9CRc0wYMxSQ9MWu7Gg0r+k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfXzTNW5sVGR0RD
 MX5rn428UJYjymz0IaYMiGJ4pYaxVYV61tXKNIu01TGHf0c4IASDNBaVzB9LzWw9tJpB1NgY6sd
 TOg+XTDdrfZZPBQNe3eSJimkhk47sXoU5Voay2XU7Ar+VlKFtgllDahsnxxJAp5AbWO/Obnlm4L
 FPOAZzd89zGbM0iuIODnTtcsOb3idlR8JOGDXHaCvhiIpn+7BzgsiHNKQK+jlGjHSvyqUAaGHRR
 PJLOyLuap4M7i9HoDIwN9wZXxcPirJKpQGDsv/9dWHUXu1YEfq+Ilg+KVYqYiL4W9hjX8ay2QV4
 WyeRkmkDLHJwYbrT6z1xdjOeEmwtyO4R6jk3jirngMk4AOg5XYclkSx3926hYmRrDAapRCBwt+f
 MmyYz1a8UtIrvVzP3drrTu4wkOfYXc6/T7kG2q6G7v97s3UUymI1W7cDZ/EBqHDyWPzjPjGpnZZ
 qpQuUh9MpTdeOJtyHQw==
X-Proofpoint-GUID: tLD23QpX7bEtSRT3U4PduWyRYTAVKqly
X-Proofpoint-ORIG-GUID: tLD23QpX7bEtSRT3U4PduWyRYTAVKqly
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1011 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040035



On 12/1/2026 3:16 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] usb: xhci: xhci_sideband_add_endpoint() rejects existing
>    ep->ring too early
> --
> 
> commit b9ffa7500ce27332d8a4a070f26d4eaeefa92e40
> Author: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> 
> ALSA: usb-audio: qcom: tag sideband endpoints before ring allocation
> 
> This commit moves the xhci_sideband_add_endpoint() calls in
> enable_audio_stream() ahead of snd_usb_endpoint_prepare() so endpoint
> transfer rings are allocated with ep->no_pool_alloc set, and rejects
> adding sideband endpoints that already have a transfer ring allocated.
> 
>> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
>> index d28ff17411661..30c058a5988f2 100644
>> --- a/drivers/usb/host/xhci-sideband.c
>> +++ b/drivers/usb/host/xhci-sideband.c
>> @@ -225,6 +225,8 @@ EXPORT_SYMBOL_GPL(xhci_sideband_notify_ep_ring_free);
>>    * After an endpoint is added the sideband client can get the endpoint transfer
>>    * ring buffer by calling xhci_sideband_endpoint_buffer()
>>    *
>> + * The endpoint must be added before its transfer ring is allocated.
>> + *
>>    * Return: 0 on success, negative error otherwise.
>>    */
>>   int
>> @@ -255,7 +257,7 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
>>   	 * and let this function add the endpoint and allocate the ring buffer
>>   	 * with the smallest common DMA mask
>>   	 */
>> -	if (sb->eps[ep_index] || ep->sideband)
>> +	if (sb->eps[ep_index] || ep->sideband || ep->ring || ep->new_ring)
>>   		return -EBUSY;
> 
> [Severity: Medium]
> Can checking ep->ring here cause enable_audio_stream() to fail with
> -EBUSY when an old transfer ring is still present before
> snd_usb_endpoint_prepare() replaces it?
> 
> For example, when QUIRK_FLAG_IFACE_SKIP_CLOSE is set, closing a stream
> skips switching back to altsetting 0 and leaves ep->ring allocated until
> the next snd_usb_endpoint_prepare() deselects and re-enables the
> altsetting:
> 
> sound/usb/endpoint.c:snd_usb_endpoint_close() {
>      ...
> 	if (!--ep->iface_ref->opened &&
> 		!(chip->quirk_flags & QUIRK_FLAG_IFACE_SKIP_CLOSE))
> 		endpoint_set_interface(chip, ep, false);
>      ...
> }
> 
> Because enable_audio_stream() now calls xhci_sideband_add_endpoint()
> before snd_usb_endpoint_prepare(), starting a second offloaded stream on
> such a device (or on a device whose altsetting 0 defines the endpoint)
> sees the existing ep->ring and fails with -EBUSY, even though
> snd_usb_endpoint_prepare() is about to free and reallocate that ring.
> 

Not fully convinced that is a concern as we're not setting that quirk, and 
never expecting to.  In the end, I think the bigger concern is that if 16k+ 
pages are used, it needs to be ensured that the rings are allocated from 
the dma alloc call instead of the segment pool, which this will prevent.

Thanks
Wesley Cheng

