Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599834;
	b=ABJWrGx1B7pNuhpa6R2JjNZ5Y8Lt2yOAs9prCnU+TvVhylzmYOtST9aKphGOBrz/kl9F
	 NaSz0vYikfR+tZp1nAPylND6nnNUk7upmXHgHl62pDpIrrcIUMGilBMF1KAxRTpr7Ca4H
	 W8FgkfBb9qoLjxcpYi1hp0AmTVjDtaNLcxzutwtF9DrO47CpfO41ckaaF01H+X7Okr2/s
	 DsYnVhjXX0oxvIl9hCTO66tFYH2+HTJkzd8y6fXvv8zYDzShcFT3xRHdXUPT1pf7DSmeM
	 WjMSfViDZWl5E5iDEC08teIqzCoDLWKpJLdw7zSZ7DGbBjwMFaUUutyQi9ob33rDEIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6aNFZ6sSNj7XMUpx2HOvD0EIBtNq73ONrIDtlcAD+/o=;
	b=B5ihi2ArCioN2cwk77MW0Wr5UvFqlVNGuwJHe2MCEs4nyIn1+/4XJc+gYIixPUG/g82c
	 j0WMYu8zR1AmYL4wxVBzRw86ObZ++TpkwzQDeIsoRvINL5xRbZjoGe/Jyu9btjGw1z7iE
	 6WFavoMqg5FfSseS8/ygNSkN77I0d/ObXm2BQfsLzxbz6hhIJGOXNk5iiU3jtkq9mfOCo
	 4Trazn9tIHlZ7DqXgJWktzzh3RkDFTT09SBlONpPl9s2iGzVSYZDs+L5D0fqTcDVCoFlt
	 ichlj/QdzKT8Yg0T/DoZJk3phvmKrUynVlvfFYBCyRlU4tiVgj84i6lvyJpH3KdgTeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVSNKMrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD67606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVSNKMrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F371F000DB;
	Fri, 18 Dec 2026 13:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599834;
	bh=6aNFZ6sSNj7XMUpx2HOvD0EIBtNq73ONrIDtlcAD+/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IVSNKMrfOTwJLQUy1AhMjMcEHf3vOy+WK1knYsezHw7VJFb42WV4w/JZYtyUqjSQ/
	 MxSLLrHpsq355etl+g8Z3GQTJucyrYWSk2FjF2f72r6WWOICvaHz+NwRZxh3DqBIx5
	 L0u7sLd/MSJU1pYRXQLKa0t2EBxBtNKsnFvNI4qCUvcZU/lsNjtm1W2UEyCmJtemk7
	 XjY4d+isYiI6fVg/w602dI+3EuG5pGpUnmzUsuS5GQvppbwm262UXb/zPiRE4P9w40
	 0GjXpTmK2+8oexiwsY1J8Pa3pUmw+32DvzK4YkbIKfu2xZhNSGEGFxD4PuooW83CBT
	 ClgqNJ2W52phA==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: Initialize the reset control mutex
Date: Fri, 18 Dec 2026 08:17:13 -0500
Message-ID: <20261218131713.2916134-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-275327@kernel.org>
References: <20261217130410.2741215-1-sashal@kernel.org> <sashiko-outbox-275327@kernel.org>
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

On Thu, Dec 17, 2026 at 01:19:24PM +0000, sashiko-bot@kernel.org wrote:
> During PCIe AER recovery on a shared bridge, amdgpu_pci_error_detected()
> returns PCI_ERS_RESULT_CAN_RECOVER for pci_channel_io_normal without
> taking reset_domain->sem.  If a sibling under the bridge votes
> PCI_ERS_RESULT_NEED_RESET, pcie_do_recovery() still calls slot_reset().
>
> amdgpu_pci_slot_reset() then runs amdgpu_device_asic_reset() ->
> amdgpu_do_asic_reset() -> amdgpu_reset_perform_reset() without checking
> whether reset_domain->sem is held.

amdgpu_pci_slot_reset() returns PCI_ERS_RESULT_DISCONNECT right away
unless error_detected() set reset_prepared, and the io_normal case never
sets it. That check came in with b9d588a01e5d ("drm/amdgpu: skip PCI
slot reset and resume if the device was not prepared") in v7.4-rc7.

-- 
Thanks,
Sasha
