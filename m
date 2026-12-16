Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446303;
	b=Qk+5VUIN/AkF7McBzek3VQ/Ir1sfur9K6UGnWLpAfvbp0FkGASe9dvmn/hw9pN2+iD29
	 m4Bp8v0WLq0EBdOyG9cawXDbMFwHClGuBew/EqHzKoDA6IpAmtLvf35fSWUX9C1QCxnkT
	 Nqfrs77bz4SKRzjV2hZHXv9Lt008tWEo8PwhdDysk1uCGzWO+E6xSY437u0Mhh1s7vsmp
	 HfTwA9CHe4FqOqKxwvySQg7hVGq+OkE0p4gsZgtlBnKaT+iXBnSiXkbD1ovqr33MyXo3V
	 UVvvJ//0ObVWU7G8nW1Mzmu+paU1jyfWS7f9utDICZKzqFXrMq/9GcCJUH7HBo7cYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=kBqwB7AP+tC88L/JHfBLQGqjRTIV22bJdehlrxx2s0o=;
	b=C0YxkDiP/mz/46vBDR5Z1aDVL82eWR2tG4bmVGYyxSnRQhIyvy/PpfMaU4le4/Tli4n7
	 LloSxCBeVI3oEcKRuQnvk6ZK4yl2cy7nkSLLzyz/xxItRkOBrpebydC7lnVZ+yniI8Y0K
	 D6XN8OhBzkMIQY1SPdDwEmgfB3cxPY+OQ5OOhgLasAdRjavPxXpnDTzWFNtHzWBmSrF9P
	 qhx5nSy0kRbdFEC4bux7AidxwrHEhe6qAG1jl+LSzY1V0+DeqOexvNNCKklcnAb6ej0YO
	 K3hKYdPQtAQOlLMGxa52Soae6UfO1xpSOCc5x80EzznKKCh6AKmFRzUronjGwm00nKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c7HuduDN;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879EE606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 18:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c7HuduDN
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so250601985a.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446302; x=1798051102; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kBqwB7AP+tC88L/JHfBLQGqjRTIV22bJdehlrxx2s0o=;
        b=c7HuduDNsLw66IfFInIYmAkjh6KgYguhJM4f5oESGyfg/INKEtNU9JmluiY3hpjFci
         YnDAJMBaePUDyN5nUNWbX8MdagPtkbQPHgthAaIjtriemUwRxTqdyVFI8CHtkDSewquO
         AiQpG0H9yrd038ip0l1tLudR3gIiVAZFDk3vDCjPZRmdKs/xLl469H0qY4yKDsDWYdqk
         J4KCj5lSUCR75o6OSCj7T9GoT9s0jqbLE7g/zTDlBdEezmQ/ZI9t8COoJaP9yZzaJfrQ
         c8FDPeoA0IunA3GKN81r4DlzpP9ibrEtyzSp9A37xMqcNnNzw0ZZdAJjyAgpbH4bkFna
         9Dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446302; x=1798051102;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBqwB7AP+tC88L/JHfBLQGqjRTIV22bJdehlrxx2s0o=;
        b=OxHyFWwlnDLil5XpPICUjnLwuE9ApGQ9fnlR+1CEl3zS1xqlCAMv1k3jIJsawAnfep
         7G/W3Y3ciF3OFkuoOV0Neh9j+ERij5WJiO+8H0EjFI6cVShE0dClZY8RuW9SoDkWmPjM
         nEPie7fxueE/KibAXYf3udDcjq8c+TG7X8kE5sMu2pDAMipG/0mOEH/QNtLjojCG0fPw
         49n4INC2VMMDLc/S2YWY7lEsri9M/A+Kbpga5DgoB7KabGwq7o95cEb9uz560sunMio7
         v/0jpGFEH2Xx9zipoPpSfaHZ0F+cHVXwpR9Gil/Zz8jGlG4pcWDBp+Pq7JU1CRXP+byc
         UoEw==
X-Gm-Message-State: AB4q+uH5NSn3JskmgP8JjbIU3jUiyoXwZtlxjfYJsNAUeA+RHXM9e3Qs
	nKwjJROWnO/i3Ha0ZrdaTq6mGHgOyFW6Pymrnu5zi4qctehbsopbVsJhV7bzRWgq+ic=
X-Gm-Gg: AZFdTZfodvnO4HejbsRgpgDayTfWFNeXx6bBc1KoNMGZfGSt8USB/A4cc0SIbmEmd5T
	zV2EayGnJOwPgzmDPN3R/r8lK46YiVQoYBYabVAIRD1CHRY5TNlAb4pxCUmMvlk0ZG97kBaaMhs
	c1ZGd+tFdQHNOt5aNwVTcGS5aA2ar2XebRyTFl9kyxYZmTZ5yTUD8r1sGD/ktufyYjhoNaqQRnO
	wsk7FHqv61E9DOU+c4mJrTcdupD6w/cWAC9vkAOuMvj9jXi/cmc6eMd81pwaVk2pc4XupruZqIj
	d/X+2wCZ/lY9LcCCQXCM90gkSiQEtWDxlYQBKQqfPo5Tk78qtyGFkaocnGv7YEOKsSBL7PnsU9Z
	BAz+uzFrPXP2j+ayNLQIoT4v+Z/9z+C3BX0pBQpBMQ5gBxNxgq1k68LVTbl4S+5frOZ8TDdb6nU
	jROjlUQpQBkkKs7qKkKBBFZfl9GDtkD4o7ZX0XS1X0vK8/1XxUcp86LQNkBJJtXKu6oH0nGj9gH
	dOzYM7goFg6C3viCEiD2vLQeaMZggz7fIbZRCJKRxMZlpHyFARGdkWIpGE5Y3YR8s8kEPJm36R+
	hICwLXgTwwk1vTOqW1BRKbWW5TetVP4xnomKX9emb+0p+IiEd6AUqbvSHMrUO+HVDruCKgfmeo8
	mRedluMOmHNz5giiJtxsmxm9/4Rk=
X-Received: by 2002:a05:620a:1713:b0:94a:d0fb:36d8 with SMTP id af79cd13be357-94d48d721e7mr718666785a.34.1797446302423;
        Wed, 16 Dec 2026 10:38:22 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm234252085a.16.2026.12.16.10.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:38:22 -0800 (PST)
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
Subject: Re: [PATCH v6 5/8] sched/numa: separate VMA placement from scan
 continuation
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 kernel-team@meta.com, david@kernel.org, liam@infradead.org, 
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, 
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
 ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
 ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
 akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
 ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
 apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <sashiko-outbox-262376@kernel.org>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-6-gourry@gourry.net>
 <sashiko-outbox-262376@kernel.org>
Date: Wed, 16 Dec 2026 13:38:21 -0500
Message-Id: <179744630109.1830275.5786274129522434891.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-11 02:29 +0000, sashiko-bot@kernel.org wrote:
> Using READ_ONCE()/WRITE_ONCE() on promo_only and mm->numa_scan_offset, and
> computing scan_started from the thread-local start cursor
> (start > vma->vm_start), would avoid both the data races and the out-of-VMA
> scan_started check.
> 

tl;dr: ack for next version

-- 
Gregory Price (Meta) <gourry@gourry.net>
