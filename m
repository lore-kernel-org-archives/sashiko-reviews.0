Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134789;
	b=xIogjyVgPdp3GWUwmY72F+Kkfok5aPm7Ji5vEJDNC4XJDjRF43d2g1RlCX3JrEAklmh6
	 tjtBLS2ZnRA2Th1X5CM+IJi35KuorMgsAYLO+NipauoJHU82P3MPrXk3FdjMv1PcVp0wy
	 1GyUCeoVetcfEL3avTFVXRO5CbdXyKsVZKjkcI9G0Nfuwtnou939AyHfRi/s4NQT5ddSV
	 h5tGRXRTRGzAGgW1Ubuu/3LnYPtgRQQr1Cc17OZgFKkCQWN4yIUJv4/PXe8y74/R/+TMt
	 w9nV6ePPfeLSmjhcxC0jcNlgs8gQl85TRS4lpNNYU8V/yRk6R2wYy16WvCNiSVYKRwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LiRgdV+kNm2dQGu40mXa86nq8gnna0Gvr2mrWye7xDE=;
	b=DWNRAaie1XEqVpndlVpK2ldXLoP4JgKli/rnpi5ZkeAzS/4+ZoK1KW99rLs4YPA7d2KU
	 zJHW4HXBfkJ0j8owikmbZN0TT6fHa0wr2xt/WEqQZ0LSB0e9fRxJrVlZfghF1fK/Sqffx
	 QfqI4SE1qROJdmBZj59R+kbWtiA9mm8+ETGlNeqaUD+ruZCcTy/54QP59NKU1erFE9DGt
	 hkeaMIrO9eYJs9LcL4n98UXNa0IFv2ggKsKpsU6VmodNSeSkAde5oOK+2b1eeJBJBtjAL
	 kTKdapnuFU99rO1wWvpM283s83kanL2RRIB+P7UNjZN4a5sT4eLrReeT3ph8IketLbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkFLOkUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28C0606A32F;
	Tue,  1 Dec 2026 14:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkFLOkUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0EB1F0089F;
	Tue,  1 Dec 2026 14:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134788;
	bh=LiRgdV+kNm2dQGu40mXa86nq8gnna0Gvr2mrWye7xDE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NkFLOkUKT6B8D9LQQOS7KOdV1Jr45jAFUgnL+z112XDHboHjAtrFiYnxYYBHipHnS
	 shBry6SM09a8diBp04crU99waYVwbXWE0p2nbFz0047On20ry+VTxKfIEbidih1kFH
	 r5JaPyhJdy3LhFNsDHACMqNlXBYCVx2v2AYcJQQLrCYbf7MtkfV8AzVjNDLfEsBWuA
	 Z0SfEKQCi51VFy1I0lFhxnLZNBx+TH/1pNZK3McHLWjleAslagk0b4NgDuAli8m9Ty
	 DFN1F1hN1pCEaseH5k0fC/l7dS0iruuh91mVczn3SpjtEfs2A7Vprmq4jRBOj83tGF
	 YVhexKtUKGrLQ==
Date: Tue, 1 Dec 2026 14:19:44 +0000
From: Lee Jones <lee@kernel.org>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev, Peng Fan <peng.fan@linux.dev>,
	mfd@lists.linux.dev
Subject: Re: [PATCH 2/2] mfd: Convert to subsys_i2c_driver()
Message-ID: <20261201141944.GO90630@joneslee-mac.roam.internal>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <20261201-add-i2c-subsys-mfd-v1-2-e7b1db408abf@nxp.com>
 <sashiko-outbox-243011@kernel.org>
 <20261201104432.GF90630@joneslee-mac.roam.internal>
 <20261201104501.GG90630@joneslee-mac.roam.internal>
 <aw6uY6YBlFS8ttGQ@nxa18884-linux-1.ap.freescale.net>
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
In-Reply-To: <aw6uY6YBlFS8ttGQ@nxa18884-linux-1.ap.freescale.net>

On Tue, 01 Dec 2026, Peng Fan wrote:

> On Tue, Dec 01, 2026 at 10:45:01AM +0000, Lee Jones wrote:
> >On Tue, 01 Dec 2026, Lee Jones wrote:
> >
> >> On Tue, 01 Dec 2026, sashiko-bot@kernel.org wrote:
> >> 
> >> > Thank you for your contribution! Sashiko AI review found 1 potential
> >> > issue to consider:
> >> > - [Low] mfd: exit-less drivers converted to subsys_i2c_driver()
> >> 
> >> Please review, explain or fix the Sashiko review(s).
> >> 
> >> If this is a set, this request includes the other patches too.
> >
> >Also, you should include the authors / heavy contributors as well.
> 
> I use 'b4 prep --auto-to-cc' to collect the To and Cc list, so
> maintainers and reviewers listed in MAINTAINERS are already copied.
> 
> If need to Cc authors and heavy contributors. I need write a script to
> filter out patches to get heavy contributors (:

No you don't.  I use:

  scripts/get_maintainer.pl --norolestats --file-emails --git --git-min-percent 75

-- 
Lee Jones
