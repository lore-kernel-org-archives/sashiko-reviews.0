Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044766;
	b=n1VmcztCruX1qUcUlr06Qce10vw4n4+LKH006qpGylc/3kQIG2HA7iwn9Dn/3b5E9tWp
	 ZIfndrfLhd11OpvyxnPXOnsod0tJi1KTIe+NqUwy8sWpQwFgvuLKe7fvE0o6EYoGw5xeX
	 Fbj0+TwUtbFBnHd8FfP4CzotTdJ90d2CezXoGOE1hNvZCpwXT5qIroeMxh0t8pryNS2du
	 wOeFzLHGpbUvbpSksrEQzuLgzwADoCpVFoo143W5l7PYlM4XAxpiVqiGVVmeayhB1JUj9
	 2xCptdLqo+4GNH6LTZfez3wZz8PeTxFYhjD8/jv7YFZ/9BK6i1SQ9iRfnYU9K6yd7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044766;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=/BQUHFp+V+xlzkKahO564YRb/6qtNOpi85HBsINwoAQ=;
	b=d7Z1pePsHmooiRUYFi1zJYdW+k7+4xXbw+G6uGPDYBHZbZTUnfG0cq71la0cuFWBz2sN
	 LrUZle5+V5O1f6jNAHSST3BfXLtIPrfqnt27gxEpQbgny1EaWopoa8Zlt8p657vpZoRAQ
	 K16gXjNPaeuIGP7dclv+2b0HQvzJwiB+NJmhnnTgPPZtTrtnzxCdLgw4KtXzwtwVXPvNl
	 5cD/EoYIE4CZTGXC5EBFZ86i0MpAnFuhinKO1Odu9d8+HtyqqHGhgZPQbE3s/fu1myvXd
	 XYCtOWny2zrqjWNT2gG2xoSLgN032bV9hqqPkZ9Wh6vEN0dO7x3C3pzjMRmJ9QK8apA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ZFhcMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E507C606A31A;
	Wed, 23 Dec 2026 16:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ZFhcMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F59A1F000DC;
	Wed, 23 Dec 2026 16:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044765;
	bh=/BQUHFp+V+xlzkKahO564YRb/6qtNOpi85HBsINwoAQ=;
	h=Date:Subject:From:To:References:In-Reply-To;
	b=G8ZFhcMzwijqJTTHP0g4PK5haSMVp/vxKRgWqRZHQNcASsZrqlFPWauM64cHdfsTR
	 Lv5x/Ts4Em/PsNPkaVYM8rs1MaH3Ogl1B2eiyNUIi8DcXrQh4Gvj57I2tW1zlseWwo
	 PBqiLBEbaw4Yr+dGTOr6bQT2Dy8VjyC4aLE7UeysmP5UeMJRYilyP2BM0w0TGGH+SR
	 5bpEqbk5uJbR/yNYzp8V8FDmVJ6aSaySQqEze8o6hOgG2PnA9o69LiWgVAOsT3cdfC
	 74thiGNoHLmseaCziNviMdrZ+GS4cOeaBFNCkfSVWgXxiFhflfqnYdnU++jm+XQR9B
	 9wTH92Gl5Rdpg==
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
Date: Wed, 23 Dec 2026 11:52:44 -0500
Message-Id: <DNS9O9OTBUP0.L4UN2P8DP5T9@kernel.org>
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
From: "Pasha Tatashin" <tatashin@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Pasha Tatashin"
 <tatashin@kernel.org>, <rppt@kernel.org>, <akpm@linux-foundation.org>,
 <linux-mm@kvack.org>, <pratyush@kernel.org>, <liveupdate@lists.linux.dev>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261223153030.2289743-1-tatashin@kernel.org>
 <sashiko-outbox-286432@kernel.org>
In-Reply-To: <sashiko-outbox-286432@kernel.org>

On Wed Dec 23, 2026 at 11:51 AM EST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/memfd_luo: missing Fixes trailer for f_pos data race fix
> --
>
> commit 7c995e082fa1c74862a26802cda4ad948fc069a8
> Author: Pasha Tatashin <tatashin@kernel.org>
>
>> mm/memfd_luo: snapshot the file position only at freeze time
>>
>> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
>> KCSAN confirmed races with concurrent lseek() in both
>> memfd_luo_preserve() and memfd_luo_freeze().
>>
>> Drop the redundant snapshot in memfd_luo_preserve(), since
>> memfd_luo_freeze() always saves the position before handover.
>>
>> Userspace can still access the memfd during freeze. Taking f_pos_lock
>> would not exclude all position updates, as sendfile(), splice() and
>> copy_file_range() can update f_pos without taking that lock. Waiting
>> for the lock could also stall kexec behind an ongoing I/O operation.
>>
>> Use data_race(READ_ONCE()) to take a best-effort snapshot without
>> blocking or failing the update. Userspace must quiesce operations
>> that change the file position before freeze if it needs an exact
>> offset.
>>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>
> [Severity: Low]
> This fixes KCSAN-confirmed f_pos data races originally introduced when
> memfd preservation was added.  Should this include:
>
>   Fixes: b3749f174d68 ("mm: memfd_luo: allow preserving memfd")

I specifically omitted the Fixes tag, as there is no reason to
backport it to stable.

--=20
Pasha
