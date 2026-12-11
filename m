Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007464;
	b=cqIJXljQohAkQBfeQjaFxcntyDD6h9yecTt8TULLayp9ppAKEwm7e22MOKxHd/dmXzna
	 uemRExck2BaNkBHPTk1UVkUBRWJkaZQPWfRNx4ILhL3kozRzBzns6gMwfW54RURgutuYp
	 anAh2HMiUlfTJ0sXU+qZLVZJv3j8aNGyvN3rGzTuOMeJnNaQ9coNVTe3gc6fGb5xNaGnp
	 0SFq09qETBzxZmH/fQtjJMWEFZHOKXUmeYrCwjqeOXLhQ6x+4GupT8qguGhyE6oH0Z778
	 T1v8qSPcX2cch0wr0Jrba+X6JB6nZFvMXJXvbxGcneNSyUuI0LhB8Xrk33k1WaTl0Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
	b=NQifNQ/vORK1nQ9RIIS1clkq8U+0UvXuqXhpd3QHW0+dp5g8zvtPz7ULQ5hRCFdazDF3
	 r23UmNzThdU/dB+z0YOc9ceTMP8m0DjIafK2TEnIb9hIgHNoDdYLQjxftFm8hjWJ4p3TX
	 OitnoUCjuDXW7dFmlIiLypfqMgl5VaERp8oFFSLJEVU7AnBLa/sfKaQj4RK3/zRmY/nJB
	 RXCPdg6EcHGlMSCkKk3nKsFjMSgukIPNmP+IfJUojPkT5D0PzeWDwCuV/vsFe1DEPgwxm
	 8E799J8Urv9c0/f6dTXnUCan649urOJdT2N5HBvV5izbXoHmFcDKbDNevaaggQXQzQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHK3afOq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCBE606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHK3afOq
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1277217d50.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:44:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007463; cv=none;
        d=google.com; s=arc-20260327;
        b=Oyt5CrnwXFHa9EA3Al5va4pC029yoPUFHc8IdxFoo4FbvJusw8gxnfGxdHFUaKThLM
         on31m6+kC66OwpC/Qpz1QrYR7q/cIWQfkYS7D5jytoGK2g8hoxGVzGZL/8th5oaO3LZ3
         xaoXUvGATKeAwRxOQjssaf8D+7k76Vf0dDzuByodhmsiRHtdrVmBWFKrkTxtAvzH1hXo
         cpFZ3Vx6OHR9s3C/bvzv+zPaa2U74TOtKx4iwjadWNvcqstne1hKnHhbxAQim1HzrbnO
         /EcjzOBm0H+IcELfAQfHx++0qgOFXoVgZirtYw/J/JWJnAVlHd6wliVKV31ZI1lBcMA/
         C15A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
        fh=N6fJd9nwyHTVBviLWqin7n91Vn056emKV6TFjw1VhuE=;
        b=QwSaSTuYkg3IpNiTUlH9nIDezjDZ5kxOzN08NoGpwFoYu+AnkUVg0bH75yWzwh1TP4
         gt0biVBLKEBUbpSuAqi/GqnnJ3wlQSENfPRm/IIp41y5f2tIovCWZJ4ajn4K/NoFv+KJ
         eQw18en/2a28WIUQKJqXHEfPfD8TTH4v2/peFyBcuhz+M5FdmVo9VqONy+1+lM9KOEi0
         QMKKlbWqM8H93AUDHPSqGSRgBlFxKGsPcPGB0CQ62nf8f2aCjA2K79YzeF64FGmCOcp0
         4SX4vjIuFZWIbF+UNrkGH1PC12RkoNSy3H/jNoPRhOOWuhdxWYNCkQ3C29nqLyYLHge1
         y9XA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007463; x=1797612263; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
        b=NHK3afOqafF1pzod/+YtXjzGmCiZVp0rLPAlp5+/DerOc3TXE4F8F9foFRmLwP0Cqe
         bc53RhliS/CBxe0/HTmMFS25MiQdYdG4iySlSdsdv+CQusLMA/zBL9Ozqs6or8RYXvBg
         Hu4MAswPL4VU8cDbS9oSr0r85L9291Tsll4CBnGMwXloohLed5Jvdec9GwiOYR1Wxk6I
         aMdXwjMrYVPv8Gxx9EI0EC2BvH4DPatNFwypCgp2KQUBCgGSTAJDoJuZ8IkJ3aRnIk9r
         /g8nl/478vE2DE+EjwWVVHM3DsDRsuJMjnlhVjgNu5cetw0xqkhTPqevZuwDFG415U/l
         INEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007463; x=1797612263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
        b=PkTdECWNcXSD5tta5FYKqbrON2k27m9/eozPSvZre9KNPJlcZL58BXjIxqjx8Lbu5C
         43ILfjFW3eRLTscB0KUMQFD+gQfsXjL9acMkKkg7EGop2s9GEkjdIi7AszlWmrcNToeJ
         iIFLF6E1rVMh5WgmDlIfqr6BKRRsFVYBz/T1x/8d06A1MWd2r5tPXj5JhKX18nLP47J8
         4plfV5x0Ag9d8RClT8xFBOMRA1UNE/COycBY5U+Ay8OBnOKeht3asiuDfYTldpj8szLl
         ZOaAFPHZahX73D+5RkW1ZVv3iWYBB+3nXqWjskF6l6B79QJTWsSS7fUYv7bx9fkTdETv
         teNg==
