Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977137;
	b=nQGl7Qmam16ROW2MFuSkVg+mld4rzjk/VQV3iE2ILVr2WLdkbsCarpQO1DEoEGWqgpu9
	 T9qUqzPxOcFAGgPdVgo1OvoAB+FwXmvCs/n8kgMaM/ufAnYZ++fbvuslYfxmoFJY6SyF8
	 CwKKxQpMbqSPRkP6JMVJG9FFS5TiHSW+YKcQk4OwTtibo8VMSzI1//ka7gF37cNd0Zf+/
	 ETSm+krZkoBWjZdD2Sh5TqcH45IMSg8kcOBhDFQjfnyICMX2NX3yHeef7AacEk++5TnYF
	 R4QcsXiJPJ5SiKrGFUfzYKlG1OSPEyTO7sDSpVIrGpVx212yY0r9HUorEwbbLMPLkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=;
	b=wKr6F7p6C9hdd0O9gUudEjdN1V1asIRbjFqNwg2QoYvA9rS1mNJf+yAk+MC+pAoGI8JP
	 pmWQGiFLBGChwq8S/xvJjbSoA9cNrLunjN4evQhIhCKDK8ha/UJ7tvoyM+ftxiU+P0Lls
	 ZCh20OwCFhN0L31+W5lcQyXEOHCCm6g1Lw2QUUlEbanm5pYSoDmxWdP9uhbwxK5N1L0Qy
	 hSS75s1lpL6kUhv5mM8Qj5ym4J+Vk5m4DU0JZeh3PK9hygLsRVOf+KNgCMkrd8Jcwt98F
	 YZ0HZjHeJ0zoAfpfW4PIlXdhJ6Fap1Zmi0QJB4+9NAMTftq3U0Vw1nSqOAuMBpboeQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ScqPV2MF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6vyjkXF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADD5606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADD5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ScqPV2MF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6vyjkXF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JImj3924051
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=; b=ScqPV2MFSPLX/3sS
	DBN63pQlYb9O6Mjlx9hriy2l0SxuCGVj0cTjI8Zm0fbWuAKD9g0mTtIybxulXVFC
	tPGFT4newBa81R8aOlMx5iCnfcvxaffzoVqbCQdazfACioOJ7KHETSJiu4wVGCD4
	MyvFrMKps95hmt3yLN9xUdc+wG6d2fZlHpzZ0EwC11BJb/2Vemv09r+xhB64+CuI
	i4iIkYHQ41ZYjFTgEL4L0pxxXaxfajYAFwI0vWhsov+J3My3qnWe624DDjjC3DJm
	jaOktFEpSWsY9LYKXvCTlSwotl8w7Los7J9fh3pcvDUg1Qlb2P1MW6kEb2L3ZcuR
	5WG2mg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90dst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:18:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so749397a91.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977135; x=1797581935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=;
        b=E6vyjkXFuh1dNSGYjT28JOGmpo/4i9MCEeZppS93gX82vs59qJwX+MvUGsesIGQdId
         zp7+3O2U6nh9rfAHtPE6h7t76ITDhCaxhTZgAHv1cDRB8mbiSe4qsE6BuCj02hx0y8Ck
         HNKwoASNMDZ5MdrdwI1Fiy5QSC/+aiG/m5d6c57O6bhbkLa5KbLjnRADFWGcQytpva9y
         BzMFV3zr4MOsa6oENEq9xWT9LMURlGbpJP5vmOB4hACp/9mavgBhFgNHAvEJw7IZW4Zj
         78vA7Pj6F6FmBZVANg+ni/7Nf69HQMyYAXe8T/0PpItITxA9kWt8ypiiu6XnBOMraGUn
         Ro+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977135; x=1797581935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=;
        b=OihZ4DpxVEiNf/zJUY1Eyk6Df5Mgd6wtaMPhRszd5OULvGQVblGSIPgR6zNOfJAPhe
         9W1oVfzNFCHOEbtRUGN+4zgvkWX6vqf7hn+jBhqx5e7hSGoMguqgVVs/VQr61OeRx/40
         ZX963+s0lrr2Co/RD4YGzTlFAmPxtrh/QHu0E6N+oycpuqzenH7pkGTRSM3yVzvBxX+q
         JJIN7kFRz4C1TnpQeO5i3Yvs62Mzo4CX79mppChDb1dnE2A00vTQFxKEugCy2yeow6Qm
         rjBJGV/ReRcmZrtt24Jr/4flmrkLP3GoA88OD8kbVO4jbm9O5vG1k19ZKRayepqJxc2Y
         X1ZA==
