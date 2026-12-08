Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733524;
	b=up9q3RG07YMuO0FzSJbeWwVmiX4/ow4d1VhzLKwUsLO8Wgt8Fk835/p7u2daAOaRVOBB
	 xSkye+Bpe0BC8m/pkfT4kRkrrkcnfZD4vtJMCP5QENpILVH5HoQA7lotlOOc0jnrq13SO
	 IUzoysSTVi5mFLV8cDqMhGdxhfANOVJ5MF8YSmpuF00ra0vsEL9HkKn+Y/ed0Rl084kgr
	 Ecd/lNtoJUOXzSSUCBo/kSLS3d9WA/fkjqr7HdBy4pNJ5K558bQqNbTtkiCijRXJocyGQ
	 KvWekxPdT2IYra8HcsTq5h6KraTDI1JJqFmyvYme75MwsDympluISIdufEVHJEjvfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733524;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 In-Reply-To:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
	b=e4YteHd3I3BxkJ6xF1c1DVqOrKXtEpqEWSrE3DUNU9qyBPJCAL3LoIRDB/rGS4nR8ztY
	 cD2YzrikR0QRManAsYz7YwsouOkNzZPiUANX2NEaJHlMyszM/PDWnIM8tpIEQOxGPBBnI
	 zhFL0bcRthn3+qrzi79BgOLKAYSzwkvs/imbna1x14noV3GG+7a3NEQfCpixZ8g0vt1+e
	 8h5D0bqLVSqC8NaMQyrRAWDkf/0nhxkz4SyGzDK3/Ty+o1DDPEIG5c30YK6Ve773FeLXq
	 EJJuFvrS2PkFoRdGtG+M62wewpuy43ciecLbHNuLuSqTEa7oPNG+MzFnIGLQbutsh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958E8606A688
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 12:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958E8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261208123840epoutp04fe3164bdb7a2d427d6528e9cf4becc29~vR54NZKD82477124771epoutp04i
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 12:38:40 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261208123840epoutp04fe3164bdb7a2d427d6528e9cf4becc29~vR54NZKD82477124771epoutp04i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796733520;
	bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=mD18RW0NDknFjDytzQ2zBu3Ln9sXvixLgHQQ3jgFj0g7rIEPtBbJ8WWol9Xo2Ts+X
	 Ab2uPEEZ3KEuGOxUaA4KJkvjm1aFA1/UUDTNA9kpWgGRlcmh1vUfsc5+05lDztZ7wT
	 7oufmyiEfWAcjbuKuo1hte7z5Jsl2AMOCPDnflN4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261208123839epcas5p43ae895815cc76923564257e642b0f824~vR53THdV_3017730177epcas5p4J;
	Tue,  8 Dec 2026 12:38:39 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jkJRf5Kf3z3hhT4; Tue,  8 Dec
	2026 12:38:38 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec~vQ9ZKUuha0531905319epcas5p2J;
	Tue,  8 Dec 2026 11:29:23 +0000 (GMT)
Received: from green245.gost (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208112922epsmtip1bfbc09fc6f8ab901e7f885d8192e9f3e~vQ9XyVrI62890028900epsmtip1h;
	Tue,  8 Dec 2026 11:29:22 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:58:28 +0530
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Mengmeng Zhao <mengmeng.zhao@linux.dev>
Cc: sashiko-bot@kernel.org, dri-devel@lists.freedesktop.org,
	linux-ext4@vger.kernel.org, media-ci@linuxtv.org, nvdimm@lists.linux.dev,
	sashiko-reviews@lists.linux.dev, tytso@mit.edu
Subject: Re: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for
 dma-buf iterator
Message-ID: <20261208112828.b4ntg6aih75avks6@green245.gost>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-CMS-MailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
References: <sashiko-outbox-243800@kernel.org>
	<20261207093012.186688-1-mengmeng.zhao@linux.dev>
	<CGME20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec@epcas5p2.samsung.com>

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 07/12/26 05:30PM, Mengmeng Zhao wrote:
>From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>
>-ENOTBLK tells the file system to retry the write as buffered I/O.
>A dma-buf iterator has no pages, so it can't fallback. Return the
>real error instead.
>
>-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
>-EOPNOTSUPP if nothing was transferred, while a partial transfer still
>returns its progress.
>
>Only files with a dma-buf I/O tag reach these branches.
>XFS and ext4 add the tag in the last two patches.
>
>V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
>ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
>(sashiko review)
>
>Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks, I will carry this in v4 of the series.
I will drop the Reviewed-by from Li, as I dont see review on the list.
Li Wang, feel free to send your Reviewed-by on the list. I will add it
the next version.
I also shortened the comments and documentation text a bit.

--
Nitesh

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"


------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_--
