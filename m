Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=nY7W084hHVBWr3MttApQ2M1p/9ti3WBgjxhLYaJjyyeyNdVZcDUH3q1zEqf/Bpc65Unt
	 hQbBKlmiwzSmVJn/71Dh72S/cLzRK/QrBsTuowoa8gDtVUoVMiYIZPIzTplsFMMROw8wS
	 basXnaYVblps7OMUwQ6ngCxR5nnQ0xkv/34zNX3jRz9Pq8hUAVLWTxMd7rqMj8YWrHSTR
	 uSamj71rxSsEvA5D2fmZLpezJYZkbAZdNTP5ETr72epdo9mFHfBE26tb8VYmdxXTb+GHF
	 yWYgR6QH0cngI7or+JWFpedji1n5rgt1tPgXmdmr9hHd8he2ZUF20HK2qD+23WxZUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
	b=W6XX2g/XRIQG79LQr2laefI3Ld9wHn5UqHTkX2jItSbp1JPVPcZ7xkv93TgNr0kvb+ks
	 dwjtNkKiF0ilc83Y2HxVUtbrjtD6FC5lDs87MZmSOt99kgWUnqoO2qbBE5ahBArd+sS1T
	 EBzBwEh3wDGFB4Lpg874ZlPr6fWyTeQHx/livckvBkndlg5Nl2y/+PQ/O6UX8qQ3RXBEn
	 ZIhEab/GVkbuxoJYJ1/Ws1dTFMIdk+HmeZcIWeDf68uxPPcM8IXqmQ07qe+TaoJOcMfzK
	 CCCdKH4dP2MmCdthNfQaRBt5RZhzzZQU2VBWsdPF10UKwkjwRuIaGXPvlEd3IyfgM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4v9Ld7K;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B56606A32E
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B56606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4v9Ld7K
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2096625e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374438; x=1797979238; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
        b=i4v9Ld7KyJmA4TYjdM88DoBhlnXcQYzTkLmjlI/nf5qbUrrYhcc31SfZ02DK7tsDxd
         ZMxiP6xzsHHM2j85fI7kR8gm1PjzmYbwsQoJSwHpr6p7SxiAklCqecibo5lm3RqiRVRg
         E6In+Zsx9c+KHUe+Mym3TSbcpKY/t34epfFRcUvK8IWYDRhm6QiebPwa5nSp3zAivt8/
         22/nJi1VQP3xzEldnN6w/ETT0mJfp+hKip0R8XcjhHT+5U4yIHzx6QD4FvbhU8VNBXlL
         GatyArRiUePJKaEiAWPdWsWQ12/SjoNkIqbOPnUVRucvzLiOUJO8r2USum93Q5MIq66J
         b4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
        b=x8+jOafhsXSKF5bht4IJqZx8oGmEDk9F8EVWno32T/APE2iPdox1g6BrfZMIa8uWER
         NxsBS/7/Rbz1fZC6DGSna3eypz3IPqsb/QWqUKHSXv/XYic8qZb16oNQrf+M46Fh3PaN
         JggHG0BxzwK3bmE+6Gu7bN03FU6jRbxYfkDOcoNsH3gbfGC5SL+F9UHAZuNhQwUVIbYO
         odxrntJHkqnEy44Rf9P/uBfBa8xCC4f1as08mR0KWR/PzmEmvSQs/gofTgpFrcM20tw8
         x3n8LgBRPYr2QnLk0msdpvQCooJF6aQDafsqCx3w0DEYbXCholTHFF1UJyY/oN6gWQQb
         3+fg==
X-Gm-Message-State: AB4q+uFygR85n/Vr2buTZUpX5ln06YFJw7ke1+Nek1HSC/pq1TwXvp4x
	VxVXZLtBxVrxrBaoSLUsCWbdzDxouOS7JxO3kg7tF434HvLo2gM9qgNsgJyYBjVe
X-Gm-Gg: AZFdTZfjmsUVAZpjTJxXIhslpv6vdr9HhGg5qFPm2tDI1ZuarJQwTqPK+8a/XrTrDZc
	iTdDDvXWAqdXH+iqbjGZlvb7qN8Cl4YwsDH3ynkeFmFhsCIhv3qGHyP7ow4IGZmmM9JM2CaBV0N
	D3pAZAQiSn7Sw2xqARcQ0pO+SFpnKv95rxezlen5MihcQUuO5GSAZDtmqbS4nxHeSE7KlwUiT7H
	0VbpzdmlX3HvjilsbPuu1yGfNJyhawhOqW3paNCxXVD/ykQIWTye9Gq5+hnlBNuGqbu+YtXJUCj
	1RG6K7+lRBFAZHRgM9lnlDLnR7l37nFul2YKwuW8KbVGGbnN5gV93CKRfTNkzHuuGvJs+mGyDx3
	M1COGtZG7Jh0HAeQ79VBeyB5seCdOtFgM7n/8GmKp8I5Zy3U9fUlXYT86PRSsbHuYCJfR2a6lcD
	Jr5yAUYE5b4CWYxT59puz+xppQMhDUqytRIu7fToRXYGc47aw/OGiheXqwKHviZ0qNvWWGPovOw
	oV65E1gtxzlwn8B4aZDIiPu0HPGtSo2WmMK9HgU6v9O5by0WatcPbSksOdFR/ojb4FbmZsTblll
	YZ6qfrBFkV5/+lIh6oI6QFT/UFlkPiqgPbe94wOHS8TpX7/ZFQIaUrZQV+Or93BYrQw1ArhoqQ=
	=
X-Received: by 2002:a05:600c:4e8a:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd92e49a1fmr13166715e9.31.1797374438335;
        Tue, 15 Dec 2026 14:40:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273030695e9.4.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 22/25] wifi: brcmax: add MAC control, beacons and keys
Date: Tue, 15 Dec 2026 23:40:34 +0100
Message-ID: <20261215224034.182571-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266751@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-23-wafgo01@gmail.com> <sashiko-outbox-266751@kernel.org>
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

Thanks, fixed in v2:

- The beacon comes from ieee80211_beacon_get_template().
- MBSS: brcmax_bcn_stop() clears the SSID length and BCMC FID of its
  BSS, the first start clears all slots.
- brcmax_bcn_start(): a failed beacon write does not arm the TSF timers
  and does not set bcn_on, and if the MAC enable fails the BSS is
  stopped again.
- brcmax_set_key(): if the link update for a new pairwise key fails,
  the key table entry and the SKL slot are cleared again.
- After a MAC suspend timeout EN_MAC is set again, so the shadow
  matches and the next caller tries the suspend again.
- MCTL_TBTTHOLD around the TSF writes in brcmax_bcn_stop().
- (u32)attr << 16 in brcmax_amt_write().
- IOCTL is read back after the write in brcmax_cflags().

Not changed:

- 3 bit LE_KEY_STA: the vendor driver writes the same 3 bit field
  (((hw_idx - 4) << 13) & 0xe000). The full index is in SKL_HWIDX.
- DTIM work behind bx->lock: design point for later (own lock for the
  SHM access, or the BCMC FID write in the IRQ like the vendor driver).
- Plain read of bx->intmask: as in patch 19.

Wadim
