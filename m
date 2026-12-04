Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402325;
	b=h5K0blPD3mvr1GL9cRVjVdks69VdZN4A2/qhNR9priZWB618VMBGUwecBxawEOLpCLJr
	 L9GeTBYTq7azHn9H15/z4VBIcpSKe8AfVloJOYcrXwUohvBVXzcmOnQ6B/FHxyY4LQ/GX
	 tztzZTCW1CYZAAWC3hNw/RsIHsskEg0wXx+toJE5OOrV2xQWYdGF07m3UOm1Zuvdl/VCm
	 8NTPeRooMV8roIyfW3I9/whruOAXNgCe2vK+xRCKv1+gRxXzbKTJQ57QCytMPrpDYKx1L
	 E9E8kwlJePxRZI7DYfQ2Hrh2ulEBHYCWNJK8rHr1gQqapbXmcbKAZmoJDlhp5r51ONw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
	b=VH3n96GZPliYSh2VlFNuOiqV/SDDXT569APGN1OfnTBYfkCfh/d63Njcx1JiboSHVuvf
	 X2BMsq56QGGdqNhnmdPcQ44MC8CXa7S7QKqHUy6X6QAluC5HWgw51wt0dvqtk01dyCxZo
	 eXFfZSWFm7FaJSBRVkHJYvPfMQGzextL4NxCqKPPnRWqXl1JvDh6vTWV54XXzegdV7J1w
	 Hj5h5f9kIvVXsFSPSaNbZNZxOji92IVDKYjcLv34gjbkKLOQlTRzuyKsOr9MkllYoRufk
	 Qn1ahZ8R091vNCBLYg+gYrT0MxJxfWP9utYMuwpj4fREDk3xeeuBdZEJnNi7hW3+NaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VATcHSoC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC983606A333
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC983606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VATcHSoC
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55be673e029so296491cf.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 08:38:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402324; cv=none;
        d=google.com; s=arc-20260327;
        b=F62Ib9D0DWVpMC5NJTWEajW2/T5ZaNzRfrcpXT++OrbXR5LP1WFCUVuWd+pBO0AuBZ
         OGWETMDzAPnH8uStFgiOdaSvsZJyq1zeEMqvitJyRR3Q7izzKh/rtGdf7xM02fvp9f+k
         kpxlE19seWHupsMutc4zE61LbowByvdcSk1Wvo8cWDoY2zIFfndVY5+Sd7pJIS/Bs+td
         cHHBFL9dIX/lNZ2ZvEBj3X4HIjijraznINkLm3B/CFHttSZWdZ+BpSe2DPqPzIuzQZqJ
         P9Kun4F2r+C1+EQkit97XNKWAuvLw4KVpTxDTqQxBE53uptzom0tzja3VKYvEolvZrBi
         dr0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        fh=LQLdSW01h2ROUwNK2N5+UwHQ+4lE93qNu55uGrsD190=;
        b=YkhzoHOELBPBMouF+nb2aUdaWEFcUgepbLC7wZ5Zpoa//5WPFMYg09sE4tD22WXIz4
         kDp1Q7+eDFiJc6Zg9ErHeabA04w3JQs+2V23iSFNwTLb2fXjFLQkzSJnp8QIpsVt0azR
         ZHiNmfXiMIYZ1TGq2aZDLSq5NrNBfTVH9D+wAMQqZ4I1dzawYuoIN5IzBeYIEl9kZzp2
         H8Q0I2l+dze74Cy+kpn+KtqsShm9tVapWLFrZUI4kCLl4DBq/h/qN6DoGpMD0mxrnKfn
         FscHQYUHDzDVN1WPzbjt63aOCHzRx8GTWXpe7fvb30GiusvvxOHdQ/wyCpja1630k/IG
         XNTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796402324; x=1797007124; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        b=VATcHSoChqDA+YvJEtW3hOC1uGMtbj699oFmvZYtAJs31Wv7/yjmiIG4HrzTwoGjK5
         GuGnMzLs742PPIMrBXXSB+2hHfUxZoDQtSFm8KvEYuPiBx6g66CL08Agzis4ENjoSCWB
         belii6SnWm6Bih8l4LK4iDVu2XYZ4xnvKxtaqmaHpUq+XgDdFhCCL4OcVoEPrnLrKZNR
         4KC/dNqPZRhlmEmHBFDbRKa7wWlyhN8vLJ+WQN8eO93EvwxWCGYlEa9Bznnv4gXx83ac
         w22asHoc+nR0+Z9yZATwwgPCpgyDLE1ek/NLid9333FELN74WRWDHq0fwguGNOuPHvug
         AwpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402324; x=1797007124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        b=qeVTrpMAmL1NCvJoXlxh7FTzu+nK+tqlfFEzGmhzPfDLmLfpIopQmcsEcxdZq1ZUUr
         ps97g461Z9OUC37Fts2BqnMZRysYaFQ6D4SDFSdiV+WG+Dn4mfObxVBaeAKZhvRydsMh
         X/yVWrXTmTeCyaYQTgR0iBq4/xXpXnjDpsJMbxY6lEbuoqUWblsThou8ym7kWm0/Ughh
         ePgX6NGc86++6cjsirO6fIeYu6dYmuFIoVe4mEV9tQrmlIT+MBVbQ+e5seacQ8O4FA2O
         rF5VuoZFyXmyKZXqoTJUZjVJQo6JlvRXxjs6wWYtkODAun7aCm4iY4eP0/5keHkWsHdo
         VWkA==
