Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309154;
	b=xaa29R+PDFpGfhZPV5h+fIBpniYi4jXIfypu6W7y/IicL6aNHR46GfEEXIwlKksp7V2E
	 Q1CGnhSVcDx60PSYGPTVQ8qi8w78ZO+4Z1GyUe5bQV+BjY68+o7d0DAvtvquUqpI8Z7h/
	 29WgeHvBiFDBl8KKiU/jM+VkLLtXd7jJe5Ai1AEENH+NJM2XOFezoZtEs3d+4aCE4/NZh
	 mEvlpp+fxm62DABSetpvARkOG9xngKgX1G+kcKFAY77VvdpepkNkLcOZtrHX780ybamo2
	 uv4XA+o5nWiJDJd8wSCb4J9Vp4JkMPA1zfFbGjzF7ibCRg+98HRSi3feyXTdB6kqzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=;
	b=kfPEAtg7BSuVF5b5BbVp1C18/zCndFkxje/0sMMih5sjZzvfMtBrSnxb4PJ7t3miUg7x
	 8rv9pzllXnYMU48XGcu5V9bi4LCWc1WxcVmuzK5JNzpVZKWw9rrHLqY1JlYhWGf18nbzY
	 YjI50Xn0gCfOHqXDaxBooMUHtz0OJim734eAfe2vZf5kLIH4apLIA61MVeLsPlHpLTg6G
	 a9JcaVO+JZr3QBYb2kak5xkVDOkL3gAMgx7uF7TDvWGFOq/Aa4AIQ2+5g9re7yKhw8Nt3
	 vHmyG5T8o4Rm/3R1axJ23/I15HLaA4sHNb1WZj71iSMTfY2lIjaeS/CuNqRo6wsvBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjRApCzW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OyZ/lPgq";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204B3606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjRApCzW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyZ/lPgq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G6pZ4125709
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=; b=NjRApCzWwIEqoT+n
	p/4dOcvziSM2I4W9vRrmkm9x7CLV0MDzlMoFzFk4ngxqXFHGloZISWvYQ3C8budH
	qBUsv6u5F2wToNDc+kzZB2aZd+c6OiSdLct8lN8v/yDnio+YPblbLTczi7VnQegw
	9lceaIg7Petsx08kq5yoVWCieLFiOYS/QPoHK/kPoPq4JqezNmz2B06oXxSV6utY
	Zkj0daYapChUGXvXmceerdYA18B5I0g4gOSnmHtdnnu0I0ADZr2+h0zKELe4PryD
	6ZFcT+BWMv4dm72GMso9S1yH6oDbHRJgRbCzBJKVU7vPS46x9OoRNkxL+c1+IiDW
	+4QCqA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf0rrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:32:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f495a7a0f7so3715365ad.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 20:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797309152; x=1797913952; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=;
        b=OyZ/lPgqIqm8y2fgOrshaCmOUXAwEHBlp6U3pzupu/bcXlSnAhZkoSFszSudq0famB
         RR1sGwzR7cDaaH80Qj8fRg/3H1DkEWmin0FLwcsntl0tWkmR81hvLng7SWUu/DndHsWZ
         VwyL+3oGx3u2KSiJVEK/6JU4YwdDkbIg+NCSLI3Xhm8P9apHVKr5fhCyv04eGJXCbJWj
         kkbRfrtvRYyY6FsMVUBTohdTsPGRfGeERAO80uI+qxGazPZx3HJuuB+VOZgAwq87Jq1B
         sZB5/id71HG7bkYp3Nthwu2W6pI/CdNLud6NWFpqS0BbRuDSfSaHifyzUpIP1T23fLWR
         Enrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309152; x=1797913952;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=;
        b=iHTTfXRQkOYAfmBFamFqcnu062RlkYfT9u4eZNO5w1BBEkDiA2xucBcsuxZbcPj7h4
         IsPsrwHqJY7zSQC3rY+w3FYSES3fj/4IfWileTMjzr9oz7yhKgZhzRQSXBaV6pE/D6RG
         JiZJrPgUtX3+2X8whqmrnE5CS/N6oc1HuSnrp+uHTl9jAtdb970ZBEYb4KOtnZ2NLnKE
         I8lfqx4MyyWPu6FUNwycjXTaRqe9do5zDuWi7LqKa3NNxZSVsJ1Uo1BYnLgxu1+hMmQ1
         ewSI6DJVS974TS8Hvw7WPcfGy403hjcTHyEONaYl2/a6ULSq71qpX+Diu2PCleeunAdR
         G5BQ==
