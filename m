Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440372;
	b=JyK0gy7YQUZkKDFmXX2AytOcAxSzifvF+HFeaQRGE6DHdQV6Yo8GSUhZp9ciVkvOr/G5
	 R61m6R+aTuvOOe9+MMQsWrbGcxaDi+1uHf88V1PLK4i6LmatQkym5Fq4BNvsIQ+GWQFqZ
	 latdZ+J9CIfxSVosBvBlRyCFhST8cHUmPJPesiNL7OVIiwqYrSyLdxZLH/KcmyGr8a5Th
	 4lVXSr4YdnJjKCHTORgdScBRveF4PukhxAJV8raaEmxcy3gTP7SQffStINd5TgwsKJeK7
	 vM6J43quq0F5yZWpJEukEPr1EG7sbckFAamCBbzH5On+2qwHQ1XYIg/QBjN29vEfcMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
	b=zAjobcvcQfbj+FCzRKRVCF+Fm9P6Gi5VE5EkBzBhWHW4OwTSPTffCwjA46Vt9fP52X+F
	 Kw6TlA2EeaZFqEEx0PqRo+mZsroo08enXXYvCQGlpR4R3/UxMKWIClDYdzgR1KxK1agIf
	 KDmaSHauwa3CHyhgujBGwdaPxQQOl+w6MhRvFMMVRjkR+Eo/gA4SBI0U4ArA6kb4R12vm
	 7qT7RGMV75H/BNW6PBk1czuYA0zuk3+FgAWyddEeT3oCUXa+UOWzHUe6mlxRw7gws51Ds
	 oqxJ858I4QL7g8wIK3POlaPPD6D2LUFnBAW7o5eecXgP8c/xvf1w20/2kFFj1isD6Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GRn+fyBv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AB0606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AB0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GRn+fyBv
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560369c1dbbso33831cf.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:59:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440371; cv=none;
        d=google.com; s=arc-20260327;
        b=cLAxSK4xYj1uEfwYoMvxqGtM5Odwc8uxMWQ3uHw+pqvKN4r99zZHATIp4Mw45PEFxe
         W68oRktww/+X6CHAXFlrikCQpcjF5UmOn1SGOPv692DddmiHx/duy86NyDptcRXHkASb
         umZaVOlCoPaQOMrBV+A1hP0tBAOUtUDD5iXwMhomzBa+UnhrTz11A1V0rca8u05XRQ9J
         vZKyWeSYlONwVy8Ubh8OpqcTKJ3tcKy1zz+jTck4SfVhzsUlPNqA7UebI1EWMB7TnaHn
         Rwh9pr00eIICwGKOyPFDAUluobGfUfMJUYbs3zyXgplUuaq+WB/a/lZaR4rqXt0LEBXN
         4Lhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=H9EWsqFStDu9/OfnHDo299MOovAJafa+zkmuqMg5R3SuZM+rud8lETO3LBVF3zG2gV
         NyOs7mCkqJ7i3G72A1kSlZ4vyTnwMyBW5zMywgOwoVApH43xCQdDcccf+I0KXKKugfcw
         Rp6QHZHgXoEN9whAfvMZnjgaq40xCln5yUvZ/a7fBoCrcnwAP0wbg8poZ74FyCPzS1lj
         UYvH2pwaHa0poiX+lJiDPxkPAeyMuzJkF2D046Kd6hZKroBd7jMNVpZIC7qSKjSJxmtN
         l7cTJ/1h7i3omTVYwMtwZrMWkoQoCSPGUD5H06uADKdtbKP0yWr/TvsXnuNDSNrHGJMk
         iBsQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797440371; x=1798045171; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
        b=GRn+fyBvwNRX7yTBQyg7/sh5ohMkFEX3VhrssIJXdfFXSyKWVEvm4fc8LFo6HAnDEC
         ynS8pDtxaIfMuxN7JJGiCaikDxOFd8Hpf7t43DvR3gaIsxt8TFpaWnRpBZwkSr2oYEP2
         GHh3t+ZyGxyDGXZUdPQ/7iq7GohrveyZ0LPR9fjQwkBCf7HVE14IUpzZbtldNXQm8hek
         87GpPSQS1MDh8EqPyhocWNZLHAPMSJWXM0lawvkI4NAJ1LBzX2ysIoWRvqWXchyaqs1f
         5T+Er8FhL9oPqiAt8uDkmJCO6vpZpdDIdoAs9ma9xs89F/FacMh1Z1gHdEQGDzhiI/Vu
         mHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440371; x=1798045171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
        b=ldRci+KqGgk+XKEReGl4bbsFGD4fB6jG1pIysu785r22rkiKWAkTPGXE1+MgERl2UQ
         CIMNery8KTVczF4BNXBcvPkheYcr+I9E+sMBLT2ve80xnVvQdHEf+UfR3ek8iwOGVEBW
         +4HovO7SIzPpD5dqrKyTRBSfBeg/72OR80GXE+c/HvWYPwN8ho9+kbxiNQDE9aNCB5Hr
         RDVRPl/h5s6nVWQAWp4VWAzFhucrL2Z7Ujav6buZJO/3Ut+QDLwsBlUT8HIQTuZW8F5Z
         ED31l5ElIXHquNvnnrK58ifA8ztgZzk3Kk/15J8zSXFIJd/vM8IhbnxXsUp1wS0EL2mR
         v5lA==
