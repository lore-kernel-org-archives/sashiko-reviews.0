Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458088;
	b=QCoK9ujmCRKlNs5WE7WYvCIGlMiM5SwgejY1+UGAWvecPIRyp9UYubO4zG6olSqmW5ET
	 sXciM+dcJLiCYCB1N9i2eW51l8Prd0y0x6JKhTrwbGmbPJ53S2QRkHXVTEoaNowDWds1r
	 S5+2kbsIWgQiSX6bgabmHvztO0Ys4xmqufKoq+QrKy5A4X0tIYX6qKmtcytngq5R2liCH
	 j7V1zyqQ7TYdqZo71xlpQ7VPS0tf6ESAdvZtVuYYRycoC2jo2PxT+kMBH9SU2X0t1WeNj
	 P0R0MB6wgSVUeqAppcKT1VMwkvXgN6gvOa5jmfTVsKvxSdcUcih2X7D+tmLxq2gtfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458088;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=lzFS6KIgSjW1yVS9zEfrSRLdpiL7IG40MKeE/QVJmSc=;
	b=INxs++dNiyrL7P8tMSg5QW+UFGufZHoi6G2CxgyA8pvR9Y60SOc2HfEM8yiANhc0tVRp
	 uTtVHWF3CX67g4NqAuKmjuIiZsrlkMdS4EMUfoenMBZUXHZ7HHGYDg4Uzk2cjVnHhQpxo
	 L8NLhOauDClA7YeyYHDUBEB5oC7aiHrQusTu7JsuHTmPgLPiiZd8uUTAOXHslAAry7YcW
	 F1apt7YRq9pQqEcXCZUT0hX1I0XVk3HS6iSes35KG84ruum6hGPLEuFkgY+Fg7axcP43P
	 OC6JLBhOnDlc6tkpHOrm8h/mIv54VErT4yiDXWUCEC58pm9bj/IYYU4Dnv/VTIGp6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=r9+RWAQW;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB10606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 11:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=r9+RWAQW
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xi96N-0007vz-Kc; Mon, 28 Dec 2026 06:41:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=lzFS6KIgSjW1yVS9zEfrSRLdpiL7IG40MKeE/QVJmSc=; b=r9+RWAQW0nRgzyj3WpVG
	YMXcaHwBd0i7IDa4/t99qzA21f9nYJTO3Dk8211qGQ4N6KVVUmLddL1C7I3Lu2w6D/XvyVcR7XhFE
	jW/qR5jc2OjTj11LFBtOkobKME0PDFOE0JQUmtVfPYBBxwOTNPqy36H044OGZqM3otP3Ef6ogJJTd
	alOggkRh80Hv2WRRInPhu2N5129YrxlWqSshGRWLdbV3DUSavshGFpxyHBukbHyjqOv7hNZRzjZi8
	arZF6BIhsn11NTKuN+bG378ocUaUD71DbLc1G1n7aALpCJjtIG3j4tLyEZ0cSABNfqqpDB2LYjJ4e
	9766L0API0ajTQ==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
In-Reply-To: <sashiko-outbox-288842@kernel.org>
Date: Mon, 28 Dec 2026 17:11:04 +0530
Message-ID: <875wwdbpkf.fsf@gnu.org>
References: <cover.1798282399.git.j@gnu.org>
	<264634545fd15ac5d96b85317920ed79b474e3cb.1798282399.git.j@gnu.org>
	<sashiko-outbox-288842@kernel.org>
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
> Date: Sat, 26 Dec 2026 11:31:04 +0000
>
> Can skipping the fb_helper->dpms_mode reset on a failed forced commit leave
> remaining displays dark after a delayed hotplug?

Yes, if fbdev was already blanked: the delayed hotplug's restore then
commits the re-probed outputs inactive.

v8 will set dpms_mode to DRM_MODE_DPMS_ON after every forced restore,
whether or not the commit succeeds. That also covers a hotplug that isn't
delayed: MST unregisters the connector before sending it, so a forced
restore in between can fail with delayed_hotplug unset. It's the rule patch 2
already follows for a blank a DRM master keeps from being committed:
record the request, and let the next restore apply it.

Anush
