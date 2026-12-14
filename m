Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242598;
	b=kYJy7ZvRwZ+pnCIe2zT5jlBiJXgMA2Wto8BXuGXGCTgA/Iu7RXh1Pev2UI9n2BxYwGul
	 9abei+kXaVdGeVrnOuodB/zpfXX6ZOcX1IfsrfbAQawGmoewF7VHkgNOcttomS55/Fvxi
	 wE4PtlR8TZPeYNUjEERjMd7HjnCCUvSkFonMm+7Lh16wglM3cIMi+JvpL1IMZ9QRZ1d0B
	 L8UqAw6eC6q05GTnWC52iar0eq61+4EEt0P/thuwb+1M+C8UBQO928v12hxFFeVUseA+n
	 Kn1G5tbzrYra+bUmm7Pl4q+Oo7FCM4OLxv8NFcFBaq+uVlOC37sCavAEfnXCorQnC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242598;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lOuyx6sB9EABHp4kupgyV+XR0aktLtAxT5Cny7Wizlg=;
	b=scpuiPd+ULUx2xd9i5yI+MvQjzpaMKDRnuKNLh9xe0EG8N5FIfo2W5dEun60kjrvi4yB
	 G/jcopiR/koh1wEp7PdTGe+moUw1EL55Ad41TmjLZ8AkhzZTCgrk1woHvZ8d+ybUDyBG5
	 Cann1XpZwJ1sVtvwnhueY772jJZVZlPYxIc5FukQySKOy6Z1O5CKPm0DVVFcQvtw0d3Kl
	 t0Om66GvLbdfALz4/viJfE1vQ321hmEVs1A/A0h5d8hOtmi16Enoc0/D1I2kd5sSvhWTq
	 /ehX8Zl6nMudJx9Lo/21vKqAn70Qj1uwWPHl33MgR7O/XeKS6qymD2m9aPedTeCtd0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rioqwan5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1566606A31D;
	Mon, 14 Dec 2026 10:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rioqwan5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B624E1F01564;
	Mon, 14 Dec 2026 10:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242598;
	bh=lOuyx6sB9EABHp4kupgyV+XR0aktLtAxT5Cny7Wizlg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rioqwan58remmBPiTot1xNLu8aAL0jyECQi9I9hyKab4MOQ9mfq37UZgRz/Wac/+N
	 IRB4+ck0k9EA33qsKvDQZNId+h7wtM4zsRThgMFYFkf0BL8WltVztM3oy4QpnRrv7e
	 LtcdX/30yCv+x43MOXlvJxzgjTlHqibWeukxJ5kYrI5fzLFIWh/swJEQyqMP80DT4Y
	 BMoX/4DlCVY0hWTtxUz1WK3gwU6gn2+wX9qP1zoNzCxhYfAJnpccO+T00kcUpIWfd9
	 1T249AIZppEpmhnwKIMXHTt85s6ntp4VswgM6NnPXdiX/uHTYhhtKPXyYRwwUb6/49
	 7XDZMu3hPTNFw==
Date: Mon, 14 Dec 2026 11:03:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261214-gainful-banana-griffin-b16afb@quoll>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
 <sashiko-outbox-263314@kernel.org>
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
In-Reply-To: <sashiko-outbox-263314@kernel.org>

On Fri, Dec 11, 2026 at 11:55:09AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: mailbox: place device_type before reg/ranges in
>   pcie@0 example

Not worth fixing and I don't even remember the correct order... :)

Best regards,
Krzysztof

