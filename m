Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240327;
	b=peZF4fl3iN3tC057zy/6FTjTYrhEHnniYuQJkE+tylvPCxitDAzx9n6fdE89iYw8QZzF
	 40lAH4QBhEs5gz4xkd1GtrTfy0iQCPP49iLSvM6laUkzQWh1KoAlm3fEmd/8y8mQ+4DTf
	 H3VuyiG6Z6PffrM/Ei3+aXm3BCRUfFIXQRnFUDZcUbqjJy2FuP1lYHbs/9G/NVjjqigrs
	 XW/weanyRw+jJWpexQyaD2R6RLGp4K1hiIxd3/+tKI2OYGSO37bYgHedejRRRpq69b6g3
	 qVZ+Rwt9mOaKXF17iuFPK2b+ynKqDYIqVfqT8BrcoflxkjDYZef9LnfEAWxEuPEU6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=9ro9pjsxfyCih70OvlUoUPBc3TPtP2aQQ9b/MQ26NDw=;
	b=ZcilCdANyun9AVTEgDzPB3Mxto7HgG+OzZa5vSnpm/DlgUKzT297smeyXwmDKTkTdHdF
	 iYq4b5fAGbjM+U6mjzawN7WQZSh7PT3VvWSDCpeEbhkON4mLRiUMBvvSCn1HXjsvuxPUk
	 Z6SWL9WWy4v9HpzMt+hdLAluhB5H9r6TO58MqU+7UznxcVttQZeOv3AfKIWj+MxQ7ZfzQ
	 e9syqRjKUTYmgs/JLtDbUPcjPMgGWajyffRMNv0NxubjVwx75veSwN4g3+kgD7QigW9+2
	 HESuZiAP2Z4uciREpd/dZfyU3rE4h8ECYN/IDLqjCyNMSgbKPhlPzVnmQ8EwTchuoRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MjGD6+v4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA14C606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 19:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA14C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MjGD6+v4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so139306505e9.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 11:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796240325; x=1796845125; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ro9pjsxfyCih70OvlUoUPBc3TPtP2aQQ9b/MQ26NDw=;
        b=MjGD6+v4qR5KYK5OQocVF527rKyUpaQuxzsk5irG3oir1boReikjnSMrfbjYYj/DxO
         +8LDYp4qElgT8ksKp0qhtagdCpgchvVy49qwj4/VQ/X0g0MyDfqzzcuedrLK126yLn6f
         tl/g53ZEajXlOOtamem7YCHU47pUe9RVzerF/VF+Ak+vR0RWTLLc7nekuEdY3rqhucIW
         ycWtmNtRE/CADtOA1gPdRAVjub5lXDu7LGS+r/T4DI23WhTdLQzO3eJCknaUb3SWO+52
         bC21qSfYxTfty4TGy1mGjR3x8iwwb4eb7HLsf3xO4/0QZLrTqYZL3KVkKXlWRPHzkPA5
         oj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240325; x=1796845125;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9ro9pjsxfyCih70OvlUoUPBc3TPtP2aQQ9b/MQ26NDw=;
        b=NJaaPvlldLLHjOfSx2erv/d/5hm630GF8M5scCVCHmV1VpsNb5GnSWdjvMZ2rGf7lW
         /kstWV6lLnN0iq53BoB4XCDn0Nsi4NVHDzFQnzmuL3izlFJGXtW4kjnHwcRcXEPErQX5
         Q8cW38NjdPAmBrj+ElfoEa0toE2iFWQxiAm8qnfXLddX2PzvNocx969UdvUm9P0rP85Q
         0AjYfrUoV8haDVA+m2cd+Zq09FEyhBHVFRXCoCdRBoNfPQgexKAHq+3rA5UOD7RU94tb
         R9xEQFrfz+3gaitsCzUIN7tNV5ZqCwzHHDr0glSKVHdYFnnKbbRFlLb/RXT2eKQHRNeo
         ri9g==
