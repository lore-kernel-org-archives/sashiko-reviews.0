Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309194;
	b=p6fVRsl9iYX4IUKvsCG0A+mKfefoEpeoMPVVAIJWkXTYsHs7XS7JyWAzN7mKVJcrfzUu
	 0vMng3hjOKz7n86xDvqeAPpGxu0b4cmOQjAPc2UMFw/OwnYlB2X82cf2lWz1/W3KTcQZo
	 NWZVeJMBwj/Y9y3kvyiRYTBncvOVGtVpuoW5rckuMvBTSfZC7VIDyO5nSQ7Sk+8sKwnDp
	 tDGIE47tNNyvjQsvROUg4THkfeqpQ66FZu0h1oG1Um0lqyX4C56k51cDsvPgf+KCAMtSK
	 ibRimR2DVYgrJsAwWOj+trRZs2ykToeUoZZuOEz7gxGK4puZ+OYCl1zMgUTNs2tYpyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=PLVBsRmzwNfMNFmkxVqwgHQtLE6nxguvs7l3Skh0dbI=;
	b=iNf2NwuTzqO5n+oS6ellKaWH+oPDofYQYbpPdXJHwqFgEPZiKmG99HOwUEseu8LeXUuT
	 SJVBh+TQqq1MDYTuZvYuJWi75rUEOxIFdhDgx8fRo7c8Og/QjtRFp0we6sRgZzVzXR/1S
	 TZO+PvG1CN7tAZMIWF536uJLbKHEGZSl736oYs6oOb6lCftxy19mMsQP5fL+nkoYClAp6
	 +zuYiJl4qvSoyFWFskdmp96BXwporH9LhYsz5wcC93eYLNTOfit9xVT38xwTkNuQMW87W
	 z298AcbnP5GHiIFKUGtM6c66hmjCM6ZlhH1tdHyRs3qd79gJ6blo7FNBXTN8KFVJzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CXKG5XGw;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0754606A324
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 18:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0754606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CXKG5XGw
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94b098d8ce5so319174685a.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 10:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798309193; x=1798913993; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PLVBsRmzwNfMNFmkxVqwgHQtLE6nxguvs7l3Skh0dbI=;
        b=CXKG5XGweNE1oTtzYbsQBuotKG+GV4DpIKQ6LuNHIjyH0qv0NppQDWSYEg0JDjceAx
         0oBr+qG4W+ym7I+YZwNUuGiL4tEbuzL9malsQ/TCf97OI+GDx3d1LUJ72bUw9nNqs644
         zRWjJInnYi0AlJm1fhYcV+9jMRcHUC+UN4N121WsHt3jyoWafgEy8apaxna7u1jbmsYB
         8RfK2VbtRALfoEYAAjRIFE19xHbQ11815Wc6NOrAjPRKjVBbHzOCgGdiSlXQD0BXoLQi
         g5vbOx+E1Q4MeYAM04HurnccCn7XV//zLfRS4FEWhA/MvEn06Gl/XDg6u7YONERvfazQ
         KwWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309193; x=1798913993;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLVBsRmzwNfMNFmkxVqwgHQtLE6nxguvs7l3Skh0dbI=;
        b=c0k0LXzCB5rlEctRzsYczOBCuWXLJObvc0JI60QozvhS255odIOIQmPScgHO8YNgNm
         Tu056zePfdQYrl6FlPuOJwmxnwsUy3+3XR2iNWU3jahV4qmGvarIRFdg4iQeKaCAqe7T
         WHGDxM142d51jE4QGNu4vEm9DA+Y24gdRQ2/5w+fKkjXRQVlnQWBQ0FldSbTyEOxY81T
         nYbEZaq2D7kGDWVbsH+ViIHK12uN28A4jsvFsbuBrQpA2FaWVHSeO5NxEDcg+Mus1H5S
         xAMlAAFK6wG6e4ucTEcRhtWriwi9QCYoXI9U0YAj5WXbA8ofvB7ZILGYPkaFkJmOQvcz
         2T/w==