X-Gm-Message-State: APuU4Z9Ue/Gtx78HK469B41dvu2ZUVHlFEesG/QATyNxq6yH3Dc1w5cV
	alPQeVv1tXFqUbJLIpbQS2+oaFFqC0uvqQ0KlRZMoLr9trOiuSPl7C380nDhrZJrVCc8iI+mkTS
	dkfAWZPn1Xn8cucF0lE7WL7eXxb/ErTasPkZ7Hwx/DNhSeT1Jbun1ty582qcxh1754uqbJGjkTX
	G/dno=
X-Gm-Gg: AZFdTZeWG/At3Hti0HJsQ25PlvNnmD+74V9qaqSjPP+DfJWRFMQV2SoWm4iZlNry7/r
	crIOn3TfpUithIYLJhc7v+oifU0yltS1kXrvnNI0LMDLcd+L0VkWST0Y6O5UXbOIF2aEi3H2jQ8
	620LA35QornQsqWCArLCwT8A6417ajtQLYXQh8OUhsOcovtyrdvLDJrDqDE29RlGFHtDSfk2EXw
	v0dY/kPtVFojK22GT0UIx2/3+4dQsBjr+oA28A3Cv3ct6CFNXI0FgD0DHJfK/PFQrSlJ8HD39Ua
	7bkDhNLxR/kLIGzk34V5oz5mMOZnUGZVbQ/i3biwvKerNd+mnbO6RVuExJADlrN/3g8inC+rEN1
	nHJMkWi8JZDd5Mw3Eg14+JY8SHFFYzuUlnK4tBPmZzwV+z08KtKcLb4W0rrGMd84XNYRCEzcpom
	g=
X-Received: by 2002:a17:903:26c5:b0:2f0:7f99:e46b with SMTP id d9443c01a7336-2f4a93e0380mr66090595ad.47.1797309152447;
        Mon, 14 Dec 2026 20:32:32 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2f0:7f99:e46b with SMTP id d9443c01a7336-2f4a93e0380mr66090375ad.47.1797309151921;
        Mon, 14 Dec 2026 20:32:31 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a99sm4756445ad.60.2026.12.14.20.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:32:31 -0800 (PST)
Date: Tue, 15 Dec 2026 10:02:27 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
Message-ID: <ayDC26cqsLuvOaVb@hu-raryan-hyd.qualcomm.com>
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <sashiko-outbox-189462@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-189462@kernel.org>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20c2e1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=je25A29KG8k0jPZxrgsA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: Pay0om7TmpzMxeVXtjYr-8YrNIg8TZzK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfX23x+HwLSMVh2
 jpeQNXXXPwFQ4+XH8USi0mYshe66lpatVkNrWHNnhl5PzjG+63qRpKtqbEfC4AF65PsYI8w4xZk
 9siPs1G5LkUnZi23guEY1RshHOxnf6x7zzUBpaQMKVNXm4gzH+aiGMk6te8AS2UKoc5H/p7a4r6
 pIyKTbcj/gL830wzDb5DqZDoutNsrB0JzCwf7ZYetADeimyNoCz6aWitafYtxD5F4lZK+LFzqES
 EdyMbRX0PqhDYQhMtPrizfwR+Dt1Omza1n4mAJ9EKmizC5heESTEhjXrfQDEywXmnM1o0j1yJcf
 /YYRGjpqNKmfNJG9UZPWaD2oCtWGWNFQAFGky7atS8CettqqtqbIHjpIHDGdDvZUd0BkR2ODfTp
 o82D92PjNJxCpJUMLW3CE5IylK25KX3pn7H2MCBO+7neqDhQL3NJEeb17+r4eFtYezV4Ym5DlPK
 qJ7mR9xCxuvbRQvBifw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfX0P89a/1wvkql
 zWNTxzxxW118Oc8hAh5Wul5ZIqzrweInHMi8gV9QeHWVLXyl7UGTFc49JiUQGPW4jVzA/+UnOeR
 bGIyCaWHwDxEV0bJ49BPN0qSoTgvVxk=
X-Proofpoint-ORIG-GUID: Pay0om7TmpzMxeVXtjYr-8YrNIg8TZzK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150017

