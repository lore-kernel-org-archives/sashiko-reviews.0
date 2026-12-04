Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409394;
	b=5aoNIo1rHyDGiheJik+tW4p07Nr11Kn10NSpNrmX4hIpMkbZwsXlzeFRNPgp5IN5Cx3k
	 j/wcXWKt9VzaD0iPaRL6PRpeSISpy3kveFFGxW1c7gGdqI2LR020u9G2XGX2dCC05J6Rc
	 uMFjnQ4cHAJY7yC65OWeeNxBB1OtnAxeE/7vgLeFIslXwuFs8EUBKyW3b/AwMC9+moyuP
	 Ny5Fgi6gF/mRzWApOtnPVwMeMaoalAuBQmyDZgHbHnjPO1G9UhLKzOGGIIHmU9D7xXG88
	 rJ2UMzEbEL0XDeEtWyTmR1bAiGiP2tuDbwSPPpLt3p6a/4AlNWO8/ncle5ObNoWhtaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409394;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/WXlSe/KaLeOm870iQkHG8i48aArwy3pUrSmKyOxa08=;
	b=qtdmkXiJWIH4KzWS2kKtnVbaxgUapgo0EBrw605zj+FemnWDTrX27GtBLO8ip3DiITfC
	 WfXX/UdF8BuH8TOWliKum2OIC4bYZQ2K39L5imAcYJQO7S2+3fSiOZaDUsbzkQM76YLRN
	 CCEHZNQ7OdlLAqqxw/ImQcnShX4l0H0deJFnFeUcuuxXyrsF4zAYUA990LUna2HAmwZwk
	 wYw1qbKGPxvwjKNQyGG+ZMs7l4ojEqNu6fbduu+JandMmag46hexAv3f+u/RMs4ZRyLoI
	 opZRfzmNGrSAzOTRhivkrJEnWCjK98wb2DvDFHEA/nU8IL+zBmHqPXQjToHVgKYiEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bKutGPHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B202B606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 18:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bKutGPHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B921F00936;
	Fri,  4 Dec 2026 18:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796409394;
	bh=/WXlSe/KaLeOm870iQkHG8i48aArwy3pUrSmKyOxa08=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bKutGPHFavtVP594Go/DjfyK00zlKg9EYIUkKM2Ltq5BYKtxAVt2XVe27dxqdCeHU
	 8/Xr3oGFLrN9VZZCdtsd6TxoPZ4lse39DAUNajljXtYYAqmshoxMM3VXm0DkRbJcah
	 8XE1FfpEJjDlw0CoLmnUMUdoLpwGAGVTxmnngi9s=
Date: Fri, 4 Dec 2026 10:36:33 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Usama Arif" <usama.arif@linux.dev>,
 hughd@google.com, david@kernel.org, baolin.wang@linux.alibaba.com,
 hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-Id: <20261204103633.26237c8bb4cd7602a0b281ba@linux-foundation.org>
In-Reply-To: <sashiko-outbox-250362@kernel.org>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
	<sashiko-outbox-250362@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 04 Dec 2026 18:03:18 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/shmem: commit message cites unresolvable commit SHA
>   7ed825f0f766

true, I'll redo that.
