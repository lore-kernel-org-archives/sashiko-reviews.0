Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619841;
	b=tO0F3ebHiILHMtbXg4D5vz9dOmqt6kkwVCVtybPAlJujmMAw4b4GYJDdWUZwW53uuZHc
	 mn5aGEx7J4rccua6vRdwrCJOYNYV6EUJEHH/lXGMsVr7WdoXFBsAOKse0f5WAsandrPDG
	 RkrjS0lv/+7EATUnEW096hQHUJJeYxLukrcsf7u6KqkeykZx08q8tS3i0oOSYMjPjzm6e
	 omfu/wl0KIQKNnmla9PhMAUoXd8zwfM7cFEftI8ReCZRss9zpj6hzRbvKTQ4RfT+dIqiv
	 U43PIKx+VXdunthSxrXbmvGDWY0QJomoe/vzx/im65lZNna2kpBtiUO95Z0kHMAVkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=;
	b=MYYvLB56UpEetbXJV/uSsmjTb63uEYxCK1JpaYNtPDQBma3UmH+GIJYjzsr2bF0GMPqc
	 42JH7LzGMzn+jJYupxNaXg9UcJFNafXWGsM9IKqkwLEUivaLnTwj7GVNzD62a+Xygstic
	 MPozekvXo/xhM0L+ozQKAvw2Dl899MLRzDLIzYctpkv6XkFmsIP0kpztiLgn/n7sJkLpO
	 vb1B3Wp8IkE4avvJHD57WE8JnH+jmKg86Csh/c03teyrHrmgizUdmdOxT0M5aF+T5UVe7
	 wuzmZXWsDKljeOUfq2Feeb/ZjSLqmXGkWqU7hHAuP4T6MlLBudLYcy1qbAgG6K/VIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBnH1mW8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4f38l0W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E87606A324
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 05:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E87606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBnH1mW8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4f38l0W
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746BEo2016627
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 05:03:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=; b=nBnH1mW83GHQAolE
	C4yYV9CcbyTpIPFkKrJSn8zvWxvmRFdnmSyeSiq1cfVzizlqxLanySKZlyNqKhZy
	2AyT1JXU4C0PYCdwBt34kUlxXvJUqVv3QjZDb9tE5HEcCMU3oQXQZWoge6eQghuh
	7cMInKpCt9AodF7B4DCmQNUlgtUOR4VteRxPih906xrQss4y4zyiyF5QBgs4engo
	E/JCumonRjq1gCl2ls9XGGuRdtKF6fHh/Yn7DKzDZn5j/s+vnHAzM/9jBfrqYwOM
	7pqvWfMPPb6/IlVpAFN50lbpZAELZbF6n5xRF7QiA681aMSxrHFx/zx8boPHNKct
	K8hKdw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj5hfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 05:03:59 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8df5b290ab7so2097353b3a.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 21:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619838; x=1797224638; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=;
        b=N4f38l0W9zhRTpGensJFzgGB7F1X7jO5P6CrBLhPZh0fre8sgvms9anfHvUsOY3PqW
         HbRZ29Lj0qpF835MED8RmPPkJx/caI4bDi2lnqPrgM5b2QOyZUzXO9QlB/ekH0vLz4aQ
         F1uyCUiyBQn8NgPBa1o2ldEYi82Kg68AQ/2DB3358HylYbgJ5OdJXFgBfGk5H8u1IlYo
         Gy1MSs3SZ1hCFbN4OxKd+HJhZFgYqsK9gLAVYK+TIGZuF9eiScVjMjiiS2+CQmkWz440
         HdaCi13YGpOrDtefH57hGx4ReO2s8Bc1Q/T3MzPPVXXY8nv/AjpqGBmDQ6SuhSuKVksL
         7/rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619838; x=1797224638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=;
        b=pq1akSV2gza3T5U8dwlS2Uh+osRt43qeqykxm2t9bQkY1/nG46YJda9tAapLaHV0eE
         zKf9YWHx28+TUjxf+Tq07ETZfkNtWvdfLz91djN4Dbeu1H2p7BeuxKZpoy13UI1xzPBU
         jK3hMDUwJNeZl7fcnhlPAIAAEDnVWPGjdXzUowjqQXKxemfhL0ILHqxQwAmZUsrvqvGr
         OnxB1YGX+vgpLhrm8QWhu7jcYKDlM43PfOYGR9oHHoqMYqQRcSoXovI/7xxvxOdlDnEJ
         J2nW20UEQhwCcqyspfKc3+gWOegfTZh4UWbmek7NyEv4yX3xVmfWul9bOM6x9me1GXge
         y5Vw==
X-Gm-Message-State: AB4q+uFwSOZpmEuGWR8XJTXVSqFx/648lZAuT4aCmkHrhLA8c5n/+GZj
	96ZUQrC2gJShzB4SWmmjX1o4Rn0q4Am+pjeHWTqNl+df3uAdek+a/kUPk2Wrt57ql/8r3Xqs8Pr
	vOWgaCq9nJffXHPJuTKsM039GrRygoIRVxsGDi/xbeNnlWR/RXOSYQO9atkLjQsE0oyg8SGmwpK
	K3Fm0=
