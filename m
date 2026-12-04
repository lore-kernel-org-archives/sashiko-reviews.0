Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402368;
	b=ez4ygkpuX3MJoF+0/t50oV6KKqYpY0s8g4lNlJVi13+PyHrtN1xdqb6ojSJxBqFKLUUR
	 EWydzcIn01WSh+g21cbXIrGKK5Eldcpe3+HgCf5/VqxIWjepKzBzasMe9TNzmVE7a9QB+
	 8/YzraLznzkXxQdGXX1PAurMRdPzAW6giSN/vQ7Od0cStqwz84Zz5FyfvLTnqDFLrPn1O
	 TO94rTLGEUfgAANOW2V/u1c/rprrDL0E7XKsRzQSIZvexRcYTU58/2MJjjFPT4P8dpoV4
	 Ndcrg9KlYNHZuRX+X5Xqe1yQRDDaoef9hebG7igGP1Uv7pK039W8k3JE1MDmsh+bH8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
	b=4pMZpkboiktWKWSNao16Qjhg0KJuD9YNEFYR/UrwHPLA0awq8zLKYdi2t0fT0aD65axZ
	 aRTffIUPjvBlJA9vTJsIHOfXURuk0V+4u/q7/e7asZne8CUO1kh9lrsRaJkK0j4EaviIc
	 7ehYbLy+sNceWMxIbooPm3DGzkfnRgM73G0zpCWH7D8rC6DF2o3YXhPqrEjBx6kpdZzMK
	 XezPFfZImF3AqCTjbtbg0oJzYEAqkSUpA7m5vHX/yS2pc1mMsFGlzI/66eVTAtvBiE++r
	 21ScEOM4cituq7Re1Nc73YHdXtC1odMBGNmDJ90kds/TlMwLQi9c4yeJCXStC8rOPRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLP9i7fX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EBF606A330
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EBF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLP9i7fX
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55df91cf1e0so319831cf.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 08:39:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402367; cv=none;
        d=google.com; s=arc-20260327;
        b=VKxCP0frDXf9xANBgYOIOnGlBI0CTcmK2zJyxWAf0jLTqC/WFhbgkx/MTZqrKwM3DG
         j3Rza0ToHFzoUjl8fAeEt94Bdpa2hNLgqe5uXWP5G9GPpEDpwBEOL7FnxUcQWLPyg4KU
         kqG2Y4Cs4fB32PULT8S5CSH41D+hQOgPtKk5s6xtGEfCOzYRY0Ba4aAIhBf4Um8hSh4D
         dBe/onWAvx26aTt8qbpJSs/57IbHMHGu/X1pL3NOpnfFN6M3TRQz6ERHvjjOJspKz3gv
         t/YGjRpscGXAVZKA2dl1DCxNQh5n8l56NhaYJjS/ZDovz9mfZe/rCK0De24fRbNnqc7F
         Uk2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        fh=tB765+1YS8OoHljMFfcZJtEKWVeYgu6oV9ZYowA/bl8=;
        b=g10RSV/iV+XBD/qq2iXMrf9ZTf5/nELO5vXIQCvhJrXp+5IUWICfrXQNO9Ew/ckRrG
         T7wy7nXI6pyfXI39uovnKIcqSxokh+/Vj0Oh0V+aZhI5UxkMvRObLEWFOSAZOPRqRShW
         CO6zWX+JyKI9cT830f9lwNi8B1f2mh6JNmzc4MNsBYKVz3XCierCpfvnThZpYNZkpSfY
         PS5q91ynanDak63zZrcpeNtXOt3nibj5cSkJzTy8C3ww4/LGiahZPZ8nLbuuY7W7KGMz
         RsN/srPirR4qEQzcLUdzERAbLd+V8PZANl3UgrFHx8alFigtYPMuCbwlfZ3SUl7yFbcC
         YADw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796402367; x=1797007167; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        b=gLP9i7fXaO0BC/C6emhv0bWF6FCbakTu+Kp3hV+/174XVPmNSuEWKiDyUDsre+lAcz
         aGxa7bY7NJX3my0FIu9g2NfdSa2UL7Y3D+IeMZZshD2mAwInsdpALgcR7DhwCe5h8wk7
         d5EkmwW8R2RvKzul3nTcyb5xdOIqmlybnpQ8ggKO7vpoNwiz9HnISCdoBfOt2PnZtneG
         GmuoHqkcStXbBTIbXpuCJ55Vk06Bjquok6HVmEWMLcad89u1hHUJT2sVIET4J9fSpTt+
         zHGyluMSbXPlP0Ik6SozLzifZYC8M3d+hspHYLiSG658yZZ+70A1h06VeHIyF+tVATb0
         SPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402367; x=1797007167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        b=pcdTcX8D48vk9zwMXUoG4yoVRay2hzaKW4ah96p2Un3nFHeEnMdM7jTUfe9ayzNt3H
         UJ38vhRVa3PV4g5SHMKKsAHtCBRTI1OA7RvPlTF/5DUQRlXR/zTeJVfJBJjKNSfzgJQR
         rPxDViQkhEPyhSYW+bfTFgrn8ZWcPThhU9u1VT6+nMNkwvt3vbSFtzzfOvxEIU2FjJPO
         P0rrtTXwhk/UToStMPCr0rjQO9pxIPOshrLZblqIKLsKqRfi28bAWECGxaQZMOPoVNHC
         1KBcuL6NGwXRIWQKac3knQ5RcUsfjBibL4NsXGGUQ3FkU/AdcyLiMzO75k1rtKESozjk
         40gw==
