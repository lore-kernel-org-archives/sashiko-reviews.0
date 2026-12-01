Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119556;
	b=s9zmOa7ntinm9eD9eaQKB6exYaykf0D2WOjSZoA1YqIN3TPxZE3vtWPtZFy9HZF6sppE
	 7/Ymal0d2C7VIBVYuJdjWuPIatVNA/hDTW+cXW2gfeqnuaNml6deM0uHl8pEsefidQ/VC
	 W3oWnzEOTWu5h/hGOzxdqNAZKCNGq50hSY2MDY5R/Oz3t4a8L+iBwdgKrlWYN13M0lFwh
	 SJyFXGzc4n2YNCg2qm4lYDqyY5jH4rDhqJF8ivnVBeUcSIchpPin2KDFb0JOH9vJR74DA
	 9ZTwULT2ToM+bjwtI0VAqFnxvNgpvrTFNFmln4BtH5+9rAsZeNyJ8eq4x7GvlTZ6E3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119556;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=Xr76t85dyOE5jEuW1QydrpFLwcb7clsFXHGs+cGUPy8A6gra2jo/GsYabo3Itm06xdFS
	 ZACz9/ZaKW2/KEIxXIHfruA4m5Rx2Zi8pJlCFQfWjpya7hqie6+iQfykQPvUEhGdP6UdK
	 TsMN/7A5IStbMvqhPxgoF+waw3eJr/yTR3OQJYLN69oka9jy3SuXM8LvhuGlWdyZMhXzn
	 oGImrHHB/hUVMod4gl00yyZfH1LtsEMba0f70Zipu5Xy8Xw6lUFewbX6FR8HpYEgbrPC4
	 Fj26E8+nmySoKvoZvh5OCCQhclaS6kvHeStL3sndJcb5ibCsMu1Vq4ANpnFK0gA/YrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dsWr9xnc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dsWr9xnc;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6A6606A32C
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 10:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB6A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dsWr9xnc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dsWr9xnc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A44A6222EB;
	Tue,  1 Dec 2026 10:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796119553; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=khWs9ZmNUoyY7IKtpZSCYaM045uOm0TB/mBmlX1KtwuohXftbEvLTMRCnJ6UnQj6npiGv+
	0PVNuSMeoG0eag/xrWGGlbJKKKN4iemrJsffg/Rr0sh+Gcw7EC20SSc24gfzLl1xHeYKTI
	YK+2NzG91E4TDaqLPA3JQ+TEGX41pmY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796119553;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=dsWr9xncA6Pqzc87kSwwTZr/7i1tRYdj3M+h7Rr8nAleLz4xzk1kNc7qdRWYhRui3rFhfZ
	nLuzn768m4B3l5AA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796119553; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=khWs9ZmNUoyY7IKtpZSCYaM045uOm0TB/mBmlX1KtwuohXftbEvLTMRCnJ6UnQj6npiGv+
	0PVNuSMeoG0eag/xrWGGlbJKKKN4iemrJsffg/Rr0sh+Gcw7EC20SSc24gfzLl1xHeYKTI
	YK+2NzG91E4TDaqLPA3JQ+TEGX41pmY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796119553;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=dsWr9xncA6Pqzc87kSwwTZr/7i1tRYdj3M+h7Rr8nAleLz4xzk1kNc7qdRWYhRui3rFhfZ
	nLuzn768m4B3l5AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 78406134E9;
	Tue,  1 Dec 2026 10:05:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4kNmFQGcDmvdNwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 10:05:53 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 029F5514A3; Tue, 01 Dec 2026 11:05:48 +0100 (CET)
Date: Tue, 1 Dec 2026 11:05:48 +0100
From: Jan Kara <jack@suse.cz>
To: sashiko-reviews@lists.linux.dev
Cc: Jan Kara <jack@suse.cz>, Christian Brauner <brauner@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, linux-mm@kvack.org, Mikhail Rudenko <xyzzy@yandex-team.ru>, 
	Andreas Gruenbacher <agruenba@redhat.com>
Subject: Re: [PATCH v2 7/8] fs: Protect deferred inode reclaim from freezing
Message-ID: <qeemmoivfvr64gip342lmwyckvoxetzdjocsvycmxhyjvqnkju@o526arddnyes>
References: <20261124113450.3451-1-jack@suse.cz>
 <20261124115850.3512-15-jack@suse.cz>
 <sashiko-outbox-233316@kernel.org>
 <q4yof5quxzttmn3pjqq3tm3lhupwsmxdwfn2zjrlm57qjdmip3@mukbj3ii55h7>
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
In-Reply-To: <q4yof5quxzttmn3pjqq3tm3lhupwsmxdwfn2zjrlm57qjdmip3@mukbj3ii55h7>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80