X-Gm-Gg: AZFdTZcXDMND6/lxwFkV/I19erNk7bLoc4af/Bdf7R1Dvf+r57a/NJEPa8Oj6h67VgR
	ROXmO8Cbg8m0FtkJP7mEGaN2uRAEah3sn+bVSdFDbYyvk9GE06rOfWQyz2cm6PgHUDbhmTO3UL9
	pe0L8wgQK/Fh0hYbxFrLf+xudHXJIMv5c5Eul+CXhY8RvuXj0zqU6AU4eBR+66Dl1CV4xPNfxHi
	oL6R7Yyw8Ln4/04nGF4uk8IPEHtZqbtH2ggbobuiRq6whxSz/CmbdyGLwebjjK8290KxV4vi0bX
	oeYbJX6YWEXH9iCGOSGu6d0f+UWTkh9VS5DNMLNyJQ/qAio2w0bZnbZ+M1M0s7w2wFcbcacZS9K
	F1Uf2gz8+/j5VwuHeFmMRBylt273aE213yWiujt1CRRQbdgmspieIKA9NOqGnkLGmIWYNG6qixD
	q8uQ==
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id 98e67ed59e1d1-3b5e06a6562mr8106302a91.64.1796619837725;
        Sun, 06 Dec 2026 21:03:57 -0800 (PST)
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id 98e67ed59e1d1-3b5e06a6562mr8106278a91.64.1796619837135;
        Sun, 06 Dec 2026 21:03:57 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm14897776a91.8.2026.12.06.21.03.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:03:56 -0800 (PST)
Message-ID: <87c1959f-d905-4b92-929d-a3c7800c0f5f@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:33:50 +0530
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
Subject: Re: [PATCH v3 3/6] soc: qcom: ice: Fix error path on resume failures
To: sashiko-reviews@lists.linux.dev, Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-3-86f79ce468b5@oss.qualcomm.com>
 <sashiko-outbox-247774@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-247774@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1fKE5lNzga/F
 CUxOjeJTZZ7QboHYxugtCm2f/6LAyL3X3RaGtt1n31++fsBvuutenm94n+IwN6DXQL6LnfDtVf2
 0xTs3mnqWGUrJX9R3HWR3+cLN2j7ztI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX2ZAw55qFNSfz
 KC1LXR2N0NeEnCUgtF1NOsYXy4TTO4n0gTAr3k6j/UNG2Hr6yuUOENWy9L6B3YSPX2PqNT9Mm5T
 A6oXz8KpfAITnjPFL0hJ+Xu2K1avtVqjgMYkV7rfY8KjBCzlvgoqgscWhoQQiJcE5dJ29hH1WE2
 K+nFPgktxLT674i7ohFuEE62rQVvGHP2a9lJ9PMhCbTLLDoI5siUX18GlfGz7IddoSCS8f38hHm
 ggTf8/wswnGxUK3V66tb4aVjn/MVvoxtjeVtUBhfqcucjJRN2WISA5AJL8xECLcB0ShEgT+fh9k
 7BnguMjYcE3SZMWMfiaAYswf3YmsyJidGTTB49ZD3Ub9krdciGFvmkCfTEUA9HmO+1VZaTA9UhA
 is5U6mp7K5rUDrL2aw1okjLN2BJP1LYXcqL931jgNoc2WIWk3dAdFbKKEWKTy+uMhmi3UGlGAwF
 UJnaZFDP7IzO3jtNuKw==
X-Proofpoint-ORIG-GUID: Wu2QM82EFvDvzI3afNVsDv7dmhg5q3F8
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b163e3f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=8CMTvC2XaUfbMiJWqPUA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: Wu2QM82EFvDvzI3afNVsDv7dmhg5q3F8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

>>  	qcom_ice_hwkm_init(ice);
>> -	return qcom_ice_wait_bist_status(ice);
>> +
>> +	err = qcom_ice_wait_bist_status(ice);
>> +	if (err) {
>> +		ice->hwkm_init_complete = false;
>> +		qcom_ice_disable_clocks(ice);
>> +		return err;
>> +	}
> 
> [Severity: High]
> Does this fail to compile because qcom_ice_disable_clocks() is not defined
> yet?
> 
> At this commit, qcom_ice_disable_clocks() is neither declared nor defined
> anywhere in the tree, which breaks builds with
> CONFIG_QCOM_INLINE_CRYPTO_ENGINE enabled and breaks git bisect.  The helper
> is only introduced later in the series by commit "soc: qcom: ice: Add runtime
> PM support".
Ahh my bad, let me fix bisectibility issue in next rev.

-- 
Regards
Kuldeep

