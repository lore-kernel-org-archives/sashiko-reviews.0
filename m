Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847941;
	b=25NDJlIMeBn+vWT3jEdoTrHc1BtDSwIy/ofj9yk6b1RIxBnCKiv9eoZn7NVGReuY4HI1
	 R61phml2lSjcLjjsVD597dNgCA8d1H3EFvJ/xZHJPEJAKdoT/ug4axRqHlb40G0cr9urb
	 fCogPTsAT5Yci+pBkFcnQ01oawrnP7tHywx6BeAC3ER98FMYQKea5yv5m3wCK3ViuhGxj
	 5Lp7RNuqLQYze1/KrF/CUCGmqalg5xNgikYhKpMqwTZ+FpH0t9+LfS/B/ImDVXd4wdXAx
	 UIQaBP3Fdg3Tucmfj+yadXpNxwvA4hlZwFzvkft3uKmFM6l0Cc5FWUtTv+/RRL+FFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=;
	b=4esQ89Hlo/o6jyOLeq+UZVDPWonxsR2CXWwFYsCWL9lcrL4FemIu4nsDruVGWd9UB4Ae
	 21xV2LBAc+O3YDr8tgX1yCitIH2oR48vpvkyVuexGWAIPKyG/TymW19pC5fPPZmXmbFgG
	 /pTOkfPLC94HQ4qEszyzPJEvh0lFmF8k4t2h0Bt5j/TQVXhBcJhQ25OqX1NISqPdauGoz
	 88Nc5MdMdFxcod0MF/Ly0C9ttUhHA8rEAZQ+1aoP3Lt5ICDmSTf+NKikGvK3PnmkDJ9pv
	 0VmRA9olZiXrrtpme13sGtHSGubQKRcH3WrddiJ+618UAOEeUMLRTbyM9uauUo8qMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTK9cX0z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZ1dQP8Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2D3606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTK9cX0z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZ1dQP8Y
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9njLd2120038
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:12:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=; b=OTK9cX0zXbgpCzbw
	VyCf8DfBgewigC5pgUl0VdsOIJrWwv9kzDA1iBYLalzTuLuu5Vn07K/ns0GjPIe0
	hHXrSOL3zii92hqLwEmsjcw8cjfaQ88unL26ATUKzUhiYFVC4rtoSWhF1R18pInW
	S7p9N8Fk5iAsGcQsWx/y3ojrv29ZfB+NcjMpTtHjyTpNMmRiQN35xSYYfrfVRTZx
	mchLRq4BlvTmsYTAkt47Q3R3JMABIRpH1ePYqidxt0SyeRDENQn/BL9p2f0kVo2w
	dDSqevdmGDDs3GMIS5w5CvYyclEzjyXKvfdKz80Z107TBOGPwk8RJLV5ONoZeW1j
	7vjogw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8r1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:12:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so8365939eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 02:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847940; x=1798452740; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=;
        b=iZ1dQP8Y1v9+xVAqG0Fnbm9UIz9WrG0H7I7F3G+W5pBIMmoLreHQw0n2n6ySWTWIGp
         G4Ccz64GCJcOt2J+CGLFX5eiTO4xaCXl5OZGThKZEgfrewsFMUrlXbi8Db2W5io/riT2
         BrsUO+D9laaSgWq8PjRkcLooPyvAyFP+vgox+pUhnFsI17XYjpd+7Imd7ojSLXOM4LVX
         hT44x8R2N5Yqx1VJ1nJqQNCUIfmQcdbI+3mJptPaCRwO+GoNEKdYZ32NL6i+RlHjrpkP
         pKLSpJ7BzYoUj3s3EdQ9kN8kdELgw6PKEyIw4roxPzfYeSp0yVTbh89LsBeV0I4qT1+z
         abag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847940; x=1798452740;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=;
        b=fsfTa7p1sdPlVYUa5cRpbVULx+QECHwP+kKQTle6nhSJVaxKHHGK0nIM4SDFVLHXWF
         podRIYN1MJxcALNYDoyddXM88uco8oJ9lTL0zyeghCXr6AYi4irecpP1/v/MRcPwwhuX
         bANLXxhEI/ebpba7yOgTBsQRNoEmELJ88etUmaZ6MDRwdGkGeU3C7ePDNONjnmzkFNri
         sOrFlinRy4iA+iss88yzYkYuV3iee8vBLSXdfgYkwFhi4s5bBHuH8ob9apyZTsoRPAt7
         rx+rryrglAGoWFYsgaZ/1/swImG9PKf07TsWyzbMy22kLNJydanLyoD9RrVML/q4u+dc
         pguw==
X-Gm-Message-State: AB4q+uGmGZ3WSXRIcDtOAEUITcmFFM+9YboHakTba+fNDq100xquphRR
	J1cfibhh3lKjgzu+MQlU0Hsa2zhFJYHORpXVSfK+Dk9H8Ni46DSggqq4s/s80Z77Greqbad1xvY
	ZNy8ijB/TSx0OKd+zaoc1MgZc3cM1U0A0X9XZAOMfV0DuUrj6fEdz+nrcGAxHN7l/A3aH6wFzN4
	TG72s=
