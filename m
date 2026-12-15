Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305292;
	b=pO8nBBU+IX2CtrKDJvfUJ8obkvQ8bVvbT2uGq9RG2sxr3cQXBEvk0jenAA9PFz5cy2E9
	 /BfJhdEfzMzCR087oW2C1DIcmD69o06dNT/Wl4mJRLmgXqF0wglaWlNM+FHtoT/CC7KeP
	 WJ/FE8FA5xACg5ohnqdx96Ul/R0y0Qhg+fdcbfYgA4ocNzN630WddeqiCtdtHM/qT/ms4
	 UUUDcyHCJbEto9F7+bEbB+2s6E7pe4mtk1nduQ9OyefE0172T4jWEJfrgWbTmBhGnAyMQ
	 N1AYSjrAi0r78yKkJWJjKKVhZ/te6Evkv06MoaoMAJPNBBVyVIu46NXllfLJGqJdSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305292;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=F+t9lYOgUo/pZpTOUPjT8THCza6ZGiAcd2Ez92o6CYQ=;
	b=dCMhwDh8hoqYjXhRY21lF2NpQFAmAc4d86cfgp+DYVAAJTVFvnAtGsJpDg82e1j0EzTL
	 m1hwo6DRUe35+xxRlssM1UJMLFSTDkG0NSvG+u35r5g7LtFwOg3fSYrtdIHXwdneupBHN
	 8Has33yBgVjOmTCOf/PIryTMzhvi/aX5XYv6Hq8aSOJ9cwgHrw8E7Wb5oyR4vM8hiIkZ2
	 j6XJTgGKVOVz6AL5ZnU0jXApN9cEXhBAomzyebqe9BGzrTCzZk0M0UJQ8JhPWeeUoY/0D
	 ++TZvHH2kyK5x/zF3gBWYcGHS4zvksviaWQxka5eMwVKNJKZJyN2GAi2Vcu15AonV+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V46KmYqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD4606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V46KmYqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE63C1F01570
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305291;
	bh=F+t9lYOgUo/pZpTOUPjT8THCza6ZGiAcd2Ez92o6CYQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=V46KmYqJ64+M4MPv5NDVqD0JOZq976qIQe7Wq1eVsxmVIiZBctFia0Ym+2z2Q7+cx
	 yNwaANKqRiMUS/DYdm+AxTr2QEaMnkxop0kgjceTG2hIh/upf8gPo6g368+TErm0xP
	 cGVXLSp1w0pRnmY3h9uI7EiQFmnF6lm7k9761tTAdwtqFv7r+afgPPgkU5IYKRkkFf
	 VH3NszRvQTH7ioI9GQkvV4dSggZCwM3Iq4D/YQthyoBdrhFPvNKkoES3cx576Z8ouY
	 +Cuymhu+IKptSRazG+uR+8NKDFKE/pZ6MINV8DFYG7+HRIZc2Y1oKomxQvAQwzimbk
	 PpUGadWnJyxTA==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9497a167a6aso77425185a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 19:28:11 -0800 (PST)
X-Gm-Message-State: APuU4Z+LMdoF47D79TCyQotlP/x21RKOEdeQVF/Zv1SZnBfmdiTFrvmJ
	Nad4S73oHK8w695XRDGL+wtsrjC4J9PLwfKXUSOLI0+1HRTkqGtdBz+fT4NkVLFoPlspJPWbh6R
	JXmXTZgyMlRTnIJevk/V7aaX18BRqDUw=
X-Received: by 2002:a05:620a:440b:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-94ca9355a82mr385719485a.26.1797305291230; Mon, 14 Dec 2026
 19:28:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-4-chenhongfeng0212@gmail.com> <sashiko-outbox-265159@kernel.org>
