Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666586;
	b=Jo0vm9hX8UwQ3Y/ez6aMjanK8zDHbCz8zyYZ/zkvZAfjvy40UxyAjBuKTx3ypWIFiujZ
	 R+cOClxlJyo6Mx2shljuVKq5hFBI30R8OTaNfvZyjlx4Alh2z843MRfo00kgEITNH6IYt
	 OUtfz1JsHb33FijzcauJx2oTCHDI/lT3I7y8M3DE7JDlfQlwH1s5cDRPxh3F6E6F6FsP1
	 71dR6YRiKBDFcKrtQtGb3sQDABeKrS7n9Iw0wJxdHx+91HluBhW8rbhbBQ3Mun0OdYOuc
	 kpRi2RGzmgUtL4VqxO3q2VqQKl58rXViRH9yUViZhpSbEAAz20ivpasR7W8PDctY5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OwdNQMtaWTEbFVDAO+Q6ycXCOOuwv2WvwafxbJGM3vM=;
	b=fE2T4NPnSVCkm5/z76z1kpRKf5W179iCbo3UWKJsnZGblDNz3siQz70cxNkqYW7/jZUb
	 zFM4uYJrkn1W0Cz7+T00NWztjdSfUkU+soUFyMbqbg7b96qr0oUuep18WcJuvOlVF0koR
	 gq7EMlPf/jpnlDskzyLSAceiG3VfX/OCT1+CInsNZk25aqIG1nVPJ/ARnE9EGeNDprS6l
	 a2fwDSaS3eqjiNWxibzdich1OKH+WJD5B320Nwz6txs5nMcSV1lepha+/qZk5ZlktqWx3
	 hkQzqIqXDTeTJF3HkmMIR0enMrcOCiLWTt+EDTGiSxtAVs8U4QQwAH1v0as7bJTFxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ33bmA6;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6644606A69C
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 18:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6644606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ33bmA6
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f3f8e00920so394615ad.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 10:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666585; x=1797271385; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OwdNQMtaWTEbFVDAO+Q6ycXCOOuwv2WvwafxbJGM3vM=;
        b=EZ33bmA61fPg2dXOe9xvnSlDNr0auMFzf8GIlKiojg54AoAnpIaQ0S32W+y+Sp3Hcm
         SIIpInBYd4J2jCxWzg5xKpntwLP9KH6WzGSF5IdIDVLcSWGItO+U3iSnlSX88JLRV+1l
         7otxh9qsEctJ3YlKdR2wMxefly1rIZz+REIH/NKi6kHnfvyFpkY8hERYUY8zi9k2pOAp
         NXeZwR3I6+dxUtddKj0CxHBDg7ozqyAkJUyHqb3M+A0pSLCmQlajdG7O/3GlJRdlOjeL
         z2PMavvpeS+Qfvu6N6o1aM8cJK0K4/iMMYwbIJCb08H0kCW2iQxI3sYbvpJYh7zZcZ4z
         aAeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666585; x=1797271385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwdNQMtaWTEbFVDAO+Q6ycXCOOuwv2WvwafxbJGM3vM=;
        b=xo+9BR0eHbXQ8Gs8l7WfCXrH5b6kkEkM3xRF1GRGFgK121W2FO9FZ1eNvVhyfpO0tC
         ObErpy97IoARz/cB+K1bb6Vp3M6JWQk5+J/3KDU8oAt2uUPRkIoHtU0sNUpPYcPeFY/A
         hLhmC535GgI9b7KJz1D/fcZu0olzOpalYzq7JfmR1ps7UcqJOrH1UEtaMTrbMB26Szfb
         65A70XmEXmVeYmr3aReT1uqATixhROZSKXrV+U36f4lE2sBgbP9u3MU8k4Hs0HkKRxVe
         4yoUdzzwluRM8349LdmtbK58fOhjC8NFHGBLGJTtEGKZ0p2GlZjbxkNZ0lqO7ajNnAy6
         JOPw==
X-Gm-Message-State: AB4q+uFO2ZId1hGA73/+wFt1Cqjf17n9/KDCq9w6ds+rCVrqz5PtBsTN
	n8pfEgCBO1iRtoegElcUdJWSGuTzmPirN2OHzXbyzKRl2gl90H1vPua/
