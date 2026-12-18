Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599826;
	b=oE3IiCdDyH0PMEdLiR0IvELn0ZexOaotc/WtA2YrCpqMPD3pnM74SocNMyjQqcpnsWt4
	 Apf1EBHGgRjF49d33KCkyBE7+t/MH1vo6MpJoST88D9Qyn6aGHaFRsL7ekVQKVPxCWgXK
	 HLh6zlbpQOaAZ+fDJhQRlPt4Y6ANHriYH9gPvnhkuRf0pDPVBktVyuQ5aw9iu7vHQLlkP
	 Hym5OJ+vvSS7vE/K2r+kAK535nVKpSG7vydNf1uIDLtdeG32zA20J6a7GeZmDewraJGvs
	 MVbEVdoNmav6u4NaT3krwP4ZT1lJXWEPicjjf1anyxYRJZSHpmTx9908Q4B+QSbPZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zCw45li5VgZE1372UjxGfrxNPZOu8NXvezFAQgmKztY=;
	b=I/+FXGx/SIn/SSaQpzspfif5yvs9p0EgQakRv0LHXgZx3V6i/4RO8NBYcopkToF4pvLn
	 SFIfI+BQsi09xTwTlO3fz/7tGYko9OIVoOTMrzsLZlAO2Bl+gBWQGKOgACcMiWn9FFOm2
	 YehSinkspEXSKw0u8bQ09dPmVtDxJXfZLkbQPPujpUIsRNa2pMNni3As6t21JM+GoMEQh
	 zGVPSbUIzcW2mPeBVFagYN9ZvehVAH+shhy5dtWlQDg1CR8y8kqFlZDLy/Ln/ucJ6ZdEQ
	 OdTxU00FnyJN0086ejmPG8U/eCIsu0BAS29Des7UKpkPKmXSgx8TZQPzW3tokbwFlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkCf9Mdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DC6606A332
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkCf9Mdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F431F000DE;
	Fri, 18 Dec 2026 13:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599826;
	bh=zCw45li5VgZE1372UjxGfrxNPZOu8NXvezFAQgmKztY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NkCf9MdnvAtROkuqJgminxHkolWkux1/xFWiB6acCbfVdROqGsAwIp3wbmJ0aG1SG
	 wLQIHwtD0l2fzSoUmPfS3vPIEB4lZ5SjteeQ7jyu7tOzaa/7Y4DdM8HSNs8kaKL+8F
	 G1adyljGRgsEKGyvB0KiBKHrCwXh/Mvg1hTQLrGTD2N4Jk8wvQ6mxD5FUWOPWY/UXQ
	 k916rw6z4U2SqwfgsmRNViAsRwh4mW25tiAT8XG3GHFR/WBWitMU+UvPGfIb2+4qzB
	 2iu48f4CaJ8LUtZQXGQENz+3UIVhCZAR1chRWOZSLdOye32yKLfY5OCjoj/xnbACSJ
	 WAtRaDpAHPHZg==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: release the reset lock when PCI error recovery fails
Date: Fri, 18 Dec 2026 08:17:04 -0500
Message-ID: <20261218131704.2915898-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-276512@kernel.org>
References: <20261218011022.1678642-1-sashal@kernel.org> <sashiko-outbox-276512@kernel.org>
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

On Fri, Dec 18, 2026 at 01:23:43AM +0000, sashiko-bot@kernel.org wrote:
> Does this compile?  struct amdgpu_pcie_reset_ctx in
> drivers/gpu/drm/amd/amdgpu/amdgpu.h has no reset_prepared member, and
> these two lines are the only references to it in the tree.
>
> Even with the field added, the pci_channel_io_frozen branch never sets
> reset_prepared, and neither the failure path in amdgpu_pci_slot_reset()
> nor amdgpu_pci_resume() clears it.  If reset_prepared is set on frozen
> without being cleared when slot_reset() fails and unlocks,
> pcie_do_recovery() subsequently calls error_detected() with
> pci_channel_io_perm_failure and would double-unlock
> adev->reset_domain->sem.

reset_prepared came in with b9d588a01e5d ("drm/amdgpu: skip PCI slot
reset and resume if the device was not prepared"), which is in v7.4-rc7
and has been in linux-next since next-20261210. The frozen case sets it
after taking the lock, and the slot_reset() failure path and resume()
both clear it when they drop the lock, so there's no double unlock.

-- 
Thanks,
Sasha
