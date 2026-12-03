Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284178;
	b=Bn9B0V5qaBCbbBMzwfAUgRqBB8APCTcChkoUYGm1be6ARES0vshB/rJP5VSQ/fOe3AGC
	 EX4tkg0531+gpxY3B5DLWoXphR4PFcnD2SsF7kwbhUhGSip6D3E0LGOsMpI+ST2IVcklU
	 qStuNETqt3vo5FWCMjtufhUDf2SO8Q2npRd+3/hw/FWmr1itLmSR4RvAKXqlHOjWnEwgH
	 VkmYTXvExOAuIKdlxlQHE59DishHbTtI1lZjryG2ZJQhvc6YHB2RxaJ0iYqMaWv3Fz1lb
	 GNcVjBEgf8hppM+2wy2t70esU5lV694jy5DN8Qn8hfBxWhDOS4sP29VxR5DBJn/JhVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wfZX3pAumKbLNbGcyiEcGe+oRdwamba9yxNwwcKVG/U=;
	b=mvzgCkLD/MHaAiFJ6uf91yihf06ZJU4rgW6l/TwlRPk/cfwwKOtTAt6CH790bxnXPSaQ
	 otztIb1MPh5WT+R6PKrAuVz2uk0oGyiUywqoFC1HZXbSBfr+wM920KlPQb+Lfq4e4u2jR
	 S0KxOSHQRObtEGhHf5DeoZ1mey0SxuJzPiiNO0+X38a29JYzcmwWdH7+4IBRuUodCkswg
	 hu6ZuXBf3CfZ0gUkGW1wv8pLQ1snUseYsvmlwypDbV9eIYYhahuUquXrGI3Yu4UfHqqau
	 h9DcMuBdzMpI6BPr+15OH6W9xrI+cXMamdxL2zP/Jl7j2fobyfBHee6L5Fvdidf+nDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LFvUkBQC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685CA606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 07:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LFvUkBQC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so21296298eec.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 23:49:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796284177; cv=none;
        d=google.com; s=arc-20260327;
        b=rgSAOm3igvAiWn0PDmTj/FHZoHlAbssWZQx2LBiLq7g0PGd2vFyQIVKG4pnQZEAfof
         YhO+q7800MBAG4RDRE40ixmtLoUaoseGqn6TrBQOa1jvNfhIkwTHc7ZzaK/2Q4v50qup
         cl/DnEDkmnPsqYU1cvdZEfiSohHEhgAxpvYStbulOWqbKlWhOTjft0fIhdeMY9un82Fs
         MXQzPslU98MilhqN7nFRrdml/htOHJ79GVgit4gHkl9AOhesSQOZnE6cZ5cg2iZAlzOL
         kDL5JenSL9/bj4iO66Jb2zmxTz/C5vzLoks5EJhfuW+oLm+8BIlUeTXi6ajJT0il+vVL
         F78Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wfZX3pAumKbLNbGcyiEcGe+oRdwamba9yxNwwcKVG/U=;
        fh=zJ8jRB5H1M0gYKLaKd+Mo+3x6jjfuf794UB8etL3UI0=;
        b=Rn/RGjhCabQNHbEi84SmjWYVs9y0RgPZkO6DNWWd3Vpfr/H53KH7VjCe5zWL/7J5ti
         Xr90+dNwSyYXOJ8nD+diT7zbwqgpk0bKTuDnlFu3VToq+8mKQ0WoEU+NUftDxjw00Xls
         FzWrc4wpk9FBTIxfYAGkZ8bcMxFBy4cX4nBerRnXgE5ahjJeShv4PiUz+16ZGdRCFphI
         Ayb0o3Cwao7CJq+MoKoeWcXKnHx7a9Iqt0jDgfqSEFv8aAj7lCHTzRhm4bLY2SLjJx3e
         /5aa2+yEs0lamhO2a3uQRaDVa9+1VmoR/VbeV/rUaUItkjHPsqAvAZrJJtpuwOM+XLD+
         KPDQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796284177; x=1796888977; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wfZX3pAumKbLNbGcyiEcGe+oRdwamba9yxNwwcKVG/U=;
        b=LFvUkBQCliH4z0WxQgG93PvQvJ8lbTm7zmEDsLOCk6Nt7GBqs9aKxDdYio17Zqs9on
         EWXuIWexrdql5G3rK26h0vYK2Q1XvU/a60kDDH2H3pIlX8xwVbije9ITNUhyhKapw0os
         r8YbfZqm6+YpdKqoKD9qsFuiKVZMfY0z8/VBQVsSzwIVOGmS6TappzU5xPcTp+oLQh1o
         TBDBmczxXdEFP4CNmq7FOKGLymtgPIvH895dkknkZUBhKoS2mE6qqGsgTy8PDGMdLySi
         bAVY/VXg/N2vVr3YqclFQxitFiNYo4bzTEgMIuvky2ezI6A/+Y6xmBvGYR1WgZDFaqfg
         5ZPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284177; x=1796888977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wfZX3pAumKbLNbGcyiEcGe+oRdwamba9yxNwwcKVG/U=;
        b=bceR7ASDrvwQrGU0ZCYHf7Z2YLpipvowAy1326q064n5xwGekDb57bzC4P/6u4Cm1Q
         bZAyMwcGSV58hocPdvDdnTzspD1cqUo+uJ9RHPlrkK7Sh/vsMwDkGmUcEMFX2WumE7Ff
         UqYfT1c2838q5PPJo3nDiAV15fpzNfG7baHH9d3MPLXcOMuESZ2q9wEqUz1az1WIAUhK
         i58rOz7Biolv3AI/FzK6w/wFh8+vbcKOJ5fVEHjvnIRwkDSyjogu23Z/3blmah0VhxGD
         oVovusTy8aP6nT0dbGXyALMPZunFuTl/oJ03Z9ml3H2KyqmojGi/GVw7uhPbzoUOFHsp
         3H8A==
