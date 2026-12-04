Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405895;
	b=LjJzQBIxKDI3NtjNQTcD8UWLeBFeAfYThHy7Z4FC2EgQu20Ohd8PF2kFsXAhOL6rqf8Y
	 VV1EeprdFhd81LAhHTRgIAEkydTPKPv0/MIGZ08YsXkAjGaJIjJUHL4iwWvcTW/p/+iDv
	 begrQaDPcYv/3vdFHZc+0K7mgcuTA6iHCrI3y8BaDku1BeDycEXkuUrCNnBLwt84rkexd
	 jHlwq6SSA7UUU2egrVkx5rbuGPLs3gpPIvbNSVQy5KtDLSl7u70MnxFnkSrgVqLKhXrPN
	 iDspa1Eu6wX28pSaQejHrhwW+kXb63zAgV6KFDDeh/+NQRYMjCaA6/11Xpt5PHCxedw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
	b=VbBEqUwwbQsHOVc+Au7NPxjNnH9vHVR3HMylYL8wCkVC9HKPdDh6S3rErOmHMh0S6BtM
	 VsRRkU3w43npgZpdnwrTDtFy6js1S5vF0fi5BqyCqJORgtkzopHLDYz2X5qs/v979mQIG
	 pInxPx9ZWSVs0i7wlaQXklFV8/s+/ea7YHgfkPXtzv0X02RBbh2CGHxvGVa1rwBhCt6Qw
	 hHfP5t+tKcrhJQLIzHfNJy3tifLb3xy1No2Pb5FCttIX4PpEDrHlZQyamzdNtPcpBIPdo
	 9BW7bHXVpLvkt7K6q7OeJ77dLfGeTrKPB1G1TfJF+P4yi2JxF/PIA5PLeBu7JpLCeUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n02kIhqK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A4A606A334
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 17:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A4A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n02kIhqK
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so312391cf.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 09:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405894; cv=none;
        d=google.com; s=arc-20260327;
        b=dUfpp+gVSHptW+EnOZcF+SKkE7sIxX0c5w4avfDwPKYhZborUBUq/1umMA1uNjy8OT
         i3XGW6QLAPChIRIHal1Ciiz97oUMPjyU6e5shIY1oXIbjHc2Z6XLVjncn/Xc5iqqgizj
         Ckst/LCqaGjSzaD8ANsGod9QccJUq2DMfoz4WkQ/QL0KUXb0RRNrSRpBG0f48Vex2Vmo
         xSC9bVfQ+7BjS5bsMpJlY9FLdGVedby+xvAKGm2691BG1t1sMXRXun7ChXTH98N3WrsI
         vncULfyxICoRogSo/RBIfYmK91pHCWR2h05TcM8gO+QxDC2ZxC8dqa7A+KKptCVMULvy
         h3Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        fh=A+ihVufBwRPYE+vTKgbAZOdgKZVz2niaxun60PctiOY=;
        b=dijWnHl32AR+zvcg9LZcQub0cKBafx2mzCaeW49woeb2T29PCpva8wq6PsGpsgT/Cb
         Jlc/t/A8JHVI+GKWEZbw9SK1xBOWE8AJeFuLKDI+3Kv/4CcUvqAGy/69Rttb1uljZhLV
         0HUL9wGKY7011VzpzPoj2DksC3VkNdk73JtRSqjYQeqD+BkOJ7OeYfcHlyOQESQ5520l
         zsCn5ThGcsfSaWi9uStichCH8XrNtNNV/HHLCvY2/Akq93UDuXBwGWNp7fIWEBr39asy
         +lfg5LMzKBcNHgb64IgpqdBaDmsg0um7CrETppcDLsy6PiemAc1hL765UQuUGmgtH4fe
         zrVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405894; x=1797010694; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        b=n02kIhqKTSdyHC8Cek5+MRfNgwdDAA7+lbQs/HJBg7R8FyZT7cuGVT7pfKXOVN3SFf
         oMaUg5TdmSATSa5oTKtxx3SkUaYt3VEnW/z2JVNquHoTcmSouD/6cB9qHFCgA2GtcWUh
         Mkq5XLtk4gO4oAc8gpfBIT4ucmQSzL85GxgVAeFDGJY7cOsAaV36X0wQB7b6g34CbQ1C
         5n5GQOPggRMlv6IDkzTJLjllG0M5Te5+79TrqL0MsTIWEVJbG1SDtvnlxxiqb3J+gzfO
         Kd0XO3Na5yRPtiXdYGPpv/4s0nS8n6fRKHlCMbVo+SLpowyQa0IJuVaVbB2xA+9/rla4
         /SBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405894; x=1797010694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        b=vRNGnkd67tClft6pKkSnEW2nxswibIjsiedJJKIHFoFH6eBfMJtEEJjhU27aPnO/ed
         RZ78iQJlSKHqiiZa9pfVbxRxJxAUUaZKkEDChMHjflm/70oU9AOv2B5DopqZq6r38ASe
         Ym/3q21L4dVRE+vCT4q2r2ja860jnK397DcX1w7tKH1bWArvyOLozLnshX65IEdjxxS1
         lZrgY1ffa8/44XJUmzLuQqTz2nkT+lqDY7r6PaY03Zt2w7Sm4ggmFJhBsm/kyRHZn9uw
         GPDy7ERYKDw5s4ZKR1CIukmlywdGE0ZVCTXHNq9yZlJrinoqXLr1Zt58H8Qf8qEZrb8w
         73lQ==
