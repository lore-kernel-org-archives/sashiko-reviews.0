Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285874;
	b=0fovT/FEHSCxwUZlawMmZSKqGIZmG9Wxfhr8Y8clZWVikNx2S2AO5nIUdPK6K9RdCgXh
	 F8RpU+U4Vm4s0JMtQBt4DhFMzZWdXVrlOwN6wR65pMOOvL+hinOJq13SqcIKg9nUWoba0
	 bGqDtbv+MKE7LpUDvcy1WXTGxgjSsBzrezQiitOl+rmYDQMePY93UjcLVbCpFcKtSGxuV
	 xg4AcH1doQxzKkzD2kpGgchJoPvIlO09TSA2R3y9JNSfkiHq29yXfLi46yVNHkOY6S/Vt
	 ROjoUSiKop8LPiFT57sWkCuR2TOWcAM3wr5KHUfdfzQt/rhYBiIDP5H0b4UXdaJZu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285874;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VE1rqTB2gEvzvJB519xKqO2nJGTyfBY7ED8XSXXrFbA=;
	b=hmSV0FS8zNQZ5d2/HCfHMjT2pnpgKg0vmLgkUEy+DZnrbsKolOGj2KRju7LW+xaX3a2p
	 NAgW06eDzbYe253p+Dp46mPvUyPTzeVmLIw78onj+jD7oTR7G1lLp7/21JumjpsIrsmiZ
	 qgEYsFW9zxLltDinAxfGLf4H7++TgDGD1dFMuWc6s4KLOr5IUyOM9R6izYjYlUppGqyv9
	 AOzT5Be+73fgCEJPQEU2GoUN//UdQSvOFPBWOpWzGSLeBMqKkUhV685dufTWV1fzZPjcE
	 KrAQ5mPe6xgoMohCMivYgAnBBE4MHyzKfR1F4MRmZDHWm7Z1nnKrz9XeHgCV0twfAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMBVJEEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A157606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 11:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMBVJEEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2040C1F000E8
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 11:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285874;
	bh=VE1rqTB2gEvzvJB519xKqO2nJGTyfBY7ED8XSXXrFbA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NMBVJEEyX5XWhPtbQUc5YyaFVymL+70FzBucKCzByhbQlMNHfqrdN26RqBrguR5l5
	 JzpPBvx8UFJ5EkVhtrroeD+CxiboWEbmDIEicfAVmdOx4aGzsRnpZszzDRGaQU0VoP
	 qfQDaP9NSH19o/+UZxuG+cMvl2RGwOJgOWKW/Lsdi64ksyyac00lFCxbtMFF7Nhtmz
	 N5in0AzCYIt6bFeiXTWhQnWAGDJRI60hE3HLYv8cC9LyrklSaxk9105IA4rN98iwrC
	 n7/hUhkfxrkV3/lzV8570QSfJ4OM19Tnzt/k6F3D1aP7sHl6vjtQgCIUxeA6YRO1Py
	 6mKf2q/5ww0HA==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c71ef500aso325607685a.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 03:51:14 -0800 (PST)
X-Gm-Message-State: AB4q+uGCvD0MyzreKZY10MgGD0uNdU8hBWOmRSYhme2f1Knn2mSZL7/V
	rQ5jSjXfiUhwoi40IHBn/hFJLaf+GeEyYGRybRxjSoTYxLAHyjbp24W+Qsmw134jGYAmYE7vtce
	LCZsZkQPYg1vNuMQyxty6z3EokpxWtpM=
X-Received: by 2002:a05:620a:44c7:b0:952:bf5f:e38a with SMTP id
 af79cd13be357-9562d1841eamr2405138985a.28.1798285873375; Sat, 26 Dec 2026
 03:51:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224063133.2723749-1-vernon2gm@gmail.com> <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com> <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
In-Reply-To: <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Sat, 26 Dec 2026 19:51:01 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
X-Gm-Features: Aa3M54o9ALNjmkaG53_i6wJlB3dIy9W7SQFtNt3RBtpX8TAK6At-SE513E41Kxg
Message-ID: <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
To: Vernon Yang <vernon2gm@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org, 
	kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, 
	suleiman@google.com, oleksandr@natalenko.name, linux-mm@kvack.org, 
	Vernon Yang <yanglincheng@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 7:27=E2=80=AFPM Vernon Yang <vernon2gm@gmail.com> w=
rote:
[...]
>
> If we also want to fix the pre-existing pollution the folio's memcg (on
> a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
> simply send the following fix, so that it will also be easy to backport
> this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
> aging series. Do we want this?
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f3..6a89fa7975ea 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4693,9 +4693,11 @@ bool lru_gen_look_around(struct page_vma_mapped_wa=
lk *pvmw, unsigned int nr)
>         lazy_mmu_mode_disable();
>
>         /* feedback from rmap walkers to page table walkers */
> -       if (mm_state && suitable_to_scan(i, young))
> +       if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
> +           suitable_to_scan(i, young)) {
>                 update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.ma=
x_seq),
>                                     pvmw->pmd);
> +       }

I don't think this fixes the problem. We need an exact match
(`task_memcg =3D=3D memcg`), rather than a descendant check
(`mem_cgroup_is_descendant(task_memcg, memcg)`).