X-Gm-Gg: AZFdTZdPT8X5m+HPPfvaxCh6bsDumnZZpTQw8sLFxNqRGbPdKlMH+hCHD7lyOSJkFlb
	zGwNISt1VxFc8ZMjan/HTrmDTiPS2tq6G6s9Id4H6DaJFOKVyfbocvTvyB34+bND2UuJxEPne3X
	lnnQRuqOgVOIVGsgMPl3+9l7enL1T9N2O8NMRr7e1tLx57TN5zQsHuGBiPsm3Nc5HeEPgqT6Mqq
	CqSufLqssNhIESNSbk2ahFMetjt5dTvJNZ4wJWHG3Q0NalsaB2vmB7ffjt2qw3zfUpBdxvcjo5a
	hjACcifxu7Fi93s3JTmJjggSKMV6DBfUXd+4vX2nrsNE5pPoTGLQsUpheL3LNqLw+qFjBK8HcJu
	9K+U0yvFwGbabUh+GncHECVP8Quqtb6I5EMKvZ/RNtF9tTaxqxJBab2suFY7EjrfchiPxPQr5J+
	tqAXQFN5NXZLUaTLrx7NtoDZ2cDUZX3Fw5gDBVuAFS
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a9cfe8bedmr10104228eec.9.1797847939803;
        Mon, 21 Dec 2026 02:12:19 -0800 (PST)
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a9cfe8bedmr10104189eec.9.1797847939062;
        Mon, 21 Dec 2026 02:12:19 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm24635091eec.13.2026.12.21.02.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:12:18 -0800 (PST)
Date: Mon, 21 Dec 2026 18:12:14 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres
 only
Message-ID: <ayj7fgPfP3xwOavj@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
 <sashiko-outbox-281333@kernel.org>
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
In-Reply-To: <sashiko-outbox-281333@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzDOb6fnTrfuk
 v8pLcPoR58gcnlH2MqQ8VSd6CNPxUZF9n4ooDYic+yknG/JmeqBbhS7NRUhdyFuai1bE2lhJr3Z
 MaluCOSo75g7erPkg66fXfVgu6rZ7Ic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX0pxhgXVuaqUN
 DXrftf4rnN3rMgffy7dr4g4/OTXitRv37D5WntgEHY+1wPB5YKGubAM72blcOxUhfPsyfDSt9xQ
 HCuzB9b/21P0gbM9z7w37yHWTlbyn8NKkl5SW7r6uJW7dxN8vrjvNS7Y15r7upv5WMKnHrToHXJ
 7CIYYnpH0Lm5k+Dj2sXyci2WiAaYWpk0RZi76pq943fOxmPZkyBaq0fMNdrBvwyZ+dA/VhmffxT
 G3IY2QnfTdgec3vp7S7eURVLocZrJDE/Jzvlpx6wcC0weKQKN2stLtrRHnODuzBmD333WoGM3vT
 FBiUn3t+YyLK0L8F9IG6oRHabBJ9b0mUmP6lbpuc6xqT0vyGQAtxF8doeWK5a9y1bPNqXwnRAXP
 mq78HhNFsAlMmLsz85Y6w3LURVhMbvzpLBUflW/n/OfFemq7Bt4gq8o4gmNoUY1PoyREbpZ2+Vb
 ex/Bzb7mPEcKsnn715w==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28fb84 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=3YAKSP8w-xmtrLX-mwkA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: GLLz_ASUXR88G2F8D1-Id7oiKJl-h_OJ
X-Proofpoint-GUID: GLLz_ASUXR88G2F8D1-Id7oiKJl-h_OJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On Mon, Dec 21, 2026 at 09:23:33AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/msm/dp: unused write-only pdev field in struct
>   msm_dp_audio_private
> --
> 
> commit 7c9dd57db3c345e145cb30e7b815c70083182d8f
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/dp: free the audio structure with devres only
> 
> This commit removes msm_dp_audio_put() and
> msm_dp_display_deinit_sub_modules() so that the devres-allocated
> msm_dp_audio_private structure is released by devres alone.
> 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
> > index 4828b4399aaa4..16bcb2407d399 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_audio.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_audio.c
> > @@ -363,15 +363,3 @@ struct msm_dp_audio *msm_dp_audio_get(struct platform_device *pdev,
> >  error:
> >  	return ERR_PTR(rc);
> >  }
> > -
> > -void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio)
> > -{
> > -	struct msm_dp_audio_private *audio;
> > -
> > -	if (!msm_dp_audio)
> > -		return;
> > -
> > -	audio = container_of(msm_dp_audio, struct msm_dp_audio_private, msm_dp_audio);
> > -
> > -	devm_kfree(&audio->pdev->dev, audio);
> > -}
> 
> [Severity: Low]
> Can struct msm_dp_audio_private drop its pdev field now?
> 
> msm_dp_audio_put() was the only reader of audio->pdev.  With it gone,
> msm_dp_audio_get() still stores audio->pdev = pdev, leaving a write-only
> pointer field in struct msm_dp_audio_private.

look like nobody will use this audio->pdev here when delete msm_dp_audio_put.

Thanks,
Yuanjie

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=2
