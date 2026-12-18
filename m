Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602603;
	b=OtCfjxYRnBcO50pMCTagjzC1yDpKC36SRmgKFrVep4WmndW5IYhZ6uRosSyuprkV+S0F
	 3PM6YnzYP0NxSIEGajwv4NY1tgwtBYGeKda+kM3lP0ZeEQb2s/5dpvuaD7cb0eXaBGZG8
	 +hG3d87SzG4bl6Zc5NOazwZ3IT76bEveXyiKCJLzoyElG1M1OdmImx875K64NLy5nKMxf
	 Wni8t6ZNuo+wk6Du0Bpwgao6KF4EpY2vWRkjG+36R9j1zNY9Mnj30AvgC+2N0CVSuJ7O4
	 zykbDFzItfNCLxXeBBpZNjCd4goO1vCN1wJ2e8UVqTWo+DHzFynjvkljKe7CExTF/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
	b=wPzo51if2rTEXsxBahYZpuyB+tHbxwugoEcRee556jzW+DWuFqmufSzJKtdrWhJsneC8
	 cwhpSqGzlVq0SyD1exBoYAeVOxd3YWIFhZC3Gk9KWNBrGvZ9GgtwRgIuYq9iyaNj5N8bi
	 1ajQUns1iI8aahr22ctB/40r2uIvGEQGsoGfXibADZRNi8sjMkdCuHd9SfPhzPnNISAfC
	 azwbyjFdfr4X4eRyP0fJ7TynXzT2ilkmbNXTFKABJJHpJecKwYzMsHVsBCzzxzTWq01Uw
	 Qu/c62RrSCd7TPdI4iNxYm18rFsRHKH/R/3itu3yEnQioeA4lxAhGo0IQoiZLjGsuZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A18BCt1S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hu11ChaG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A2D606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A2D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A18BCt1S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hu11ChaG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICSCqu1633975
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:03:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EYFBaMEA04RLL9sTgaKhulsr
	QVd4DpbxaogQd6dR1cY=; b=A18BCt1Sob4w8kGfM7rbsy4/yPuKZlPMg0EFOZK+
	ewI6Zs7PDd/r/gVUxxlQeOm0MVbYioOW+V1vNaE1fcBHZ/xsheIc/CLH6OoPElIj
	5vR6qcRo3FGMNIRekGTCaE9YtHX97q6rsTgY9k6yjCdb+TY0xZJK4yctEKU0zNRJ
	GHnEMKnsBsJUWQYYJxkCWLE2jgNVow9m8FgbfhF5r3aiYIHKS7Yf3pVwbjf3fo92
	zniGj542K7B+enl3HWR6EDsi9jMGYywjoH3KA43QGPABzE/SBcEORmC4H44IvYi1
	TzpVN3/K7vXUFzA3VfhkLKfSv5ARtzCR5/Ze5ytrEu9UuA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rbj4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:03:21 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd849cae8dso275995137.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602600; x=1798207400; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
        b=Hu11ChaGgRVqGsgNJDsx28TkZ+QerXUjfbuqtHGb8g74sRuwI2yHTXDUpz0WemIlch
         FzmCRF02M/ohGcaCgEMVoFCD7nxLM9islS8EmBCIuAn5I5CY15d9ONX6kc9i/phRDvM0
         rfPHMdDfKkc+qO9B417MAUqI48UYlNqIxcaHOa7XoNqK3GwskS4j20wN3smpOKGxZkG1
         mIaCQnVzInb3yjbnrnEdDGTSUS+UEsXgky0ITVJcJS/fTp/8LCBlwDNgKhKhqPfQAd8r
         oD+cSONMdpmJ6xEXjDYxnP8DVXrLOJz1ooR7hkU0wlpqZGEw4ntPYLKPWenV6WPubEIU
         egGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602600; x=1798207400;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
        b=XnY2+wqBcGRkrHc2J79E9INT+dnc13/Z8gObqB/xTd/RPY5+9T1VE2n4xyrvX3u9RJ
         6K2cmtoKb5EBjD8sS5VTdb8YcX0v0rTvtdMBpDApvj/QEaVLyRxhZG2GzvDsOnglhaMw
         tk8Pj8HBGOTCICM1YZ4bTBx1ZayZmuyVmxJGqxiWEZExVXxDKKZsyCXs7Un/p8IQNu+Z
         bbjHDCe6O9r9lhZbm9Xsz7mA+9hjDPHAilrt6OFkNwusxc3JnyKwHdoDgw4Stas3riCO
         O5Kpc1Eyn2XYLN2/z4BSYiSnRNrS38scQL4D/PW19dUv8AwE/AbdzT18Qx2FCUg6iDt+
         XtTw==
