Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100771;
	b=I5vVG0IjNLZbh4OeS07U2AU3OnvMF19fLhW2ikwCTtSJ2lKnysb1IGd5IrIr2Bze+Bsb
	 h1Dw86nPQ7jDKV2iZ4Qiym0w7nzF26L49abWz0J+1JBNsuB8sjs7gfmje+adnzms8ingn
	 GtbJkMr4Gqbk4nUqlyFDwvE/ufx6shceBafYB+9+xbGuaIrkZz8QYn0D059PID3Lid8l0
	 xuDeUXLzroXEXzekLFvjlTwlLOZVncDKe70jhEBoSBuYzlaLtbil3nJxIz+IASsbEcZAB
	 pV+AYhDx1iQ0PbrX7b42B67sU0pgUV/hxbPb9IvA5FSogYS2pgbfaU2f94kMhnBrjGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
	b=tEiK0Kv8zzUhFr6MZgXEi5YlfZNMU4///Ri/UQQl1RrdYCBSvmjvZYk47Kw5DOGr5qDm
	 c83EqeBe7k0TlEElxv4US+A+9Cuhy78hnhOV+uhSYWZj8I9XVdR+87fVvCXU2uoCK68Hx
	 ZkY0HtwX+rYcNIWT9Je1hRAu5l2G6oB5jz160EUdOzvEeGkvB6yGywrrtcDXVNRnK9zvT
	 +M2F28SlAHMKp0Nn9dpNmnOEX1M1Vlk1j5w1Vyixyv0RFn400w4QYx1Nw2f0mtgE7JXmx
	 7Qnp49wKy3k8I3XX5sYDrX+H6hBmOG5ca4/5bRvRPzNZpOM/Mat/4Ys1OVxx9P3ue9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/tRLrXM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA937606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 08:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA937606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/tRLrXM
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68081eb31cfso2082324d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 00:26:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798100770; cv=none;
        d=google.com; s=arc-20260327;
        b=fzMAXpgWzJfbU+IDTeU2j5vAKosmyTM6da37vQHJapoFJXkTzxFAF/7WokEYtQTz50
         gQe7t4e/FCaHyjlHNQG6JXchf/jafydmXhlQhK+ACRO9N5IHNNxq8ACchJr1hafSTIE4
         G5ATVRnTWFgdIQXEtbJJYih2p9n0XtJl4NDL1SyuP1p0hCUa8OpCvv5AmnQhGVNFhG3s
         rl+CiXv4t4tyeLK0NPMlgQufmz5aThIaQbUVx8QzlRjBwoBIHGnu9TIHJxkakVHLef/X
         pyUFKBC8eef6BSBv47rdeFWEn2Sy0e/aRtOZy0/pOZHDBqlp/auwvCdCsyuICLyTuuNm
         sZWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
        fh=N6fJd9nwyHTVBviLWqin7n91Vn056emKV6TFjw1VhuE=;
        b=HasVBNq44Gy4iugXF5Nddi/WBPKA8y/RUYE9I01/5ncwdsj3/1B6exRhXA7EjsR9D+
         7kMU6qsF28HbnLP+dRc6aj+RU58DpVcM2Hzh8bmWtpm0IDRwR7BasQu8FsTa0oVh+kM9
         rvLpUSDF2IRBF1aQeiDVZ0YeHHfB/nqFEAFDmWPRJ6PAK+hP3mXTUXai74aGWi/xYf8l
         O3yidCh9dhs/eCfRsSas1ybIAA0rv31BjtAYTJv+3UazvHW2n8u9hks6bYs8ftuDYcVT
         QMvCLU8OXQCHNWnPyKAW85D2rIsCNLRR4Hjpo/e2zIsw+kQogaagHAAWdD+/QQal13du
         xVjw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100770; x=1798705570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
        b=j/tRLrXMCuoErbdEJmHTnNPxxwosufPnZkH1gpxNrUQiAOBgZJ7764bk6It4PEMtU7
         eGoWn9eiO6q261YY91Q5pQWycJI0BacSRPsEs5SZVxXZmfo7/H1oMnJikR5ymqwW7qFd
         hzovrXlIT6+8Qp8wQNWzeu3D5nGx8J3+OuQQngPpbc4wdXxKauNPCiUljr/0dMbawwtz
         oYAAENkTsx5k1O4SDbL8xB1sobNlM9/fFlmauN0Y1JO4TFvjEdb8sbLWxYWx2x7VWHQ9
         eWgBWRkJASWLwZJ5zRzKC9EXLXqEKHLmJUTs4EXsXpYi19AUmICBC4qRepefNsQmEFpO
         KZhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100770; x=1798705570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
        b=HlV8p0SSXfWEcgMcHjflopV2v27m9e6vUUm3KuFgBngxFlQ2+uvyGFpe5vDAgU82eI
         gd89wKOumD23kXGzG1qZN8Ov7oCvmhHu2xowbHYaXhYAZYp2sKODEtgGMUH9GW7oEwZo
         eBMnEbj9lW92PONAxgRNQSXwrgL6EZ7kKziGimjcdOpq+VN6LmC4faEozGdHAXlBqOJw
         wkrYdE1Ml80Zd1Bfm7r+63xXT9W84/1mLKVJZavMO+yivLHwD1MY/PZAzjxd5mz3+ctC
         JlkgxoeTeuY8cOfZsn2E1KSIPxrJua94Ium2ZvJ9SyneRd7WoJ2OZ50S0CEn1B/zJmDB
         3o6A==