X-Gm-Message-State: AB4q+uHud1Sq5BAU+FkDCL7LjgmrN1xEkcazYdPbxE1tteF+vPI3XtbH
	NhNg4eFX3ZQGBwbTU5T8I9wcEpJ1343/fcfbxtr6mPiEyfyEPXUPNU6TkrgQpiT4Fobai+U5k6T
	I8nIEXViD/h++vLruRmOIVjdSA7/nNQV3w/U2oMfzwpWRsgvN9+xdVbyPZaA=
X-Gm-Gg: AZFdTZfNBBIu4iDrBiA703gwyv38aoSd8cFGD1TYZ4DEv2zXBzpdWrG1G5GWk2QsQSE
	PWuLK8o8H6aQVlgeb7IcIB1gHLuEuQpO74WU9kYJRa5e3Cfmq76qNVmzyd/dEqq5ZEi1lW1SSFW
	XRj7NjBY+RMj/oaXpP3zm1s2TYxLbUFV0PuWwr3IXdC81BwAeW6qJ1t/Iq8PUGIGf5IYjW6rwR7
	VDJgDNzAwAzwrYsLvsJOKm5KWkL7vXXvOcZiPVeZJ7r8KcxJrnSOfxMG1QxsxsQEH4uFIMzaGLw
	F1kd6QORJaNpJpm0ZGS7YV10thmlVfn90qHowT6Rv8TR5+oLrs1FPUosRiHFLrlkP6V84YhIx29
	Ibsll0TQUiz/M1tvseGR3HyrgtLYhrGi4O1Nqt1uF5YWu8cawQdid14CYdQA2ZCc9Sx0+mDKFFq
	qid4jlvHOL+Ow0
X-Received: by 2002:a05:622a:5792:b0:55e:36eb:dfb2 with SMTP id
 d75a77b69052e-5603e3e675emr11571881cf.28.1797440370032; Wed, 16 Dec 2026
 08:59:30 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com> <20261216075243.1039370-7-irogers@google.com>
 <sashiko-outbox-272456@kernel.org>
