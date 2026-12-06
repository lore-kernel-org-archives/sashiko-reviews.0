Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594111;
	b=ZVhynar+d/e8RQYKSGV3fBkpmgza3vndp3WT6mKQXF16dd2KaovQtgB3NHtIIOK+MMab
	 ZW63YBoWymR9MMJ2W3hDvVCz8oOYDkSNEe4LH4J8HZRFcV76ZndhY/lHiJ+QwUbtvF23u
	 rZ7rT5M8mL75xXOItVTlVpyvGz7Uc2ZAbrfTbNfBuRq4w0lCZdwaEv9lSoF/rSkHC5Sx7
	 FpXMy5Qx+VrGI0mYNt/EHokfZXUkbvzjJ7ghy9PZJt1SQL+bKKDSWEvhjs/LUh++WlvXU
	 UzkXCflQ/mq3YUq2RYQj6XGRE9U9jGwdci/tejkyg/haSv9j4YH9UEgKH18XjQ3421w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594111;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=PTszMPTM3KLVxUFnqK4bOhXWrmPY5qBZ89yekh5hcpU=;
	b=ypHZ/fDb6uzvtHmNPatlCo73pF2lsfG4AlQOOGZ0gemg2wxplTbyw+YhiJeMnODL/NMB
	 XiDKfs+cWeAcYpp5TREPF2OF2NacNRDdirJHZShYt2L15JuHd5V7lAEvkaknzvbrIye72
	 Fogjzwh6fnNo3NDOE9kVU5GeZLR4+quvKo0ZTbcDe4KN6hOwZAzshe6t1PEM/Z+4VtBFR
	 RZKsfr8oY/9V8S/Cfw69WtbvE3WCn5R4u2/jkBllrnZ7Wv0mnyy7YmkCaQSUM/YnU0C2t
	 RRcMpFMNALA1552lX2kFKkSKBK8xBi++xeQ7dYX0qTW/WU97VCB6+vfoZqVMOCQjKGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b="px/DZwhz";
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717CD606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 21:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=px/DZwhz
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xaKCK-0000Ie-Sq; Sun, 06 Dec 2026 16:55:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:Date:References:In-Reply-To:Subject:To:
	From; bh=PTszMPTM3KLVxUFnqK4bOhXWrmPY5qBZ89yekh5hcpU=; b=px/DZwhzL79ydCjVy1di
	osN1ateqEiZ51HqK9lXYK87I0wGTnX44VzdOwF5HG3mTugWKCZYv/QJMII7RscuhUnVRojNBPqhnj
	wUALglQb+5LYiQ++J088Z4NfIleB8VOLRBa+WOYQi2F27PKlto9lX/ZCQGddRuqhj0Off1mOextl6
	4AnE3Nz88W5BI8CiwuvYz3AOQBcn3qlD6FifEqgl+WNGCSBLgOh8VKm2FgoWlP9JVwON8qmairoZP
	skY6pszdEmIebdjgYbD6IbVCPthlBWS5E9ERqHbQBNYbj/Mx0CQp0eR9slrv9Y+2M6VCjvJHImuIs
	PEOaedtlfId/YA==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/fb-helper: Keep blanked outputs off across
 restore and hotplug
In-Reply-To: <sashiko-outbox-251748@kernel.org>
References: <87fqwbit6c.fsf@gnu.org> <sashiko-outbox-251748@kernel.org>
Date: Mon, 07 Dec 2026 03:25:00 +0530
Message-ID: <87o6ayyszv.fsf@gnu.org>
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
> Date: Sat,  5 Dec 2026 16:53:18 +0000

> Should pan_display_atomic() also respect fb_helper->dpms_mode?

Yes. fbcon pans on a switch between text consoles, which leaves the
console blanked, so chvt lit the outputs of a blanked console with v2
as on drm-misc-next, and so did a pan or a mode set on /dev/fb0. v3
keeps them off across pans too.

> That turns blanked outputs back on without notifying fbcon, leaving the
> display lit indefinitely while fb_helper->dpms_mode stays out of sync with
> the hardware state so a later unrelated restore or hotplug turns it off
> again.

That restore or hotplug turning them off again is the field doing its
job: it records fbcon's request, and fbcon still counted the console
as blanked. With v3 the pan leaves them off in the first place.

> Committing with active set to fb_helper->dpms_mode == DRM_MODE_DPMS_ON in
> pan_display_atomic() would keep the outputs and dpms_mode consistent.

pan_display_atomic() runs with dev->master_mutex held, through
drm_master_internal_acquire(), and drm_client_modeset_dpms() acquires
it again, so committing with the CRTCs inactive there would take a
variant of drm_client_modeset_dpms() for callers that already hold it.
v3 instead skips the commit while fbdev is blanked, and the next
commit, such as the unblank's, applies the new offsets. The outputs
are off either way.

v3 is https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org, in a new
thread.