X-Gm-Message-State: AB4q+uFPRQKD/vFxOv3P0fcVqQUvwz1LGQyH7Ozl/frA4h6lnVYUDNUU
	AKBkHK7KkEs7up0ahQCI8+BUXbOTyV91IXpECjgwy7+DpWATdeLAavwHHSIe0SrIJhu1Arp486s
	ZVUaFZ7/jcA7mlbQZsdPdeHuMiDYrdt0otboj
X-Gm-Gg: AZFdTZcWWpB9AGgrhQhnhFEkpUcXwV4zgJYpghCh1ShfBD31+78fNt0a+byRDDY7lJQ
	gU9QLuFc1ypSCQpwRDru2lTuaWowEO6ninrN/jnm2vdeKyruKHwtTr/UJ2nJj36d4tOAEsOVQDy
	Lnin4nRYbWfxZnf2PhwxAQRb1WfkeOSIRZA7WCK2zde0ARWvFIcYo6L/nuVC+yiEDWXO16PSfbY
	KNiUs7PU3QwUG7BMfSIvX11tvVA+gMDMLVBoeyBwZ2imWGvf3wi4TDxJVe+qT4iW3W2GxqH/jU/
	ea7c9aVzU1f9u0uh/N4Ts1tLDi0Fc/giIBQyng4qMvT4WH5k9PbT5Y9kysUB90DeuaWI2LcULJy
	Sp2L08FvZFFRvjoWBttBkhpN2732EPk0TcKE72mwfinbaKgppzzTncg+s3zcUDFyaS3s=
X-Received: by 2002:a05:690e:4004:b0:67d:c50e:566d with SMTP id
 956f58d0204a3-6804ffff8f6mr1580412d50.19.1797007463232; Fri, 11 Dec 2026
 08:44:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211155923.77140-1-laoar.shao@gmail.com> <20261211155923.77140-3-laoar.shao@gmail.com>
 <sashiko-outbox-263926@kernel.org>
In-Reply-To: <sashiko-outbox-263926@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Sat, 12 Dec 2026 00:43:46 +0800
X-Gm-Features: Aa3M54qPdwvCq127yE4bM8l0H3_yF0DBRYRmgE_3xjEuEIdgX1c5yky7Ll4z_P0
Message-ID: <CALOAHbAPuEgnKUKn2uD3Ac=P0_i+FQMHxUfX3WHTL8MwG_2a7w@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] livepatch: Avoid blocking tasklist_lock too long
 during transition
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, 
	joe.lawrence@redhat.com, song@kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] livepatch: use preempt_disable_nested() in klp_copy_process()
> --
>
> commit 0f6ab71b478473e1a1ce7f5e8b2a9b3ab8bb983d
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> livepatch: Avoid blocking tasklist_lock too long during transition
>
> This commit splits task iteration in klp_try_complete_transition() into a=
n
> RCU read-side pass followed by a tasklist_lock pass when all tasks appear
> switched, and disables preemption in klp_try_switch_task() and
> klp_copy_process() accordingly.
>
> Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail=
.com/ [0]
> Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
> Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimbo=
e/ [2]
>
> > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transitio=
n.c
> > index 77ae96304682b..943a6b3ce4b4c 100644
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
>
> [ ... ]
>
> > @@ -692,17 +715,30 @@ void klp_copy_process(struct task_struct *child)
> >        * the thread flag was copied in setup_thread_stack earlier. Brin=
g
> >        * the task flag up to date with the parent here.
> >        *
> > -      * The operation is serialized against all klp_*_transition()
> > -      * operations by the tasklist_lock. The only exceptions are
> > -      * klp_update_patch_state(current) and __klp_sched_try_switch(), =
but we
> > -      * cannot race with them because we are current.
> > +      * Note that a _running_ task can get migrated only by itself.
> > +      * It can be migrated by another context only under "rq" lock.
> > +      * So that the disabled preemption is enough to see consistent
> > +      * values here. And no extra memory barriers are needed.
> > +      *
> > +      * Disabling preemption explicitly is only needed on CONFIG_PREEM=
PT_RT:
> > +      * there tasklist_lock is a sleeping lock, so write_lock_irq() do=
esn't
> > +      * disables preemption. Without it we could be preempted between =
the two
> > +      * reads below and the RCU pass could switch us, tearing the
> > +      * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
> > +      * tasklist_lock already disables preemption, so this is a no-op.
> > +      *
> > +      * The only other updaters are klp_update_patch_state(current) an=
d
> > +      * __klp_sched_try_switch(), but we cannot race with them because=
 we
> > +      * are current.
> >        */
> > +     preempt_disable();
> >       if (test_tsk_thread_flag(current, TIF_PATCH_PENDING))
> >               set_tsk_thread_flag(child, TIF_PATCH_PENDING);
> >       else
> >               clear_tsk_thread_flag(child, TIF_PATCH_PENDING);
> >
> >       child->patch_state =3D current->patch_state;
> > +     preempt_enable();
> >  }
>
> [Severity: Low]
> Should this use preempt_disable_nested() and preempt_enable_nested()
> instead?
>
> On !CONFIG_PREEMPT_RT kernels with CONFIG_PREEMPT_COUNT enabled,
> preempt_disable() and preempt_enable() are not no-ops; they manipulate
> preempt_count on every fork and clone while holding
> write_lock_irq(&tasklist_lock).  Using preempt_disable_nested() and
> preempt_enable_nested() matches the comment, avoids that overhead on
> !CONFIG_PREEMPT_RT, and keeps the lockdep_assert_preemption_disabled()
> check.
>
> Also, on CONFIG_PREEMPT_RT, the comment that klp_copy_process() cannot
> race with __klp_sched_try_switch() because we are current only holds
> because preemption is disabled around the two reads, since preemption
> between them would enter __schedule() in current's context.

makes sense.
will update it.

--=20
Regards
Yafang
