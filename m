Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041749;
	b=q/MAdrMHShy/Z0StV4nmyH9pvujS4GtK+T+Ph+plEo7fXICwUdiozF7KDSxjrtkdAHla
	 CJxpCekJfxAm78cOUcavkedtLFDhGEQoFzVD+gcL0kMoWm4JsXhYssiiwlvMCxGfaVyMo
	 fWToyjGpCpXYpFTWZS0wzQTrm94SShW5gnzxIA6KVaIUPxc+46r9UCGhIwdzyjpd53Iji
	 x2TG21WKtKSe6rgEvA6QgpjmDqxr9zIfPpH2lBAa0X59VESi5fCv03NO3wPQWSdJ46yHB
	 Nlu7Zya9Oy6bswYx82m15KLZIVuZa5A4vJPgJtbE5/YXii9JEYjpo0TzgjP0lQwg35w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CfN15H/AE2jgIylfRfHhSDMlIHq3TjAM4gth3If1CmQ=;
	b=QOhCkhSvT2rwDaIAjV39EUGXG3JGRyD10JbLqeQTj0FaBueOFm1LptsRnBsDTa64jP+a
	 MWyVskf6eT9O88M/TZK3J1W+fiULQ9OWo/DFHYM2ImkFLYdUzGxtBV71ixD/yrd8o/raX
	 WkrcU0EiNOJiMKcZDzpQCK1WHMKpWgdM1tYtC51jqRKFKGgQt+6KkO5/KVvdn/+Oh++ch
	 Zw5hANxt1SxqVWrsu85e0xZeEAgxeAzvEj7TKV28J6JIbpO7EOVK5e5b2NdlzyzVIqCWC
	 Esr+uyir2lekc4Bw1rbih3yj8eF4rBKalEn6JHnKgb/HYU2t68BaXK+gqZ54Z6GBYqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQxSNHa9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BF3606A320;
	Mon, 30 Nov 2026 12:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQxSNHa9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F131F00927;
	Mon, 30 Nov 2026 12:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041748;
	bh=CfN15H/AE2jgIylfRfHhSDMlIHq3TjAM4gth3If1CmQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BQxSNHa9gSuFLk5VdtjnbPZWQ++lVRdphSaZ8/F1bFKG8IlBwHNJTTteFXcLal+/E
	 tww4urpDD/esC3jm9eXD8dzMVQpqOtMHNwj6wFvALU938RCdn7GugNChdtF/DOZ1bj
	 nBvUXG43RvBZ+xC+fsibWnx3tg7IV+n/yOvfxsehrS2Pn7+Hc1juFaTDt3Bs+ONu/+
	 K5dch6jUgLHSvlJx1nQ6HRPQ35mmb1U38BIMXTuaKYktfguTI/XGYYdfqck0PvhY2W
	 VxnCotUd7JUArF1nih8L6jl/+Ub4TYtOeTkNkDh5l4KDc+AJc8khAKXkvHrdY1fvVb
	 6DnHlygMMduMg==
Date: Mon, 30 Nov 2026 12:29:05 +0000
From: Simon Horman <horms@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: James Clark <jjc@jclark.com>, devicetree@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: ethernet: ti: am65-cpts: implement
 PTP_SYS_OFFSET_PRECISE
Message-ID: <20261130122905.GD804035@horms.kernel.org>
References: <cover.1795143925.git.jjc@jclark.com>
 <4af45df52cdd96da920bc36d29bc341615bbe95b.1795143925.git.jjc@jclark.com>
 <sashiko-outbox-226601@kernel.org>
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
In-Reply-To: <sashiko-outbox-226601@kernel.org>

On Sat, Nov 21, 2026 at 03:47:27AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] am65-cpts: missing per-pop TS_PEND delay in
>   am65_cpts_fifo_pop_event()

Hi James,

This does seem to be a legitimate concern.
Could you take a look into it?