In-Reply-To: <sashiko-outbox-272456@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 08:59:18 -0800
X-Gm-Features: Aa3M54rVj_PqcKd_4rvsLv5Zo0NbdZSVuRHp-925ezrzq43u6YPJjzeX6opLMFA
Message-ID: <CAP-5=fWWCfky4y_JfzAhw4irUAa=GoCHzR=rg+eeRJceV+CG3w@mail.gmail.com>
Subject: Re: [PATCH v3 6/9] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:11 AM <sashiko-bot@kernel.org> wrote:
>
> > +                     if (any_dirty) {
> > +                             err =3D bperf_cgrp__reread_dirty(reading_=
map_fd,
> > +                                                            runtime_ma=
p_fd,
> > +                                                            batch_firs=
t,
> > +                                                            batch_coun=
t,
> > +                                                            cgrp_idx,
> > +                                                            nr_possibl=
e,
> > +                                                            values, rt=
_end,
> > +                                                            rt_start,
> > +                                                            dirty_cpus=
,
> > +                                                            pending);
>
> [Severity: Medium]
> Can the per-batch dirty check and reread loop amplify full-CPU map lookup=
s
> and drop interval counts on busy shared ancestor cgroups?
>
> Each bpf_map_lookup_elem() without BPF_F_CPU copies every possible CPU's
> slice in bpf_percpu_array_copy().  On a 64- to 256-CPU host running perf
> stat -I on a busy ancestor like system.slice, switches during a 16-event
> batch mark CPUs dirty and send all 16 events into bperf_cgrp__reread_dirt=
y().
>
> That retries each event up to 8 times with 2 to 3 full-CPU lookups per re=
try
> (up to 24x syscall amplification per batch) and 20 us sleeps on odd-seq
> retries.  If a busy CPU invalidates all 8 retries, bperf_cgrp__reread_dir=
ty()
> restores prev_raw_counts and drops the interval update.
>
> Limiting the dirty check to CPUs in ev->core.cpus and using single-CPU
> BPF_F_CPU lookups where supported would avoid full-CPU cacheline snooping
> during rereads.

Patch 7/9 in this series ("perf stat bperf cgroup: Use BPF_F_CPU for
per-CPU dirty re-reads in interval mode") adds the single-CPU BPF_F_CPU
re-read path directly on top of this patch; it was split out to keep
patch 6 smaller and easier to review.

Restoring prev_raw_counts on retry exhaustion does not permanently drop
counts: the counters are cumulative, so that CPU's delta rolls into the
next interval rather than saving a torn reading.

Scoping the dirty check to CPUs actually monitored by the events in the
batch (for example on hybrid cpu_core/cpu_atom batches where unrelated
CPUs are switching) is a nice small improvement=E2=80=94happy to fold that =
in if
there is a v4.

> > +     /* Snapshot once so begin/end seqlock increments always stay pair=
ed. */
> > +     do_seq =3D (cgrp_cnt && reading) ? 1 : 0;
> > +     barrier_var(do_seq);
> > +
> > +     if (do_seq)
> > +             begin_cgrp_runtime(state, cgrp_cnt);
>
> [Severity: Medium]
> Does gating the seqlock on the single global reading flag add excessive
> atomic overhead to context switches across all CPUs and cgroups?
>
> bperf_cgrp__read() sets skel->bss->reading =3D 1 before syncing counters =
and
> keeps it set across the entire nr_cgroups * num_events readout loop,
> including any reread retries and sleeps.  With many cgroups and events,
> reading stays set for tens to hundreds of milliseconds per interval.
>
> While reading is non-zero, on_cgrp_switch() runs begin_cgrp_runtime() and
> end_cgrp_runtime() on every cross-cgroup switch on every CPU, even for
> cgroups not currently being read.
>
> Because on_cgrp_switch() runs synchronously in perf_event_task_sched_out(=
)
> under the runqueue lock with IRQs disabled, this injects up to
> 2 * BPERF_CGROUP__MAX_LEVELS (20) full-barrier __sync_fetch_and_add()
> atomics and duplicate cgrp_runtime lookups into the scheduler fast path.

This is a deliberate trade-off. Earlier we tried advancing a per-cgroup
watermark in .bss as each cgroup completed, but that dirties a globally
read cacheline nr_cgroups + 2 times per interval read, causing remote
cacheline invalidations across all active CPUs/sockets on every cgroup.

Keeping reading as a single cacheline-aligned boolean toggled only at
read start and end leaves it 0 outside live -I reads (and always 0 in
non-interval perf stat) and keeps its cacheline Shared across all CPUs
during the read. While reading =3D=3D 1, __sync_fetch_and_add(&rt->seq, 1)
operates only on each CPU's own L1-resident PERCPU_ARRAY slot (with the
lookup inlined by percpu_array_map_gen_lookup()) and provides the
portable BPF barrier needed on weakly ordered architectures.

Thanks,
Ian
