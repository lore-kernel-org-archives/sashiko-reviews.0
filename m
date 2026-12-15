Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327806;
	b=qn3np43PRT/U864gRb3ga8HEtlPbKk6UPO0E/0GTJNCN6rgxXhFYYhgkWn1r1ce4z4QD
	 0Z0Q0NvEs8IU3WWmnlnikS1NNosTGzk68zh2l9aVNdIw+6oXNUbADplrgH0x55uBsVWvZ
	 GF9lOplNcgyZs3hbG5QEvke1bRrGI7xNZ5DN+A3Qu3F1P9VHzt9CaJ6gNad1b+7ff5CVs
	 gAk07DTOKtT4EWCUaXQUEXNM1CpFryystdoko/6QAQ0xM+CrWSn9Fr6xNKx4iAlDkZDlK
	 XYzML/EWkG19V/4DlPx2a2m0AU2hiubEcFKjd45TVmFkyLHztEV5qe9MKQwaaHehuXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zzPN7LVU2a5svdbGji82vIZedmsTC60x7WJg4bFXOIA=;
	b=qllHpKsxbkLsYy9ZhIR4aS3aBmaxWlNFg2NqtbMc0Npuu/T5dykzB3rXMxBTBXVbOchF
	 PDpqd58nTDuRSKlV2jxTXA8TracelXFusJEQdKyigUW3sKqNr4AHEB8RqFcx4HeyqEwlt
	 iTtO7Gn/WciXJWStOS3+SSXk7yAqQ/XMck5tYTW55LMrv6+7WzyQeKSEFc3m1PPWwfuoC
	 VJUR4SWwZqQ2CiMt3AMdWxnwqKpFavgfdC8AOpNKHj7CtAfEfNdcBQlMfaElupypFYkl6
	 DiqDCDaXB5Snk/gLlqw3VBsIcFt9b4zUPetd0bQFHJcdvqy6TDtPl1HfOMVsf70gPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar0ubR9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05F6606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar0ubR9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF901F00936;
	Tue, 15 Dec 2026 09:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327806;
	bh=zzPN7LVU2a5svdbGji82vIZedmsTC60x7WJg4bFXOIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ar0ubR9gQm9FlFRvNhGV5XGKmrD1n5gCMP7mWQP5NheVjDiqS+b5n0hiFig4jZbHp
	 blZuVVBKyWSqg+DdGeD7gsXbTxpD/OJNSrkbh7+NKcaNPV1YskseECRoBoO+SQK/0h
	 FqehZ+kPSrlwkEjJKcnAAYa0/ELnwSW8QNQxJapXgifon9GWnIKNW2qEz9aFk49+8H
	 FvAC2Gzw+hj1KReI5pQnVjw9kSxz8h0guIl60uKQ/UR1azlqyApbaNwgUShXSQFKbs
	 9YvgfXKZ6ENDhzhCXJRXCD+9fVusY3WbZ3jLYCBIl1LXm5bBNWzxSeFHCw+EwWoUf1
	 6DO5FCEJsxG2Q==
Date: Tue, 15 Dec 2026 10:43:21 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, Anna Schumaker <anna@kernel.org>
Subject: Re: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
Message-ID: <20261215-stagnation-diese-furor-880139c02120@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
 <sashiko-outbox-270288@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-270288@kernel.org>

On Tue, Dec 15, 2026 at 09:18:45AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] block: unlocked integrity reads race with
>   queue_limits_commit_update()

Pre-existing problem.