X-Gm-Message-State: AB4q+uEIpYOlEp6mqqtXirO2alWy6wF4MTd8xfUomCyu61g2s/U93fw5
	AQC3dx+CJySCLOZrlgtXz36FVwWko9bqVfmiARQO5XnDnhqd23Wp0eBSrq+LAnyvECbv3AZ8n5u
	H6v+w6ZvrCsaHcMy5Pq0vCYREPp6IfjuYtq896jPHLqXjlhEkqoYNGPGoxEnatm1j96zLkwkBTT
	xhO0I=
X-Gm-Gg: AZFdTZfHz6CavFgmrCOebGkV2KYjqDyddPHzTDVR1U6TPBzWWkJ88F0NzvXbPn+WHvg
	N8W08gECFyxYI4o9lJawK+e1fA2S9TBBk0UxWhOVqzfPHNkfzzoOsms1mYlTF5Qrj46jR840yCD
	nfx/UoTB9+LnOG/vdCFAoqd04/gqOQs3fNBzFsVmpxESkcZEfaW9BvnM9c3mscWoTt8BayI7R25
	pa9iWyDA3BEjOdWZfOMnvpLWnTb2q6zmtZTxG6obDkznBU9g2B2WYQz0Kq0hjESNuC0uwLtZJU9
	0wMVYvPDPlm9z1v4dOqxUWnFjE6+TP5aFd1KwOGsc+z71NemiArB471+8gCXXe54PTNy5KfaC9m
	3Y+yxmcSpmZpV2Z7RGpWWgy+PqjHnQokoT4e0IRuSDDFrgX9UysqSgf/9Gym7WU42ntg4WOvoeA
	0Kbzi4uZt6QPx+4xfZD8KiXCii2zvzEnFjutM981gP/g==
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr1541723a91.20.1796977134544;
        Fri, 11 Dec 2026 00:18:54 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr1541704a91.20.1796977134047;
        Fri, 11 Dec 2026 00:18:54 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee534f47sm1202555b3a.6.2026.12.11.00.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:18:53 -0800 (PST)
Message-ID: <710124ac-0760-4f24-a8a5-caaa3da6172b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:14:31 +0800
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
Subject: Re: [PATCH v20 3/8] qcom-tgu: Add TGU driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-4-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260694@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260694@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfXzvIihGl70aE3
 DfTFLTIWY9GbEbnx3gt+pLmgZvUmn+khl9JBUwrka4xtWBPSED98cRdGSfxMFK5hhDVVcbZVQl6
 3B1j65g8d4LvEGARWwC1saH4h6u+Plg=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bb1ef cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=Fg0RhxNCWBxnfPFcJA8A:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: bwEe_m17MWfyO5tqw6s0jBCBuLf8z559
X-Proofpoint-ORIG-GUID: bwEe_m17MWfyO5tqw6s0jBCBuLf8z559
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfXydpKd8hr1+rv
 +aqPJnYAKLt12u3n8ukKEcdYqHVpKTuNQgEfeQkV4n7Tq+okHJe6Tj4JM6Cn2yKhHSm6j7iktQ4
 eUquOckx7+LZx79Qmlog8Uize5W9MPqd3pPUrr4qZRP6iuVw3SpoOS5rI0jVGW741mVp3orY/Jg
 cOXLL/quh8qCrauwDeiqmgj6PoHES+0VDh3IXC0YxAM0N+jo3YZ7ffbOvPDwBoLaT3v38iDEV+k
 GYo3cAx31ElKQtXjInfLN0B15CyIp747pPr1YM4Puq5+7Fs2BhndukO4i7oWEid5CjFVgiVsviG
 eybHy3Q6WmCvoqHt5BawqpXMu5MoZwXw95RwDYQcosAtpy9aKeGWNKI0Wmz7xE1agL1DBgbkuOj
 75NoQawhDH1Luc0cuEm+cGQI8ylfKChMNQ9IrTxoDtGnZSqajMY1ahch069VSyNlHO5ojv1wM0a
 PjeDVLYdGyGfO6WzPtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] qcom-tgu: missing pm_runtime_get_noresume() in tgu_remove()