X-Gm-Message-State: APuU4Z/yQSc+IQpAmCAH1Vn8bjQyVfM49VIW74IZ54jmCG8iUMrli73e
	GiITANEq4KSSzoNt17di4RHm6LHfB797vo9gmNuGscDbE6FANDv9Y/X4WJnJW4YwEEr2Xtuz0Ln
	4q20qqn8=
X-Gm-Gg: AZFdTZfAJTtqFf2s9zy45NC2ZJdv89JB0WWDcNqyXKxXuxpwZGB7vcxAmASZfzkE31X
	mXi4U3Ol1giC5lIAd8SQfzqLJ+OZxywleGbrLchC8BZPtyAb7zetX6PfDxuU3M79vUpsDXfSJbN
	6ZNRm+EgIb4PRf3Pb7BbtSmJX5917p+iflgl+pzbE1OkVrTddEXnN0g0YTzbEGkxycfZvHQKeQn
	yl456pfMT2pgO3XYnVyOrgnm6/GkZVvCzQcqyDgt0YHrQmPmJRe+an+MEJcqxUzqHjqYbECdRW0
	muq9A52tbLLJHj5BgaGbW0n96LD/8lyvOQeUMkHQOpK/1I9V85GKLLUDD/CArWIOB/Ia+GRBAi2
	hyB8FR9psHIf2Ii+8brsJohVCD83WOpwomcQUatHCEiCE04xvzioDdgV4BByMZdnY4NVA4gcfVG
	3UMe3//cNPeC8LHfQofAH80aPmWr8RfnHnY524YSvPaLBZX07br54gzmdiiF856txlZ8DVhFxxo
	NFxlc5O8MkvENHYww/4uMgyrpIX2gTU5AS/BagjMfHnJn889zvtIpktv1SPojPXrajXmXnHJnQ+
	duEe7vG7wr1B68TG1vMe9JfTpKh1MYoE5N6JpR8=
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr887202295e9.24.1796240325122;
        Wed, 02 Dec 2026 11:38:45 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm10400465e9.10.2026.12.02.11.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:38:44 -0800 (PST)
Date: Wed, 2 Dec 2026 20:38:43 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axBzwwZJe-A8IOd9@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-8-mhocko@kernel.org>
 <sashiko-outbox-246217@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246217@kernel.org>

On Wed 02-12-26 16:31:01, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the charges freed by RCU callbacks during rcu_barrier() remain trapped in
> per-CPU stocks without drain_all_stock() running again?
> 
> On the first failed reclaim pass, drain_all_stock(mem_over_limit) runs and
> sets drained = true before jumping to retry, so rcu_barrier() is only reached
> on a later pass after drained is already set:
> 
> mm/memcontrol.c:try_charge_memcg() {
> 	...
> 	if (!drained) {
> 		drain_all_stock(mem_over_limit);
> 		drained = true;
> 		goto retry;
> 	}
> 	...
> 	if (nr_retries--) {
> 		/* Wait for any potential call_rcu memory freers */
> 		rcu_barrier();
> 		goto retry;
> 	}
> }

Right and I do not see this to be a problem.

> When RCU callbacks such as delayed_put_task_struct() or tlb_remove_table_rcu()
> free slab objects and page tables during rcu_barrier(), they uncharge via
> obj_cgroup_uncharge_pages() -> refill_stock(), which caches up to
> MEMCG_STOCK_HIGH (64 pages) in the callback CPU's memcg_stock (plus up to a
> page in obj_stock).  Because drained is never reset after rcu_barrier(),
> consume_stock() on retry only sees the charging CPU's local stock, leaving
> charges freed on other CPUs cached in remote stocks and still triggering
> mem_cgroup_oom() in small cgroups.

Right, maybe something worth looking into but in a separate patch. I
believe we can manage caches more efficiently in general rather than
chasing for few cpus. If anything I would base that on top of Joshua's
work (that I still owe a review).
 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202095450.296675-1-mhocko@kernel.org?part=7

-- 
Michal Hocko
SUSE Labs
