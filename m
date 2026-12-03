Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264348;
	b=T7OOq7mdhUon93kKxEN50k3d+bi8wLG5M3aG8wH8Q5i3onjzG+obyjNClE6kvuDotdJr
	 ZV6FQPhbPdcx+rllE/2KV3RDsDvzOYkE+LUtXfzc+pDkMI/S3XujDlKTGzdR8TpWxGO6o
	 2ZZb6ic0F6cU+hGFRxCZ99M3bQRSKeHtc7DXAexlYRSXyrgRDYg6nU6IZZ337Jt0+w0FJ
	 jeVp/iAvVOEUSIXc1hUmsc55fbyez7aL0wPNxhoPVC+F1IEPHZNCegyxKPfRFYchVY7z6
	 kIYmMfqJNhTQ5w6tS6vaC53pbTEagvDRN6d3SuJGiYExw4Wc0ZIS6nAkmt15DTO87ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
	b=rhcClo7grcpuPxqhFKf7o2bscWMn5Ok103Cc/P7/puI77EqswB6wf2X+kVS9VMDiVw2V
	 M8mCySF/xMlmqwLp/usDrWHbZO+wO0n7whJDijqt8s5sJW2RyEoaUGzGZqywqWPkCc0NI
	 +LmPFRbfRhefMGRIQfc8mxZj3SWZijRN+eDZ78BY1sQm/cfUrzurEEPm0317wK+lsT26a
	 Pf1TpZWWtA9nvjK0MDcgcIv3rD4LeYMPvqiiJ3WwT7nKWrrYe0hxhQh0sNcgRE3X4G7U8
	 obvGMqu9Nc74nBsiRYQBlQE7HpBjYIVW23pjrSF+aO39eYAP+KeO9jpIHUCxDQGH1Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DHYp7eIU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4381A606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 02:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4381A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DHYp7eIU
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7d65662077cso6654744137.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 18:19:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264347; cv=none;
        d=google.com; s=arc-20260327;
        b=l+eybaOGdnwhqbgEcJYvLvZB3O7J275nIEIG37hij6prZytUtjrhWlYxUD5fYZrCVt
         y/KrMh6jxihE3jyyUL53IbWShq2mY9DHIPBeD6AM7JYIVA7N+JyxJDJdKlxrGS2HV4Wl
         EIXpFOBFKhdoeium0YbWrNs0GD/UezCf3bCgFsLJ8OJ1cAFZlHsyqOZU3EmhwYZXi0e3
         MLo19FKHKQbh64OOQQ8TnxEnvehw3euFXYKtrAkCQeH6+zo5jr833lF4nSqTLMLVphZ0
         OZXZpFyWfG3RBd1V/k2eEiAJuElyv/LmOmFqPPwe88o89EADj1u1Tj5bQZGZbUosrk4C
         pJ6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
        fh=u9Vm/TsU4jj5Dz9RTbdOn5ePDHrePojYA608J0iE1KU=;
        b=GQ4Fh1r5LQdyUuH/B/fdDyYK30jSQ1HUeU0/C/Up3feSP3X97kPoqIoAlRePjw2qy0
         feA4A4CfsBc19yoUQ/VAXmMzuCBdsiSvlOuMvLFdOTRmYHFjNLcRJJfWV0yEwwyGvRvq
         MY2ZViaX8cYKaPotswmw98CqWGhRLZHAciMUwj1FoBKlNvf8joR31XLpkeSmT1IZW6uo
         BWyq1EaI7ssaPzkWItpY/pdo+3r4U6f6I87yjV8QzmtF/6gAKiNFyyo2Yq9Wt6QCk/ft
         p34oSdNb3uC+AmSQQ2ZfavlCl+kPPEB/JwFpTk3LVHQUllyti0Xj4k6F8dpSkLv9NOxn
         LtlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796264347; x=1796869147; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
        b=DHYp7eIUUr5WsI/GlTe83w/eACN2ndzAwsQkdLqjPiQ6KXcPBzNb1R0JBr3IdrLWBp
         KfAQTOCFYFITU1eIP+vLFfJURicwpZHbrKpIISfpxwWPcoKvkD5+j9Br2W0rFS6Trzwl
         CXWyo0wdmUx9sV2cSzrAOOZd5m27bKcnrau6JzGI+Wg/ymiqVGkFvm+TZbcoMcyCjy8L
         Maf1zfH5C0PKzAokBZmTrlKOtWVCms4sMwEOwB7ncd5Qh/mSxeI45t3VvD0p+rL8JYUD
         rvd+CXAhDuIgYZE5s0VXE9XBmdO9Iw2jYoY5DRvcfFR4G2hW0CiuZoAq9qe85GxtEZll
         EQ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264347; x=1796869147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
        b=rcIbZqKt2VJ/l+SlMe6WWoAlA6vk5JysurZwBthRsU42Q538dJ9FhDZOLD62zkQgyD
         wktC5C1gThJYA8YWFyy6MkGT9hWpxQlTYh7S6XyGg0hVx6ACh1ihbWO1WsRRzjuJ9LHF
         pg9WYM+pDnN/tY/QFpuzngz2LO1j7aCBU95MrYfBQARzVl5QJDP9RzTjV7zySrjhWKFK
         hWpPAR1YyBtO7cn///S+XMbgt38grGIPXgjiUorbHS63U8ylbPxipUnNFh6dTSoA/CZx
         rw/pMpFf5zJjZGdmCyyIAmVheFeoIOEaWk50KsTd5Wh9ISWnRCNsyOhn/ySiDkUthR0Y
         +83Q==