On Thu, Oct 29, 2026 at 02:02:18PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] arm64: dts: qcom: missing polling-delay on qrb2210-rb1 ADC thermal zones
> --
> 
> commit 38fb45777755ec6c570eb782acfb19540ef209d8
> Author: Raj Aryan <raj.aryan@oss.qualcomm.com>
> 
> arm64: dts: qcom: Add PMIC thermal support for Agatti QRB2210-RB1 platform
> 
> This commit adds PM4125 ADC channels, generic-adc-thermal bridge nodes, and
> thermal zones for the msm, quiet, and xo thermistors on the Agatti
> QRB2210-RB1 platform.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts b/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts
> > index bf6fb12ad9906..17bc2b984c75f 100644
> > --- a/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts
> > +++ b/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts
> 
> [ ... ]
> 
> > @@ -33,6 +34,68 @@ clk40m: can-clk {
> >  		};
> >  	};
> >  
> > +	msm_therm_bridge: msm-therm-bridge {
> > +		compatible = "generic-adc-thermal";
> > +		io-channels = <&pm4125_adc ADC5_AMUX_THM3_100K_PU>;
> > +		io-channel-names = "sensor-channel";
> > +		#thermal-sensor-cells = <0>;
> > +	};
> > +
> > +	quiet_therm_bridge: quiet-therm-bridge {
> > +		compatible = "generic-adc-thermal";
> > +		io-channels = <&pm4125_adc ADC5_AMUX_THM2_100K_PU>;
> > +		io-channel-names = "sensor-channel";
> > +		#thermal-sensor-cells = <0>;
> > +	};
> > +
> > +	xo_therm_bridge: xo-therm-bridge {
> > +		compatible = "generic-adc-thermal";
> > +		io-channels = <&pm4125_adc ADC5_XO_THERM_100K_PU>;
> > +		io-channel-names = "sensor-channel";
> > +		#thermal-sensor-cells = <0>;
> > +	};
> > +
> > +	thermal-zones {
> > +		msm-thermal {
> > +			polling-delay-passive = <2000>;
> > +			thermal-sensors = <&msm_therm_bridge>;
> > +
> > +			trips {
> > +				active-config0 {
> > +					temperature = <80000>;
> > +					hysteresis = <2000>;
> > +					type = "hot";
> > +				};
> > +			};
> > +		};
> > +
> > +		quiet-thermal {
> > +			polling-delay-passive = <2000>;
> > +			thermal-sensors = <&quiet_therm_bridge>;
> > +
> > +			trips {
> > +				active-config0 {
> > +					temperature = <80000>;
> > +					hysteresis = <2000>;
> > +					type = "hot";
> > +				};
> > +			};
> > +		};
> > +
> > +		xo-thermal {
> > +			polling-delay-passive = <2000>;
> > +			thermal-sensors = <&xo_therm_bridge>;
> > +
> > +			trips {
> > +				active-config0 {
> > +					temperature = <80000>;
> > +					hysteresis = <2000>;
> > +					type = "hot";
> > +				};
> > +			};
> > +		};
> > +	};
> 
> [Severity: High]
> Will the msm-thermal, quiet-thermal, and xo-thermal zones ever be polled at
> runtime without a polling-delay property?
> 
> Each zone is bound to a generic-adc-thermal bridge node, and gadc_thermal_ops
> in drivers/thermal/thermal-generic-adc.c only provides .get_temp without
> .set_trips or interrupt-driven trip support:
> 
> drivers/thermal/thermal-generic-adc.c:
> static const struct thermal_zone_device_ops gadc_thermal_ops = {
> 	.get_temp = gadc_thermal_get_temp,
> };
> 
> When thermal_of_zone_register() calls thermal_of_monitor_init() in
> drivers/thermal/thermal_of.c, omitting polling-delay sets *delay to 0
> (leaving tz->polling_delay_jiffies = 0):
> 
> drivers/thermal/thermal_of.c:thermal_of_monitor_init() {
> 	...
> 	ret = of_property_read_u32(np, "polling-delay", delay);
> 	if (ret == -EINVAL) {
> 		*delay = 0;
> 	}
> 	...
> }
> 
> In monitor_thermal_zone() in drivers/thermal/thermal_core.c, periodic polling
> is only scheduled if tz->passive > 0 or tz->polling_delay_jiffies is
> non-zero:
> 
> drivers/thermal/thermal_core.c:monitor_thermal_zone() {
> 	if (tz->passive > 0 && tz->passive_delay_jiffies)
> 		thermal_zone_device_set_polling(tz, tz->passive_delay_jiffies);
> 	else if (tz->polling_delay_jiffies)
> 		thermal_zone_device_set_polling(tz, tz->polling_delay_jiffies);
> }
> 
> Because these three thermal zones only define trips with type = "hot" and no
> passive trips, tz->passive remains 0 and polling-delay-passive is never
> activated. As a result, after the initial registration check, tz->poll_queue
> is never queued and the active-config0 hot trips at 80000 mC cannot be
> detected.
> 
> Should these thermal zones define polling-delay (or set polling-delay-passive
> to <0> and use polling-delay = <2000>) so the ADC channels are periodically
> sampled?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com?part=1

When we enable the cooling-map for this zone, we will add polling-delay 
as well.

Thanks & Regards
Raj Aryan
