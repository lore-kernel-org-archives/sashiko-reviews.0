Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488861;
	b=2uuU7YpPXmJj5ogTlFIZGEV5PvpoiXtFvcEy+j/9oHntq0RiRTxbAWXj6eUtxwRnGChy
	 WeoXFZOElwrpYWS3feA26MYvqE8228Ay8wGpDUWxvmHyjYFNS2dSxMRdsSFV+pB6MrTVi
	 X71ZaO467Z9Xt5pMOwdluDcChajqaowepqv+h4SC6a+Scf75LAKu+9HrocKAbWSfrkLwe
	 9MpCqpEKhJ2h5NJpBS715RJ4wnsTLQmsfRknbNoW3Y6UaSpzamn+v3FJUubkuybPI+T6e
	 I6ZckIiOjBchI+4yRI774dCduT7CD8qeAZXYfa+zz7h7I822p80XxKDjYmY2taw5ZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488861;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=sdVKaBvyAmpnX70/QIz2bRVKYdWape8k29Gu9pxi1YI=;
	b=lO6nkxH+U2wwcPpF81er/YiLb84iRvvOZJS06yEIDiaxDSftvCh317IILm7kEzvU9auQ
	 HfnftHy3H6yPm2Y0RRhTJxBsonxJXm16phzgABmYtycdGI55NRHNeSC2CWh06TAg+b43L
	 njdu1CwStL3L6jiSi0fL6gdrW2AEbViFqPtuddN/X6lWxJsv8PJlC+FbCUx/WUpgWAnM0
	 V4CziJNIz9Y8TsepMY0f+GW3zpeiWG2dptWv4wW+n80KPrv67CoB2UgW7f1IKs7Zgd7Bm
	 N/2AX7qkL60xgFzxg/6PzaKs6wkILm47CSFhUn7INvXkYDiaH6yvYhbqzBkm5YK0Y4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=VnWg0kLT;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D41606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 16:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=VnWg0kLT
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xZsoj-0007z7-7T; Sat, 05 Dec 2026 11:40:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:Date:References:In-Reply-To:Subject:To:
	From; bh=sdVKaBvyAmpnX70/QIz2bRVKYdWape8k29Gu9pxi1YI=; b=VnWg0kLTKU2vF5rw0d9u
	DoFjx5ZFTJ4jrb7CRmhYt99mSh94ZL9PUksLeeldUiOTTTyuubiKe6wGMVj6H/28l3RrAy3e7ngsR
	/gBIDSzs4kPXRt209l5uHvMiRH6G6vm9n7/LML/V3qw2gSUL3jUg4/GB2RxyY5QdERbvb5MzeUZqZ
	nLg4KAHE6X9B6nl+Eh9v98NAYnclqI5HJ2g9v/YssojQHKRIOX6zxSvmlJUr7NziNEHe2GiJe0Cwa
	r4Q7OXgrnFXrkC5Jf/z8xJZeOe1TM+KN1D1F026OuxxL8wYg0+A2E48qCv9MiThyd9mZInr3C1T7K
	QKHU1gGhbG8sKA==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/fb-helper: Keep blanked outputs off across restore
 and hotplug
In-Reply-To: <sashiko-outbox-251630@kernel.org>
References: <875wx7rfwp.fsf@gnu.org> <sashiko-outbox-251630@kernel.org>
Date: Sat, 05 Dec 2026 22:10:45 +0530
Message-ID: <87mrqjhe9e.fsf@gnu.org>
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
> Date: Sat,  5 Dec 2026 14:31:21 +0000

> Should the forced restore branch reset fb_helper->dpms_mode to
> DRM_MODE_DPMS_ON on success?

Yes. v2 sets it at every forced restore, whatever the commit returns,
as the field records what fbdev asked for rather than what the
hardware did. The outputs then stay lit through the delayed hotplug
that sysrq's restore runs, where v1 turned them off again, as you
describe.

> Can drm_fb_helper_dpms() latch fb_helper->dpms_mode even when
> drm_client_modeset_dpms() fails with -EBUSY?

It can, and with v1 the close in your scenario turned the outputs off.
In v2 the switch back to KD_TEXT forces a restore, which now sets the
mode to on, so the close leaves them lit.

> Updating fb_helper->dpms_mode only when drm_client_modeset_dpms() returns 0
> would avoid latching a failed blank request.

It would also lose requests fbcon has acted on. In KD_TEXT, fbcon
counts a blank or an unblank as done even when a program holding the
device, such as fwupd, makes its commit fail, and the restore at that
program's close is then the only commit left to apply it. With the mode
updated only on success, that close lit the outputs after a refused
blank, on a console counting itself blanked, and left them dark after a
refused unblank, on one counting itself unblanked, which keypresses
can't wake either. v2 keeps recording the mode, and a comment says why.

v2 is "[PATCH v2] drm/fb-helper: Keep blanked outputs off across
restore and hotplug", in a new thread.
