Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626515;
	b=Fc5ihqYgom7p+NlGElOA/05n0thl9SbwnruiG8fVUQGaUGy5HKpvtv2MNtJAf8xlNc+c
	 pSGNrtTw1TVzdHOiICQBy9DPzLajlj3kRELIt2TFcCmjtMg3xQ3h0OqjFNz0wWtsF8zKO
	 EC0B3a5LQ/69lml24lPZu8Cnb8S0jgDkord9V8qQ1/ZEDBx6KSqK1cstW3C0nAlQejf+Q
	 AixcqIcYJV0GQNdvqX+MvzpCn8hFbZUVKp2X+zeOS5UXvNgYaQtQKFn6Mjr8RCy9lAY2/
	 MhWAHtoyAwmFDAYfkdvvH/OI9Qkr8EraVpvfhkJSZgTYa8mmhlK7cNkO7jtRNgtQ7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626515;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=KKpqcy83Bpu0p6wyYHwOp32MAb/5VKz3dLvaC2OhSPk=;
	b=hukJRaJTXBvkIZJ8ZpDDoNJ0eU4VXF5nEVN0rUETw5BnT0rvrL4h1gSgtYVCfiXXjPXS
	 aO9uR1CooMsQR3XzP9gn2j0ui/b2Alz2B8ETOhvowbnIGbmg4Vh8YLTe0cKsuLyIOGZkl
	 fEKFQWyEa2FrvHdGo3A+CgKqUTvbezvsd/bOR9S0NBz5PVylWkLxBtlHHXnILgGv1f48J
	 IUKpQ1ySVcDx0svCFSp2PedBJ8ej6CPFp/TH7t+oZLU+9vG5uw/5zfR/B9+/H/+2x9d1M
	 evZIt1ReOQ9xGbQlcSazd+krH3oMFxlhvbj0FMgpEXOXqD2c9no5OMqiOlcjz1DulHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=Y1nPyuNo;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AE3606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 06:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=Y1nPyuNo
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xaScy-0007LA-AR; Mon, 07 Dec 2026 01:55:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=KKpqcy83Bpu0p6wyYHwOp32MAb/5VKz3dLvaC2OhSPk=; b=Y1nPyuNolC2ZhePrtJX1
	Gwlygrc4YZkOntwSeTdmOee8SMlTx1gax7d1jV++mojgQS5q/Ckqa0m1jxiSe0w5YeDg9brYyRMXS
	1CpCXB2e/Nao/pOwqVtW2XB4tva6GNkvTtZgm3zIe2k077Kqaz25/YL8wlDcGYsszBUdF41fR05Hr
	riJP2WTqOmout4FVLOtSyxZcQ62exKD1WqIxf7dHlXWiIJwo1D9qerTSfZ8RMzHXIlBNAzW3v/t7X
	GnAKi+efvr5U5UCr0+X71y0G2RjyT7UKqADPV94T2MsPxfR/iiD8W9GC2w/96voq5tXCiIl7CXWC/
	Det5pRoNTzLShw==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <sashiko-outbox-252951@kernel.org>
Date: Mon, 07 Dec 2026 12:24:45 +0530
Message-ID: <87jylltway.fsf@gnu.org>
References: <877bhm3wyi.fsf@gnu.org> <sashiko-outbox-252951@kernel.org>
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
> Date: Sun,  6 Dec 2026 22:15:43 +0000

> [Severity: Low]
> Can a hotplug event while blanked still take the force branch here and turn
> the outputs back on?

Yes, while FB_ACTIVATE_KD_TEXT is left in info->var.activate. I couldn't
reproduce it, since it takes a switch to text mode while fbcon is
suspended, but the source shows it: drm_fb_helper_hotplug_event()
restores only once it has checked that no DRM master holds the device,
so the flag made no difference there before this patch, and with it the
forced restore lights blanked outputs and sets the mode to on. v4 has
drm_fb_helper_hotplug_event() call
__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false) directly,
as you suggest.

> [Severity: Medium]
> Can skipping atomic validation here latch invalid offsets in client.modesets
> and prevent the display from unblanking?

Yes. With a 1024x768 and an 800x600 head, so that xres is 800 and
xres_virtual 1024, FBIOPAN_DISPLAY to xoffset 224 on a blanked console
returned 0 on v3, and the unblank after it left both CRTCs inactive on a
console that counted itself unblanked. Without the patch the pan fails
with -ENOSPC and the unblank lights them. v4 checks the offsets with
drm_client_modeset_check(), as you suggest, and gives -ENOSPC and lit
CRTCs there, as drm-misc-next does, and the same as v3 at every other
step of my test.