X-Gm-Message-State: AB4q+uFyEI5Xk/tqXHBSuExc4AXnun0QNC16+8i9QDYxfAIMSPrIRDs1
	7NfznSdc5SQiKthLlOQClreR9LRw/1OFmIcbuiskCeMI1IIJhWD+AdhnNsaZpvzATHPdEhzazBr
	ITBnyZEfs6tXkvzYhhPbSLC8N/rrQGSILc3+KuHL1EzhXJeJC4oBMRcQDWLcUiXmP+04KeoA=
X-Gm-Gg: AZFdTZeu/kgneIEtFRFnRaTH8JYUBgzpipDP5oX8AQGFADEpxrGEh4pV7Cg3aFxAld7
	+YpvyaawYwcqTv9cf5y4Jy9JxJUEAjyHxHccxlNdLMvNzBSHSwsRGDN86A+F4R63CUf7w8/soSD
	tMYFttBw+AcN53fkrRTqZ8t+mneW+45PFhdaFcVDb8wfhSZtKWpyWFpfvhBml1NWQIN/ThUAO1z
	vvk8PTUOw2OAezYQCfPq0VImfLLHh4uyYsjnClw5Z2d2O42V9kjAZlRczp0jCvGixJtornIP+cr
	kr/J+JA5ibIIPpItzIRi5VwIUrJLH7mHCcBOJ2JElc4SkXxIVKvLURvouP6WKGDvjh/SjAa3esn
	TXcl7qN1BWKQzNEXni/Iyh35XawlksgNwCkh6nwHdbpOvBbsc81Jboj2VoL/WtCz/qiefX77JtW
	I34huGF9IR9PcAoz7kjiE+PwELR1KQOyeOZzpfjh0VyKr2iCVlfXrfwcmR/ihtfq61Wvxvt0/K
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7dd6c084718mr2681052137.1.1797602599992;
        Fri, 18 Dec 2026 06:03:19 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7dd6c084718mr2680988137.1.1797602599115;
        Fri, 18 Dec 2026 06:03:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f204fsm2424369e87.14.2026.12.18.06.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:03:18 -0800 (PST)
Date: Fri, 18 Dec 2026 16:03:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
        neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Message-ID: <hicyum2l4nmdqgi4jhur7kwwp3fvoyjdj46s2sinqbohrhjigb@nixi7i66evby>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
 <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: TciYYQoORU4aL7xSTTA5LyCKKAVWLlLo
X-Proofpoint-GUID: TciYYQoORU4aL7xSTTA5LyCKKAVWLlLo
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253d29 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L08H_ryFlcvnD9dysYQA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX4627YofQGYHR
 vaUs2LyW997oc4ENawA/RklwiY2cPNH7EOp4B2OXUOzdIA8KTubOCWUz6fWeWEfdz3u+HCHiywD
 UQ9r26xYv3u+6z6STt4M3fJs3d9z22xQ25XPhXZgL5pjQYUWMjKXzTOfwbzkYdRsh1E/4HDpWp6
 5BSgfqGY5hFHh/QfVa8hCc3OjEl2SjFTunCQxmLwlJTpZ+mzqsoU3vfBGxILUnzM2Xsg4etVK9+
 eMMY7kdVdX6D1B4UNndPaNKCGBY7DZj1EMY1O74T+aP9pYiAWe3EL862yXLdu1sgf1uTw8CSkDV
 h4WzeSYNYbrJwLb/njzFjG1JKeczjjmTO/JjhhIk/AN26lXDFlW6hL20bSW2Sn/yWa2AHn5gMY1
 YcPLECyFye4OsknUOwgaDPRJyqGrjIdHw+WFsgF6l4jvvaHzECSni/qS5LNSfNtbQuc5/1Ujij8
 FEGGo/zrZ0xpxV1hRmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX52tHu1VlNsZN
 hcToyN7eKV25NErL3le8zu6ZJ0ixb1NDCPhW7f4EIYaxIOd8QoeIk2srldXnbLK9MUgBjctdPKB
 Yr384649G3SXw3e9UrdtDtupevxLUuQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

On Fri, Dec 18, 2026 at 06:55:26PM +0530, Nabige Aala wrote:
> 
> On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
> >    in commit log
> > --
> > 
> > commit bce373502b4fdc78ed508e2029c78b12507c0e67
> > Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
> > 
> > dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
> > 
> > This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> > devicetree binding.
> > 
> > > Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> > > differences against SM8750 (v12.0):
> > >   - Added additional DSPP blocks
> > >   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
> > >   - Added one more DP
> > [Severity: Low]
> > Is the SM8750 interface comparison accurate?
> > 
> > sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> > only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> > remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> > INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
> As per the Pakala DPU block diagram, INTF_5 is present.

Which means you have a catalog file to fix.

> > 

-- 
With best wishes
Dmitry
