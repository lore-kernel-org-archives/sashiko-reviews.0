Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492140;
	b=3lwxvh6vB2YehuDOSJMAGJFhBMOUl4JZeddaSG1tzZyH+WKNEZ6V/EfVkDEdqj509YDX
	 gq9SWwA9gAR9eZkUwXkC8xMzQYebHGcKYrJZe7Fgc/f61l3rCj7CME7YaZ4CX7ai8Yghl
	 t5/YJfTfSqdjx0Chl+Ut6GhstKSHJFPGzUtIJtGaJQ2NInNdGgDLoHOxEcVZotLPTEd6F
	 w6QixX8NNTxs8OxixGGS137AjqKA1k8+Iywb+mwA1nEIH3MiVnsvE/U+JC5dT33Hn9Adr
	 k8RZbNDPzUKvgSgz28M63TE1e9e0ap5opOAYS4eU5DuYQW2X52nwVew/sURhmAICCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492140;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rLIvAhqcr8Q+t+jGYEZL+MK//MP5twk1vBRS4FCUkow=;
	b=KDtQK2vH9Ca1vGA9nVJuF58//eQIWK/R4EhHLtmzl1O3TrFzzb5y2DdQ+8tadTNa4fPQ
	 w58jHOrRYovX8z4jGlnBrBvtU1aPQp/DvLoXPgJLNCMrAnybgEaCqf2bIQGr00B3sCqGy
	 SoterR0WW2BQDoLVHKnYUgRRq1Qr13+lmMDE3NsolsL1ZPLH0ygMfxfywUCP/7PrBBqVD
	 0YJOgi1OGSLfQ1gaRbp9oq+mBycQ6GPVG96Og2uMlxuvybvt+k9Kyokyu+dkSrJjRImWS
	 bF9hjWi9yJj2NEVbzFCC1Crkeax2S7xkcTnD0n5lz98ddNWcWFzo/4rZcDp45H4G1kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zQbce0oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41CF606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 17:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zQbce0oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6F61F00936;
	Sat,  5 Dec 2026 17:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796492140;
	bh=rLIvAhqcr8Q+t+jGYEZL+MK//MP5twk1vBRS4FCUkow=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=zQbce0oYMz0qpumkS8xtqXNpGusb2kxtiAnUksPzXP43bIx/Drxt69qk4ceQV6v3y
	 i1jz3lm9f9SpDLH7EP7DxYJrpc3BDDWoowI3wNYIXndzWHRb1tFG2Z2yRq7OXumKxX
	 tY00OvoIIPBUTFQMjZgcQPiwwx63WF6KKs0qVTU4=
Date: Sat, 5 Dec 2026 09:35:39 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: sashiko-reviews@lists.linux.dev, Weilin Tong
 <tongweilin@linux.alibaba.com>, Breno Leitao <leitao@debian.org>, David
 Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 1/3] mm: kmemleak: take kmemleak_lock in the
 disable-time object cleanup
Message-Id: <20261205093539.9b779d76bc6849a1ffdcdf6b@linux-foundation.org>
In-Reply-To: <axPpToUdk5qt-1ax@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
	<20261203152515.2270778-2-catalin.marinas@arm.com>
	<sashiko-outbox-250094@kernel.org>
	<axPpToUdk5qt-1ax@arm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 5 Dec 2026 10:37:02 +0000 Catalin Marinas <catalin.marinas@arm.com> wrote:

> > [Severity: Medium]
> > Can this loop remove and delete the same kmemleak_object twice when
> > DELSTATE_NO_DELETE is set?
> > 
> > __remove_object() skips list_del_rcu(&object->object_list) when
> > DELSTATE_NO_DELETE is set, leaving the object at the head of object_list
> > while still erasing its rb_node and setting DELSTATE_REMOVED.
> 
> Thanks. I'm aware of this one (already saw the report on sashiko.dev).
> I'll post a fix next week (life was simpler pre-AI, I thought all this
> code was race-free ;)).
> 
> The race isn't new and Weilin's patch ("mm: kmemleak: serialize
> disable-time cleanup"; now dropped) would have hidden this specific
> report since the cleanup held scan_mutex and the restarted scan thread
> had to wait. However, while digging (with Claude's help), I found two
> more races in this area between the scan thread start/stop and kmemleak
> disabling.
> 
> There's also an unrelated, pre-existing deadlock between "scan=off" and
> the scan thread waiting on scan_mutex. I'll post it together with the
> above.
> 
> Andrew, do you have a preference whether you want the fixes on top of
> this series or just re-spin a v2 of 5 patches?

A full respin is suitable, thanks.

I'll keep this series in there for testing and add a note that an
update is expected.
