Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164666;
	b=YgazE97eTj7ZONU44/ksZleNcUv6SCfTaSo9mma3BeaFNLw3EApxLzS2aQdQmljo6wG9
	 8B9vk5zgfpiYq+py0M8s5WUgcyUFbszFbyalNDbC1hlx55kFeHv1/Jk37ZntEXSmd/gpX
	 qzokuBA6AK9ZoR4vQccQayekVCwgyjujR8K0Bok8uzzv5/tv8FXuzimg8eklZhaYthbHb
	 iLVoCKheVV0ujp+GcQDmCxUvSkof8EXZB3XlBYMsiTJ+BH6syOYqsvTXj8ebF0KOVFymp
	 QOfEooJdTSdDnL7xA94gFnCub6DDDsZl3NqquDiWOvlK9ELa63/oERMzvKlx0lP+ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164666;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=yT1VMHNUBNt41AszIv02dfYHtebTxnVKgaNrw0/W9nE=;
	b=xuiKflouUoaV76i+E8itkmzevhXIZ1PqMQP51/KD5yzh91ePnGqJxoqHDbAMI3B83JBZ
	 eiXqagLQUU8nzVJDhsC90xlLqpjwRhB+uKBuE/n7l5ElrdH2vX9B9787yzNotgR+ahQ7N
	 43VvX9ZKGcr/QegBZnEaMX++P8WUQDFwrKyueVuNjZnLAQGS135OYd/VE2sGodNYUIwq1
	 fyVIF+S3PGfE+GlmPbnryNR3wz8L+XXACt0+Q8ThDOrl66lNxMvAQjK1DdxDsbmF+H85N
	 wv3OjXMr9+a5npEGVsvKekRn/2sItYhKwD7uzfn7niNfaOsOigxhO7aYQedrSJWh+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asgle3gV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0A3606A31A;
	Fri, 25 Dec 2026 02:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asgle3gV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC911F000D9;
	Fri, 25 Dec 2026 02:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164666;
	bh=yT1VMHNUBNt41AszIv02dfYHtebTxnVKgaNrw0/W9nE=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=Asgle3gVpRlqRPoABOEn9J30rBAsdmCZTp/N0K2eYXGx9YwE8lfiDWw4/usZXoBZ+
	 DfWM1kDRTBZ+Fc5aIZjo3L1tv0NgYBM7ANfQfVSB/exTj6L0qf4RUp/U7DOBc1avRd
	 m8v0Q48Z7345DADSpBqmanX3nfGv26ePQ3FGU05IeA2v5JQDtUpHipyTv3j9JYV2/p
	 nG3FjwSeaKzPeNUzXmdfe1CqjCxhqLBgjfzOF6yI7TR3nSlZ59w7+Essf1LZgRU2KF
	 NnA78SDCAG6tEm4qvzOtzQ5LdesQPuCtdyYK9j8OmPZL8Zh5xwNlYw1Sp+sTwBj9Mh
	 abqyZiusA9IOw==
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 21:11:05 -0500
Message-Id: <DNTG6B5U55WW.E4IPU7HHCJGL@kernel.org>
Cc: <devicetree@vger.kernel.org>, <graf@amazon.com>,
 <kexec@lists.infradead.org>, <linux-mm@kvack.org>,
 <liveupdate@lists.linux.dev>, <conor+dt@kernel.org>
Subject: Re: [PATCH v1 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
From: "Pasha Tatashin" <tatashin@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Pasha Tatashin"
 <tatashin@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
 <pratyush@kernel.org>, <robh@kernel.org>, <rppt@kernel.org>,
 <saravanak@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-2-tatashin@kernel.org>
 <sashiko-outbox-287844@kernel.org>
In-Reply-To: <sashiko-outbox-287844@kernel.org>

On Thu Dec 24, 2026 at 9:06 PM EST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kho: missing Fixes trailers for commits introducing unaligned
>   FDT loads
> --
>
> commit 37d6328e89c44f0893ebfda84c495dfc2d54e586
> Author: Pasha Tatashin <tatashin@kernel.org>
>
>> kho: read 64-bit subtree properties with get_unaligned()
>>
>> The FDT guarantees only four-byte alignment for property values. The
>> preserved-data and blob-size properties each have a 12-byte header
>> and an eight-byte value. Their values are 20 bytes apart, so one is
>> always misaligned for a u64 load.
>>
>> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
>> load in kho_retrieve_subtree(). The same access can fault on machines
>> that require naturally aligned loads.
>>
>> Use get_unaligned() to read both properties and to compare the saved
>> address in kho_remove_subtree().
>>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>
> [Severity: Low]
> This fixes unaligned 64-bit FDT property loads in kho_retrieve_subtree()
> and kho_remove_subtree().  Should it include Fixes tags for the commits
> that introduced those dereferences?
>
>   Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
>   Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/=
removal")
>   Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

Here and in other Sashiko reviews, we specifically do not want Fixes
tags in this series, as there is no need to backport to stable.

--=20
Pasha