X-Gm-Message-State: APuU4Z81dkjE0OHrwhC8Vzfh2rWSYcLGyAxZ2995/82CcT0alBlptCnv
	BnQCkLyM7+TlQxWjAn9+iXSjKUzFsiAi3shGudlJZWjp0JFAkkhqzUXbTgpKHOHKr/uvcbWf3yr
	pjrwwZoBWHsxg5HsCl7ogtqkuC4CQHJT8I8LkvLIZ
X-Gm-Gg: AZFdTZeJAFito5plNeyXq+YLuexfLe3OBxwuelJHcDxgL1KeNyEue10//+AOwNsRsWX
	klOTwPfBn8vCMtGl4DqMgQm7gDdNjdjeb03kYIlQV4UhImsLoXW8544G3zrs9o7LY2VBZPa9C7o
	/u1TlttaPrrzRr02MSfEWvUuuHr7tYxnBiIiY3l0tbnuHBZhOLNYR9fwblK7MwaqTl5oCl7EAHk
	e+BfuyXArHZlaqZluEameYeZSEN7f7TT1NQ3+GdhOFpLE1/Ftex6IyxcjE7fd4WT0PPjHzyd5qX
	YA+aK2l7ORVeou+AEw8eKe0V1bUNHaM2OZ6RPyM5Bi9ZdxYwKUgTKUtwlbm102aVisBt2MnRD3U
	b0j86BK7mfQj+WZQpheLKlGcENARV1CLcV6e8djQ/qwU6l0Cihz1bPlyVs//eLAS1KIU=
X-Received: by 2002:a05:622a:1b0e:b0:55e:36e0:29e3 with SMTP id
 d75a77b69052e-55e471dbd3dmr337001cf.20.1796405893194; Fri, 04 Dec 2026
 09:38:13 -0800 (PST)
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
 <CAP-5=fWU=Mhm6ntqGCW=qKa0N2gCpv4Qa1qmY94EvmSguFDJ_A@mail.gmail.com> <20261204171435.GX2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261204171435.GX2668804@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54qfl3g_UALU8qCyNNP0-9e2Am1WEkSXT4QucRiECrBKLXwQHKMUqNzXSYM
