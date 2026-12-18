Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.88.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609542;
	b=lzf+L/BjCtUdvTIaQ7KBnez7qGRhDG9HnK0Afh/NrN78p33XhM8m9KFDAFMEo3iniLtT
	 wTI1Q5Ou56IyrtggBN3uPDEpgHBUfJvUh3xfy5V+bqbK+6pM8g9dFJ0L+JDyobFQjExGp
	 lHM3WM2TjFNr5mTJ5fupT1wmGScBx2gh2h/YDDuS8Z19OyY2arg3stIDOMKA35onD45je
	 FqXGDuSUNZtEq0ygtmS4lEiwhiU3/Bnp9kWu9hV1A7JyK6wH+QuIF2PE2wB8KaFBXONfZ
	 WVuRZ0QJE/8Sz5wiX7esbe5InftJiWEDIQbXQO/XNPn8VYAkC7TzIbp8iP+sb4Nyrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609542;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=JE/vaFwFtAzuKk3/uQibI7vxcd9HW+k7tAVrTaNJZkM=;
	b=FHI9PlwfdEzym25KPOnbkElhhAuIkxolRwWutWqVQYN3D+qmC8cIl+sDZK3GdM+brP6B
	 B9Noec2NBIkgMVzx0/oY/AUNWm6mmJfztNd4kzIyawzxS9a2VN4eN9OyeYhoRXda83gy2
	 0pGVLPnn3RJBefma4CEHeQKwY1U0mgH1OAnQklasNsYZQTI1ERIgpZBYnxMZyr6RNXdUa
	 JCNZnIBlzUz0+RR1YwzyL+TMRDQEyYrXMT2MDkj5koDkW+T0g8qUvg695hhT53/wyxcwp
	 TXtIO2TdphdLM5KeIw//0DD5P5SqCgTJ0Q7KS0t8wKVRSNY1DHgiXWvSP4/fko0cRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=B4LS6Yhs;
	arc=none smtp.remote-ip=34.2.88.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe9-0017.asd.mail.yahoo.com [34.2.88.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BB1606A688
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 15:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BB1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=B4LS6Yhs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797609539; bh=JE/vaFwFtAzuKk3/uQibI7vxcd9HW+k7tAVrTaNJZkM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=B4LS6Yhsh4w40hQ1XaVf6diIdcsaOfKw5f/upnD34hRujc3yGPmb/MC0G8u2cXYKc4FU7b67LH4
 zY5jTk93/eFfqN6I+EJhvAalqfLoEBRmeYhAsamtHcP1ripxGC1dLo2o413E0CvK7PQ1L5/ehp6oJ
 jIeFPK5sQ38Bqush5LZH4198CTzw/esYfhf2diwEpIqvVDGldaw4584ZCL9HUsXAHm6/223lD4sF7
 mniC+GFds+XNqt9LPuUYGpfuENFxdiRtyBOjs2aHZE7MyEFm7EzVzJAjkB6Zf9QP58pRXPvrhRfez
 KRBqmer2sdRrs6HwXAmZBA8PZ5ho1bo/D9fQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797609539; bh=AZGonhPWqmipSbK6WtrQQf4M5QQfQxF73NVdcDMmkYt=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=cWe96WEu6hg+KSB7ocZP/wTN24g
 4Um8Pdvs3ISbhgXM8DWXfX61aPxM51RogUxcA+TB1W3n2d0GLq1GSeyiZjCvcKI70UlepBr35Hd6o
 EYbnynZho3mYFkgu1jMqtqqrO0RYvrp1RnwXCXecmQ5v9q7h76vp18K9z7T0yJR/hzMZeVMFxk9OG
 9WwTTNWwvao+15VPjKECDDFCoKCD1EhOxB0WR0MdZ5aOvDZzEXvl6uTsIJGaozaukJOf45wDOPs7H
 h0zvycRuBN3oDJy5GSjiWdTVj+Fj3POuQsnYpO587qs9y7osbQpppkh9pAY1t385PalLPcLfWC8j0
 gkAB9Ng==
X-YMail-OSG: nB_TZacVM1nK_JDV6AZKQTdieAOgWSi4Vy0Upf5IjQGcn.GEDymikDsKKEmfUST
 vAGsviVTRF.KwE4bror1vUPMxbv5JfHtQhodqPe2GXCETbv8Bdal3aiKjqJJuONeRq9qUrrmr_6z
 eHtDjnxZWvq5wk1r8Ia8skXtUxq5AYOXQhg0KMpgEIkhQTOleISmrgpZ_upoIcowA9gCp_dyn6q8
 7_BzvdpQlTap39U6ecvwEPuWZpcevfNu8UlAvomz3KAr2LLiGfUVcxdRABgCnNHnyp5xaaWQBeaU
 xiw1CdFa797QuParTLH65tPjBGUD1GZbxPwaM8NPDT__zFFMWgq4fzGSryZAi.8zJOub6Dexe95L
 K.L2DAAdom2k6bbLPkpTt7qc7iLyKutmLWqaBHdlc0xW3cvrrWFp4I7p2LiqHorrmntqC.qf67s8
 X9_J0KiG5MgMhe8xrWcsP8M6uX2ky0VtqbAgHNiYH_Z6jYYxyIWvfXmrisVX0BJILbnAMCHX1NB4
 hVB_sAqAYgGGtoPW0w8EogAu68W85OCz4sp8StRcSXq3dJRsNHQ_UpKI16FvBsu4j2x3O_RtxZVJ
 4q.Zg5za_ddbvE6xLYqm72Yfl38llIcHU9gOtcojnZD2dE2pmsQcwDsdG8MhQw8gVfBnKjZpn21Y
 6hYvG4FvdFw9CCRU.d78rPvVGPM8L8D_CrkBpT80acQ2tam5RaQX8AUsU87FNr8bEvquZ6qqYar6
 994_msyAG17_4iSTxK0x_5Y0K5SjBzB590_PEzhjdI74esGT9pJnfONAQiVqpppn2ZhNTmbaqWwa
 Sn.ntnYDyZLBIeVyFLccV7d.dkpX4d00oN3qTU7qd9KSP2eBdtVl8xkcJruDYvbN1vBYN92OvDFq
 t2vbtecLEzbEwB8E6UZwczfDPurrSov63wNGIa7ZgXh0paqP_dNw_K5eGPNwQxPXDobf6u19.6ei
 UJ727w4_IlMCDLECJpWQhQGersWhF1JMX8iskMvMm1uPTBCrfC_cW52H_htwwC.xau0dnMDeY6.S
 6IUeBji0zYiRp9vabuWRUKj88vVuWqH4hxB7i_Mr_WEFTouc6fdUDjyECQhzJ_YpWkP1g0YcFdsr
 DCvjdmxZx3tKiM_fG9COsMQxxWOv4Xc_MXXFwLrw6l4Z22WFQwU_DoLqoC0kD4mpw6gySFGqBSKM
 Kp4wVPWSnDim.P8mtcLFUYIKYY_rX7YDii7aEEMUFlOODd2IuAX54jGTOASQmkSWiGzkZiosywNa
 7uL6SCae3Vm8RbRZwDS_5ucAVRJ8220tDJsM.Idg8x_DbH.n.nSR2Z_syOlV7OyFM62M_sD6Ij_j
 ffGsxwkqayrpSF7qKEn_gGA0WnZp7a58nHhdpRoeYAGdhWa8q_atdD7JJBuw2_w6YNTEVQ2MPYoi
 n5eA4mBVf20MapvWoxxB_pGGVzTzInCLruQIQqJSGFshuK3ETT00HAWfmnmRSXADihRQdjcS3pMZ
 oglDprIsIvOrkaSewf0UNOqguo9yUCITCPMoyB73jX5eKHll.P_vVyrg4ZYNB.FfWd31uFagSV9O
 sGBQbc3ZEcu68cKZu_xwRyXRZFuHoYFaFrZInBcClRsEWL86d781lNGbV.f_rs7B2.QLxvBljApK
 .aK6EMi1U5jObcykHYBZBW9boFqieMhyhb85c8IkP69yXMaE612ZtXRJgj8ITbWHhaOT_TTjDFe1
 HmrX78c9LWWHNGLVlfmoWfATmDuaBQwo2s7m2QbjSQqxLKgFGFFxCqWzJwxCHs.8TiK2.k6KUsHx
 e.CRYqM_XWRHGkNKryMNgcgOlA4IikpEcj0WfbC6wXu1K8mnLRoq0ubc60lWJO3EDXSu5CYjH3bF
 icfxXbYneG7L3y0_bbM1QUpgUwXLWgTZiFFd2KRe9du3gkxc6Ta.E_0B14FXkknDxZB.RwGM47Fv
 Xq0ZRwYbm9r8nE4Np5L8X57Xqd9tEOOd0_juIjZ.nh4fzZkHLeHdE2BDx7FSIlxjvzHIf3I.t3MW
 ry2vop6Q9X2GPXD6CkFrhfVYI3HrhPzGAlN0EHe4-
X-Sonic-MF: <serdeliuk@yahoo.com>
X-Sonic-ID: daf0da70-ff69-4319-bfc8-a52bb285cf6d
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe9-prod-sonicconsumer-svc-105 with HTTP; Fri, 18 Dec 2026 15:58:59 +0000
Received: from dip95.lsn.bf1.yahoo.com ([67.195.177.104])
          by hello (SMTP) with SMTP ID f7b03415167cdf294c7a4b12cdec9e8b;
          Fri, 18 Dec 2026 15:58:57 +0000 (UTC)
Message-ID: <cd176b6f-8976-4d4e-8105-3206fe1a2fea@yahoo.com>
Date: Fri, 18 Dec 2026 16:59:57 +0100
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
Subject: Re: [PATCH] misc: fastrpc: Do not let userspace request a privileged
 process
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thierry Escande <thierry.escande@linaro.org>, linux-arm-msm@vger.kernel.org
References: <20261218-b4-fastrpc-privileged-v1-1-6e57a7b9b221@yahoo.com>
 <sashiko-outbox-277541@kernel.org>
Content-Language: en-US
From: Alexandru Serdeliuc <serdeliuk@yahoo.com>
In-Reply-To: <sashiko-outbox-277541@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.core.serving.mcws.prd.acl:role.token.mcws.jsmtp.yahoo

Hi,

Thanks for the review.

The patch does not change SYSTEM_PROCESS or the other bits. They were
forwarded unchecked before and still are. An allowlist based on the
uapi header would break Qualcomm's fastrpc library, which sets many
bits above 6 on purpose (PD dump, perf counters, tracing, heap debug
options). It also sets SYSTEM_PROCESS itself in its system build.
Checking those bits is a separate policy question.

FASTRPC_MODE_PRIVILEGED is the only bit the library leaves to the
kernel ("will be populated in kernel"), so it is the only bit this
patch clears. With the current kernel any user can get a privileged
process by starting a program with FASTRPC_PROCESS_ATTRS=64 in the
environment, which the library passes on as it is.

Alexandru Marc Serdeliuc


On 12/18/26 13:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] misc: fastrpc: init.attrs filter leaves SYSTEM_PROCESS and
>    upper bits unchecked
> --
> 
> commit 7019788c9b1d3df0ee50dccb9121fef5580e1cca
> Author: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
> 
> misc: fastrpc: Do not let userspace request a privileged process
> 
> This commit clears FASTRPC_MODE_PRIVILEGED from init.attrs in
> fastrpc_init_create_process() so userspace cannot request a privileged
> process on the DSP.
> 
> Link: https://lore.kernel.org/all/ee38ceff-cd30-4e9a-aa22-79fd5e5463cb@oss.qualcomm.com/
> 
>> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
>> index ca5af64f39315..c8e942974459d 100644
>> --- a/drivers/misc/fastrpc.c
>> +++ b/drivers/misc/fastrpc.c
>> @@ -1692,6 +1692,12 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
>>   		goto err;
>>   	}
>>   
>> +	/*
>> +	 * FASTRPC_MODE_PRIVILEGED must be set by the kernel, not by the
>> +	 * caller. The driver has no policy to grant it, so always clear it.
>> +	 */
>> +	init.attrs &= ~FASTRPC_MODE_PRIVILEGED;
>> +
>>   	if (init.attrs & FASTRPC_MODE_UNSIGNED_MODULE)
>>   		unsigned_module = true;
> 
> [Severity: Medium]
> Does clearing only FASTRPC_MODE_PRIVILEGED still leave
> FASTRPC_MODE_SYSTEM_PROCESS and undefined upper bits exposed to
> unprivileged callers?
> 
> enum fastrpc_proc_attr in include/uapi/misc/fastrpc.h defines
> FASTRPC_MODE_SYSTEM_PROCESS (bit 5) alongside FASTRPC_MODE_PRIVILEGED
> (bit 6), and bits 7..31 of init.attrs are undefined.
> 
> Any unprivileged user who can open a non-secure FastRPC device node can
> pass those bits to FASTRPC_IOCTL_INIT_CREATE, and
> fastrpc_init_create_process() forwards init.attrs verbatim in inbuf.attrs
> to the DSP via FASTRPC_RMID_INIT_CREATE_ATTR.
> 
> Should this mask init.attrs against an explicit allowlist of flags that
> userspace is permitted to set, instead of clearing a single bit?
> 

