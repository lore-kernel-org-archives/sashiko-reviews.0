Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467029;
	b=uiD0lImnFh9pDxhe4blXRBDejvaGsxZRZnwjHSXOHhr6sn5qMTK5uim+CjlN1j3j0ept
	 10TYZE2vkUFoITP2FylCR2//QLvvrYR6Miwh9olcMJDuKGrJnXmvsU+dApSDH9z7noned
	 U8cCfEfGkyyKzq3I0+UH0zpRvAdSVCE/pbZbVGF30vhwZLx2pDGC4BsFGh1NtQ+xq1rOU
	 7MFJvfgD7nngMbll3tB1dHUsaUMkmMZM3uwQyEQPcgjN+HwGMrG+doCkBjhLBBUtwh/sT
	 ZHtMtkOOYpC6o0i5EOhnOr5Axne6286TwWfm2GZs43SO8PnTsoinLxK6aWekIwRH1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467029;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oqOzWccYEJUkVJPM+uDePveevJARUGiy8wcbpYpixwg=;
	b=CinAS7tLJipOAm0q9V51Q4YdAjraryY0akyzz3o6v/M5eUZSJWIrCCf8hPI7TMjfxLTR
	 77WvIg3tDRBYdgMl99StGD2QZ6XZwdP0SLPifhnZKeXkNr2z89KD1TjhAWbpjdV5vzOCa
	 jRoVZ7/SB/kWdGUHYxKc9w0B61yM0TbgSks8/VTk2kPcS9HVpb3IDwAZEOgiLtFaxbIIC
	 tWAqBqDyivmzSepaQlgC/ULnOfilXpvqx1MUUg4Js/RyhqQyHi4N4WWZUY9VMfsIFr5fX
	 rNGEaTWoLqdfAu3TSoIDdjw0SCIN6VJBDWTxss1k8iMrW2+anz01d3Nu57kwysOKi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="foh87/Tk";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF62E606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 10:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF62E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=foh87/Tk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DBD771655;
	Sat,  5 Dec 2026 02:37:03 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 892E13F632;
	Sat,  5 Dec 2026 02:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796467026; bh=UzwyR95Rn9YiFY7FSEZQbxk9hs+9gT4Me7nFIR4YzM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=foh87/TkJaIGJF2Hit64iBQqMOyTbouL1hMsysTVYOWzMuBg0Uj5n41tvxHyHzZaY
	 bcY5DTUUyeZB9xIyi44ycFzGdK2OlQy5UP0jAtsH5Apla7Hs7uXrSVOt4fI5L9b85Y
	 ggKqOUD/Yr+aGckTCNg/KUnSV4Rf/KZJ3qKWMKGE=
Date: Sat, 5 Dec 2026 10:37:02 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 1/3] mm: kmemleak: take kmemleak_lock in the disable-time
 object cleanup
Message-ID: <axPpToUdk5qt-1ax@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
 <20261203152515.2270778-2-catalin.marinas@arm.com>
 <sashiko-outbox-250094@kernel.org>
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
In-Reply-To: <sashiko-outbox-250094@kernel.org>

On Fri, Dec 04, 2026 at 03:25:49PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: kmemleak: double remove and UAF in
>   __kmemleak_do_cleanup()
> --
> 
> commit 48955aa5e1c8f3cd5cbd6cee7646e58ca94dc439
> Author: Catalin Marinas <catalin.marinas@arm.com>
> 
> mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
> 
> This commit takes kmemleak_lock around removing each object from
> object_list in __kmemleak_do_cleanup() by repeatedly popping the first
> entry instead of traversing the list unlocked with
> list_for_each_entry_safe().
> 
> Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
> 
> > diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> > index 20c0eb41c8730..9c2d01fd41134 100644
> > --- a/mm/kmemleak.c
> > +++ b/mm/kmemleak.c
> 
> [ ... ]
> 
> > @@ -2473,15 +2473,25 @@ static const struct file_operations kmemleak_fops = {
> >  
> >  static void __kmemleak_do_cleanup(void)
> >  {
> > -	struct kmemleak_object *object, *tmp;
> > +	struct kmemleak_object *object;
> > +	unsigned long flags;
> >  	unsigned int cnt = 0;
> >  
> >  	/*
> > -	 * Kmemleak has already been disabled, no need for RCU list traversal
> > -	 * or kmemleak_lock held.
> > +	 * Callbacks that passed their enabled checks before kmemleak was
> > +	 * disabled may still be adding or removing objects.
> >  	 */
> > -	list_for_each_entry_safe(object, tmp, &object_list, object_list) {
> > -		__remove_object(object);
> > +	while (true) {
> > +		raw_spin_lock_irqsave(&kmemleak_lock, flags);
> > +		object = list_first_entry_or_null(&object_list,
> > +						  struct kmemleak_object,
> > +						  object_list);
> > +		if (object)
> > +			__remove_object(object);
> > +		raw_spin_unlock_irqrestore(&kmemleak_lock, flags);
> > +
> > +		if (!object)
> > +			break;
> >  		__delete_object(object);
> 
> [Severity: Medium]
> Can this loop remove and delete the same kmemleak_object twice when
> DELSTATE_NO_DELETE is set?
> 
> __remove_object() skips list_del_rcu(&object->object_list) when
> DELSTATE_NO_DELETE is set, leaving the object at the head of object_list
> while still erasing its rb_node and setting DELSTATE_REMOVED.

Thanks. I'm aware of this one (already saw the report on sashiko.dev).
I'll post a fix next week (life was simpler pre-AI, I thought all this
code was race-free ;)).

The race isn't new and Weilin's patch ("mm: kmemleak: serialize
disable-time cleanup"; now dropped) would have hidden this specific
report since the cleanup held scan_mutex and the restarted scan thread
had to wait. However, while digging (with Claude's help), I found two
more races in this area between the scan thread start/stop and kmemleak
disabling.

There's also an unrelated, pre-existing deadlock between "scan=off" and
the scan thread waiting on scan_mutex. I'll post it together with the
above.

Andrew, do you have a preference whether you want the fixes on top of
this series or just re-spin a v2 of 5 patches?

-- 
Catalin