Message-ID: <CAP-5=fXakvF7=m9pm7RoA5TCzNfKg=CRNtjDVRZThQYpegehoA@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: Peter Zijlstra <peterz@infradead.org>
Cc: sashiko-reviews@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:14=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Fri, Dec 04, 2026 at 08:39:14AM -0800, Ian Rogers wrote:
> > On Fri, Dec 4, 2026 at 8:38=E2=80=AFAM Ian Rogers <irogers@google.com> =
wrote:
> > >
> > > On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrot=
e:
> > > >
> > > > Thank you for your contribution! Sashiko AI review found 2 potentia=
l
> > > > issues to consider:
> > > > - [Medium] perf/core: O(N) INACTIVE scan per tick in
> > > >   perf_adjust_freq_unthr_context()
> > > > - [Medium] perf/core: O(N*S) sched mutations and double userpage up=
dates
> > > >   on rotation
> > > > --
> > > >
> > > > commit 7f7c05c1a50554767d36de028fe90262549caf18
> > > > Author: Ian Rogers <irogers@google.com>
> > > >
> > > > perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled ti=
me
> > > >
> > > > This commit introduces PERF_EVENT_STATE_ON for enabled events that =
are
> > > > filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE=
 for
> > > > flexible groups that cannot be scheduled due to counter or exclusiv=
ity
> > > > constraints, linking them onto epc->flexible_active after the activ=
e groups.
> > > >
> > > > > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > > > > index 614f9f0e65005..fc312d3e309fd 100644
> > > > > --- a/kernel/events/core.c
> > > > > +++ b/kernel/events/core.c
> > > >
> > > > [ ... ]
> > > >
> > > > > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event,=
 struct perf_event_context *ctx)
> > > > >
> > > > >       perf_event_set_state(event, state);
> > > > >
> > > > > -     if (!is_software_event(event))
> > > > > -             cpc->active_oncpu--;
> > > > > -     if (is_event_in_freq_mode(event)) {
> > > > > -             ctx->nr_freq--;
> > > > > -             epc->nr_freq--;
> > > > > -     }
> > > > > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > > > > -             cpc->exclusive =3D 0;
> > > > > +     if (active) {
> > > > > +             if (!is_software_event(event))
> > > > > +                     cpc->active_oncpu--;
> > > > > +             if (is_event_in_freq_mode(event)) {
> > > > > +                     ctx->nr_freq--;
> > > > > +                     epc->nr_freq--;
> > > > > +             }
> > > > > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > > > > +                     cpc->exclusive =3D 0;
> > > > >
> > > > > -     perf_pmu_enable(event->pmu);
> > > > > +             perf_pmu_enable(event->pmu);
> > > > > +     } else if (refcount_read(&event->mmap_count)) {
> > > > > +             /*
> > > > > +              * active events get this through ->del().
> > > > > +              */
> > > > > +             perf_event_update_userpage(event);
> > > > > +     }
> > > > >  }
> > > >
> > > > [Severity: Medium]
> > > > Does transitioning every inactive flexible group and its siblings t=
hrough
> > > > event_sched_out() and group_set_inactive() regress multiplexing rot=
ation
> > > > latency and double userpage updates?
> > > >
> > > > In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_=
sched_out()
> > > > now walks all groups on flexible_active, including unscheduled inac=
tive groups
> > > > and all enabled siblings, moving them to PERF_EVENT_STATE_ON and up=
dating
> > > > mmapped userpages here.
> > > >
> > > > __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inact=
ive() on
> > > > those same unscheduled groups and siblings, mutating them back to
> > > > PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second t=
ime under
> > > > ctx->lock with IRQs and the PMU disabled, even though neither the C=
PU, task,
> > > > cgroup, nor EVENT_TIME changed between the two calls.
> >
> > +Peter Zijlstra
>
> Just ignore the thing if its wrong?

:-) I know a number of us have gotten into the habit of not reviewing
code when Sashiko has feedback on it.

Thanks,
Ian
