Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654553;
	b=IvhEj1d1aUEpzJFoRpVfy0NVeQUUM1Gu0V7Cwb3lDn+b1u+/2nuzPobzghouxSfWVpsS
	 braVTrB+CnK0fc1C9gtiHipEEMfHABVoQrflmZe6wNZlZ9LHb6Iv5kdfM9Y5OV0gwGtIT
	 Qho+2diSBan0rJ35MSFMBWnsOYjykxY8YVTRQHQzvW9S2qpZgDpPzAkmQ59cjwjuHPIon
	 3MaRKSMuLHRR49cZztQXrnX2bwZZzRWtr+QdznGyDaeRvJuvenlXnFfXjr0kLDycb9w2r
	 HfFFJXJsgSW5jIAfBOMwNnVU24i81VSE5RjeXxnBCLWnvEZr5HJnVrGauOKa4KavdVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AHWOtK9jytMpI3XOyJc584o0cGfR1yvwvJY3i5snpHM=;
	b=Z11OrmODwo4dAy5YPZ3jBe0SxowJN6RVCqm9+DPwnMrtVU84PK3pKsdOFM1ZyIGCZLcf
	 KMXnuzB+TiXKdUTiZtLgA0BxasMV1x1T9z5RzlpgmoyIu/3HbSDl2ZsUrmnmK8VxJh0aH
	 v63DRfIrKYjicAlxA2Vsgf+w4Vju5GBsM9ugpoQdqZ/Yote5ExdFygqwfBSGs2Jmat6mV
	 L9LsZOn29i6PqIfSBLv4iULu1rQrpGBjNwr1nJ7pjH2S0w+HBuWrSZFb74oLDKxRpZ1hi
	 xYr2XekA+pKICE57dLSLDadtgz3SYCi8JMs7T9BelhBueDNLaBmsPE/XX0ao+/g/7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GKj6AU0+;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F7C606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GKj6AU0+
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so2031266f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 06:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654551; x=1797259351; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AHWOtK9jytMpI3XOyJc584o0cGfR1yvwvJY3i5snpHM=;
        b=GKj6AU0+zjDSqUcpGkPVCtF15/IXwVWUgE9w26CZj+02V0zf77nrDgIQBRwXDrszZE
         hXqlfAVk60WT1wbEs/cE2p3eaAV1CihEBKQFvQv4Gbe6TfydLuTxVmP1XsfEKV3Fbkxg
         dVtEpY5hNzRkmp3ccSbkFKzCJSCV2f6hBrwJnh9YdukXcAfe3drvbQR255eQFuqlGlr1
         cuN890T8qD/MElwOD7lrXs97FNISs2HL6NFTvH87NzyPYMyMjosjJkMCW/RQaQ0rnZzi
         3ofFzke0kKQnNdahBxun10ODS0NHoQ/GgR/cdQiGr7N7YBR22iKTJ6iEsNNsMj+w0UcC
         k9IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654551; x=1797259351;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHWOtK9jytMpI3XOyJc584o0cGfR1yvwvJY3i5snpHM=;
        b=gWlNjl6aQ19etiHspZY6ezlZxbcwBS0WMgR85ydo2upWAh3AlxFQGXNyW/SvuzvTwM
         UCEkLl1RZLtnNLeVZBLm2PY+8K/TVcdKmx8MHjqE0Yne7ab8tve06MdUKPmHvOtRAihR
         mFWDcyzm63Zqmf2xg9xXF9gqdBkBF0nut1ZGkbQaZAU1HcNQc4Uup4N7e0F2zo6PBChI
         z7tWxrTyNNHxF6VaiktV5/3TfglXDdWUWfjisJq4z2YwP5cKY8HzvfQyJYVGahe83k5u
         MCfFvygRMaxl5qdiHqqpwMP9DwyJegSrjIT2ktFjoZKZSjjvUGEjh5wyobGnB5BJmYJz
         FssA==
X-Gm-Message-State: APuU4Z8YFv+HalyOwmLQEIyu3JIF1o6+2fwaoUiEmClNMaSTL92dX2uD
	ovy6NWoXZEl708Ln/e99AmLCbnef1uxEjKOtqjXQhVjSgK5/rOZH1FmCN9sHe0z9RcyNEA9G7c0
	bwk2QeyA=