> - [Low] MAINTAINERS: QUALCOMM HARDWARE TRACING DRIVER entry out of
>    alphabetical order
> --
>
> commit 4c3ce9bdeffe92df0aa3c0483ea59554ec0af30e
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add TGU driver
>
> This commit adds the Qualcomm Trigger Generation Unit (TGU) AMBA driver
> with basic probe, remove, and sysfs enable/disable support.
>
> [ ... ]
>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 3ee846e37066d..b815cc39a11a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -23174,6 +23174,17 @@ S:	Maintained
>>   F:	Documentation/tee/qtee.rst
>>   F:	drivers/tee/qcomtee/
>>   
>> +QUALCOMM HARDWARE TRACING DRIVER
>> +M:	Songwei Chai <songwei.chai@oss.qualcomm.com>
>> +M:	Jie Gan <jie.gan@oss.qualcomm.com>
>> +M:	Suzuki K Poulose <suzuki.poulose@arm.com>
>> +L:	linux-arm-msm@vger.kernel.org
>> +S:	Maintained
>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/coresight/linux.git
>> +F:	Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +F:	Documentation/devicetree/bindings/arm/qcom,tgu.yaml
>> +F:	drivers/hwtracing/qcom/
>> +
>>   QUALCOMM TRUST ZONE MEMORY ALLOCATOR
> [Severity: Low]
> Should this entry be kept in alphabetical order in MAINTAINERS, between
> "QUALCOMM HAMOA EMBEDDED CONTROLLER DRIVER" and "QUALCOMM HEXAGON
> ARCHITECTURE"?
Ack, will update.
>
> [ ... ]
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> new file mode 100644
>> index 0000000000000..faa2658cdedbf
>> --- /dev/null
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> +	pm_runtime_put(&adev->dev);
>> +
>> +	return 0;
>> +}
>> +
>> +static void tgu_remove(struct amba_device *adev)
>> +{
>> +	struct device *dev = &adev->dev;
>> +	struct tgu_drvdata *drvdata = dev_get_drvdata(dev);
>> +
>> +	sysfs_remove_groups(&dev->kobj, tgu_attr_groups);
>> +
>> +	/*
>> +	 * If the device is still enabled through sysfs, disable the hardware
>> +	 * and drop the PM runtime reference taken in tgu_enable_store() so the
>> +	 * usage counter stays balanced. Use the synchronous put: the driver core
>> +	 * disables runtime PM right after ->remove() returns, and the barrier in
>> +	 * pm_runtime_disable() would cancel a still-queued async idle/suspend,
>> +	 * leaving the runtime-PM state inconsistent.
>> +	 */
>> +	scoped_guard(mutex, &drvdata->lock) {
>> +		if (drvdata->enabled) {
>> +			tgu_disable(drvdata);
>> +			pm_runtime_put_sync(dev);
>> +		}
>> +	}
>> +}
> [Severity: Medium]
> Should tgu_remove() call pm_runtime_get_noresume(dev) to balance the
> pm_runtime_put(&adev->dev) in tgu_probe()?
>
> amba_probe() acquires a runtime PM reference via pm_runtime_get_noresume()
> before calling the driver's probe, and amba_remove() drops that reference
> after ->remove() returns:
>
> drivers/amba/bus.c:amba_remove() {
> 	...
> 	pm_runtime_get_sync(dev);
> 	if (drv->remove)
> 		drv->remove(pcdev);
> 	pm_runtime_put_noidle(dev);
>
> 	/* Undo the runtime PM settings in amba_probe() */
> 	pm_runtime_disable(dev);
> 	pm_runtime_set_suspended(dev);
> 	pm_runtime_put_noidle(dev);
> 	...
> }
>
> Without a matching pm_runtime_get_noresume() in tgu_remove(), a
> probe/remove cycle leaves a net -1 usage_count imbalance.  If userspace
> writes "on" to power/control (pm_runtime_forbid()), unloading tgu steals
> that reference, leaving usage_count at 0 while runtime_auto is false.
>
> Writing "auto" to power/control then triggers a "Runtime PM usage count
> underflow!" warning in rpm_drop_usage_count(), and reloading the module
> allows runtime-suspend despite power/control reporting "on".
Ack, will update.