X-Gm-Message-State: APuU4Z+uPza5zil9m1U0wmokojnJlbmX7Lb1kXf4eGdCaLWKW0YO6yff
	ZT/42rPIH9aJJQDXvV+ybIy1IipgYLnHP2AaWiIJEnyEEkkiRj3Wtsa2IAQscXKrGtpb5/XgncQ
	9vKLCS6I+jkWF+y0z/Ln3MyehLQx0UKBY1YZNT/Mt9Z/fC8V/LwAlFTgjKg==
X-Gm-Gg: AZFdTZflQ+107IuWrwM0ao1B58RqoFSw6uExa+co7eHknzOo2ZUwxMZm2B4TmcCznxH
	6fscFp4QfLZ8GZLogmV6G5YgtkJFxyNawNTGYFtx9pevWpBCNjnxUQ/2h/TCkXhnXmXZVEMM25S
	EUdaWAc8U1azs2FMGgFbUlB2mJLcE+sNeBzPktci7eJZ4kssn8fnycijfKeOV1rseihXgIjXA7j
	w7WrvAqQYlpFVpcYlVrUvR7iX+oza250VJ7osUi+tAnTeHQ2Xqggb0dKUZC5j0soYaYc2X8kfqf
	Kfj+yJilZT7t59vNlNnOEFLd4pYZVrGPG3V9j55aTcCMVk7EKzRy4+QpF7wtcoEdMSezybO9zaz
	XwfKr0IiiC7oCebk0k1OffbnAR2yI7wQ1SrILRA==
X-Received: by 2002:a05:693c:4199:10b0:387:44ca:2d6 with SMTP id
 5a478bee46e88-38744ca04acmr1036279eec.8.1796284177390; Wed, 02 Dec 2026
 23:49:37 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203022139.1022927-1-amit@modal.com> <20261203022139.1022927-2-amit@modal.com>
 <sashiko-outbox-247022@kernel.org>
In-Reply-To: <sashiko-outbox-247022@kernel.org>
From: Amit Prasad <amit@modal.com>
Date: Thu, 3 Dec 2026 02:49:26 -0500
X-Gm-Features: Aa3M54q8mY8VzQBJ0ZoIdQRg-HGQ4xqhnRmr0VnR-hAvSvHmu7NQY5vOzjdVwi0
Message-ID: <CAOZ=hg6csukHEbzx7y+OxJE0owuDf3eK=AAvKahjD1Yw7jE4Ww@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
To: sashiko-reviews@lists.linux.dev, Alistair Popple <apopple@nvidia.com>
Cc: nvdimm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can a PMD-sized copy-on-write fault with a short source map commit an
> uninitialized 2MB CoW extent into the inode data fork when
> dax_iomap_copy_around() fails?
>
> In dax_fault_iter(), dax_insert_entry() associates the newly allocated
> destination CoW PFN and installs it into mapping->i_pages before calling
> dax_iomap_copy_around().  When srcmap maps less than PMD_SIZE (such as
> across a device-mapper target boundary), dax_iomap_direct_access() now
> returns -EINVAL, causing dax_iomap_copy_around() to fail with -EIO and
> dax_fault_iter() to return VM_FAULT_SIGBUS without copying the source
> data:
>
> fs/dax.c:dax_fault_iter() {
>     ...
>         *entry =3D dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_fl=
ags);
>
>         if (write && iomap->flags & IOMAP_F_SHARED) {
>                 err =3D dax_iomap_copy_around(pos, size, size, srcmap, ka=
ddr);
>                 if (err)
>                         return dax_fault_return(err);
>         }
>     ...
> }
>
> Because dax_iomap_pmd_fault() advances the iomap iterator whenever the
> return value is not VM_FAULT_FALLBACK, it advances iter by PMD_SIZE on
> VM_FAULT_SIGBUS:
>
> fs/dax.c:dax_iomap_pmd_fault() {
>     ...
>                 ret =3D dax_fault_iter(vmf, &iter, pfnp, &xas, &entry, tr=
ue);
>                 if (ret !=3D VM_FAULT_FALLBACK)
>                         iter.status =3D iomap_iter_advance(&iter, PMD_SIZ=
E);
>     ...
> }
>
> xfs_dax_write_iomap_end() then receives written =3D=3D PMD_SIZE and calls
> xfs_reflink_end_cow() instead of xfs_reflink_cancel_cow_range(),
> remapping the uncopied CoW extent into the file and corrupting 2MB of
> file data (while on a failed PTE CoW fault, written is 0 so
> xfs_reflink_cancel_cow_range() frees the CoW block that dax_insert_entry(=
)
> already installed into mapping->i_pages).
>
> The follow-up commit "fsdax: iterate over short dax_direct_access()
> ranges" updates dax_iomap_copy_around() to iterate over short srcmap
> mappings, but this commit is tagged for stable and leaves the fault error
> path in dax_fault_iter() and dax_iomap_pmd_fault() broken whenever
> dax_iomap_copy_around() fails.
>

I can reproduce, though the second patch I proposed resolves this.

Alistair -- any opinion on cc-ing stable on that second patch? Alternativel=
y,
I suppose we could add a check like this in dax_fault_iter():

+       /* Fall back if the source does not map a whole PMD. */
+       if (pmd && write && iomap->flags & IOMAP_F_SHARED &&
+           dax_iomap_direct_access(srcmap, pos, size, NULL, NULL))
+               return VM_FAULT_FALLBACK;

i.e. if dax_iomap_direct_access() returns -EINVAL because of a partial PMD,
then ask the caller to try again falling back to PTEs.

Amit