X-Gm-Message-State: AB4q+uHyQA2PzzU/p0R3Cr9dTK7xEQjqUrM4Ec9T0c2JJGN3o7DqT2v6
	2jxMD5Pfdco+vWQ1Tc60eMAlw41mIVTLLVPbxLRQNNIuLyIsaObAaUw/Bxlzox+rdHc=
X-Gm-Gg: AZFdTZfUSaBpFjNYe3tY6R+3pQmzImxDPqEblEGHK596DgOPkK7pOA0vnGoHhpa9WUe
	tdTEvuT7rVsTIeT+2h4Qv/CfDEtoaKblOn+ACQb75vtrayisBaHutvQuMecLFC9LRriy0M16zdY
	YSW5A/H4NC9bEt/lrGVJ6cbzJ4ZxBy0oZy8UcuMChEYDetvkj1GSjWPUMDLqO8ZP/tjIR07vluj
	dQ+0jvgbmKgS0VuxJpxv6yKvzNcO4P9hsGuzF51VD8brg6AyCcAkFy9RWiRe8K3zIMggpklQCPb
	XZ3WcXbHxdOv4WrByUbzVPldLGnIoeHBB0z/gMYZMTnj5aGeN+gJggMuMffGTHMSt3JNrQKcA1N
	1cDeMsSrJZTDzHRtUAZVlGLgHyDNI1XnSLRNeumhKtUJ207gFt5CsYk5uZc0vkOni2qWHvpbAuE
	YUuvXJ4hWB4LHAeBgrhzu9hIWfb5Dms1Vd2S+uIcpALYLVCIQfvamRdl6EGo16SdCtWVHZLWAf7
	qNApK7vF1udaUlQaMvgeFEB0cZTWplcvdp/+Bw0wOExOcMdFj248zXNbkp9Ijn8o+3QQXH59L0U
	mYwTAbHINvPGQ/pS9sMtqqr3EjPl0USjUe8aMQf7IO9xYRkXpRXM718nOf1KmZF87gsreoWHxaq
	OowTOl3GiDttDczoMVSHB/v2d+0M=
X-Received: by 2002:a05:620a:1a24:b0:954:834e:3d15 with SMTP id af79cd13be357-9562e6c48camr2846605385a.65.1798309192725;
        Sat, 26 Dec 2026 10:19:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9545394e5dfsm1440236285a.4.2026.12.26.10.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:19:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 6/9] sched/numa: scan PID-inactive VMAs for
 promotion in tiering mode
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-278738@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-6-73f0f321026d@gourry.net>
 <sashiko-outbox-278738@kernel.org>
Date: Sat, 26 Dec 2026 13:19:51 -0500
Message-Id: <179830919135.3888756.18392777809700547165.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] sched/numa: task_numa_work() gates PID-filter bypass on
>   tiering-only mode
> --
> 
> commit b8c18a8a2d8b57412aa5043c32d614d7fdd27f55
> Author: Gregory Price (Meta) <gourry@gourry.net>
> 
> sched/numa: scan PID-inactive VMAs for promotion in tiering mode
> 
> This commit bypasses the PID-activity filter in task_numa_work() when
> memory tiering is enabled without normal NUMA balancing, so promotion-only
> scans do not skip PID-inactive VMAs.
> 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 35819f566534e..b097772ab6799 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -4482,9 +4482,13 @@ static void task_numa_work(struct callback_head *work)
> >  		 * Do not scan the VMA if a task has not accessed it, unless no other
> >  		 * VMA candidate exists. If a scan is already in-progress, finish it,
> >  		 * but track continuation separately from starting a new one.
> > +		 *
> > +		 * The PID filter must not gate promotion. Tiering-only scans are
> > +		 * promotion-only, so do not apply it to them.
> >  		 */
> >  		placement_due = vma_needs_placement_scan(vma);
> > -		pid_scan_allowed = vma_pids_forced || placement_due;
> > +		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
> > +				   placement_due;
> >  
> >  		if (!pid_scan_allowed) {
> >  			if (scan_started) {
> 
> [Severity: Low]
> Should pid_scan_allowed check !placement_scan instead of
> (tiering && !balancing)?
> 

this'll get changed in next version to address issues on patch 6 and 7

-- 
Gregory Price (Meta) <gourry@gourry.net>
