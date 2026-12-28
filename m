Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477060;
	b=rwtNhEMPp2cYsO0ddOwFf6yzA0XSay0/BNY/FZHHQxB6lH1m8jkwWY8Aq83Nq46bEoWu
	 82q4MKBQbleOVnY2JyVs1TEsM4pbDtbQeLtBn/uzvzCyV/BCQ4lXYVBZG/wU4CA972rVi
	 mdxto9lZuR4c/x2YAqD9gj3pjyyD1vaX+KqXs2tKOE5H9QcRsjk+2u2Yua7xM1KOInmT6
	 xSusHzO1J7JTgFcfQECA3LNYTopf/hdygfH4k6EH7BXMtFiRFp22KdIZqiQNjrR8MAjD6
	 jzg+CzStsDYO1a+KwQKDJEx2QEZGtd28yhIksCRoj6dLHJYYhPTt30uuXGFatdXttjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477060;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gXeNBDOUf5nGbyaXj9EgIRk8e0rFBxms7fQuF3Kq40s=;
	b=FrYmbItJUv/TbNzRGeD8kMvIddnp5Px2NXGOd4icYZ8lam3BpLj6sHKyOiyFPo/ezkWG
	 lplJ5aIx9fxUcmX6+aefYd/0cxIskJrOjcQ8tALV9atnHc+4FJtIkF/tjQ2sI4d9/sbST
	 rj5rk5SdJGfEqixswhpMlTja3AuZCc7IS6MowYk6Hpi3vOg5/PcP3F8DBYNMLG7hi6C+C
	 0/v43uc9b8q5xaqmgGF356kAB06nx5gzrsEXzujCpXBVN6o4a4LeZUSRCsc59iwcbRVlz
	 iMAmErdKAQQk0XTcXgufxrQIygPQm6oOufzmLFNZeEpK9T0BrGYmA5Q+y312UpbH0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5LVKfGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CC6606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 16:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5LVKfGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A2081F000D9;
	Mon, 28 Dec 2026 16:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477060;
	bh=gXeNBDOUf5nGbyaXj9EgIRk8e0rFBxms7fQuF3Kq40s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C5LVKfGutYoLdudm5hWz0ATTPsCJo3k1ycESnx+z7EVMcz28DoGiIwIzrZE2/j4Y8
	 raYvE3kvKQSSnRShqvOHEHEwsmp4IgjghYrh2SoFgKuRvr7dZBOS6R4Ac57Ptfafb0
	 gRzB/6/bv2t6tWdYTf8oo0hGRk0yhYf13gJ1YV9rg4SfbNJPKW9NgK57tTH1nLBWek
	 GFuvQ16MH4QYVoQeKciy2EB3dC7vscd6jwjKRgJYXoCnqMha1ucgkERZIi6f7rnqG6
	 xJW9wZYU8yhmFdlel+YIN+r9RoZh4xP5pcifr4GbbGPBAGzDLs0f3FubP18y2qVw1x
	 KVeo745RR5MXw==
Date: Mon, 28 Dec 2026 09:57:38 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel
 670p
Message-ID: <azKVAqdRHUIdqkl6@kbusch-mbp>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
 <20261228161632.188571-2-ptr1337@cachyos.org>
 <sashiko-outbox-290612@kernel.org>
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
In-Reply-To: <sashiko-outbox-290612@kernel.org>

On Mon, Dec 28, 2026 at 04:22:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-pci: inaccurate Fixes tag cites 2e8e30b3cf9f instead of
>   v6.4 exposure
> --
> 
> commit 652d92bbc2a3712f755885f8cff4635e2b61f350
> Author: Peter Jung <ptr1337@cachyos.org>
> 
> > nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
> >
> > An Intel 670p (8086:f1aa, firmware 002C) logged AMD-Vi read faults
> > after upgrading to 7.4. Limiting requests to 128 KiB stopped them.
> >
> > On a second 670p running a distribution kernel with a 256 KiB request
> > limit, all 60 faults logged during 242,709 reads of 132 KiB came from
> > requests with the PRP list at offset 0xf00 in a 4 KiB page. Each
> > page-aligned read of this size fills the 256-byte list exactly.
> >
> > Align small descriptors to 512 bytes so the list cannot start at
> > 0xf00. With this quirk set via nvme.quirks and the request limit
> > unchanged, the same test logged no faults in 242,968 reads.
> >
> > Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
> > Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
> > Link: https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Peter Jung <ptr1337@cachyos.org>
> 
> [Severity: Low]
> Should the Fixes tag cite da9619a30e73 ("dmapool: link blocks across pages")
> instead of 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on
> DMA optimized limitation"")?

Not sure how you landed on the dmapool patch. That didn't change the
offsets the driver can get from its pool allocations. It just made it
more efficient to get the elements. The problem for these protocol
non-compliant devices goes back back to the beginning of this driver.
