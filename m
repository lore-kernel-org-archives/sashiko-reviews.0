Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921944;
	b=WFKmhu74aN6rGRyawy9ccoxgLWqMmMQ4mYhUACCbbFPzfxG3/nGY1HF4lulftk7UC7h+
	 OOBf8Pdqy3a0PlV70lBqEkmjlmdXIgPpWjMirKhRRxbB2Q5Xso4OmADhhc4GBc62f534a
	 mC3qPgCs411xePSjYIGrfd2DqUCkO78DI4TTUiQ+ATJdwnX81zmaQkawhVY1jku7llZLi
	 SitCV7CUZzd14Y1tZJQxRG0DbF8S1LFrlTlDAjVqoHycal3saCFSgUiVLOhBMvhElhuqo
	 a5E+GRTa1d1NTl+lFRYYuPGCI0DX6nIa3Ho78aPmhKKR8yj8y+/6omAqllqTeWpwsjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
	b=vgS1G68RxroRvqXktZm1BWoPM2W0U8l1artksOVDPVHXiQIWFr6ATe+ZHi46QRNAZyJj
	 aK17evWm6togfUA++J2TucP/V/1OUtQdOxHKlqFCgZ6WFuXBD1p6oGs7w7L4EnThgBHfe
	 CPyTyI1TxvRX4Wh0Ko2HBorEh9zBVJGSS7M8IH0Jurswjo3PhDOwRJXhCMi8XUigMf5JY
	 s/6klqkbxCczK0zJ0+hho9JVNcGFf9uyKtXiYiJl+VrgADP/KZ7Ixj7zIfgliPxtG9SLf
	 6eTT6dqX+WVETXBFRn+yzaBzi0tomA97+BDKB7mbcnY4Xu7Ocb99/lcb8/Ysj/FFisw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plf4KdPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EFB606A687
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EFB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plf4KdPt
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55be673e029so325051cf.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:59:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921940; cv=none;
        d=google.com; s=arc-20260327;
        b=gTzLCj8x7ESNOqI2aFWawHby03HoVMQP0/O8uUYdSAzYhaqNflX/Rqir4egF4Wzje+
         /eWv23TN1Baih3v0i6E6PoKQiXwAqp+sXAp1SOn5i8/HXisrQOuKoNHqK0iqRLGuSIUr
         ofb1qhmBi/oCfReeh0LCfwAg598efBWEmOgdMrt9ibmC6jX+/WBTH3NptI9M1+2/3fvb
         PqQhDG1UAzxkvUkgbZn1myaFomkbjGAgDGIVZG/esORpOH/RzqU9npu/ewGXRMRl0oGO
         0ZzYqmOtancez83A9RxYRxIkE0KrR2fUCIhWLTY/6ZGzWI8D4Mr4HVbEkOx3iK+78aJy
         6Vjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        fh=7F5LCuz1ulyPbPDX3o+Yeu4QFdaXespd7GocVR6xAFM=;
        b=iJEeBvaUgQluODm2B7h05r7ot2nrLcBbAQ2spHASMhFCQv0t/k0Ht+nvGpLg4CIKpe
         wRAqN9JIVmPtfv6s3nmsRRXb4eZMQMBw30cpCYpp2j74rb+HiLS89819xmXci9EHHFGc
         TSrbjzv+8mG7gPZVamK8m8bySeTJAGN4duqx2Vawuut40V3uAj7rKycRPHFlxL8Avkyb
         hBUHPXgmORgmfWaYPB6Kd5Dl5VlLOIpweyCZVylvNHBwncwamYIJ/pLqdNNMxV5pyO5x
         QACw7Tsm00Ny/q12jk+Lly07zzWNS7QNZIZP74CKiK/9K9kxRdT285fv3/mjBiZqdDVo
         CACw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921940; x=1797526740; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=plf4KdPtJIREWALzVqmxTX3wRd01BaXZBpf6nr8BoHGiZ76k8A9RcmPFEf5W+TF2eN
         d873YA4FewtpoOnhUq3hMKejFhHOBmhGoBX/uME5lNd+YazgJQV0VHL8ypd71av4OHtq
         ND60lMq4pq+VJzMCPXL6lxyNUjY6addqtZyxr9WYosyHcuRFCczmnrepZ7y/U4CT1fz5
         MDlu7nq1ptzydTITcuH2pMPFQJz5mdhLwDKFXuIpVowPSdRn7H97YwMqArPREGxyBHu5
         xAVClNZrx2YEvBGO3IpY9I0Bfhuvt4+xXvvuXHjHtxE2/8/CUNqfRJcHaPvggrdiEq/Y
         +9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921940; x=1797526740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=Ygyzf61J51YD/Deql+YfCuoq7s2JCSYM5u1KAKbrOKrSdx2uXamqqLv6qf/v3MjGfl
         gYaKl0nAlU01mZppyA0wGax6aCSOKFPuiUNYOGV5F5C65Fd1RDDusXY7GfTrGOeYYOek
         DGjO0TeL5AU7/FprYxr7VQ+bItHYrEHdRDFHclORzw14zJawyTsDcGhsR85CnkVgTDV+
         EII905dHUFIs0yLRJVFunQFsyS60d2bBYqORekg1/GzS3g4k79k39y2fEcPs0G2p7Vxm
         deX14UuzWE0fUJ5kjyCfaxP/Dg8m01sG+heJamUrmOcJEPoRtmhB/nygoR6iSp8N2UkH
         Ntzg==
