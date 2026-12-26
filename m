Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282765;
	b=D3xS21o4yQPDUU9WwYwVMZUpbdKZtTgwbLHyOVol12IBYvfye/AqXEm9fzPU8cmsBr50
	 2PjZi+1dmPUc2FECyqU5mep6GJBb40ki19fWhNQQhCn9096z6HVCinY04YfYE3OAryP3h
	 0KpLiYSeRuL2fpC9ezds7MkUVycXynpY1da16g9ptxb4Lf9GH34I33OWPyWVipZMPCLgm
	 skMXSxIwr7H5Wvq9hS4tBtYaRg+Q7OnVajCow7h/13ZgZvU71hDvhc1I2E4cub4oAXloV
	 sXjj0LEXkzMpZ7pl8KmUuOyXPsyYFGLhud5FKH4lxGiuX6JhJ9TyH6XJt2ClrAw4Hyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282765;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=Z4m0WgTIiCNsbEbRNB/W4wSOdBan35Xdprw32PV94BA=;
	b=nv5S9Afwp/sJKnUs9QjJuCaFVrXze9wcf0xv77xxW+dlKPBZQ2gI8+/3/royab67ewN+
	 TfcQ4f1V7rSTWoBCQ5OzZ6XJk15blC2yXk0259WzVVUfwP3nvu7b3NxZfUi8iYg2iQELm
	 /GxXZ+IAPw4bfqX/GWATNV4Ae4aCNH4wP+xs/7AVHc9LzkyEHuA6KIAHMkuJARwKdfGv8
	 Q6722jKkxmv2uH6aOw4JBsCw79llfGuEBhB698K3Fdq7mHLRO0hDysWv03+F4wGs4tuxC
	 nxO3FpkJ4hLfGioPTRZJZ2Bda+WWCJ+VYO4hHr5dWkC+0QSssllkNdeTNiCpkZeKOng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=pT+m3bnj;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102F3606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 10:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=pT+m3bnj
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xhPUf-00027n-Tx; Sat, 26 Dec 2026 05:59:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=Z4m0WgTIiCNsbEbRNB/W4wSOdBan35Xdprw32PV94BA=; b=pT+m3bnjMz7aKOQXozXe
	TGKIHLeGpNE8aSQZRvvZSdd7j7iDG3nZH6sxG3KgXa/B9pzsEgBiwjcYyK+lQ8IHGiJUmRInxzbMv
	h7deKNIgQmegqCc9HzTt9dsCbq12KJbvS7XRXiFGslRQoiiqv2vZX8IJmAFB0zf69aWIjOP1bS1kn
	EeNiZ3BVXHhnvpxTunAOBtmm1JbLi0Np0OXUcyTLF3sZZzE3zzjhhxxVBBXLcG7xWKjtzZ7rjq/XB
	edGv6S71h2MKOj8DFhTZGsB09UfoYBdkv55GVci5Ak2d4NAIlbbPx1YzU5oWpay7Wn8XrI7ske66V
	naRgedrbs1lSEw==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 1/3] fbcon: Keep a framebuffer's blank state in step
 with the console
In-Reply-To: <sashiko-outbox-287662@kernel.org>
Date: Sat, 26 Dec 2026 16:19:11 +0530
Message-ID: <871p741fmg.fsf@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
	<4924a756bbd3b382e621958fa224a0f2dcf5b38f.1798137943.git.j@gnu.org>
	<sashiko-outbox-287662@kernel.org>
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
> Date: Thu, 24 Dec 2026 19:41:36 +0000
>
> Should the guard here check !fbcon_is_active(vc, info) instead of only
> vc->vc_mode != KD_TEXT, and avoid overwriting par->blank_state with raw
> blank when ret is non-zero?

Yes to the second part. In v7 fbcon_fb_blanked() records info->blank
only on success, including for the foreground VT. That also picks up
the value capped by fb_blank().

I'm keeping the KD_TEXT check so the console layer still sees the
request while fbcon is suspended. I tried this in QEMU with vfb.
I blanked the VT, suspended fbcon via fb1/state and wrote 0 to
fb1/blank. The write failed with EINVAL and the VT counted itself
unblanked on both versions. On resume I traced a retry of fb_blank()
from fbcon_switch() with v7. There was no retry with v6.

Anush
