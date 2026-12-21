Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840250;
	b=3Q1RwfQqDMESpkGg0JUEQ06ymQ19BliTixxNuCS4lYBqx7TVYu/d/fXpXB7LJd3C3o7U
	 Cc/xRHZGynXn0w549ADePdSH1k6v6H2TbkFbSqW+8cVmlc3E/XoDzCvJ5AML2N4RZaeQo
	 W4EEsVYWHnsuXnBm+lU7F2BwZv55vAk4x89if95cUtkjjqk2lEYuXptAfymK4192IXMnK
	 1fBE2m1YbkLo9W/zR9InbWN3wafvfWxGqfcOsFT5kWh+uDXIrWC4Hg/wciJAqDHHAkgnA
	 lkTniY+Lhv9JqoHDkq8CEz+StWW6ieGz04CH9C9qr3+8i8I5/8SPwHXkrtHcZeP5Utw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Uh+4Ex0EDu5muG2wuCuYp5waGjTM4GEPVerN57x/lyc=;
	b=nIhK0HdnTlUmdX6SUalal8I/n/kJWnnYmFEQGQjFo17kwQHJGmRCBDB6YtWk+WbctLeQ
	 i+a8VpGt+jhFOV6x8z4uH+Ii4Lz2cH1PMQaPhqFE1DTpcQkR2e/XV3/FO3Z9Ti1DWN3O4
	 pTZNI4NcESs1VEvkS2lteoo2RyW80c1aDf5I7wLvSyvBxZKg59cEVLanCb9AfUgGOGTzW
	 dRtXUq40HB4S+QRTwBuQn38yq8Y64Xb2vxXWvwg+c06ChFdePhwTa3zVy1Mgu0u6XT+q9
	 1n1h7RP5UxC+n4NA2XPHpjccOPhUe+vsUTtBv5AThmeQ/xB/naMjO2t7SaxCG07V2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JCiuaZPP;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3137F606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 08:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3137F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JCiuaZPP
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80HVD3876759;
	Mon, 21 Dec 2026 08:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Uh+4Ex
	0EDu5muG2wuCuYp5waGjTM4GEPVerN57x/lyc=; b=JCiuaZPP3RtVi5IUX8dzJ8
	alWxlVCV0kM0tKdB6GZJhq3LPhhZk6mf1o6PGm5O8tkccWZGAdYKBhlhk9tMMS+s
	szbeVqj02w7QinfApitmhm2Ogb98KuZIDhhqDpl2Nb+2QDiEpYti94+Zy5UW4Tgy
	tKNvkXsvpeqtC3HPRoBF9NSatgm1nykLFwc0kjKUo6iIjQXkaHk0lK21cQmuAwtT
	zVtkOvJBsTbht2IOPj8Dl/RG2SlMatX8ipr90IBIlobnECUROS3ojMzOHzk5I6bA
	8vkg8hpUlcF1BB6FdzHQcN2pOdRDPAgPRvHHH5Qk71WsjeT/P8Xrh8Acw8oJrxWg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfmvcp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:04:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oLbd3088980;
	Mon, 21 Dec 2026 08:04:08 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xybpk1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:04:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL846MY46465364
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 08:04:06 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2827C20043;
	Mon, 21 Dec 2026 08:04:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E286320040;
	Mon, 21 Dec 2026 08:04:04 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.19.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 08:04:04 +0000 (GMT)
Date: Mon, 21 Dec 2026 13:34:02 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 04/14] ext4: reset resv_used and pending variables on
 retry in es insertion
Message-ID: <ayjdcieSVLbAJFoV@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-4-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280184@kernel.org>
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
In-Reply-To: <sashiko-outbox-280184@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: DseAUJ6ut6QKOfOIuB2Oybx4FFa2B3Rz
X-Proofpoint-GUID: DseAUJ6ut6QKOfOIuB2Oybx4FFa2B3Rz
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b28dd78 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=N4EQYLsB1hmJWgtvkFwA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfXxr+WgSaEYfvV
 r0tkLvhoLIUy08augs/6X6hTRzNlvGJ06VbgG3WJJuUxNTtck5d4K2oIY+PWX+1NRqrJHb3QAg5
 Rs4Sp0LnoonT+BtcBuyjC0uYEo7vmtY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX7C11jr4hJU0+
 ThJe/LD1V7tWYrkvnW4y/DDeUNBE8q76AVWRu8681zQaxk3awfbrWfpm9lmj/RJoiGwfS0UI17u
 UW0YgyokmZIzAQunZMMxt9YBdrUbVXMJV60oHbzRxebOlTEBuMOBX7lqLd75BKvs2P8TgruPGRC
 BV/7KdWOe57/5tOwoqEeqBeGSteJbRFs5ZSly/fI/84DXJ1ehRML3xeTyQV9V7gwfrrEccfhcla
 OtJB50LWjvNkqqcQFOhoSLJvDwsT1VhIAS+cRc5+S9LlTjUKsJkaC3Kwf2hw1xyKNGjmkef4paa
 r/soQXOLmqS9EUB5JgNPcsYSn9tKVUnDjgaGUOYxxrb1oExd7qze95MP9WXvJ31QYGmg8zIM3aj
 7v0mFjJO9+6g0p+EaPdcsdBUiCRmC+rSe+iNa663bq6sPP6RxTHgc8Pz0uPR3V8tNGvMDbYfUjk
 z9taVJeVB0r4YyoQjPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210022

On Sun, Dec 20, 2026 at 08:56:39AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ext4: missing Fixes tag for c543e2429640 in
>   ext4_es_insert_extent() retry fix
> --
> 
> commit f62377ff1d9db998afa3220f8521141b5d8d50e5
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> > ext4: reset resv_used and pending variables on retry in es insertion
> >
> > With ext4_es_must_keep() returning true for convert pending extents, we can
> > wrongly double deduct reserved blocks in ext4_es_insert_extent() as
> > follows:
> >
> >  __ext4_es_insert_extent()
> >    __es_remove_extent()             # sets resv_used > 0
> >    __es_insert_extent()             # fails with -ENOMEM,
> >                                       jumps to error: due to must_keep
> >    ext4_da_update_reserve_space()   # 1st reservation deduction (resv_used)
> >    goto retry;
> >      __es_alloc_extent()            # preallocates with GFP_NOFS
> >      __es_remove_extent()           # returns 0, leaves resv_used stale
> >      ...
> >      ext4_da_update_reserve_space() # underflow
> >
> > To prevent this, reset the resv_used and pending values before trying to
> > retry.
> >
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> [Severity: Low]
> This double deduction was already reachable before this series on bigalloc
> with delalloc.  If __es_remove_extent() sets resv_used > 0,
> __es_insert_extent() ignores -ENOMEM, and __revise_pending() fails with
> -ENOMEM, the retry leaves resv_used stale and deducts it again.
> 
> Should this include:
> 
>   Fixes: c543e2429640 ("ext4: update delalloc data reserve spcae in ext4_es_insert_extent()")

Makes sense, I can keep this as a fix in the beginning of the series.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=4
