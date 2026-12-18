Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577742;
	b=O6joknZTrXMHc+mUiTDJa+2g/JYHGFqwbJbBMGqrs0NvzL60ylhNFfUuCh9bgvNZBlHi
	 fcV4XzD1VPbu4luTNbQCYNEYR5oET00ffXgn3zPz1cq/D42T097vYKP/MKN430v2IHz00
	 lP9UeRdQUYk5WwqZ8S2rR3FOTb9lPPpnV0XbAp7QFGOBDdB9/lMDlq2WPkv1nrVxJG5Fw
	 U1abgX0zyX29O2RamFmWX4I/jdjWnWuytFNssGYVTOaz1+oH+cHjqaAi4nsaGIV1X3Fb5
	 2trV+kSAWWhPCrxpAyDyp8yCQ2fDrZZJkRDSWAlzzKX2kngKARxvQRP7IvvWxejW6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
	b=3FrACORe4dKtCrYlyL51r5QfyZoX66P6txc3pKwmTm8UooLk11+/pcjr6aoaH12+Jdgh
	 zbIcWZfAmodUQIWVgD8mScmR8yOK/r1EoAL2U2mEy3nfmBp1AHiOvCZLX2iBZTBHgCAgj
	 ooZhWXbs/vHukyjMCFkvVY+V6UPkl7DU+YMdTTDfSFqzdqNT6ZHFyii7EK6SK9LiarcfK
	 tqjTd48I3YGKKIN4/nSlBDqA4DQELEIghnNEGCdKErbB0QzvNw3nUnxUpDO6TokCidIA2
	 0kerDfug/iuMP99iQuNblJvPYHmbK8KEfnYVYG/a40TtwM86k0gLUFj50dnqCSZyG3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bf0eIPIL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATAA4cc9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166F1606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bf0eIPIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATAA4cc9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bFqO1305349
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:09:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=; b=bf0eIPIL5VX1YdX5
	vzR/ieHTIICLid80d8fH0YbMRFW5obbN7+VGKaeOi4nb4qJI690A9PWAyX9vxv0B
	+LErz2lw9Phsvhtb24TwpBaKhhcxo8jWAKUBEvIzCcRLvh1a6P5l/oMb7mb1RHLr
	ks0a7r9n/r+SO0RY8sR869qRquJGAHyde/yWBDMgdRN0NJcXK3liJnqsicJLhK5H
	dk7oQaF96FdAGf+cP/Y8NzV88c/38nlvcTjN6mX59KthBOEWZkmn71RURJ8DOtx0
	URQxE9sjpPjvgRWOCyIXNNsgs5e7zsx69RP1Dlv1qZi+KKijdvR+jxh8naFwNGlo
	/J7hbg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1bbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:09:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1296685a12.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 23:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577740; x=1798182540; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
        b=ATAA4cc9VCEtHsvi2YRj2bejt23OF7u8DIYqOqBuoAKB7SKJC8ZGHHWlI2a06YKg6l
         JgJ1/JwMdjxZTcwvFkW9oTLR0WhjWY/utJyByw2GJQwb+98EEDBHVbDfyVGshBn/dzp9
         sF9CGXSL3Xe2pTs/0mHC6r8dktnrlxTk8Q8CedDIptbtoBowYdsnWi38Nr+fIkEiIrAm
         f2VOAOIlqog2eRcbKHDJLBA5qmkFw+h7p2YVWoXtZ4p8gFRCkUvkDARq3PjUg3sVbz9g
         JpE0Ov3IJGgsi64IvcaR7jclv46mH5FDRmJu/xThcX0SLphPmGprXay2v8dz73gzGrUu
         6Y6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577740; x=1798182540;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
        b=Qpq3cEfK0YCB0+vrgE3wHc5GuMEQ7Jr5caQlaxqBPnEeLcXVPPGc9vwb9KEOOrc+rO
         lF1ACEVpZa8a2EgxKgSTooqmi5UVe8997M00n5yfwd0aeIi31d72kgg6NdXlptpZ6mca
         UDvZ/N1G3vPF8pmKq1bpttMIg9L4q9Y7wuh1g5e1WCid84BrO1ydVbeeFMVARaAkFweU
         gvUEoI/R8JuZrx8RZIIRkRvCgP07uDY6/Stkn4ACzNJKarSPmsv0gf7I6WtHZNL3XrzA
         iNZ/YNTJC15HB1EA70a0QxArRPLhopEWqKUykgX0y6j0ORXbpfyEaBjJ8yLET+1mRTvL
         vNHw==
X-Gm-Message-State: AB4q+uGX2KMltikDKF8ZiXjwQ6OjYHAkqMsiNVVL8j4ccl4P3zq9q65T
	Whj2KoLX61Gb16lPFUjP1NKHI/lxcKJ++or2K8J5TyKoBrzjdqDJJWdQvqCBLum5QGI9yfKmo/a
	6lIDXIe/1n1XK2M9Cil/y4f0Z2dgTmaCdXGn2kifOX8iuiNDle9sLvEc+/h19bXRygvvUpQn1SV
	WQz8Q=
