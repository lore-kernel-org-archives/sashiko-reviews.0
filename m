Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249615;
	b=MqJ6zNQTO9vDweBnb2l8qw7mEZjHEA4OM7XvII66jsebTuZ9oX6iAUjgMIgS9w9kuXaA
	 BawRtXyVFC/HGUD4hy1h5HT+EJPjZYgPhqoovlRDHxf4ohg6fc5erZVUBWBPEg9BAiYm/
	 Cwy20cLV4Hev1gGtuShqY9KQS2N0dUTTUI4RTKCCie7VB6U6YBkws6LvkllMCJKUnPwQH
	 8aJCIN1m2vrlNpOuWqpqgFxmox4YJtn2otTimZqWwBWn4qMtapqMumok+kf0VGCy3VufW
	 AIzntF3PH/Oxhgnl8sFWLF3zRzsj9cKMilu42KGz96wT8IRShOOk6+grn2l3hmwAgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249615;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bX6f3BeIeJkA8vVszeyUT4Fs2G778vyvSUv88mEPC8M=;
	b=VddQyYpEJWStToXajMEsQXxWntLWbI9m+M8CQxL6dsfLx6QXNCME9rXa7dMxUFgzlnN9
	 mi5bfVKTs3kK2Juc0jchddNiPuEge/T6HgT1mvtirHAj6VUQwz8A/4ghURnBz/8cRj24v
	 w4j5QGRwGYlWcw2OjxCvyYM2s3RsbGBJSmAq+yZL1xvSgWx/VXQh3DOsDvK8pc+JsFhb7
	 PGQiONZiwNL2WFfTKpgpLLn+Inudo0xFdfave9OaOohMNKhoC41Sr4Oe67x2I1orFNd1h
	 +l1n/K816Lwl7O2E9wRlt48qLOvgu0JXfSu42Sr9r7YGbwWdoOQkn0ImNILI4ImmhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YCmEjYSs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B43F0606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 22:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YCmEjYSs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5C5C81570;
	Wed,  2 Dec 2026 14:13:25 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E31953F86F;
	Wed,  2 Dec 2026 14:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796249608; bh=uOYwpiypXlFoekf+bg1aJ7x7BNnBGsbjAsoc+93a9Bk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YCmEjYSsk2FLsDkDsdEMo9+8NVm+YvR/eD5IxrPg9XKcM9Jcj3EysxuS74D+Cxx4g
	 13N+29j9A7yW4Ls4NWMqKd0tN+bFHEmErofilz+P2oeB2961/7Vf2dmpNp9Ev9+ZVT
	 X8V7DheptmGqarWKPOkf8tEL22sjeARpIuvyy8co=
Date: Wed, 2 Dec 2026 22:13:19 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <axCX__5GSm1nGo5t@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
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
In-Reply-To: <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>

On Wed, Dec 02, 2026 at 02:01:33PM -0800, Dave Hansen wrote:
> On 12/2/26 12:03, Yeoreum Yun wrote:
> > +               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
> > +               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
> > +                               cpa->numpages - cur_pages);
> > +
> > +               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
> 
> My LLM generated that too. It's a bit overly complicated for my taste
> and doesn't use pud_addr_end(). I'm also not sure about the double
> min_t()'s. Once the tail_end is calculated, can't the nr_pages just be
> derived from _that_?

whatever, just quick describes out from brain to explain _concept_ to
resolve.

> 
> Does anyone *need* a fix for this? Can't it just be ignored for the
> purposes of this set?
> 
> Aside: It's insane that this is only used by efi. <grumble> <grumble>

Well, The problem is as we use direct_gbpages_enabled(),
the nogbpages options can affect this situation where sashiko complains.

But if this is only used by efi, I don't think this makes practical
problem since efi runtime  doesn't seems to use more than 1GB memory...

-- 
Sincerely,
Yeoreum Yun