X-Gm-Message-State: APuU4Z+bzUnTUvmeEveYjkMlsAaWFPfD+XU8G6ipbeGKUBo6NvDSdBqD
	B9P7tQg+Vx3pR2rg1Ok3F6I4H5JOXyXz5iVEbJgW3NQwojeNz+ulzdj5lyINLWEgG/krIsyN1kq
	OGKwicB9CMb3V+oomPZkKHayTiQQnXUjgzBqHh0D6/7kHwA+twykUVq2GcmY=
X-Gm-Gg: AZFdTZcfeKM6Bq+SGFhEQnN4LiZkdKUe7NHdXNZuV43xY0PQIjCP1XKiq25ddbtq8jf
	NwvpGFCMvifmYHEjQ/O61D8vzf8y2T0s19mDUKm15MrIdAheF5YqqNwD+VuYijxf4EO5gMjmciF
	T8ryjhQs00YQhkA+KqnI9marUPK8UuoubFAfgHvf9pe9BpDiXFGa/cQcVGCv5e4WTZKa0b8TV2q
	Q7z354mRnB17VP0NRe3YjGT43MzP8Me+YPaD9O0r//0ajPPr4wdyLmigqfaC9k8syPkE5lUEwQB
	g5Ir8oaGVRRBQcChI1MM6y89KYuccYpojerLp0am1eafVJKQ3bmjPFvTi5e6UQKREmJxNpFnRky
	l4e+yEQJuvNxftqA71+28bGFGtNYoIVPcMMWgKeoBFJ6sbBel03R93/uU/xz4ql5y5/A=
X-Received: by 2002:a05:622a:5a0b:b0:536:934f:7da2 with SMTP id
 d75a77b69052e-55e45d55463mr576331cf.2.1796402322975; Fri, 04 Dec 2026
 08:38:42 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
 <sashiko-outbox-249279@kernel.org>
