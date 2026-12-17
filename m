Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492710;
	b=GX+o9OnSa7FydtZ+qwNILVQxxeWhE+VB/uAe/ATEW8qNztrlqjwMw7da9LGIUbtsYIW2
	 aKbmR+2SfKqhGw5fQ3s1tlOhmX2Dup9sJEwRz6hb1MCqveCa8LKZiJmSHi3L5oyHLkzSS
	 vWbeeylmDmSgLKOTGyAdMWZZeosm6KXfSyr1PPDpGCUFHInes/JeMLS5DRsV7EeIEmJWk
	 5AlSz92Z9D5T0nJ7u1G7LLPLkBwjlwqDWxbiEmkrMMlR7kUZTVDq0ruSgUZnTL7sxTDZ/
	 VdKz8ihqFmTkgaYOsOIbyhaPaDD1ll8Nd+KClvJy0q2LZvBZ/ru+1VxoG68Z2kFJzjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=;
	b=saWX3f8+UtTCueB6ZXpPuEbPnVwKiYAaOygyub5Ml8rEX6PqIMRXwY/qH4PZWcIKoLyx
	 MG+OCmn5pYA+p1OxdLabYG9X/TXaJuspO04sCo6Khr6LcFCL+DaMI25YazMSc2Dv4omy3
	 P4vaLU+w8N+TqNJpkibVJLuV/DQ2bKF3GfF1b6ryIommQsQqDD3Klw6m7gul4mBtX4l6r
	 uP/oZxiZjQ4GbgyzeAfgaY8p88y4OdBiHid9/I6ksqggteUsSfZrntawmO83OnnJ8Xudq
	 JAYMrcU9VaiWx6v0Atw5o1HI3VptLIh5v6zUQ4tS+Eh8swlTXNdmlCrJAp5ynZM5rXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DBl/MJBh";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jjw/9Hxa";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B7B606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBl/MJBh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jjw/9Hxa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b4Vb264584
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=; b=DBl/MJBhKiuoicU1
	ryyuqHbj4jMsgspMmicr5Wcc3cQpJPufw7RbTP5ab6XVmBOmpYV8iviCMB7ODKYy
	6zm9aLVm8xNTjsurcmtExIqxf9L0R5w6Ol+JUcTF5FtOwRo0QB0lVpYGAeu3zq6B
	wYaoDvlo3AZsZ2dF7ro5p+9r9JdAiOY8fpE3jzCbHgoMKDS0ypqSjk8AHLItsnGL
	PwZFf9nEK+Z00GCZTzsC5SSKX34zCPWOW9Yj7UfX6fqiYITzOvqMb3cBodx1l949
	WRw899cavTZzRJ25QLcDZuVWK5NGSnSV5gJuckH8zlqoFnCSbDMDJJvrrKspXtGw
	jiyYUg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuvjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:31:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so4923585ad.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 23:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492709; x=1798097509; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=;
        b=Jjw/9HxaiR74YkpkEqgzGKwSzVCIulP699QJ9hMbIEH7tjiFpAjlPx4B2vbyBetVh9
         2vRGXUWntiuBLf5a8pvgKz51EnRQGEZVIreN4XwABG2GlGyoprqDBL2CIuNblTv7zOpU
         ikF4NymiY3ISiJw2ltuMM2dAErqtpI2UMveguylJpPBSVS5d18mIDNfYbwF2PyyUUsj6
         1yXsEft3Sak6otTSjofQ5zU6agzPx1TV8EGDyWqQ8qzHDenOgwvaMXRvhOrDUiytxzJC
         vHqr3HbSUnOOEcvCpfwVSR8kJDlPlbIFPs1MW/LNunWZ/Mcp/4egYUjvppjPKlYcTVxV
         03uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492709; x=1798097509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=;
        b=GzBBmnX/pqCiA11aojrOnykQn+xnkbRiqvVfILiTvDIoGSAzHADlrIN9kjtmh5qLuc
         CW/iQtmTJmTs7t2k0ovBLAnc+nBO4zpxU8ZRWXHBl16mFenqacGw57hlWXg1cFIpHeDt
         M6HhIUuIv7g2MkgJduaJmLLDcqfy6Cd3QWAl+tkUsyrqp2vQyH6rGldP3ODPYRUUb6NG
         cHlWQsx6i2fYpdF+4Oh1iDHGCSQ8VzK3sdsbwDN+b/eD27VUUBvo68dZLtURMiAAU8ZL
         lLh76VLao91kLGizitF2rPvUxXi18z70dL2/WVgpYX3wfWHLYfemRp4icciUR7XmX33F
         qmJw==
X-Gm-Message-State: AB4q+uEOF1wNd5546yCZTiapK77K/Cm746PoQEuVoVPmnG9G1pnZekut
	loMSiRQpkzb7OXjqvbdtv2zy1Pi1WjrcnFutbrVWkh74GnTezP8uqSxUVCN+6NZw1JGcStd7GQO
	em8lOldi+aBIgGzziaonqAr7KrIAW2ZZi21bdf7KHhjc1xu/njxk2xPV0XyGCmbP/ezEwRiQB+N
	qA3WY=