In-Reply-To: <sashiko-outbox-265159@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:27:59 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z9QNCEuR-NUL9dVr7d8CWuR+OfbYJLrUFZymfjYsanow@mail.gmail.com>
X-Gm-Features: Aa3M54pVu5CnzT7PgSCRkvW7bcDUgFcQbYP9gi3thZMaLKfJePiErwFcellKKWQ
Message-ID: <CAGsJ_4z9QNCEuR-NUL9dVr7d8CWuR+OfbYJLrUFZymfjYsanow@mail.gmail.com>
Subject: Re: [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
To: sashiko-reviews@lists.linux.dev
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Yosry Ahmed <yosry@kernel.org>, 
	Wenchao Hao <haowenchao@xiaomi.com>, Wenchao Hao <haowenchao22@gmail.com>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] zram: unlock slot before deferred zs_free_batch() in
>   zram_slot_free_range()
> --
>
> commit c3e441ee88f0ece5cd0c2b945cef9a1bbd53b909
> Author: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> zram: batch statistics updates when freeing slots
>
> This commit updates __slot_free() to accumulate statistics updates in a
> struct slot_free_acct and defers committing them to
> slot_free_acct_commit() after freeing a slot or range of slots.
>
> > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_dr=
v.c
> > index 3413ed45fcc46..184eae3486d20 100644
> > --- a/drivers/block/zram/zram_drv.c
> > +++ b/drivers/block/zram/zram_drv.c
>
> [ ... ]
>
> > @@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct =
zram *zram,
> >                                         unsigned long offset, unsigned =
int nr)
> >  {
> >       struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> > +     struct slot_free_acct acct =3D {};
> >       unsigned int i, n =3D 0;
> >
> >       zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> > @@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct =
zram *zram,
> >                       continue;
> >               }
> >
> > -             handle =3D __slot_free(zram, index);
> > +             handle =3D __slot_free(zram, index, &acct);
> >               slot_unlock(zram, index);
> >               if (!handle)
> >                       continue;
> > @@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct =
zram *zram,
> >               zs_free(zram->mem_pool, handles[0]);
> >       else if (n)
> >               zs_free_batch(zram->mem_pool, handles, n);
> > +     slot_free_acct_commit(zram, &acct);
> >  }
>
> [Severity: High]
> Can unlocking the slot before zs_free_batch() race on
> zram->table[index].handle with concurrent I/O?
>
> __slot_free() clears the slot's flags and size, but leaves
> zram->table[index].handle allocated until zs_free_batch() runs.  Calling
> slot_unlock() before zs_free_batch() exposes that half-freed slot to
> concurrent zram_submit_bio() callers, such as a non-exclusive O_RDONLY
> open of /dev/zramN (which swapon's O_EXCL open does not block):
>
> CPU0                                  CPU1
> zram_slot_free_range()
>   slot_trylock(zram, index)
>   __slot_free(zram, index, &acct)
>     clear_slot_attr()
>   slot_unlock(zram, index)
>                                       zram_bio_read()
>                                         slot_lock(zram, index)
>                                         read_from_zspool()
>                                           zs_obj_read_sg_begin(handle)
>   zs_free_batch(..., handles, n)
>     __zs_free_one(pool, handle)
>       record_obj(handle, 0)
>                                           zs_obj_read_sg_end(handle)
>                                             handle_to_obj(handle) =3D=3D =
0
>                                             get_zspage()  <-- crash
>
> In this window, read_from_zspool() sees the flags cleared while
> zs_handle_is_allocated() is still true, and enters read_compressed_page()=
.
> When __zs_free_one() zeroes the handle, zs_obj_read_sg_end() decodes
> obj =3D=3D 0, crashing in get_zspage() and leaking the zspage read lock.
>
> A concurrent write or discard taking slot_lock() in the same window frees
> the handle and double-decrements ZRAM_STAT_PAGES_STORED.  Deferred
> zs_free_batch() then crashes on the zeroed handle, frees a newly written
> handle (use-after-free), or decodes a same-page element as a handle.

This seems to be exactly the same issue as in patch 2/4. Once we
fix the locking in patch 2/4 as suggested in [1], this issue should
be resolved automatically.

- [High] zram: slot unlocked before deferred zs_free_batch() in
  zram_slot_free_range()

[1] https://lore.kernel.org/all/CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=3Dg6au1F19=
wk8DyUu6iw@mail.gmail.com/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072047.18=
68714-1-chenhongfeng0212@gmail.com?part=3D3
