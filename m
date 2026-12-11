Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007419;
	b=MkSeQYtigtcWTVRD7eC4MyOWuiRk7x8gM8Qhe6cBZk7OmnU+PN5Dsczh7mSMtyese4Fa
	 HLcI0L0ZS77AyB2gziIu922FvuLn3h4bKByETCIRDx9SWRRjof5pqBzhuEJ0BlyZGdFLA
	 FNaSsbJ7ZnqdgGICDxVZtN5MXgpoHa3DRULiXmLn6xyqh+qdW/Ival8oRq8W4zSjJTInW
	 1YcLLiCMfczqWO5io9XMYE/otPPYJZkGA02JhQrKQ7EYDLkgM603CEvdYLFRU5W+532Hg
	 vBKNVdGbcDNKNSXUmGuMuUMeOWv9zgK72u4Sgcl7maCvDX63DzpLHSTBxVLqEly1Fmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
	b=NP07DrwtCWx/YJUhwwVxA2a30WNW86z4VJsmtboxc+cDx0htUeeje5Dx1BXvAD9ZguL6
	 SSJ3AZLDOUZAr6Z/dJefSgvvqrNMJNRNXqHnjWur+50Yu4k1Ye7dCbL1FjT2+AHIiACPz
	 MdRwP8nmO/eDe9EqBdodQm5UBGRnNbgz+8Mkeo3ktLQy3AXd3EFd5PO/wFkgQ3VGQPDUS
	 PlT8SjX8OzMIil/tJdK6kasZgIsJGaGb3PKt4lIpU3LGisT3wbUBQsrEpfP944xZbUbDm
	 4xtidv1NnPEQMcI43T5vSaBbfw0ZmYCZxa7CzVYCJOofJUQCW8KlFzWKrx9pZv9oA/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbFCAqju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E6E606A330
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E6E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbFCAqju
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so8477557b3.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:43:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007418; cv=none;
        d=google.com; s=arc-20260327;
        b=f3Azx2MNZU6bTLu4VPSFh4FM/Qu2emMDarB188PiDbFFf7zw6/1kUnf/2kQYkP66V6
         m03xAB6J/gemqxEOYQECJFJwLpe8gKdWEoORk9lzLpfWI/k5jhNbmw0Fy9DxR8dwbn8o
         cwwzM3rkPbG2Cr86qgT8PWEeXwB0waubxvEM25BIHbY+GEG774CGsKc2hVhDg7laMWNi
         E8prsvLrPDxhK6DqLorkWK6SogJN2lb9n6rd4V4fD40ZnhHYHuMSWlqae8atijjUmwM4
         rFZVNVfxgU2WtPi8WpyvArLX4QHkn+Z4pONfhYE33cUHu7A4zfSngBh6v7AwEueZOSxU
         4x/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
        fh=N6fJd9nwyHTVBviLWqin7n91Vn056emKV6TFjw1VhuE=;
        b=bc+vE6iX8t8qAcMf0kb9nniAlqf/Qe03a+9XKtux6e39SuvDrdrbM4h6dhiT3S44El
         U/dYB8aeBGTpR5fAhe0v9LxUYgzFPXd7yrWS8AAiXOhu0RLR78DzdAXaY7ruWZSDeOkD
         QTpqM77VkoFygFGHxcyLw8rXmKqlY8SkCQPogE/kQBUO6QKpN3tkkO+ajsQ9sVp8BVvq
         +VqNTXc0tNSqx4VIT0c5BujGlunQM1d7v7wqEfA8KOAhMuPOcSjg0WnJPMiIGlQOzaZ3
         u8soQOI/CQioHtMBU7EJVC/5wgKV6AeLSQRYkgeOdbGdTDFOX+qryquWFtLWVWLKrf4M
         jRgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007418; x=1797612218; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
        b=YbFCAqju2P2RpzlKk2yG9cB/3pwUvaWhHJrPIyreabkO36d+UGxL8WrehvnnbCN/Jg
         5MIj1bwyiYb1UCnBR7DNYcjG+405ddIr7Sc1xH+Dn+wPKtqpXxfQP+CAHJoHtUVgot2U
         ooeHkJnLwLzR+lxb5+3WOwcF+iF8XdVE+bl1eFVlaq10eFEFL/0GCUmRB/5NbSeQOqPU
         dlbIjsRMWVmMJlK7sQ76vyS0s8iooxQdbMQDRjmyYZLdhIVq92NIrw3j9EmYhGM/3If1
         v98zTScxWwQRzH2QNpqEC2q8aPcXk5Yeptq59WD76nwEd7CUBuiXlua9m1KQa0dqiurT
         8auA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007418; x=1797612218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
        b=vp726q05ao6+gXJ0v+eI6RP4HaBQVtCd2npCCwoaM5xE3d8OCMB+oFy59wpheXXRVp
         nm1quX+1E7pkgbpNjQt+Unj/0d149r3Ir8UtvE9TQu7q6+wSjix+tz0NULgILaLlkOBf
         1W/qAaDsuicI47AxXS7V4rsJTyRBCWlmHAZs6NEbmpPVRrPEDiEH7pH+9VElMdZvBThG
         9lMB8yaG6dmITX9NEbrHVgVv2nXahQQpTPmw+jUBCeB4t19XrID1wXsijycWO8pXTeoJ
         zSE0LNOTs1SJf2/LL3TYurPd6Nb5K6jr5+cBRVtddwSIAtg7WP1KuU2RG03hfyiL1cko
         03Fg==