X-Forwarded-Encrypted: i=1; AL+hErGPIjwMaCmB/Hz2LlpCAKiRXx5G0fe3HPRp1khgfSI9nAN9z31gOeog/ufsoLWxv+0prAVVgZZ9+W2nfkfkVs8=@lists.linux.dev
X-Gm-Message-State: APuU4Z9jhKOw0PNSSw/fPygW13nqJm7fFhntr+PP6jH7HhXRnIPuH0ie
	K8I8rp9c2vr6OfcxJI196K0KSulj8aj8MXPsynBeqTHwpXhZpxDJSawZWx7Xy852/Y4lgTkGG8f
	grQcft0BdiA50BJD6LLtF1TR4emMBySDbLnoIG1By
X-Gm-Gg: AZFdTZc1t+hTzzrJP9jZk/7f7teKDp4GeMZ5LGY5BwlHz+u1tOMYmEZ6wP08REIVUk/
	qQx3jpatFf7C8riBLxSOUMs7c2Ah5KYfmhhWTr/20Qk8ZjqM92FmxwjDzzVlRNj+8xHFJDLHiaa
	wp5ntLbyKXEw7Qck4Fo/NBurRqoE/UfjtUQ4IbB5I8kJK7rMlUfWZ6ZNJofeS+hs+Uxkt6xfJj2
	UySLqREh1amJkyETHh7rSfdws3Oe+WUqXUpvg10hhxUBLHzUbCHKW/cG2V49WHu+gf5mVOMZMRE
	TbBfWsPLszL0xP7gtKT0ZCZehsKlb3wgD0Deeox1t1z9MOI5X/RN9LlKzcpdWElI2r8x9MdSvk+
	HKQeYT5mGoCKi9mBeXD9id5m04cHOUs9ta5WbYDIqJx+AXIW9JhZqaj46aMkX9yN0pfl4p3t3s8
	2NHJi3XOtDxShcGKzgNIHoWs4iqITqWbwGarbcmkvuL5/KVcmx
X-Received: by 2002:a05:622a:a0e:b0:55e:36dc:c49e with SMTP id
 d75a77b69052e-55e8bf4c7b5mr10707871cf.18.1796921938983; Thu, 10 Dec 2026
 08:58:58 -0800 (PST)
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
 <sashiko-outbox-257902@kernel.org> <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
 <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