X-Gm-Gg: AZFdTZfWecxA1htEcoB+TjcovsUJAbxuZb6Nwu3e75ZoNUuvIT9wQfwBm++StpG+G9y
	0aDazTxoibwC7+5xwgzTtxuRq47X+t60ZGrm94WC3v8J+Y5xDROlZFgMCcSMawriWKR3/ZiSIyI
	7bBi/181fDA2CJHktEjVAjwqzOGmfKvwDk6LzbnQkxVO6xzUihm3kNaBX3DEQLtQwdy80TPO+Tm
	p2DlZoH51g9TPgUYTvSa3NSvDBXVAct/PcXkAxowvVsYgP+YtvH1OhbF5nkqs7xzPKfwa96GwDf
	TreQHUTUAp5a7GkSoD4UjPgbhUFSZXAhZCNkly2Fc3Ud002LjQvwy6VypHrwYvoE2HW1bkN0UOl
	R0V0NBGML1R2RU2gocAMQ6wGcrJc1TQ+Mvfk3Yv81bzjFP0WdeDpGFzDaGc035XkPIHFOyL9cSs
	+jCat54WBHni6UBZ6uAA0gFXOPrQ4ZllTeO4KL/pMVkfob/EvoXa+XVAUXlR6gl4ItsFCs8M+kP
	LZe+HCBx8Xl0NekuE7O+i69FeEhyuc6ldMCPSEyi68I2lkZSkDhORZOJePpXqLk9JK8zsLUTgLy
	Tmm3cb62CrWCgFPwfc1ZvnHY1ZGlmjlO2gtMUZMYcUOknePB7cf9M/Ws+6Vs7K3xdZqrUQ==
X-Received: by 2002:a17:902:dac7:b0:2ef:f6dd:87f7 with SMTP id d9443c01a7336-2f3fe7ac937mr1659015ad.7.1796666584714;
        Mon, 07 Dec 2026 10:03:04 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412c1sm53644875ad.50.2026.12.07.10.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:03:04 -0800 (PST)
Date: Tue, 8 Dec 2026 02:02:54 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Harry Yoo <harry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axbohjAHXabKe0Hi@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <sashiko-outbox-253315@kernel.org>
 <axa7lGfnhydarCcg@thinkstation>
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
In-Reply-To: <axa7lGfnhydarCcg@thinkstation>

On Mon, Dec 07, 2026 at 02:39:45PM +0800, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 04:58:32AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] mm: lru_gen_reparent_size() skips offlined zones with stale
> >   nr_pages
> 
> ^ This one is already discussed with Qi
> 
> > - [Medium] mm: missing zero check in __lru_gen_reparent_size() causes
> >   redundant work
> > --
> > > @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
> > >  	child_lruvec = get_lruvec(memcg, nid);
> > >  	parent_lruvec = get_lruvec(parent, nid);
> > >  
> > > -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> > > -		for (type = 0; type < ANON_AND_FILE; type++)
> > > -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> > > +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
> > > +		for (type = 0; type < ANON_AND_FILE; type++) {
> > > +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> > > +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> > > +		}
> > > +	}
> > 
> > [Severity: Medium]
> > Can for_each_managed_zone_pgdat() skip an offlined zone that still has
> > non-zero deltas in child_lrugen->nr_pages[]?
> > 
> > offline_pages() drops zone->managed_pages to zero via
> > adjust_managed_page_count() without serializing against cgroup_mutex or
> > lru_lock, so managed_zone(zone) can become false before reparenting runs:
> > 
> > CPU0                                  CPU1
> > walk_update_folio(F in zone Z)
> >   folio gen: old_gen -> new_gen
> > child C marked CSS_DYING
> > reset_batch_size()
> >   applies -nr/+nr to parent P
> > MGLRU disabled -> drain_evictable()
> >   lru_gen_del_folio(F)
> >     child[new_gen][Z] -= nr
> >                                       offline_pages(zone Z)
> >                                         adjust_managed_page_count()
> >                                           zone->managed_pages = 0
> > mem_cgroup_css_offline(C)
> >   lru_gen_reparent_size(C, P, nid)
> >     for_each_managed_zone_pgdat()
> >       skips zone Z                    <-- stale +nr/-nr left on C and P
> > mem_cgroup_css_free(C)
> >   lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()
> > 
> > lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
> > filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
> > Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
> > skipping Z leaves parent P's stats permanently skewed and still fires the
> > VM_WARN_ON_ONCE() on child teardown.
> > 
> > Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
> > lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
> > __lru_gen_reparent_size(), would handle offlined zones without touching
> > unpopulated ones.
> 
> Uh, this is far more unlikely to hit in the real world IMHO :P
> But fair enough. Will adjust in v2.
> 
> Planning to post v2 ASAP (realistically on Tue. or Wed. this week)

Nice. This will be a conflict with the FG series though, only due to
code shuffle, and to resolve it just need to change the WRITE_ONCE
into atomic.  Should be easy to solve. I can send an updated version
of FG by then to cover a few trivial other nits too (I think we are
completely fine without them though).