In-Reply-To: <sashiko-outbox-249279@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 08:38:31 -0800
X-Gm-Features: Aa3M54qG0Un1TYFT1INncjhXSPptiZGh7IemtB92T-LxW3b8Eg51XfgtKcOUhZY
Message-ID: <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf/core: O(N) INACTIVE scan per tick in
>   perf_adjust_freq_unthr_context()
> - [Medium] perf/core: O(N*S) sched mutations and double userpage updates
>   on rotation
> --
>
> commit 7f7c05c1a50554767d36de028fe90262549caf18
> Author: Ian Rogers <irogers@google.com>
>
> perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
>
> This commit introduces PERF_EVENT_STATE_ON for enabled events that are
> filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE for
> flexible groups that cannot be scheduled due to counter or exclusivity
> constraints, linking them onto epc->flexible_active after the active grou=
ps.
>
> > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > index 614f9f0e65005..fc312d3e309fd 100644
> > --- a/kernel/events/core.c
> > +++ b/kernel/events/core.c
>
> [ ... ]
>
> > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event, struc=
t perf_event_context *ctx)
> >
> >       perf_event_set_state(event, state);
> >
> > -     if (!is_software_event(event))
> > -             cpc->active_oncpu--;
> > -     if (is_event_in_freq_mode(event)) {
> > -             ctx->nr_freq--;
> > -             epc->nr_freq--;
> > -     }
> > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > -             cpc->exclusive =3D 0;
> > +     if (active) {
> > +             if (!is_software_event(event))
> > +                     cpc->active_oncpu--;
> > +             if (is_event_in_freq_mode(event)) {
> > +                     ctx->nr_freq--;
> > +                     epc->nr_freq--;
> > +             }
> > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > +                     cpc->exclusive =3D 0;
> >
> > -     perf_pmu_enable(event->pmu);
> > +             perf_pmu_enable(event->pmu);
> > +     } else if (refcount_read(&event->mmap_count)) {
> > +             /*
> > +              * active events get this through ->del().
> > +              */
> > +             perf_event_update_userpage(event);
> > +     }
> >  }
>
> [Severity: Medium]
> Does transitioning every inactive flexible group and its siblings through
> event_sched_out() and group_set_inactive() regress multiplexing rotation
> latency and double userpage updates?
>
> In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_sched_=
out()
> now walks all groups on flexible_active, including unscheduled inactive g=
roups
> and all enabled siblings, moving them to PERF_EVENT_STATE_ON and updating
> mmapped userpages here.
>
> __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inactive() =
on
> those same unscheduled groups and siblings, mutating them back to
> PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second time un=
der
> ctx->lock with IRQs and the PMU disabled, even though neither the CPU, ta=
sk,
> cgroup, nor EVENT_TIME changed between the two calls.

This is the expected cost of moving the siblings with their leader,
which Peter preferred over v4's approach of having ON siblings inherit
INACTIVE through __perf_effective_state(): "In all the various forms
that I tried we need to iterate the siblings one way or the other, so
we might as well also change their state."

Rotation already visits every flexible group in merge_sched_in(), and
previously group_update_userpage() already walked the siblings of an
unscheduled group when it was mmapped. The extra work is a
perf_event_set_state() per enabled sibling, and the second userpage
update only happens for mmapped events, which are rarely multiplexed.

> [ ... ]
>
> > @@ -4156,29 +4178,38 @@ static int merge_sched_in(struct perf_event *ev=
ent, void *data)
>
> [ ... ]
>
> > +     } else {
> > +             struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pmu_=
ctx->pmu);
> > +
> > +             event->pmu_ctx->rotate_necessary =3D 1;
> > +             perf_mux_hrtimer_restart(cpc);
> > +
> > +             group_set_inactive(event);
> > +             list_add_tail(&event->active_list,
> > +                           &event->pmu_ctx->flexible_active);
> >       }
>
> [Severity: Medium]
> Does appending unscheduled inactive groups to pmu_ctx->flexible_active
> degrade perf_adjust_freq_unthr_context() from scanning only active counte=
rs
> to scanning all multiplexed flexible groups on every scheduler tick?
>
> On every tick with a frequency-mode event or unthrottle pending,
> perf_adjust_freq_unthr_context() holds ctx->lock with IRQs and the PMU
> disabled and walks flexible_active in perf_adjust_freq_unthr_events(), wh=
ich
> continues past non-active entries rather than stopping at the first inact=
ive
> group.
>
> In addition, perf_pmu_ctx_is_active() checks !list_empty() on
> flexible_active, so a pmu_ctx with only inactive groups triggers unnecess=
ary
> perf_pmu_disable()/perf_pmu_enable() cycles and a full list scan on
> unthrottle ticks.
>
> Since active groups precede inactive ones on flexible_active, breaking on=
 the
> first non-active entry in perf_adjust_freq_unthr_events() and checking th=
e
> head entry state in perf_pmu_ctx_is_active() would avoid this.

perf_adjust_freq_unthr_context() only walks flexible_active when the
context has ACTIVE freq events (nr_freq is only incremented for ACTIVE
events) or on unthrottle ticks, and the walk filters on =3D=3D ACTIVE, as
Peter noted on v5.

Breaking at the first non-ACTIVE entry is possible, as on hardware PMUs
the ACTIVE groups always precede the INACTIVE ones on flexible_active:
after the first failure in merge_sched_in() can_add_hw is 0, and
perf_promote_sibling_to_leader() adds ACTIVE siblings at the head. It
does tie the loop to that ordering though, so I've left it as is, but
I'm happy to add it if Peter prefers.

Thanks,
Ian

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d3987=
70d742df8028634925da3e4.1796365469.git.irogers@google.com?part=3D1