In-Reply-To: <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:58:47 -0800
X-Gm-Features: Aa3M54qo8VZdibfZJldKbEIQUU33QO1rBZ1FP1wMs4PBbWk0d15nZmHeFzry0-w
Message-ID: <CAJuCfpEB1Gxd1=Qx_yeeaPKdyPxZn1q-dROXDwowSDDoTaErdQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Hao Ge <hao.ge@linux.dev>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:50=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/9 11:05, Suren Baghdasaryan wrote:
> > On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 1 potential
> >> issue to consider:
> >> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
> >>   module strings
> >> --
> >>
> >> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> >> Author: Suren Baghdasaryan <surenb@google.com>
> >>
> >> mm/show_mem: avoid unsafe locking when reporting allocation profiling
> >>
> >> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with=
 an
> >> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in context=
s
> >> where unlocking the rwsem is unsafe.
> >>
> >>> diff --git a/mm/show_mem.c b/mm/show_mem.c
> >>> index b938cbcd774a1..503c94faa0c00 100644
> >>> --- a/mm/show_mem.c
> >>> +++ b/mm/show_mem.c
> >>> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodem=
ask_t *nodemask,
> >>>       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned=
_pages));
> >>>  #endif
> >>>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> >>> -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> >>> +     /*
> >>> +      * Prevents concurrent reports from interleaving. Use an atomic=
 instead
> >>> +      * of a lock to keep it valid in any context, including hardirq=
, NMI,
> >>> +      * and on PREEMPT_RT.
> >>> +      */
> >>> +     static atomic_t mem_alloc_profiling_busy;
> >>>
> >>> -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> >>> +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >>>               struct codetag_bytes tags[10];
> >>>               size_t i, nr;
> >>>
> >>> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodema=
sk_t *nodemask,
> >>>                                                 ct->lineno, ct->funct=
ion);
> >>>                       }
> >>>               }
> >>> -             spin_unlock(&mem_alloc_profiling_spinlock);
> >>> +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >>>       }
> >>>  #endif
> >>>  }
> >>
> >> [Severity: Medium]
> >> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> >> use-after-free of module codetag strings (ct->modname, ct->filename,
> >> ct->function)?
> >>
> >> Previously, spin_trylock() held an RCU read-side critical section acro=
ss
> >> alloc_tag_top_users() and the pr_notice() loop (disabling preemption o=
n
> >> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_modul=
e()'s
> >> synchronize_rcu() until printing finished.
> >>
> >> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> >> dump_header() has no RCU read-side protection once alloc_tag_top_users=
()
> >> drops alloc_tag_cttype->mod_lock:
> >>
> >> CPU0 (OOM dump_header)            CPU1 (delete_module)
> >> __show_mem()
> >>   atomic_cmpxchg(..., 0, 1)
> >>   alloc_tag_top_users()
> >>     codetag_trylock_module_list()
> >>     ... collect module ct ...
> >>     codetag_unlock_module_list()
> >>                                   free_module(mod)
> >>                                     codetag_unload_module(mod)
> >>                                     synchronize_rcu()
> >>                                     free_mod_mem(mod)
> >>   pr_notice(..., ct->filename,
> >>             ct->modname,
> >>             ct->function)         <-- use-after-free
> >>
> >> Because those pointers reference string literals in the module's
> >> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> >> leaked allocations, causing a kernel paging fault when pr_notice() rea=
ds
> >> them.
> >
> > Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
> > synchronization role here... Let me think how to fix this in a better
> > way, so that synchronization is obvious and not hidden.
>
> Yes, I actually have a similar case here as well. Maybe we can combine th=
em
> and find an elegant solution?
> https://sashiko.dev/#/bug/linux-69756363-bd2b-478b-b5b3-fd6eef91a578

Yes, I'll refactor alloc_tag_top_users() to be run under
alloc_tag_cttype->mod_lock. That would be the cleanest way I think.
Will post it today evening.

>
> Thanks
> Best Regards
> Hao
>
> >
> >>
> >> --
> >> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219=
.509452-1-surenb@google.com?part=3D3