X-Gm-Message-State: APuU4Z8EXuQk5Ul3EeiNji/gF92a+ikTjIsrk2Bmd+tUDdQMwd9fJy1K
	UthRqslAr1bEuYDLnHR+7AntIQiJET9tSrG+4BaScOeFeou3xYJVDbwCeXrUaNXpv09EJ6hfLxC
	XfGveOGMDqXnxhE1zr/Ybkir5O4dgkyr0hqfUW30kOPZg8IEsyEB+YBC1
X-Gm-Gg: AZFdTZeDXoIhRjb47RLqT5/jXktGefJGTn/kqiSLx8RyC2j3qxpBHyMDcc18nM0LbrT
	rQf4STSho3uQVPU+QHKU736zIh2wF49MnrYi8jVX/6sBwLet2DC6i07fP1rSVMIzqKX77j7ltph
	/w94i68FodrBiqfjbbyP4GJZwvuiKEtVNdzgMTh52N8+EEdB3EmuFVAqEiRG3rnaqYfuwYUpb8l
	/Qu90MvyTGQ5by+sSmZ3DGyVO3dVJBHGi6tdRwcJQU3nkk02uTQ7BBpYKXib5tfjJsBa9u/gy9z
	juhTCtjvOmYO/7ea7Ta+zKSZ/Pp/B5lzlyQNT3fr+5DMf0GuNMMx/7fxciTD0KJ8gkUFI8vQi5u
	1U0txFkuDrJf5/Hc7385wmCTynjsPgpG5uYGafF4V9H+GF3/GbDCgYqAg+nt4l0jJ+wY=
X-Received: by 2002:a05:622a:5587:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55e45e7c468mr657691cf.10.1796402366471; Fri, 04 Dec 2026
 08:39:26 -0800 (PST)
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
 <sashiko-outbox-249279@kernel.org> <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
In-Reply-To: <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 08:39:14 -0800
X-Gm-Features: Aa3M54ooT250WWNJat0mP7d02sKTsFxIROR-tj-vQsh4PN4WLfnU30JHpQuiQ0o
Message-ID: <CAP-5=fWU=Mhm6ntqGCW=qKa0N2gCpv4Qa1qmY94EvmSguFDJ_A@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: sashiko-reviews@lists.linux.dev, Peter Zijlstra <peterz@infradead.org>
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:38=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] perf/core: O(N) INACTIVE scan per tick in
> >   perf_adjust_freq_unthr_context()
> > - [Medium] perf/core: O(N*S) sched mutations and double userpage update=
s
> >   on rotation
> > --
> >
> > commit 7f7c05c1a50554767d36de028fe90262549caf18
> > Author: Ian Rogers <irogers@google.com>
> >
> > perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
> >
> > This commit introduces PERF_EVENT_STATE_ON for enabled events that are
> > filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE for
> > flexible groups that cannot be scheduled due to counter or exclusivity
> > constraints, linking them onto epc->flexible_active after the active gr=
oups.
> >
> > > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > > index 614f9f0e65005..fc312d3e309fd 100644
> > > --- a/kernel/events/core.c
> > > +++ b/kernel/events/core.c
> >
> > [ ... ]
> >
> > > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event, str=
uct perf_event_context *ctx)
> > >
> > >       perf_event_set_state(event, state);
> > >
> > > -     if (!is_software_event(event))
> > > -             cpc->active_oncpu--;
> > > -     if (is_event_in_freq_mode(event)) {
> > > -             ctx->nr_freq--;
> > > -             epc->nr_freq--;
> > > -     }
> > > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > > -             cpc->exclusive =3D 0;
> > > +     if (active) {
> > > +             if (!is_software_event(event))
> > > +                     cpc->active_oncpu--;
> > > +             if (is_event_in_freq_mode(event)) {
> > > +                     ctx->nr_freq--;
> > > +                     epc->nr_freq--;
> > > +             }
> > > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > > +                     cpc->exclusive =3D 0;
> > >
> > > -     perf_pmu_enable(event->pmu);
> > > +             perf_pmu_enable(event->pmu);
> > > +     } else if (refcount_read(&event->mmap_count)) {
> > > +             /*
> > > +              * active events get this through ->del().
> > > +              */
> > > +             perf_event_update_userpage(event);
> > > +     }
> > >  }
> >
> > [Severity: Medium]
> > Does transitioning every inactive flexible group and its siblings throu=
gh
> > event_sched_out() and group_set_inactive() regress multiplexing rotatio=
n
> > latency and double userpage updates?
> >
> > In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_sche=
d_out()
> > now walks all groups on flexible_active, including unscheduled inactive=
 groups
