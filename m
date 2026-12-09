Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785559;
	b=KY0+hYLEIQ8lSJdRn4BFv2JHtCkhsr+hepjFFB+CBX5/VYx0pOucdd8GOS/PsRqYXRib
	 liDIunKPcrU0hd4IZJ/RTjDsff7PJwOgCuROvCiRHkU+eTlwzWKBDIAhq+vqQV4rmuz0r
	 XbQ+iOhfL17xXZeSbjzyAWZxhyw3ul4aKyWyaz4Kh+x1PaBalD/vetMOGd/AkeoDjqeWD
	 GReoFQfVQQ6w04RLiVwkWlordGyToTo+9Ib2M8sR9ikXalZ3PV21WvVdYL1y5uQx1UEbW
	 F3DK8u8HWpwdopxtO9LZ56G5BtoAngqPdzzNYPAcjLKiwSfyPVa9OHO+1xE+x/zcg5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
	b=D9CFb6hNKq+u+sH6OC2bBtnbak/xhi/jW4aow8Gpa1zjYLl2CGgThskpou7uUOjTkgyJ
	 hkhrhg7R4JdqsCAoJZrUttl6tmwCIHxA9PhVTVHmkBrorpNhpOFYpc2CAMXviadyhdqYs
	 BPqFitDc3gS/yXv0G5836WPNTGHc/CopZNJ6SHctNrYtfFvvg75SVkoKk1Vg/Qr8hKkG3
	 rzboPlOqAGwwSVXWZZyoqH+7pMSNvFXjw67EGPDD0wHI3vS2YIIKZYyEJutQzw5mujduC
	 mxEaDen3f5XTua+7pvhBGfvwxA6V+7bwWpn886iQ5N8y7DYK1Wiqs6620w2gF5Kvrgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eam81JmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B55606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B55606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eam81JmG
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54492d8a988so123991cf.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785558; cv=none;
        d=google.com; s=arc-20260327;
        b=AgXVidbqn5YFer+ynXj82fWeVaIvmIJaMUNNyHIXJl9Q4Uyg+CUnvSZW4fluB4mWd+
         AhnwmYQKLJuIdIImbcZ798j1D71PPMuKawV/Yd27echZOiHhgIGMN+nOt80BilKOgUex
         bQIycSl9R//0MOwLyZYCNtLnMOkZkn3HQoGdkfvtXuaYg9ZgosSpEmWRKNomNinSFutu
         ZTjPSqjSOCMQqazpYK9E+1HKfjydWhz0d5wRnfiqV7ONcWAPGXkuA9V3yut1pQqVJnut
         8QPq6jcvrGCzuGu0DdVFwijPBF9GfyajF7M6oqDT5nOcDHmtgarujtRgR9k/W6Os8ik1
         j9cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        fh=OaXWKXIwtMcifLWtfRD6zrLwSCwVaL8XNKdWKTgS6Jc=;
        b=ow7rMl0ffVXAYrIeirmXAm0OOQdzPR3+1o0ErAJPKxEExJh5cmC9XB6PpKxkUnd7K5
         4HKyfBW9pgcNqr3zkGDKXwTFkFw6CiEh9YmX5fASuPvazR/soFHvQMfckfzS2pOq87y6
         OQE8FHgfSZLLedNtk0wyjeSpKzFwL7ml0Wm0IG5om28KQESk1fdI8kxbmgkXc+cL5rfs
         JZOJEdWCFuMqVD8gnhr0GrP+AfQCeNtFRNrJnlOZSQXHXAEi/wwPdgbI/NJqFZpt7I8M
         RhkpSP9kOw4/+mBP5p2o5o+46tE7cT6IK7hQ/FI2vYyQ3+qBLCSoUcVJHYig0r8XI80J
         NzPg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785558; x=1797390358; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=eam81JmGKJqFSl/HjSGZCMZuCinKoQ0IvyXpkTPhd6buznamU+xhq60Glf3iOOSEtS
         FKn8BmDEuBmi3nL9X9iHLKigsdXaJ1oZZvhFxCaHE+BFznpVWCeD1H43HnGf9DJSAkzP
         AIQmJ1LzUfOBxQl+2/+VQJOS0g/BS4DwGwZ2KncLr0vqhiFm6YTyaYbaxC3HJMNM9jrS
         2u7SQZIvSAzzlV5neDH2v+jyYIYk7UzxPj1ELSaCdiFeWVUhv/AxzIOuxI8Bu3gvn5yY
         LxcoF1pcFM8Yv2aAEgtvXLpWT68fyXT3y0O9B5CSXaNf8jPppyxL5Y5/gNON/syrTLw1
         hb7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785558; x=1797390358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=Neui/2HokdOM7INyKBIL3RZQutA5LpO4lr+ElfHD1aIXXclcFCJa5UKP9jSCpwIbE2
         p4GoIl3ocjIaucyOSHeNwp5kJX9A9HSKvz7RsCbCISE8jOLpaKT5uYPbauvkQ0Z67S3P
         c20I/uwHJi6bzDGajTdFd6BdkCLH+2sTbZvGihSrLygTFbN1JCF2gCiVX2SOvPOmGeRe
         2614WOoM5Gzb8PfkJmFDgspKdaU3rIZXcnOUgGtu9wL0kDowF31E6KkjhpuYCWjc8L4n
         TOuwNHe241MDzkbJ68fZsNLxwh8YLLZ4xwKBd/vMLaLgj93T8sFC68/UeRHzFpLERUjT
         kD6g==