X-Gm-Message-State: APuU4Z8AW/I7aVvRqoyjzeebYHq1Vl0bR0sdnInVu1BsT+tdjerB8GPD
	D1c5yb1GQE3Y+7+OLj0RHq1Mx7mG3bREWEQ84HrvJcKRwTs/x5NJTvv6I6+pwXSIq0dB1hkuLNm
	DrM7by/qxaGpVjBFNZJXQ0us0OEoQBV2Bjz7KjcbmNl+gtvmHy7RZ2uff9lRAlQ==
X-Gm-Gg: AZFdTZcDE32ybQwzRbkL9Qyi8sOF0LnH3BQtRARVE0t8CBjuKYKwmtmPNtbSh1B8MGu
	qzQbKcC25akBhzpdcGIJAqdKMIb8jRuSiOYgIn10+QLUr7S/IER7qH9NqBBYHdKlZ5CHRyDiXSM
	yERivNdNPR4cP5N5HKPUfyO2ZFo9r6c9UB4wx34rTIWJmeWbrzsxHNpwQz9s6JUoCDYviirrQs/
	X5mKhZz6xTLTTlxRdDQLf+BoOK/4lGYufEaP7pvmX6pZSrBFWjYSCUhSf+5xjgox90ALiat493H
	Qa7OFR+v11EJNOv0HujTURST/+PcjWF7AN5rsus3h4H+jK/hquXvC+KIMv37U2hHU3Yr8xkG76s
	iUiardxRXGqnV2j/yGpEPRQe0ab+BLmm7CzmG
X-Received: by 2002:a05:6102:4245:b0:7d1:cf05:f2fc with SMTP id
 ada2fe7eead31-7d73963a40bmr29346076137.27.1796264346571; Wed, 02 Dec 2026
 18:19:06 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125041900.3243569-1-dylanbhatch@google.com>
 <20261125041900.3243569-2-dylanbhatch@google.com> <sashiko-outbox-232592@kernel.org>
