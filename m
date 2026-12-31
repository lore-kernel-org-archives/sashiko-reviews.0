Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699061;
	b=EytjGRwuEmuXc5W9QLUOktwO0L7d0oGUYsKf/kmdpFvWW36mb7Kj604RZX99tjkQnFtK
	 Mk/9E+SuF4Hir3atdKeOLUdAID4d6DrnnoZ7gV99R2yZ6JkdAG3tRoyvolg+7J7Em/r8H
	 XX9oWlDc26F1FSJLXZVMvHuzgouFk3kNKEM+kSF67hSprEhSSCmby1JX2+bPfF32woWKw
	 HV9qzwI0b920IVjjLhtnhd+Za2Qbt9CCTeCW69Au4e7ybslcaw9KF4X0kOPTX/VlXMyke
	 8H/o0iw3FbCHq85RIuDuBJYvFdCZvInm6zBbPz6swzUYezG5P9Ri3jZcjBpegXFgJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699061;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=mpzI2pGXtD+M349Kg6Yo4ZcMdf8orSk46b0Te+7nFN0=;
	b=fp9n5PNJW7i/17Ltmz0q3hB6uelMBB3RSXj85m9bpuzYdOq7SC9J59pYCg2Re0VdJYsf
	 sSSSA+ChFl3jJVRPiIKjvju2jmsZdQ73bRh37T1b3D4ksJcJVrJYbwol1ph2KJ4eAKtWr
	 3D5FkHgZzXllwya2f50ZVTJlEyMLhLs4wZNImcbKN/MXMiClvmvyCInDXXuRDY8lwx6CT
	 D9Q/4T8QJj/EaRGkdw7/9pk33ai0/b97D6jNN+vC/8n3EqVkEsMI81tpdsBN6vQ+nwzNt
	 Aq15urE1fvBayP4pm9bCFGKgFQPmOFhVvAE2eMNbMfBiRhsY3yt2Y177ie8HeBZaP/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=a5QU1b8j;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 964CD606A686
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 06:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964CD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=a5QU1b8j
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id C85A620B716A;
	Wed, 30 Dec 2026 22:37:34 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C85A620B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699054;
	bh=mpzI2pGXtD+M349Kg6Yo4ZcMdf8orSk46b0Te+7nFN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a5QU1b8jAzfZN6zgN++vQ8Tli5btaiLDlb3Tmxg7UtINFVzDuPKRh1aqNRxNq8kpX
	 tvDXAM3jVvrXU/7aQckmpLCOES5Uw/ZJgTA2fCHYda8mJcYeSLcC7MmnZXwU6t52ot
	 24jNVgRIG5qc4aA+rJ4Vs4CHf5UbRP4llAVA5KdI=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 09/13] mshv: add ordered SEV-SNP teardown and retired-region reclamation
Date: Thu, 31 Dec 2026 06:37:23 +0000
Message-ID: <mshv-snp-v10-reply-p09-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290227@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-10-weh@linux.microsoft.com> <sashiko-outbox-290227@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review.

> - [Medium] mshv: NULL deref in partition_debugfs_remove() on failed init
>   rollback

This is the same missing stats entry noted on patch 02. V10 checks for
the entry before removal and still lets close retry finalization.

> - [Medium] mshv: hv_call_set_partition_property_raw() misses
>   hv_deposit_memory() retry

The two teardown property writes don't use the userspace passthrough
deposit-and-retry path. That's also how the 6.6 and 6.18 Dom0 teardown
paths worked before the raw-status helper was introduced. A failure of
either write doesn't skip the checked finalization, and we still retain
the backing if finalization fails.

I traced the final raw statuses after any async completion on Hyper-V
10.0.29708.1003. For three normal v10 SNP guest shutdowns, clear-control
returned 0x0 and INSECURE_DIRTY returned 0x100000000 (success in the
low 16 bits). Incomplete cases that reached the writes returned 0x7
or 0x1005 for clear-control, and 0x7 or 0x100000000 for INSECURE_DIRTY.
The created-only case did not reach either write. None of the observed
statuses matched hv_result_needs_memory(), and the partition and pin
counts returned to baseline. I'll leave the retry policy unchanged in
v10; this does not rule out a memory-needed result on another setup.

> - [Medium] mshv: unbounded pt_retired_regions scan under spinlock on
>   region creation
> - [Medium] mshv: missing cond_resched() across small regions in
>   mshv_check_dup_pfns_list()

For the scheduling points, v10 checks retired overlaps under pt_mutex
after dropping the active-list spinlock. It also reschedules between
regions in the duplicate-PFN scan so the inner-loop check isn't the
only opportunity to yield.

> - [Medium] mshv: redundant mshv_region_invalidate() pass in
>   mshv_region_destroy()

The second invalidation scans the already-cleared array; it doesn't
unpin the pages again. On the 1 GiB SNP guests I matched the destroy
scan to the earlier reclaim of the same partition's 262,144-page
region. The median wall time for that second pass was 0.255 ms on v9
and 0.257 ms on v10 (three runs each). I'll keep it for now rather than
change the per-region reclaim ordering or add a skip without tracking
that invalidation completed.

Thanks,
Wei
