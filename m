Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825298;
	b=DzlovnpDkpSgdG2ce7w7yX29U7xQyJ3oXcQF/7gQX3Yg0E3OWn+tZfiN7EQrUbb0h0uB
	 CYHaF8H/2vOmZ6Lo45kRTjKMWZ9lkGF+rldqHVJUPzB2oGeIN+qEJGR3UvPuWMVjt6C32
	 MwFzuC9bWDj1LEhZWN9biPVjKQECc4ZE83LJzOsRFz0gocEAyRbwKpvKNbo9KtPKeyEAm
	 ErgZ0V2pTicVPr2CnFNLUcGOvoClFbaWkVJPIhCQJJGb6Ms9vPbuYBfq4fVrW9zNx+grC
	 VJ6ItocqX3Uph1V/tV7WMgX4dQPAdSn28ogizzaso8DHxxt9Scov4AfMyVw2H31GcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825298;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qMOaYIFCQcfJUlpTLOuxKFnnJSgI3Vlcef70mRBzr74=;
	b=OjZtaIfixW+u1R3y/C3eN64si5Zfs368wgVl0DfVf8z2/RIUg6H91z8Rzmjr7oUB6umA
	 sUvAC6a3ZIu3E4L67E/xQTmZsREm1TM49gkWOeAQBfOTIGO4NbesKzClVo5B3dXBxiiwj
	 9rnq0z1YtZXc+56lvkNh+6cWSKGYuBdQTBguoNpJUZX3LTW8TD8JY1SCyLKjzp1c3O+AN
	 bdt+vYoU72Ql0OTKOkwGsn1YESkgi2DBLzzn77t76sJAxKfWySsIAsdEnMMIFkRpR7VTv
	 iUPeMFDj6TloiSU68iU+gtkOtNf0DcK8JUDkx9aPAiROK91xvTNr+0bCoZlzwFf0x6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE3o7FWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5631F606A685
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE3o7FWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEC621F000E4
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 03:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797825297;
	bh=qMOaYIFCQcfJUlpTLOuxKFnnJSgI3Vlcef70mRBzr74=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PE3o7FWWsnBGttCKAYX6xSIneUkuKn8iLCrepxhZxwyc/9U3wGwyC5Uo9zjiqrFEl
	 FM6PIpenfzm9HXq8rTjFIfA1dTvHPfDhIYlL/zzEub8WD4icWyUHpgHoxxk+WNPWlW
	 4IXwts7lnO0ad3EPkmRuk5VVrdWcukL4/K2FA9ohiJFEZdsXL2l/G0YGoRqpCbN8Oo
	 bB5xGELDan8NSo/AGMZjkOxRyPJah6/bj6/5S5gO8e54ET8db5tX++jQXvfCxyOdNG
	 vqs6bHHU9GVeXg2qZrunKb+ncPH0Vau3bCCMF5XDt2J/FxRVpmqMV98tM+gE5gR6/C
	 LxdqB8p5sNZzA==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-954564905e3so40358485a.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 19:54:57 -0800 (PST)
X-Gm-Message-State: AB4q+uG3MuyZ/G8myYQCxKCvFRl6JQFi9MP+Z4ikNpLnLc1yU3ES2BSe
	57HqdhxcIlwaBU05hDpC0NkoB/j0/P+98/yVb7XMtiNgMXUss8qtrojY2tsMfoI1r5eQu5Jk090
	AH3HzEbsuY+m9mKhadxMEUhYekR5FjvM=
X-Received: by 2002:a05:620a:440a:b0:949:75de:b222 with SMTP id
 af79cd13be357-951dd4bd861mr1109739885a.26.1797825297227; Sun, 20 Dec 2026
 19:54:57 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221010121.157247-1-gshan@redhat.com> <sashiko-outbox-280807@kernel.org>
 <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com> <afaa042a-6319-421f-9f1d-d15bfa6b22dc@redhat.com>
In-Reply-To: <afaa042a-6319-421f-9f1d-d15bfa6b22dc@redhat.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 11:54:46 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zqU2BuYjcBy-+c=FPZobWfnaR=e3Oc_K-_-k17c45AXA@mail.gmail.com>
X-Gm-Features: Aa3M54o-JsO6iPao9fCGnPnGBZ6Km-dxgJiDhKQ01xy2PKwvr6Uohvt-G-4bjYc
Message-ID: <CAGsJ_4zqU2BuYjcBy-+c=FPZobWfnaR=e3Oc_K-_-k17c45AXA@mail.gmail.com>
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
To: Gavin Shan <gshan@redhat.com>
Cc: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
	akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	peterx@redhat.com, fdeutsch@redhat.com, shan.gavin@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:35=E2=80=AFAM Gavin Shan <gshan@redhat.com> wrot=
e:
[...]
>
> Ok, I overlooked your comments. As Baoquan raised the same concern in ano=
ther reply.
> I think you're correct that we need revert this back to the original code=
 prior to
> commit 6cbdd9726fb5, as below.
>
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -953,13 +953,8 @@ static bool lru_gen_set_refs(struct folio *folio, co=
nst vma_flags_t *vma_flags)
>                  return false;
>          }
>
> -       /* Promote on second access */
> -       if (folio_lru_refs(folio) > 1) {
> -               folio_set_workingset(folio);
> -               folio_set_lru_refs(folio, 0);
> -       } else {
> -               folio_mark_accessed(folio);
> -       }
> +       set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset)=
);
> +
>

Yep, we need to do that. I also did this using the new APIs [1]:

diff --git a/mm/vmscan.c b/mm/vmscan.c
index daa7e37c2236..e82ba737c028 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -952,13 +952,8 @@ static bool lru_gen_set_refs(struct folio *folio,
const vma_flags_t *vma_flags)
  return false;
  }

- /* Promote on second access */
- if (folio_lru_refs(folio) > 1) {
-        folio_set_workingset(folio);
-        folio_set_lru_refs(folio, 0);
- } else {
-        folio_mark_accessed(folio);
- }
+ folio_set_workingset(folio);
+ folio_set_lru_refs(folio, 0);
  return true;
 }
 #else

The fundamental difference is that you set the active flag in
folio_add_lru() if the folio is already marked as workingset. My
version was a bit silly in that it relied on the workingset flag
in lru_gen_folio_seq(). Otherwise, our approaches are essentially
the same.

[1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/

Thanks,
Barry