X-Gm-Gg: AZFdTZeML/mmx9ILVOTCnHIop3zAlt4CKitDGu4fitEKWXvXHaz1Sev20OBKnoOTyxq
	Hovf0Kv5xm7CifhNEfDd6yglFxb4ndnvjUEA/7vCbyZJ5mC6YhFHyyYhNQcIKAbMNtewVw4HUNv
	51YZJtcgDiBfYD5iJXfWctNAjR24hKHCA2WvMydONLaA7KgIjqMMU6u2YYDMrrlAaeK+4fn259U
	AerCyZqgtBoD2iHkatUPk+SqqoYow00/K6SAgeQwAYlj/sy+FaiP5y/STyUvtpXzU82VjCDI+Dw
	UzJ+jkHUkIVoCEuYoWUvXq6Mh+RBlZEEp+qKOYGLJ6liQJ73w7td/bN/8CX/MN2lAdKK+Q++PVG
	FucaO2PiyrADBggo9WqWBJ1Ssp4s25+XM9SuMa6Dvg/JApXjKmoBTYwR2z6jRfIZKk1HxPM55Hn
	kpcHNHM/1O
X-Received: by 2002:a17:90b:280b:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b990f1f37amr1071436a91.29.1797577740360;
        Thu, 17 Dec 2026 23:09:00 -0800 (PST)
X-Received: by 2002:a17:90b:280b:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b990f1f37amr1071415a91.29.1797577739818;
        Thu, 17 Dec 2026 23:08:59 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db5590bsm1277661a91.4.2026.12.17.23.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:08:59 -0800 (PST)
Date: Fri, 18 Dec 2026 12:38:54 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v20 1/2] dt-bindings: bridge: Add Lontium LT9611C(EX/UXD)
 MIPI DSI to HDMI driver
Message-ID: <ayTcBptlxKLLIdDs@hu-mdsor-hyd.qualcomm.com>
References: <20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com>
 <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
 <sashiko-outbox-242642@kernel.org>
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
In-Reply-To: <sashiko-outbox-242642@kernel.org>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24dc0d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Kz8-B0t5AAAA:8
 a=lzITZMs6j1ye8EzRMbwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXwLz4yZIP8mcN
 bsTR97+Y906APf80NGYc5hHkgfvIU4NjX0Vgl4opkTYJU3Bhb9Qm1aWZi9IHIk87e0ho2oj29Ma
 PhJbSSwg8AqGqRijO/9LDYT36F1i/oD/T47BgCwkXbPVV638K5dAaNSCXBWgbzTqGz3eEzt0BhS
 VNiRkp6g8V8VcAHoxzd99vZY/Jj6IPgy810WCKtTo1Y7+XMuMpotfcF3D+ViyKN5Qkfu+FT51Ib
 m7lfUiuXx/g7EXs6EtaN7rFHuHVsuWU3E79PtybQbCQRfsrp8V2eFvuLVL7QtTPAZT+SbSvw8DJ
 1czqVlzikmwZ/N+KvQpdR3iP/Fc3aRDaTCc3hH8DKEgDhsQXiToOKgykk5WSILD/WiWtrcl1j4I
 yxlNSVkih/1tHyO0tcZ+6X7G0V4ck+x8tDHfpm5BjKKe5PidCaWib+h3xz7MJFHiWtdxj9zn1hv
 cD+t6da8z7YNXyku/QQ==
X-Proofpoint-ORIG-GUID: WwniuwWosHKd_2VKAvwIkAE63zPGxYjf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX5sHvbe8pSSnS
 2HNwQEIq9szcUrovGa2fvbJqMhhK3tpkXkyy1vGahhDbDNXEJqAnw6v5YFewsD6vIdJq0S1WxcJ
 QhIoG3H2BgoKOJoAXZA3dTvC7Ae/D8U=
X-Proofpoint-GUID: WwniuwWosHKd_2VKAvwIkAE63zPGxYjf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028

On Tue, Dec 01, 2026 at 05:52:42AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: bridge: commit subject inaccurately states it adds
>   a driver
> --
> 
> commit 9f4b0267a00ae08ae9a20dbc6682121a445c4baa
> Author: Sunyun Yang <syyang@lontium.com>
> 
> dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> This commit adds the lontium,lt9611c, lontium,lt9611ex, and
> lontium,lt9611uxd compatible strings to the LT9611 device tree binding
> schema and disallows port@1 on the single-port LT9611C variant.
> 
> > dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> [Severity: Low]
> This isn't a bug, but the subject says this patch adds a driver when it
> only updates the device tree binding schema to document new LT9611
> hardware variants (and commits for this file normally use the
> "dt-bindings: display: bridge:" prefix).
It is ok.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com?part=1