X-Gm-Message-State: AB4q+uGL4Ais+bDnu3uuchJo0ZZKaayhWhQse+SpZl88qHTDdfg+IvaB
	HXgPZoeCGBc1FpofWERFbRWMpF+C1Ve1bedua9FJikBvvkgBMhah5Q2+7me5y6hQEbzF6bi9ndM
	DIfD96FnNY2wXmFLSpTNLJFWpnqXRP8rpeqF4QKE=
X-Gm-Gg: AZFdTZf6cL/6LuSPybttLL+12OZCxfRS7h5HBRegw0zddZSp2Efa2OWDeCDcEr3bvEV
	5FXN282aIhoPXry+8hHCvv1GaVNAWq5pnKcdPSQqRX9cfe1aXDqPL+ozTPP3k8ZawfNio18a2DC
	oiD/gS/QgNel6tXCTTfEfQoOnyUYGa5XRXJoz3a4mlQj48El4NWFV+Dm7kOiPbYyoKkCMqqfIGp
	C/kRRVQq6fCsS0vXXLytAeSOKCCsakvaT7ZTKKhLo+/yZBtY2tkarPZ55vilb664w8Ep6l5qX6R
	ya401aQpKhWlSXQwdiGe/kHuUsE8rSW1LfAiZCd3TOwSXbDxFan4WVkgUbfdu6jmBVXW8xbt828
	cioGvtmqXgNEZOX7yAZ9LXd5a8kjcoI9I/4sdkpvOpsMwKvb7bJM4wnsA3YXrYpLbhxxthqo1A/
	vNLpko7Oybt/ZZ
X-Received: by 2002:a05:690e:134a:b0:680:57fb:60b2 with SMTP id
 956f58d0204a3-68057fb648dmr873267d50.76.1797007418418; Fri, 11 Dec 2026
 08:43:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211155923.77140-1-laoar.shao@gmail.com> <20261211155923.77140-2-laoar.shao@gmail.com>
 <sashiko-outbox-263918@kernel.org>
In-Reply-To: <sashiko-outbox-263918@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Sat, 12 Dec 2026 00:43:01 +0800
X-Gm-Features: Aa3M54q887UoTNytuI5AM3CFYTvyZN5gDTKYunEt24GORCf5OaGv8drdVNd2c50
Message-ID: <CALOAHbCmdoR5vKo99CeNu1WTdbKZ1hkLidLLb=mjk6Tak_Zc7w@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] livepatch: Disable preemption when checking
 current's stack
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, 
	joe.lawrence@redhat.com, song@kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:10=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] livepatch: wrong Fixes tag and reversed commit order in commit
