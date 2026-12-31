Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744803;
	b=Iwq0bOgRwKHgoKwKmx5wNwyVDzzkNNIaWOhcjs0K5Yd5YvogjCVI5x3DUvyfe9WQt2OU
	 YZ94GKrO/KgnGESgoDfSYf9H3FFTiUUq2LKADzLoAzWCm3FxfilhUowU3dPgROt/0MPxV
	 /hi8CwBsSXPHWIEklP+CJ9O+kETioAAeP/ebLWqq1KoAWTCnHodCdo8X3q3K1Hz7+vsK/
	 5YYj+6yXUYUsIhHdLqFKF8FLad1hEun5anWpuMgIzXYSS6N5VI8IlkFwZwLXwGMIYCzWd
	 deiQoOV4zAIzC5PIClFbaISaOueNq+Un+9HiyHtpjZ+QL0esEd0Z8liRwWzmA4CwvMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744803;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=uMADACSJte7+GYHz/rtTlF9OSX1yGtZLeOLgWbjhP3Y=;
	b=g/SbvylsT8YHf/RH+C2zzgyNbDScFYJI1xBokRe+ZAlJaXAS74PPV9hAna83L3exfetz
	 vMMaOgN+g1Rv6gDP9n1kzZOAnecF9Ivbo4sL7/2cI+OvAKNymGpJoywkWuqTsJBerkPlH
	 TOBTXFkDqH8w43N5iJ8UFEOM/Whnz4biJByuvpVI5k5Ej2oJ714Juzy2z0b9KcdV2I1aB
	 qmuV0hIR48R6Hvh4b2SlhpkNpSWKpuw+9yFFAFgReF4aC3zhmFzpM6U+bQ3n+EMZv5/yA
	 RiwpTb8cHZDwwpYrgFFXKJmYsyhnSl+1v8RnmYXYwvLWiq71UwPRG3vtEfCPVMlgF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=EuFsi8t4;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318C2606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 19:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=EuFsi8t4
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 4F1AF60FC0;
	Thu, 31 Dec 2026 19:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798744801;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uMADACSJte7+GYHz/rtTlF9OSX1yGtZLeOLgWbjhP3Y=;
	b=EuFsi8t4MreYe7xd6CTKRuvgw4jlGWdeCMMlqD4S6kgFnsx4mUCYPVxGtu+9zZwUNMlkli
	ouhBwGbn73vvyc4sBoyqbY1dAkf0z67K7IqON3pFlh1Hw2hsaEwpcrRSx0xhPesdh8xxZQ
	61hVtQ+TUt+PoXyEDNXt0gxZ5m5Y5Po=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:20:01 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 6/6] drm/nouveau/dp: restart an active link when the
 sink reasserts HPD
In-Reply-To: <sashiko-outbox-292086@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-6-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292086@kernel.org>
Message-ID: <1fb998ad4ad3ac6873cc87c793b75106@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:59 +0000, sashiko-bot@kernel.org wrote:

> Can jiffies keep relink suppressed after an S3 suspend?

Fair. v3 uses ktime_get_boottime_ns(), so time spent suspended counts
as quiet and nothing wraps, and stops counting once the limit has been
reached.

> Can drm_atomic_helper_reset_crtc() be called on an inherited firmware 
> CRTC
> state with mode_blob NULL and mode zeroed?

Yes, thanks. nv50_display_read_hw_or_state() leaves the CRTC active
with no mode, and this patch reaches the restart on a plug or unplug
before the first modeset. With nouveau's default atomic driver that
trips the WARN in drm_atomic_crtc_check(), and with nouveau.atomic=0
it divides by zero in nv50_head_atomic_check_mode(). v3 doesn't
restart a CRTC that has no mode_blob.

> Should DRM_MODE_CONNECTOR_eDP be excluded from setting modeset here?

nouveau only switches an eDP panel's power along with AUX power, when
detecting it, so I don't expect a loop, but an extra restart after
resume is plausible, and I have no eDP panel to test with. v3 leaves
eDP out of the restart on plug and unplug; the IRQ_HPD link check
still covers it.

> Can stale pre-suspend PLUG/UNPLUG bits in nv_connector->hpd_pending
> trigger an extra link restart on resume?

Yes. v3 clears the connectors' pending events in nouveau_display_fini()
on system suspend. The resume reprobes every connector anyway, and v3
of the fixes series makes sure an IRQ_HPD can't cut that reprobe short.
