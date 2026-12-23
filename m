Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035579;
	b=gv4dGeD3c1/nxbW0DbVdRjNjxmDPCQqOqUGs6//ezmxCXbNmFd7RTaCMtzcjuzElkv4Z
	 mjixweuI8UFZEuq9Q6MpMg6rZg7WsDJa4cYPPYn6fIKbZLfG73BWASXcl0AmRBoM9m9wW
	 Av3OfaDXnG+1X3y57+PBM5EZHLi6MOSLWOdht1HQYxb9ueUr9qn2RuJCNHtxTRSbDGN/g
	 Pa2MIvyOD09z240jXVUWdzr0TCWnNIsILKyyUW5jh7Kd0xWX9MrJJxOgM6O1BV7eH43W2
	 5HQMV5gMn2pbSFz46B6PJPCu/vAKNGeoHE/vyjcYawO6J9wAWyChVirF7ZGxOyMEIlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035579;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=19lnaGbaPbdOSsovR1Zt0FHsSm40FyaFlaUbw4xxzns=;
	b=xiFZX8jf/lt+TeVxp+G7COlNRDX7DfwWEBaBOTFX9chM05o1yFnOokMzIJjEvRmg/zN5
	 rF+gyW1VeTgh4P2oZsGdERg1ZJpulYo8Da2+hWnvCi+VLpH4oA+ArsJSwushNNDmzscZM
	 ByGrBNSFIvc5yQS8rRlRilWBPsFoq/yCidy9wQ5kocVSohCfQooWwuUWgQmZQBeuyJzUg
	 wN7NTV6qlqKWU0F40dn3AzdPJkBbhoUH6LnrDBs7X0Ql7Hap/7eV0Vx/KQrvH4a5GxxVf
	 us3QS2RcJiJ2fv1/WxQU2qbWdvB0dQZdFrXmnW7Ua4vpkr347HpX18IpTFhTAFgmXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIM6GGgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9FC606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 14:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIM6GGgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007081F000D9;
	Wed, 23 Dec 2026 14:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035579;
	bh=19lnaGbaPbdOSsovR1Zt0FHsSm40FyaFlaUbw4xxzns=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OIM6GGgk7ZWml4Stkvrq1b1FGfCiOgyTiP9UH+5+bkBo6tw1lmvm5w47Pjajn3fMK
	 zu1F8EX4FveO9JrBe/pL74jZOeejvTQYiF/piQhv/hhAgKckcFrf/XuzZ+4o6YC6Ho
	 SML98GySIERMHA8HBHSfge+1qcvCXTEgYRM3KvreWBLBtAe4cPA6qd8nZvya80mbgz
	 zver8mKo4xqOQiTVJ5M603XY4KLes0Dyq9dZBG9kAVJi2wYgTWQdUBXKWUBrITgC7K
	 UGeITeC5Nv8YYFzbUASEzf1BsGndi+FoHYjBbCCiuOFkFekxJAUYjbqyIquy22hDf+
	 60vMMsdHVyQ/g==
Date: Wed, 23 Dec 2026 19:49:32 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Cong Nguyen <congnt264@gmail.com>, linux-phy@lists.infradead.org, 
	vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2] phy: mapphone-mdm6600: cancel delayed work on probe
 error
Message-ID: <ayvYV6MLTpCg-Jyq@debian>
References: <20261201041928.3163542-1-congnt264@gmail.com>
 <sashiko-outbox-242503@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-242503@kernel.org>

On Tue, Dec 01, 2026 at 04:27:30AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] phy: mapphone-mdm6600: devres frees GPIOs before work in
>   phy_mdm6600_probe()
> - [Medium] phy: mapphone-mdm6600: active works race with cleanup in
>   phy_mdm6600_probe()

Both are valid issues. Please fix them.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