>   message
> - [Low] livepatch: inaccurate comment and commit message on
>   klp_sched_try_switch()
> --
>
> commit faac7518c715b44e8a981783c587f81a72db0ea9
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> > livepatch: Disable preemption when checking current's stack
> >
> > klp_check_stack() must be called with the preemption disabled
> > because it stores the unwound stack into a percpu buffer.
> >
> > On PREEMPT_RT, If the current task gets preempted in the middle of the
> > check, __schedule() might try to switch it also via klp_sched_try_switc=
h().
> > The nested klp_check_stack() would then use the same percpu buffer:
> >
> > CPU0:
> >
> > klp_try_complete_transition()
> >   klp_try_switch_task()
> >     klp_check_and_switch_task()
> >        klp_check_stack()
> >          *entries =3D this_cpu_ptr(klp_stack_entries);
> >          stack_trace_save_tsk_reliable(entries)
> >
> >    Interrupt
> >
> >         __schedule()
> >           do_sched()
> >             klp_sched_try_switch()
> >               __klp_sched_try_switch()
> >                 klp_check_and_switch_task()
> >                  klp_check_stack()
> >                    *entries =3D this_cpu_ptr(klp_stack_entries);
> >                    stack_trace_save_tsk_reliable(entries)
> >
> > The nested stack_trace_save_tsk_reliable() would store another stack
> > into the same klp_stack_entries[] array. It would break the result
> > of the outer call.
> >
> > The problem is fixed by disabling the preemption around the check
> > of the current task in klp_try_switch_task(). preempt_disable_nested()
> > is used because it is a NOP with a lockdep assertion on !PREEMPT_RT
> > and it really disables the preemption on PREEMPT_RT. The lockdep
> > assert in klp_check_stack() is kept so that it still guards the
> > contract that all callers must have the preemption disabled.
> >
> > The direct check of the current task was added by the commit
> > 383439d3d400 ("livepatch: Skip task_call_func() for current task").
> > It was safe with the original static buffer. The percpu
> > requirement was introduced later by the commit e92606fa172f
> > ("livepatch: Convert stack entries array to percpu"). Hence the
> > Fixes tag below targets the latter commit.
> >
> > Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@ker=
nel.org/
> > Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu"=
)
> > Co-developed-by: Petr Mladek <pmladek@suse.com>
> > Signed-off-by: Petr Mladek <pmladek@suse.com>
> > Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
>
> [Severity: Low]
> Should the Fixes tag target commit 383439d3d400 ("livepatch: Skip
> task_call_func() for current task") instead?
>
> In git history, commit e92606fa172f ("livepatch: Convert stack entries
> array to percpu") is the parent of 383439d3d400, not the other way
> around.  At e92606fa172f, klp_try_switch_task() still called
> task_call_func() for current, which disables preemption via pi_lock.
>
> Commit 383439d3d400 introduced the if (task =3D=3D current) bypass on top
> of the percpu klp_stack_entries buffer, so both the Fixes tag and the
> paragraph above it appear inverted.

Ah, I was misled by the commit date of these two patches.
I will update it.

>
> > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transitio=
n.c
> > index ef70ff582da18..77ae96304682b 100644
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struc=
t *task)
> >        * functions.  If all goes well, switch the task to the target pa=
tch
> >        * state.
> >        */
> > -     if (task =3D=3D current)
> > +     if (task =3D=3D current) {
> > +             /*
> > +              * Make sure that the preemption is disabled even with
> > +              * PREEMPT_RT where read_lock(&tasklist_lock) is a sleepi=
ng
> > +              * lock. Otherwise, __schedule() might try to switch
> > +              * the current task also in klp_sched_try_switch().
> > +              * The nested klp_check_stack() would corrupt
> > +              * the klp_stack_entries[] array for this outer call.
> > +              */
> > +             preempt_disable_nested();
> >               ret =3D klp_check_and_switch_task(current, &old_name);
> > -     else
> > +             preempt_enable_nested();
> > +     } else {
> >               ret =3D task_call_func(task, klp_check_and_switch_task, &=
old_name);
> > +     }
>
> [Severity: Low]
> Can __schedule() actually switch the preempted current task via
> klp_sched_try_switch()?
>
> klp_sched_try_switch() only calls __klp_sched_try_switch() when
> READ_ONCE(curr->__state) & TASK_FREEZABLE is set.  When current is
> preempted inside klp_check_stack(), its state is TASK_RUNNING, so
> __schedule() will not switch current itself.
>
> Disabling preemption is still needed on PREEMPT_RT because
> klp_check_stack() asserts preemption is disabled, and another task
> scheduled onto the same CPU can later enter __schedule() in a
> TASK_FREEZABLE state and overwrite klp_stack_entries[].
>
> The commit message has the same description and also includes a
> nonexistent do_sched() frame between __schedule() and
> klp_sched_try_switch().

Makes sense to me.
Petr, if that works for you, I'll change it back to preempt_disable()
and preempt_enable().

--=20
Regards
Yafang
