Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599828;
	b=Temta3OhJwlq4ITyYoQ78CNC8seFVYz/bz5J+G73qtdKYO763h8q2E4Aui4pKhbrD4lS
	 ePhqtaWeF8EmqoBaLbiFfnGFgAHrIV9xzMucwQU7c3lyf8hgleyE2IMtFxPrTfZpcrIrr
	 H6oPBN4UCWWkwr0s/iLklTVg/RUaA+g11kjhwMuWSQ54XOKPYhMIq4Gkdo2nWbxyQhyG4
	 ldhPomdUi1ZtuWxOTDQjyB/rll/BZdzUHM799BTA8ufGafSRFp11A+leN5/liHtbAucPl
	 fgDWDPuAbQh4koxso24VM0SJPtrZAni5DQRZYTV4XAacKGnmKGQAZ2tr4y1ra4RfjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=a9jO42p3WNabJNoXsEWowRJYFP1bHFzhs9dPv6YHAX0=;
	b=N9/gAxWE6kGiWvgz73ZHiJKpyjlLHn/zVZiJrZPjoEVymQSh8DYME8ke9WptcwXUGx3X
	 2z8wwgm0lSRKW7MziL/gKEurSlhEpeK5JmVQFrJ1H0H0F1mW3R0rH+RR8/kwvGXKrf2lG
	 wsumDfsqE4G/KHpxKTA27dvRtbOiA8dlgopM/d4VcaJQT2r7MIcijdWSOvbO0CjKNR3Px
	 aL26cfdf+K7YsKBrHkkk7I/EsnobnkqOIMZ2helO7nOl30LRfKeKGXgnyKk49GaJfx6Lp
	 e9PsorpaMFhVArcXWszCPGg2XS2dvNiR0EebDbL3LcFZxrwqyIvXofQ0u5Wo3ZGHRjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j5AOc/6G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65464606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5AOc/6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BD81F000E8;
	Fri, 18 Dec 2026 13:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599828;
	bh=a9jO42p3WNabJNoXsEWowRJYFP1bHFzhs9dPv6YHAX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5AOc/6G9sJwtXShQwxnb/X9fwfHtQ1LGr4yLupVx7f7am6o4d5c1ISI0BSH2pp1a
	 H+for6ewgu2USKL5SNO6YF2KQAV4IA++fon8Fn2W6FWeRtYh4/8Of7RXX/yekgFbCd
	 cXiAhyOY0bJTpl43KP7ESw4lIRxJiTRrUYQR2LLWfmx0WGxDEuTBLoq99VcBKm+lBk
	 hwLiblIwbH/PTcnYZcyGPA/tfLcN9Fi3T4OS3fG4aNlrPzhIH42ssTv6bXa6XRjo1b
	 qRJP+P2slycb12ukuSFtCo+gGl09XXJPF7nI030Zm6ruUvOCOAkrFVLPC0mew8vgpj
	 Afuni6yNSNpCQ==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amd/display: Embed the DP test timing in the connector
Date: Fri, 18 Dec 2026 08:17:06 -0500
Message-ID: <20261218131706.2915922-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-276509@kernel.org>
References: <20261218011027.1679037-1-sashal@kernel.org> <sashiko-outbox-276509@kernel.org>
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

On Fri, Dec 18, 2026 at 01:21:30AM +0000, sashiko-bot@kernel.org wrote:
> Since embedding timing_requested no longer re-zeroes it on disconnect,
> that stale read can also carry over a previous sink's timing.

That read could already return a wrong timing: zeros after a reconnect,
or the previous sink's timing after a direct sink replacement or a
resume, since only a disconnect freed the buffer.

> Separately, because the new clear in
> amdgpu_dm_update_connector_after_detect() runs without dc_lock, an
> in-flight dm_handle_hpd_rx_offload_work() can set timing_changed = true
> after disconnect clears it, leaving it stuck true across reconnect; or a
> disconnect clear can race before dm_handle_hpd_rx_offload_work() checks
> timing_changed (amdgpu_dm_irq.c, line 1182) and skip the forced reconnect.

Before this patch that spot didn't clear the flag at all, so it could
already stay set across a reconnect. The clear in handle_hpd_irq_helper()
can land before that check too, and the new one only runs once the sink
is gone.

-- 
Thanks,
Sasha