In-Reply-To: <sashiko-outbox-232592@kernel.org>
From: Dylan Hatch <dylanbhatch@google.com>
Date: Wed, 2 Dec 2026 18:18:55 -0800
X-Gm-Features: Aa3M54oTbe4RXgWeFwHSaFjnakU0jEqvSl22IMqnLYx42IwXB8wFX8umc8XfISU
Message-ID: <CADBMgpxjp3d40x1b7=YonfvMhSLKUYLgiwyR=8sTw1Ze2Q2W6w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] sched, livepatch: Fix transition stall for
 CPU-bound tasks
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 8:46=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] livepatch: klp_sched_try_switch() transitions task inside
>   klp_ftrace_handler()
> --
>
> commit 838d28a5585cbc1f5e4b8cf8405e19da19b1f60d
> Author: Dylan Hatch <dylanbhatch@google.com>
>
> sched, livepatch: Fix transition stall for CPU-bound tasks
>
> This commit removes the TASK_FREEZABLE check from klp_sched_try_switch() =
and
> updates klp_send_signals() to wake PF_USER_WORKER threads and call
> resched_cpu() on running tasks with pending livepatch transitions.
>
> > diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_=
sched.h
> > index 065c185f27638..533b754f10da4 100644
> > --- a/include/linux/livepatch_sched.h
> > +++ b/include/linux/livepatch_sched.h
> > @@ -14,7 +14,7 @@ DECLARE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
> >  static __always_inline void klp_sched_try_switch(struct task_struct *c=
urr)
> >  {
> >       if (static_branch_unlikely(&klp_sched_try_switch_key) &&
> > -         READ_ONCE(curr->__state) & TASK_FREEZABLE)
> > +         unlikely(test_tsk_thread_flag(curr, TIF_PATCH_PENDING)))
> >               __klp_sched_try_switch();
> >  }
>
> [Severity: High]
> Can removing the TASK_FREEZABLE check switch a task while it is preempted
> at the end of klp_ftrace_handler(), after the handler has already redirec=
ted
> ftrace_regs to the previous patch state's function?
>
> During an unpatch transition (or a stacked/replace patch transition), a t=
ask
> with current->patch_state =3D=3D KLP_TRANSITION_PATCHED calling a patched
> function can be preempted before ftrace_caller transfers control to the
> selected target:
>
> ftrace_caller
>   klp_ftrace_handler()
>     ftrace_test_recursion_trylock()       /* disables preemption */
>     ftrace_regs_set_instruction_pointer(fregs, func->new_func)
>     ftrace_test_recursion_unlock()
>       preempt_enable_notrace()
>         preempt_schedule_notrace()
>           __schedule(SM_PREEMPT)
>             klp_sched_try_switch()
>               klp_check_stack()           /* sees only func->old_func */
>               klp_update_patch_state()    /* sets KLP_TRANSITION_UNPATCHE=
D */
>   /* returns to func->new_func while task is KLP_TRANSITION_UNPATCHED */
>
> ftrace_regs_set_instruction_pointer() only updates the saved IP inside
> ftrace_regs; the return address slot unwound by arch_stack_walk_reliable(=
)
> still holds func->old_func + MCOUNT_INSN_SIZE until klp_ftrace_handler()
> returns to ftrace_caller.  When klp_target_state is KLP_TRANSITION_UNPATC=
HED
> (or when patching over a stacked patch), klp_check_stack_func() checks th=
e
> stack against func->new_func (or prev->new_func), so klp_check_stack()
> succeeds and transitions the task.
>
> When __schedule() returns, ftrace_caller jumps into func->new_func even
> though the task's patch_state is now KLP_TRANSITION_UNPATCHED, breaking
> per-task consistency.  If __schedule() context-switches the task out afte=
r
> klp_sched_try_switch() marks it unpatched, klp_complete_transition() and
> klp_synchronize_transition() can also finish unpatching and allow the
> livepatch module to be unloaded before the task is scheduled back in and
> jumps to the freed func->new_func address.

Will fix this in a v3 prep patch.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261125041900.32=
43569-1-dylanbhatch@google.com?part=3D1
