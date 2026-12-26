Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282776;
	b=hGDa9FSoKx7Ou6vyO+Z4nlRWWAHJc9JVCTSXU5D8OR8pVCjljEdqGqSeVg8RM4CvKcg/
	 Q5WdobBjdRI9sL9+LDcIbc71HrG8z66WaDIvR4CJDr5ZVgHfBQ4/Zk2rG3fEIJazdneWu
	 /ifAPOXxdYeU6AWekhqp7TfTdNpL96ND67WR24h7wj7EdoKrQYJCd5O9pot6JxrUFLt5c
	 Yq/0SksMvI/jN3maWxiN/QRNVEZJp0xQ0V1yHQB4ydMufMc0v8DhvzMs6ya8tFciTMbFO
	 53fKdeHoqfa+6HJESXdxbqW/uokwOb38AdHux/ND16bXHQPPGLBSVtjNHiti8uCXCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282776;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=hEZ8HdZcUSE2NLAEqHa5yZOJWlbPrqtdNBpKmRf2MYs=;
	b=zHdmwHF0w2+lGpSCExWeuYf8ogcNildouYSBIx/eXe8TIEq/YiguNDB3li25I8UGIv5e
	 KBrvFmQFcMeIJz0pjYMllOZKR2RwC6BJihImAgGdNVuvmHl2bs/FSrRSETIAUg7YsFdfX
	 eQmyTxWTn6z49x6Rj3TgNMC0WSC8AVFivWPoaOWRwyl1NbBZnoVofHy1nDssk5y/dLSK9
	 CU/vpVUI1ANz1ynFbFtR9d6D69SBgRqUagIxegldwuzcsPJLPpJD/mlxtruwszZOBYLmg
	 gLyxksLvZZoRxDIPcQb1pZTDT8j69CU5YDCiR8+5sX6Jq933lE3bq6+52fLp7HWtOAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=qhTnyG89;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68A1606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 10:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=qhTnyG89
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xhPUs-0005Fa-ND; Sat, 26 Dec 2026 05:59:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=hEZ8HdZcUSE2NLAEqHa5yZOJWlbPrqtdNBpKmRf2MYs=; b=qhTnyG89H3VcppLuz0sB
	TYCeW/+pjc/OLOJpiPEVxXFXeZR5s42nQIlMpfM68KoC9OQDU4Ya3NwKeBPBGeyauHITKpx8+vnu2
	JJHUETFdgJBb6YTJ5EDJW2Kvak7L2BP7cE2CqX7hm1Qt7DT8MENTLRXNBX4kDmEJRapA5petobHOB
	1og9Cvk3wL4dcTlnkDHq8KQtbO4Cq+xZpJFQz7KxonlnHiIOwzShB7gql9H0h2CkEuHaPCd20Euv/
	pw/26w89A3uwolykOsyUYhnMXGZM2X4tT4sZizGGuYmdEtb8NPkwcCM86cOgp5Qh59jhEjYmgvno9
	xf3aoHvbDFGyYg==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
In-Reply-To: <sashiko-outbox-287661@kernel.org>
Date: Sat, 26 Dec 2026 16:20:14 +0530
Message-ID: <87wlowz57d.fsf@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
	<ec8188d5a559c4e219f3ac3aaaf0606a37d5fa52.1798137943.git.j@gnu.org>
	<sashiko-outbox-287661@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

> From: sashiko-bot@kernel.org
> Date: Thu, 24 Dec 2026 19:39:38 +0000
>
> should this only record DRM_MODE_DPMS_ON when oops_in_progress is set?

Yes. In v7 a refused blank during an oops leaves the saved mode alone.

> Contrary to the comment, fbcon drawing paths never clear
> FB_ACTIVATE_KD_TEXT.

fbcon_switch() sets info->var.activate to FB_ACTIVATE_NOW before
fb_set_var(). When fbcon is active, fbcon_unblank() reaches that code
through update_screen(). A switch back to text mode while fbcon is
suspended skips that redraw.

> Should FB_ACTIVATE_KD_TEXT be cleared once consumed in
> drm_fb_helper_set_par() instead of only working around it here?

Yes. In QEMU with qxl I suspended fbcon via fb0/state and switched to
graphics mode and back to text. FBIOGET_VSCREENINFO showed the flag
still set with v6. After a blank, writing 0 to fb0/rotate lit the
display while the console still counted itself blanked.

In v7 drm_fb_helper_set_par() clears the flag once read. The flag was
clear in that test and the display stayed off. Hotplug still restores
directly because it doesn't hold the console lock to update info->var.

Anush
