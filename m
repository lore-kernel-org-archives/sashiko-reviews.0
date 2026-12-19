Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680187;
	b=S9bJIOxRj98h2jcKGxmHdzf0ye1zzFb9d31rTFTDuG4CczhUxZtmkLyCzXuMHBJizKMU
	 EeA1WAH87f4txlxfeLyORfvnLVpB1uX3DEv6cyVKPOEJGv8HvoNLTNnQn9yR9JJuiTY3W
	 n98OnQ7C3Tt5OLXKtzNVE11pvzL2WG9StYYVz5if6tUSIIwNhN8tf9p8UMJ75HWfhFOAi
	 /4anDBaKTP+NufVKRx6or8n1nYRBl2xwP8XjBb+I8zXcbFbMH8GZCgLdKCOTpOO+Aa2W0
	 lo8do8VTSC6f1+HJRYTc6NgqQuLdKKF+Tnu5cvjiWg6oWwm/cBB/tmqj+xmt2PROSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x+8o6UHSKL26K/MU3yZk2EZH/V2VoWTB4y830kf6dR0=;
	b=tQi+VbWfV/JQ/fC1++GtkT8fsErCfilpgpqogksqU6IlkSDLtjPBBfR7LB3RNJmxBx0M
	 9JAIqs5a/DO1ygFyF2udg6LhF/35omib0wu4IcU7EdKA8hah+VLSmtcP5l1/F4KSmi3ah
	 fVGeVi5QND9ZdI2rJ8zGo5Tb3UXTkB/ClceQuOPt3WQjpavueVFKJ7vx2zLBWuF+A1Yde
	 FARfOVZD7At5FKrKgArsLx4Uoo8oEzFzUMg1cxoyQmQPMgXU2dbJu0CzhKTlE7oboTpwG
	 9ubomxC+WTt8s1pKGkTbWDPqa5ThBvBCnx6WSiPFjXNmJswqVeqCEeXCJ/EuXYY0yyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myfqYg32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B893606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 11:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myfqYg32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10C71F000D9;
	Sat, 19 Dec 2026 11:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680186;
	bh=x+8o6UHSKL26K/MU3yZk2EZH/V2VoWTB4y830kf6dR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=myfqYg32y13P3GIYEnlh+CN9JKunEmYwy3d0Cw+qFl0B3lBai26h2OVtsFyfZIN3o
	 E/sAfk0LdRDiq2xj8zTOKS/i+a4aw7WqIKZPwQiRN0YpEaeTmn+v7EfREeULmNYSiV
	 f/Ygwg22pz7gNl3hqcz9ggvETDVop3MZOSY+AnngevDBnTW5BJ/R8WxIvhB3flawck
	 Y+zYXcEU/O55GNLzKHkTmjqUslPAAvhfJWcl801vU783rR7fz7+AytVdeYZC9aO+1b
	 TB4hDWi3zRtFoPsbRRdN1CbWLGNbogmOgz8YliqcheiK3V5XcEKtPpZy8gm5Prj83w
	 DwZhNqTuvNn/A==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Lijo Lazar <lijo.lazar@amd.com>,
	Ce Sun <cesun102@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] drm/amdgpu: release the reset lock when PCI error recovery fails
Date: Sat, 19 Dec 2026 06:36:24 -0500
Message-ID: <20261219113624.1532258-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278258@kernel.org>
References: <20261218164728.3543810-1-sashal@kernel.org> <sashiko-outbox-278258@kernel.org>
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

On Fri, Dec 18, 2026 at 05:04:19PM +0000, sashiko-bot@kernel.org wrote:
> Can a subsequent amdgpu_device_gpu_recover() clear adev->no_hw_access
> and issue MMIO to the unconfigured device?
> [...]
> On non-mode1 paths, amdgpu_device_reinit_after_reset() also clears
> no_hw_access via amdgpu_reset_set_dpc_status(tmp_adev, false) before
> amdgpu_device_asic_init().

Yes, and releasing the lock is not enough on its own.

The leak is real: when PCI recovery fails after the frozen case, for
example because the HDMI audio function has no error handler,
perm_failure returns with the reset domain lock still held. But once the
lock is free, a mode1 reset and the reinit after a fatal error on an
XGMI hive peer both clear no_hw_access and touch a function whose config
space was never restored.

How would you like a device whose PCI recovery failed to be left? Please
drop v2.

-- 
Thanks,
Sasha