X-Gm-Gg: AZFdTZeY49a6O/VerXYlmzsXHyrxO8pwFG27hqvfBWycb4IaDVFEQR4R72xrDE1Mcsx
	3amviqow3/ox4dCj4q/K6di62V00oAj/5s0URjVUWfA288SX4pjRoE9pesQxkgpfGkmVSmOcsps
	fkaorfi+z0PbPZi/zrYx4WyIJ5ygynYIJAthEnvcb3EBUpmStA5rhp9vlo08K2Np/DQX/PnF9Bp
	/MTbDEESzORv5/YTj/0ZQHicZKFBZvNDdpeGufU2/nf/NesGdmy3bpLWFLkTW7fEVNAeqFOLDiy
	wvQlnNAQuLA6f+Gfrzmd0eDqVkwOuU4A8gsRBkUNKWFByne19ZXs+PLyNdvDBBq8PoAE6IAEBqo
	dniFLRl+7yMwkvJVITGz0VVsqOO+2fMdX17jE8RDjojfF8ApaLbo/pVagSyEIXvdtSGNnBOGLvr
	+/NzAM0d6S6I8n
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr9840285ad.54.1797492708935;
        Wed, 16 Dec 2026 23:31:48 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr9840125ad.54.1797492708394;
        Wed, 16 Dec 2026 23:31:48 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm796735ad.74.2026.12.16.23.31.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:31:47 -0800 (PST)
Message-ID: <93067e95-c9bc-42b0-ae30-647ddc730ff8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:01:44 +0530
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
Subject: Re: [PATCH v8 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-6-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274625@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274625@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b238fe5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hJKODZA-MAesm6JfXMMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX8pqJhfQaKJX1
 CS344M7aKc7niySedMRbJ2dQbSNy+ymYKrTF6Xe5UElUNazRk6lIFQnx81QkkRXfmnRqYx/t4O/
 tnSINnqLKhM8D7a14b0vHxEapuXfINY=
X-Proofpoint-ORIG-GUID: bhdgNybsjbboNxkpIC6IblJkrfis06t_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX6BTXZa+1ahWc
 JHjtlbXiSeWWEsOv1L30ekYcO1JD12DiLdHbOUhIopfiovA5wT0wF11IxrHBm11Mv1Kee+bs5CD
 zvQ8sdndmzvGBgsT5T5ow54b0wjdJi4s+PwIo5PvHXzD8CagpOY7yYBFibDamrev3Ai3mXOdr+4
 hReHBtYUdAOVO/xx9gNur76Z90Q0OEAXVEuB3J35dfKpwTPDF8KszVE6qAsrx2peetrrB1gLY23
 CgtZkma6cp2bOwyapEqfSK/OCSD7wBT/mQNMfu8fELZBqsbCnRK0lRjfhTMQYW4TcyMibOoyu3+
 Dh0eWKysvw7zJjAX9egK78JUOBiKPmDYQ+9/c+xo+qdCIo6yrJExnaraV7QHo20alVheBg2GqLr
 Xce9FC983Hv81mRCQ0GYT4D2g3t4W8YDdoNR5wJTrkuOYIjPBlJNq6GxLT+MRK3OTc0oma0Ehz+
 mQiuLCumlHYaZ9XkjFA==
X-Proofpoint-GUID: bhdgNybsjbboNxkpIC6IblJkrfis06t_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170029


On 12/17/2026 12:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qualcomm: commit message contradicts pre_emphasis_hbr_rbr
>    diff
> --
>
> commit 740e04b32c3fdceccbb5e91a1d9ff9e685007b6b
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
>
> This commit adds qmp_dp_v8_pre_emphasis_hbr_rbr and wires it into
> glymur_usb3dpphy_cfg as the pre_emphasis_hbr_rbr table.
>
>> Without the correct v8 pre-emphasis table the following issues can occur:
>> - Link training failures or instability at higher rates (HBR2/HBR3)
>> - Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
>>    mode entry/exit
> [Severity: Low]
> Does this commit message accurately describe the impact of this change?
>
> qmp_combo_configure_dp_swing() only uses cfg->pre_emphasis_hbr_rbr when
> dp_opts->link_rate <= 2700 (RBR/HBR).  HBR2 and HBR3 use
> cfg->pre_emphasis_hbr3_hbr2, which glymur_usb3dpphy_cfg leaves unchanged.
>
> This table is also only written to the DP TX post-emphasis registers
> (QPHY_TX_TX_EMP_POST1_LVL), so it does not affect LFPS signaling timing or
> USB3+DP combo mode entry/exit.

Without the correct v8 pre-emphasis table, link training at RBR and HBR 
rates

may be suboptimal or unstable. HBR2/HBR3 and USB3 combo mode behaviour are

not affected by this change.

Thanks,

Nabige Aala

>