> > and all enabled siblings, moving them to PERF_EVENT_STATE_ON and updati=
ng
> > mmapped userpages here.
> >
> > __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inactive(=
) on
> > those same unscheduled groups and siblings, mutating them back to
> > PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second time =
under
> > ctx->lock with IRQs and the PMU disabled, even though neither the CPU, =
task,
> > cgroup, nor EVENT_TIME changed between the two calls.

+Peter Zijlstra

> This is the expected cost of moving the siblings with their leader,
> which Peter preferred over v4's approach of having ON siblings inherit
> INACTIVE through __perf_effective_state(): "In all the various forms
> that I tried we need to iterate the siblings one way or the other, so
> we might as well also change their state."
>
> Rotation already visits every flexible group in merge_sched_in(), and
> previously group_update_userpage() already walked the siblings of an
> unscheduled group when it was mmapped. The extra work is a
> perf_event_set_state() per enabled sibling, and the second userpage
> update only happens for mmapped events, which are rarely multiplexed.
>
> > [ ... ]
> >
> > > @@ -4156,29 +4178,38 @@ static int merge_sched_in(struct perf_event *=
event, void *data)
> >
> > [ ... ]
> >
> > > +     } else {
> > > +             struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pm=
u_ctx->pmu);
> > > +
> > > +             event->pmu_ctx->rotate_necessary =3D 1;
> > > +             perf_mux_hrtimer_restart(cpc);
> > > +
> > > +             group_set_inactive(event);
> > > +             list_add_tail(&event->active_list,
> > > +                           &event->pmu_ctx->flexible_active);
> > >       }
> >
> > [Severity: Medium]
> > Does appending unscheduled inactive groups to pmu_ctx->flexible_active
> > degrade perf_adjust_freq_unthr_context() from scanning only active coun=
ters
> > to scanning all multiplexed flexible groups on every scheduler tick?
> >
> > On every tick with a frequency-mode event or unthrottle pending,
> > perf_adjust_freq_unthr_context() holds ctx->lock with IRQs and the PMU
> > disabled and walks flexible_active in perf_adjust_freq_unthr_events(), =
which
> > continues past non-active entries rather than stopping at the first ina=
ctive
> > group.
> >
> > In addition, perf_pmu_ctx_is_active() checks !list_empty() on
> > flexible_active, so a pmu_ctx with only inactive groups triggers unnece=
ssary
> > perf_pmu_disable()/perf_pmu_enable() cycles and a full list scan on
> > unthrottle ticks.
> >
> > Since active groups precede inactive ones on flexible_active, breaking =
on the
> > first non-active entry in perf_adjust_freq_unthr_events() and checking =
the
> > head entry state in perf_pmu_ctx_is_active() would avoid this.
>
> perf_adjust_freq_unthr_context() only walks flexible_active when the
> context has ACTIVE freq events (nr_freq is only incremented for ACTIVE
> events) or on unthrottle ticks, and the walk filters on =3D=3D ACTIVE, as
> Peter noted on v5.
>
> Breaking at the first non-ACTIVE entry is possible, as on hardware PMUs
> the ACTIVE groups always precede the INACTIVE ones on flexible_active:
> after the first failure in merge_sched_in() can_add_hw is 0, and
> perf_promote_sibling_to_leader() adds ACTIVE siblings at the head. It
> does tie the loop to that ordering though, so I've left it as is, but
> I'm happy to add it if Peter prefers.
>
> Thanks,
> Ian
>
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d39=
8770d742df8028634925da3e4.1796365469.git.irogers@google.com?part=3D1