X-Gm-Message-State: APuU4Z8tp5Nidhdruumqonb6QYZ7LiNbbmmM8uT5hTc6gQBqcKopfPUq
	YQcA6KXpe2jeWVDJ78m2Jyj83rO3f1vuyTEdp5kl7qWxZUOfWM1CuhINExZyVD3Sabpg7Ngp0ud
	QttVtKOmlKkBpVEmwJ5AvpfPc4DLpU1TCRWWiubGj1LsYdrBkXE1szCqmCO0=
X-Gm-Gg: AZFdTZc+snSyy1FJqGAUjBxA0m29rA21Xa3LR/P3DkHGunpBfdYIUkb3GxrIj5DD79F
	nAfCGI9gpgAWOfdy6S3QKgeZlUOG2NoXuG7Kis34VdEAX1Kw2x/InAB9uNERq/Dqr8wldIeKGXp
	tre6foqBN4A6yWSdTGjv15eBlMZKABfyu/l0dX2JBtbv9oXEvL1HiCnDdmc5y+Qc5LYVaMVuUC4
	QF87SJM5JA3zGUEaihUgd87MYTN8iprfHEQxdKl7Wr2GzWlRSmEJJ3IGu3LG8qc+VkfTn+lbg4p
	51zTwek2L3lVEVWrt6M71b7+ycbZ8nrE7B8Fl4IAS/PQ1aQygqYQPVr4JpDEOqwnwODGBUw2LU/
	b1sVpDpXx/dnnstMEuxhBbLTL5JMNlojvpx/ZiwBKdmg33OCDWTy80wM72/Sx23R6a3kuBZtZLA
	GRkEgZiWIoT61jIUGUh0QdSASr5pQh9vQqwXv1Zw==
X-Received: by 2002:a05:622a:1e99:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e806e7f5bmr2403501cf.19.1796785557364; Tue, 08 Dec 2026
 19:05:57 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com> <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org>
In-Reply-To: <sashiko-outbox-257902@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 19:05:46 -0800
X-Gm-Features: Aa3M54pkCzcTpz1M5niUp2HMaCV25dj4jAB_HYdnaAbJcaDzNO-EYIio5Wu4tv4
Message-ID: <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	liam@infradead.org, vbabka@kernel.org, hannes@cmpxchg.org, 
	brendan.jackman@linux.dev, ziy@nvidia.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, pasha.tatashin@soleen.com, 
	pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
>   module strings
> --
>
> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> Author: Suren Baghdasaryan <surenb@google.com>
>
> mm/show_mem: avoid unsafe locking when reporting allocation profiling
>
> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
> where unlocking the rwsem is unsafe.
>
> > diff --git a/mm/show_mem.c b/mm/show_mem.c
> > index b938cbcd774a1..503c94faa0c00 100644
> > --- a/mm/show_mem.c
> > +++ b/mm/show_mem.c
> > @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemas=
k_t *nodemask,
> >       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_p=
ages));
> >  #endif
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> > +     /*
> > +      * Prevents concurrent reports from interleaving. Use an atomic i=
nstead
> > +      * of a lock to keep it valid in any context, including hardirq, =
NMI,
> > +      * and on PREEMPT_RT.
> > +      */
> > +     static atomic_t mem_alloc_profiling_busy;
> >
> > -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> > +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >               struct codetag_bytes tags[10];
> >               size_t i, nr;
> >
> > @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask=
_t *nodemask,
> >                                                 ct->lineno, ct->functio=
n);
> >                       }
> >               }
> > -             spin_unlock(&mem_alloc_profiling_spinlock);
> > +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >       }
> >  #endif
> >  }
>
> [Severity: Medium]
> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> use-after-free of module codetag strings (ct->modname, ct->filename,
> ct->function)?
>
> Previously, spin_trylock() held an RCU read-side critical section across
> alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()=
's
> synchronize_rcu() until printing finished.
>
> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> dump_header() has no RCU read-side protection once alloc_tag_top_users()
> drops alloc_tag_cttype->mod_lock:
>
> CPU0 (OOM dump_header)            CPU1 (delete_module)
> __show_mem()
>   atomic_cmpxchg(..., 0, 1)
>   alloc_tag_top_users()
>     codetag_trylock_module_list()
>     ... collect module ct ...
>     codetag_unlock_module_list()
>                                   free_module(mod)
>                                     codetag_unload_module(mod)
>                                     synchronize_rcu()
>                                     free_mod_mem(mod)
>   pr_notice(..., ct->filename,
>             ct->modname,
>             ct->function)         <-- use-after-free
>
> Because those pointers reference string literals in the module's
> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> leaked allocations, causing a kernel paging fault when pr_notice() reads
> them.

Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
synchronization role here... Let me think how to fix this in a better
way, so that synchronization is obvious and not hidden.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219.50=
9452-1-surenb@google.com?part=3D3
