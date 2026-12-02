Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.196.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241954;
	b=ZO6zu98Y0vBbdQA1dzp/WXiyK3JmRFUEeIa4OBbTvO2xJxub6AzE4farGVVXFOvHuVLj
	 e1NeZxSX3nHU47zYVegwepPtrCN0C4PBYBpg6+Wj4GLvMoq+pXGS5cOyoJvP4opDyYRCH
	 hcui/oZL0B/lqUREkydhgqQR2ufG9GhsZlgfKBKKsq9Btio9+X8OJ66Okvw4vxP+lGbWj
	 AcBrokSDUoBUXFsnI0IOs06t/823/XvfZ3ogIrAoB0KBMkSzQH2AfYT5huZcrRYRwpSEE
	 Ue+lrNXLAMVjBvV0y28WtLFvoFX0afn8liWhUqSkWcRIWp+2MGcx5nfMfCREyoMBdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241954;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x4gaJL/JMylWMiBZo7h9PW23sjJB4GB/uF11FEkcHU4=;
	b=KOmCWsaOJnvKQk4TDgHcuH6nNX8V1+lzahqGcuMJYlPUbLpGD2j/1BEez/JYWOFBq/0I
	 zNZPHHIpgcmX9cQQ3wSuJpTfQSdIeyKT/BuTVe6uHHr0sdgW9vvGPJIQ7SOxy201CcvU3
	 B/7WvsIypVMahT+TnYfNTwE9hMSgWZCx+OiVgfKOMsUBwouaS4XzSVAdOP07eyudVKsdV
	 loEXbfDTlEJMIUGQsVim3IbDdcL9Cdo5eAslN82Aay5sfXaqedrJkaSnSRzrKwcJ0Ziqb
	 Db4K9FX85J0PIag4GvTOSkg21f3VJReTQ7/9AyPIHJUv5G279ePP9Zl7ebMmzrsu9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nod.at;
	spf=fail smtp.mailfrom=nod.at;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b="B/8svaDu";
	dkim=pass header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=VVn+zC+M;
	arc=none smtp.remote-ip=188.245.196.96
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F66606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 20:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=B/8svaDu;
	dkim=pass (2048-bit key) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=VVn+zC+M
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796241931; bh=x4gaJL/JMylWMiBZo7h9PW2
	3sjJB4GB/uF11FEkcHU4=; b=B/8svaDugFjp51QGvlRgQhtyg1KkkopJ28r6n43fmU+bjLxhYg
	pPw6692G2lwkAr9aB76Fel1uF4Nt9rerT+CQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796241931; bh=x4gaJL/JMylWMiBZo7h9PW2
	3sjJB4GB/uF11FEkcHU4=; b=VVn+zC+M6czA/5nA64gftxWI7jRTv9w2NQOPswr7gf9czoBtEI
	Dew+Yw0Xm6qXwDRTqKGhI4flVYXior5XzG/T/FDYMoVreJ/xZbFxYJ8c3i/cyuLkF0exN0jKy1i
	eohVF4tO7WSYpSTuAdjj90O/j5Fu2i/HRUB5d+1W64/QT96muK/6nGQEocztmKLhagGGVZWNaAy
	R/CmbxUuGUOSoBdAkJSnSYMRNBZo9Q8iH8cR/N04NaPFE7kpN/BHjWLaUhkhP+tiObEdZ+1wP4a
	gUpR3xlJo/ILBSF9BdPcVFbN93XWQaIpN2EdoPNG/+KWUKBLunqueS/k73J3tOoXEpg==;
From: "Richard Weinberger" <richard@nod.at>
To: "Tristan Madani" <tristmd@gmail.com>
Cc: "David Woodhouse" <dwmw2@infradead.org>, "Haris Iqbal"
 <haris.iqbal@linux.dev>, "KaiGai Kohei" <kaigai@ak.jp.nec.com>,
 <linux-mtd@lists.infradead.org>, <stable@vger.kernel.org>,
 <syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com>,
 <sashiko-reviews@lists.linux.dev>
Subject: =?us-ascii?Q?AW:_[PATCH_v4]_jffs2:_free_xattr_refs_before_deletin?=
 =?us-ascii?Q?g_inode_cache_in_jffs2=5Fdo=5Fclear=5Finode?=
Message-ID: <mx6k2gpp.df426abd-d6ba-4ca1-8715-001a9cc0d9dd@nod.at>
In-Reply-To: <20261202180549.4103211-1-tristan@talencesecurity.com>
References: <20261202142230.2786265-1-tristmd@gmail.com>
 <20261202180549.4103211-1-tristan@talencesecurity.com>
Date: Wed, 2 Dec 2026 20:05:31 +0000
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Am Wed, Dec 2, 2026, 19:06 schrieb Tristan Madani <tristmd@gmail.com>:
> Richard,
>=20
> Your helper function is a nicer approach.
>=20
> I went through the same analysis after sashiko flagged v4 and reached
> the same conclusion: jffs2_xattr_free_inode() frees the slab objects
> immediately without obsoleting the raw_node_refs, so using it at
> runtime (outside put_super) leaves stale pointers for GC to follow.
> Skipping the deletion and letting jffs2_free_ino_caches() clean up at
> unmount is the right fix.
>=20
> Reviewed-by: Tristan Madani <tristan@talencesecurity.com>

Feel free to take my suggestion and send it as v5. :-)

Thanks,
//richard
