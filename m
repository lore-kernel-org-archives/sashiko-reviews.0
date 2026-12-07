Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654763;
	b=l0YjX07PiDvdM+V4SEYvxATIk5D0QwIJ3gIQMMUd87ASKFKyJ0k4y3JjyLzpuUDSEJcJ
	 Cnj1od3XKwuRS2JJZ/XdJIMR/vJFDXGore61gYFWJm2SuqfOQhlUxEpu/iFpmuLetDVPw
	 NX4W3iNzg7Q6GJp1gZEkronF4SEB2Zq1NYh7qNnfZ0TvVpRdt4gN0C8y6tK+erfzJJNAM
	 OiHVNXyMsWFvhLD/0lODzT05r806vPp0po9HqWi4YOL6OQpqi/YONkzcIVIjSE3DF5r8m
	 jJ7y4RKf40sy/mfpphOi42qY+Kyu4q3/IPMzlBYaZ3ZzsU0VmJVGBmYYwSX1x8b38jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654763;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B3YR1LMN/Lgb66pI/zR3KtpI9TfmY7czjcNIMvQ+EOM=;
	b=p01ixSDHL97JzgiwCUVQVWCi9fpktilcejK5UzVqAhuRcUAq64mNX2b+SZqUtFCUIPfX
	 FA2VLx1OVwKHmGLjN3FcuTncja/V7TEG45CC4YAQQ0HxUeHYWKE0mH/ymYnEeciQK32fh
	 U/YRbR7V5jKIVoe6NQawYmGb+bwOGFvS28qNpwwTvscoBRoiAC8jmDRhfQnQc3XqcQm+n
	 7G+GIAo9hQH2DxDS1/ImleC9bE23JZV+0eymz2nC+8afDwSq2PHV5SaJjxRnBCIpv2SOl
	 ct4f3JjnzOqWSydkGYRDjqZ2m9iMFJB6pnD4nPVjBMmK9/0MmjgK64P5JlLMRlNPn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=BNtGufvl;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2081606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2081606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=BNtGufvl
Received: from stf-desktop.peak-system.com (unknown [82.96.140.143])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 78629780502;
	Mon,  7 Dec 2026 15:45:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796654761;
	bh=B3YR1LMN/Lgb66pI/zR3KtpI9TfmY7czjcNIMvQ+EOM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BNtGufvl4iBM0R+d+QMbdxnbjsN2Oid8bU3OJyvS4inrSZKzsDDGPZQyJ2vr9dKB/
	 IOUuSI+4DMqhtkzYGnpr4VYak00IwwBES5vvzcozlowi/x+VIwZDVNtgi77ZOH15jW
	 Lbi+HEJ3snD+zvXcknD7sc//vmPLfLyySlIQGmQvbo7XGDBQXtUTlwSUtfdCbH/LXr
	 Wu+vHQHEGxCo5LQBCJwrVl9Ou+zgsTk1wFTzhlL93t3Tv+jT3K0tRDk8XDxuF3Xb9I
	 eukNDli5Lau3/fTZgF1Hi5FVmF5/kySDawP4muVMwAmp1NtMA/25ldzdrC8StVR/5K
	 5CtNhrBB3eM+w==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only once all channels are set up
Date: Mon,  7 Dec 2026 15:45:23 +0100
Message-ID: <20261207144535.1551729-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-252922@kernel.org>
References: <20261206173931.2992820-1-mkl@pengutronix.de> <20261206173931.2992820-18-mkl@pengutronix.de> <sashiko-outbox-252922@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 06/12/2026 22:55, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Can RX URB handlers for an already-registered channel race with
> register_candev() on a sibling channel?
[...]
> Checking PCAN_USB_STATE_REGISTERED (or PCAN_USB_STATE_STARTED) on the
> target channel in the decoders would avoid touching an unregistered sibling.

Yes. This is a variant of the issue reported on 15/23 of the previous
pull request [1]: the PCAN-USB Pro and FD decoders handle the records of
a channel that is not started. There it was a channel already closed (a
bus-off record re-arming restart_work after close_candev()), here it is
a sibling that is set up but not registered yet. This patch does open
that window: it now runs dev_init() for all the channels before
registering any netdev, while before it the slot was published after
register_candev() (but then with a registered netdev whose usb_if wasn't
set up yet, which this patch fixes).

It needs a device that sends records for a channel nobody has opened.
Besides a misbehaving device, a channel left bus-on by a previous user of
the adapter does that: I see it on hardware with the records of a
channel left active by another driver unbound while the channel was
open.

As announced in [1], I'll send a separate fix that makes the decoders
ignore the records of a channel whose PCAN_USB_STATE_STARTED bit is
clear. That bit is only set by the channel's own ndo_open(), so after
its register_candev() has returned, and it is cleared first in
ndo_stop(): this covers both cases. It will carry a Fixes: tag on this
commit.

[1] https://lore.kernel.org/r/20261204092058.21192-2-stephane.grosjean@free.fr

Thanks!

Stéphane