X-Gm-Gg: AZFdTZeUq3HTguvFgzb4Bv0TmN12vufX7ucUCFufZNHvjgj1Iu0PQT0bXAt3qpnMCwT
	UrJCEftSzvZZJtvQo0lYmo2NSXApXG6BOvd/endvTzbq7n7sifnysv2PPIxgXwb94475tr1/YPl
	AxPcPntpq72UN4Z66T0vQuE+YfFDuqz9VwijyyvJXvWL786O3pL6VufoZ8hJvGUONhzMWSvnREN
	FtJ4VQqCkFUBqLNBE3Y+6cvjdLFrCWgBNJcHC7qPde1ntXaYE1eRAy7Qb6yiMgMx9zZCHW+ccu6
	b79yVqSJWR1xUGZ1EfwkzazlxZ9maMoAtJf6L2EUBSG7qUo6TlArL2hBMFauG2tL+vYCQKocWzN
	EW/pYNs7YAGbJ7p+jbVWoGl8l1oGULFVp3i4lsFwqctN8lCR5ehDjBPk5e7ZLqkKJP1hRbqL6Uf
	lo5ry0XAxR/n3McrDdsDv5DrpCYGEP8SlF4EHQlhj+dbZRP0Ox+MkhUMYzwWAxaQgkplZt8aF2c
	szsS/MfyLo3BD2Tz+wPge2XL1PvCveJimkTrZDlulwyEYcNBqxG1KaQxtfEeBqdWG6Jqp55MYOA
	e71Pu2dl2V/HHTmuC7XszGG6fzDhofjQpOs=
X-Received: by 2002:a05:600c:4595:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbeb6ec489mr204488435e9.4.1796654551457;
        Mon, 07 Dec 2026 06:42:31 -0800 (PST)
Received: from localhost (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm441241515e9.2.2026.12.07.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:42:31 -0800 (PST)
Date: Mon, 7 Dec 2026 15:42:30 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev,
	"Paul E. McKenney" <paulmck@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <axbF1lkAO8Fo8bq-@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251335@kernel.org>

Let me add Paul, see the question at the end please. I am leaving the
full report for more context.

On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
>   host-wide IPI fan-out
> --
> 
> commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> Author: Michal Hocko <mhocko@suse.com>
> 
> mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> 
> This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> OOM victims before setting MMF_OOM_SKIP.
> 
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 43e2a1ede9b84..754e3efa73666 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> 
> [ ... ]
> 
> > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> >  	free_pgtables(&tlb, &unmap);
> >  	tlb_finish_mmu(&tlb);
> >  
> > +	/*
> > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > +	 * killer will only skip this mm if it's already freed all it can.
> > +	 */
> > +	if (mm_is_oom_victim(mm))
> > +		rcu_barrier();
> > +	mm_flags_set(MMF_OOM_SKIP, mm);
> 
> [Severity: Medium]
> Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> under memcg OOMs?
> 
> rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> synchronous cross-CPU IPI to every online CPU with pending callbacks
> (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> hurrying CONFIG_RCU_LAZY callbacks host-wide.
> 
> Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> memory-limited cgroup (especially with memory.oom.group=1) can trigger
> repeated host-wide rcu_barrier() waves as tasks exit.

Yes, this is quite possible.

> This also runs when MMF_OOM_SKIP is already set (such as by
> oom_reap_task())

Yes, I will add the test. Adding a barrier when the oom_reaper wins the
race is pointless.

> or when free_pgtables() queued no RCU-deferred page-table
> frees.  Skipping rcu_barrier() in those cases, or using
> rcu_barrier_throttled(), would avoid unnecessary global barriers.

Paul, is using rcu_barrier_throttled generally recommended.
Documentation is not really explicit about that but talks mostly about
tests...

I will fold this into v4 unless there are any objections
--- 
diff --git a/mm/mmap.c b/mm/mmap.c
index eeb39eaeb23a..65d336c8b2ca 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1330,8 +1330,8 @@ void exit_mmap(struct mm_struct *mm)
 	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
 	 * killer will only skip this mm if it's already freed all it can.
 	 */
-	if (mm_is_oom_victim(mm))
-		rcu_barrier();
+	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
+		rcu_barrier_throttled();
 	mm_flags_set(MMF_OOM_SKIP, mm);
 
 	/*
-- 
Michal Hocko
SUSE Labs