X-Gm-Message-State: AB4q+uH6/AMOXR5TTcaqIYylrHE55dFfnGjGb8X5o6nbjcynXUF3c8uB
	gWiAJkNdflfaDIFa1FZHQL0LkpGfU3lSi0tVLj9plVrj92pWzhNZfJ6tsmgSmm+pU3p1DDO8rp0
	VRO+Z7OQov2dvTSEo94rk+W5xAwaxngHjaOcYL30=
X-Gm-Gg: AZFdTZdt5h55gF/V30KPug7y0GMVFyV+TBVTgQvFm6VBFk7rynTGTsucZlkQhJ6yzCd
	FVId3Ug55zxeFpS5gH8IqNWRUBFo9YNefp25yzWI1VoPpg2R1+hYuKIsk3/AhR/tgTTgCb/QGLJ
	IE/ig7h4rhS89wu+r3+OKFVwFOqsV4Mr/jdf7ldbS8XdICQnoBshjYPFLhSGVRregoLuiwSp9kV
	RypqI4viRmlMHxSRd1XF03X3EZUjl0nKaKc/EshHs65ZHQevo2tZmBr8mi3w3CKG0IkR9LsfsfC
	Dov6HVNhLx5FJ/b0y5/cIuXkSHi20yxHm8E4FnUwi/j7pqfXr2P4LmykB39VGKtnT5nDaV7OYJw
	r2wz3BX4+4LsjkhXZSTOrL6E3scQHnrCv8p8En3ZPJ4lQHw8CeuGtmOxWYwwobSYftff2w4TPAK
	BBcNv6ZvapK3k6Fg==
X-Received: by 2002:a05:690e:169b:b0:679:a2c3:b2e9 with SMTP id
 956f58d0204a3-6820eba7ab0mr2458601d50.101.1798100769778; Thu, 24 Dec 2026
 00:26:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224021759.37443-1-laoar.shao@gmail.com> <20261224021759.37443-3-laoar.shao@gmail.com>
 <sashiko-outbox-286771@kernel.org>
In-Reply-To: <sashiko-outbox-286771@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Thu, 24 Dec 2026 16:25:33 +0800
X-Gm-Features: Aa3M54pf7_YPmBMlNdQnqGPuiNK2jtmp1jBH1TfsfTWcHblFm-3ign4T5noWlmA
Message-ID: <CALOAHbBkaufhJpSYNAP4N4KMRaLXACPhZwV2pzZ948CZeWp+nA@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] livepatch: Avoid blocking tasklist_lock too long
 during transition
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, 
	joe.lawrence@redhat.com, song@kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:35=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] livepatch: unbroken rcu_read_lock() in
>   klp_try_complete_transition()
> --
>
> commit 0beadf582ffc2d5fc47bee8df58243f356eb8eb6
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> livepatch: Avoid blocking tasklist_lock too long during transition
>
> This commit splits the task iteration in klp_try_complete_transition() in=
to
> an initial pass under rcu_read_lock() followed by a second pass under
> tasklist_lock if the first pass succeeds, and adds preempt_disable_nested=
()
> around copying the parent's patch state in klp_copy_process().
>
> Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail=
.com/ [0]
> Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
> Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimbo=
e/ [2]
>
> > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transitio=
n.c
> > index 3d33ad01321c9..c36c68e9c704d 100644
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -455,12 +455,34 @@ void klp_try_complete_transition(void)
> >        *
> >        * Usually this will transition most (or all) of the tasks on a s=
ystem
> >        * unless the patch includes changes to a very common function.
> > +      *
> > +      * To avoid holding the tasklist_lock for too long, we iterate ov=
er the
> > +      * tasks in two passes. In the first pass, we use the lightweight=
 RCU
> > +      * read lock to iterate through most tasks. This pass will cover =
the
> > +      * majority of tasks, except for some newly forked tasks which ma=
y be
> > +      * added into the tasklist concurrently. In the second pass, we a=
cquire
> > +      * the tasklist_lock to handle the tasks missed in the first pass=
.
> >        */
> > -     read_lock(&tasklist_lock);
> > -     for_each_process_thread(g, task)
> > +
> > +     /* First pass: Iterate over tasks using the lightweight RCU read =
lock. */
> > +     rcu_read_lock();
> > +     for_each_process_thread(g, task) {
> >               if (!klp_try_switch_task(task))
> >                       complete =3D false;
> > -     read_unlock(&tasklist_lock);
> > +     }
> > +     rcu_read_unlock();
>
> [Severity: Medium]
> Can holding rcu_read_lock() unbroken across the entire task scan cause RC=
U
> callbacks from concurrent fork/exit traffic to pile up?
>
> Now that tasklist_lock is no longer held during the first pass,
> copy_process() and release_task() run freely on other CPUs while this
> multi-second scan blocks RCU grace periods system-wide.
>
> On each exit, release_task() immediately refunds RLIMIT_NPROC, cgroup
> pids.max, and the PID slot, while deferring task_struct, signal_struct, c=
red,
> and pid freeing via call_rcu() in put_task_struct_rcu_user() and free_pid=
().
>
> A high-rate fork/exit workload can therefore accumulate unreclaimable sla=
b
> memory in RCU callback queues, bypassing process limits and risking memor=
y
> pressure or premature memcg OOM until the pass finishes.
>
> Since the first pass is already best-effort before the second pass under
> tasklist_lock, could it periodically drop rcu_read_lock() and call
> cond_resched(), similar to rcu_lock_break() in kernel/hung_task.c?

Maybe a simple need_resched() should be enough

index 68ca44eb706a..b06271b245b3 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -469,6 +469,10 @@ void klp_try_complete_transition(void)
        for_each_process_thread(g, task) {
                if (!klp_try_switch_task(task))
                        complete =3D false;
+               if (need_resched()) {
+                       complete =3D false;
+                       break;
+               }
        }
        rcu_read_unlock();

--=20
Regards
Yafang
