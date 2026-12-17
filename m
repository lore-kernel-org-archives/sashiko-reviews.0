Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518138;
	b=mCser6SABJu7VZeNe+pQJIfO1bGh4MmSHopoSZB1jo0twmaSLBqoHqJxZFb84KWZcS34
	 UKHQ8W4S9EqqsScpakkMpJyr+46Axppe0WOEyJipGdsHk7FN5qXkcF0iKt8/jStgDt4MT
	 VRPyCOq9bIvJO5IPnwqzzGgYU0VcnN23xCy0NJiBTOc9x6MvOIqyCxERLtQF3GgPVlC0a
	 yHMOxe2KAyj88vu+0aJx3ISmjb4D+YMVYKdF2AvjMuggO9fb3ytyKfzLNiEZnG4HN3Tnn
	 rVzyy1eQ3VnhlACEux9Q7ojNAlXwUE5mcx8GwhbzfE8Ft2MM4gOF+6hbUKcJUeEsZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518138;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3naCSE7BmLKphZWs9MRX74mLys33qD1bpYyBVtYmYdk=;
	b=IjbT7jQ3PKrV8A5e6oAdjN9cXSQqqqYTda6bM/79xux4T2WiBnpOF9OMLkcp9eWZ49I/
	 xBBpIK8RMKB0iWr60lulKNpqxdt/xnyubmL2Z/VLz/JLwR5G2znemZPjm85SfuqmyWa2f
	 UI/TawZyHJhmc+unYv9nzECoRjZjEUErnRcl1GAM46bdQx4e5JXFYt6fKPf729w6+ugqm
	 31weYiFmcmNUjrrcXvFBtzxmA3s6lzDTcGmQsW3UIGA5nKCxZRDUUxJZ4inKAd0ZSZXR/
	 rM1LrGuO1lK1L+KlwdSl/q+0brhS7EmyR58Vxw7cJ/gpwnBojV5MeCdoLHF18Kx1zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ZNcXrKwN;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A743F606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A743F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ZNcXrKwN
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id BBAB55FF88;
	Thu, 17 Dec 2026 15:35:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518136;
	bh=czcmEDgxiNbdgX7kmnphiFEFYwghHA2dCsaiyh75H3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZNcXrKwNcU1HCQ3sK5vKkok6ON7zq2CgJAIfnbb19aBHV0Y3SQVJE1oYZmKbLPBy0
	 EQEfWYK3Ew7hnfHe/K9rJUEx09gfW/kNqFOrsXyqWghg+ToR6R7hPijV7AAdgVSTu+
	 tO3/2Kl+l62WJX1bJrB3tPDnkr/A3lb0EP6rJlDDue6lXO354aCozyM2MRNBw/2DlF
	 L3/WN3pt8FAXuj966iP9r3g7+BRL0mN+AD59Y2CvtkGR0T4IT9Uxc5hQ3oesuxfPDm
	 JXFExdF3JCBWtX/u/4qXdur/l0B7IsZlLhBrudH5zPCoWRfPO3eGmSjDWryTCkivOe
	 EhOZkIObyc91w==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v11 12/15] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Thu, 17 Dec 2026 15:35:01 +0100
Message-ID: <20261217143506.80808-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-270981@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr> <sashiko-outbox-270981@kernel.org>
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

On 15/12/2026 16:37, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this return -ENODEV on disconnect instead of fabricating a zero
> channel ID?
>
> When PCAN_USB_STATE_CONNECTED is cleared during peak_usb_disconnect(),
> pcan_usb_wait_rsp() returns 0 without querying hardware.  Because 0x00 is
> a valid 8-bit channel ID, peak_usb_get_eeprom() returns a fabricated 0 to
> userspace with status 0 and overwrites dev->can_channel_id.
[...]
> Checking PCAN_USB_STATE_CONNECTED and
> returning -ENODEV in peak_usb_get_eeprom() and peak_usb_set_eeprom(), as
> peak_usb_ndo_open() does under rtnl_lock(), would cover both operations.

This is how the PCAN-USB command helpers have always behaved: once the
device is disconnected they return 0 without talking to it. This patch
only makes the value returned in that window deterministic (0 instead
of uninitialized stack bytes), which is what a stable fix needs.

Returning -ENODEV from the ethtool EEPROM operations in that case makes
sense, but it changes their behaviour and goes beyond this fix, so I'll
send it as a separate linux-can-next patch. Not changed in v12:

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Thanks,
Stéphane