On Fri 27-11-26 21:03:44, Jan Kara wrote:
> On Wed 25-11-26 12:00:07, sashiko-bot@kernel.org wrote:
> > > @@ -1108,18 +1126,24 @@ static void __get_inode_reclaim_batch(int *start, int end,
> > >  	for (i = *start; i < end; i++) {
> > >  		struct deferred_reclaim_queue *queue =
> > >  						&deferred_reclaim.queues[i];
> > > -		struct list_head *entry, tmp;
> > > +		struct inode *inode, *next;
> > >  
> > >  		if (list_empty_careful(&queue->list))
> > >  			continue;
> > >  		spin_lock(&queue->lock);
> > > -		list_for_each(entry, &queue->list) {
> > > -			if (*count >= INODE_RECLAIM_BATCH_SIZE)
> > > +		list_for_each_entry_safe(inode, next, &queue->list, i_lru) {
> > > +			/*
> > > +			 * Skip inodes on frozen fs as we'd likely block. We
> > > +			 * always accept inodes from read-only fs as there
> > > +			 * eviction cannot require writing.
> > > +			 */
> > > +			if (!sb_rdonly(inode->i_sb) &&
> > > +			    inode->i_sb->s_writers.frozen != SB_UNFROZEN)
> > > +				continue;
> > 
> > [Severity: High]
> > Can skipping queued inodes here deadlock freeze_super() and stall inode
> > lookups?
> > 
> > Inodes queued for deferred reclaim via prune_icache_sb() or iput_final()
> > already have I_FREEING set, but remain hashed in inode_hashtable (and
> > filesystem lookup tables such as XFS per-AG radix trees) until evict()
> > runs in inode_reclaim_deferred().  Any lookup of such an inode blocks in
> > __wait_on_freeing_inode() waiting for evict() to finish.
> > 
> > CPU0 (freeze_super)       CPU1 (in-flight writer)   CPU2 (reclaim worker)
> > -------------------       -----------------------   ---------------------
> > s_writers.frozen =
> >   SB_FREEZE_WRITE
> >                           sb_start_write() held
> >                           iget_locked(ino)
> >                             __wait_on_freeing_inode()
> >                                                     __get_inode_reclaim_batch()
> >                                                       s_writers.frozen !=
> >                                                         SB_UNFROZEN
> >                                                       -> skips inode
> > sb_wait_write(
> >   SB_FREEZE_WRITE)
> >   <-- deadlocks
> > 
> > Also, while the filesystem is frozen, super_cache_scan() ->
> > prune_icache_sb() continues isolating inodes with I_DEFER_RECLAIM or
> > I_METADATA_WRITEBACK, setting I_FREEING and queuing them where they will
> > not be evicted until thaw, causing any reader looking up those inodes to
> > hang uninterruptibly in __wait_on_freeing_inode().
> 
> Hum, right. This is actually not a new thing - previously prune_icache_sb()
> accumulated inodes with I_FREEING set on its list and evict() could block
> on frozen fs when evicting some particular inode and following lookups
> would stall the same way. But now we're more paranoid with the freeze
> protection so we'll block on frozen filesystem even if evict() actually
> would not block (but we don't know). I'll put some more thought to this if
> we can improve.

So I was thinking about this. The scenario suggested above by Sashiko
doesn't look real (we don't iget() on write path, we have struct file with
dentry reference held there) but in principle the problem is real. E.g. if
you freeze the fs, then do "echo 3 >/proc/sys/vm/drop_caches" so all inodes
with deferred reclaim get marked as I_FREEING, then the process supposed to
unfreeze the fs can easily deadlock on reading some inode from the fs
waiting for I_FREEING to clear.

As I mentioned this isn't a new problem in principle. We can block in
->evict() on frozen fs today. It's just mostly limited to cases like last
close of unlinked files or last iput() of unlinked file on lower fs from
overlayfs ->evict(). Unless deleting unlinked inode, filesystems generally
don't require filesystem writing (only reading) in their ->evict() method.
The freeze protection handling in this patch would make it a more practical
issue because now any deferred reclaim would block on frozen fs.

Based on these facts I've decided the best way forward for this patchset is
to just drop this patch. I've added it because I was concerned about some
corner case (like overlayfs dropping last reference of unlinked inode)
blocking deferred workers on frozen fs and stalling deferred reclaim. At
this point it seems to me the cure would be worse than the disease.
Because nobody complained about these corner cases blocking kswapd on
frozen fs until now, blocking of a deferred reclaim worker is going to be
even less severe and we can get away with it. The problem could be solved
in principle, but the changes to inode lifetime rules would be complex and
I don't think the complexity is justified at this point.

I'll send the next revision with other minor things spotted by Sashiko
addressed later today.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
