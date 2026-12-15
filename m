Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374446;
	b=WBIJMBjPs4okYt+/wBsWbopTs0h5F89miXy3DvutV2j+Txpud8T4ryQ/jwBDPouDsTK/
	 U1lVBJEFB5bV8LwvITiasAY4TkevGPYqOI8FCvow0eGm7VerBzRkZ9nxrnUhihjUb+Vv5
	 rBB2TRkGrNrrtQM9lMutlx0CLIv5UM3Q+Sty2Az5F5Bx/sB9B+GtOpSNrVqNgGtZV8PUa
	 xSq8DAvDyCxX0z1jlvBhZY5xjRtqJbTfjrL+sW3NDZDVqWwtK/hgSFrf02g22i3VN6Y/I
	 /gtcTvqn6LZ2HorlDbUcYotW2ZrK1KPQdTh3oauCrqAjBMQf0FOWQya0u+jEPp9n0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
	b=dX3zXxZ1eZ0JKJvvXNSVC41L4yUe0yhCRZ6WufJ+XltUCy5L0AtCjO8AJigLZKe1kCjE
	 Yn/r9qHK4M6UkJPMAukdbvwbraZsiivZxhyzUn/JYzb+xUG75hgA/Wv6bjkxp0yAvipmd
	 Adzfout9s/KwbreS3YM3wl2LbIxGIAwng9zQ0cTe3J7lJkSRtZMD+PcLej9eJoIhzdXqu
	 KRY+g96w7bSfPE0Ow0qx0v0fYiaVmPvTV28wMxn0tiLWxpC0alOXc4a09HMcudSG/mVxq
	 qwlFocgrW4he22UCYRv1AOSmUkGkZAkVx7IP4sKLIvJOFELPwiYg8nrEDKWmHT6qg3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdvbbb07;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D41606A329
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D41606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdvbbb07
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so11135215e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374445; x=1797979245; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
        b=mdvbbb07TL/R7hNEgH/ZOBBFYOEDYY+QJKgokHkUb4fiydon8nV83Zo25Q3B78814s
         Qoa6b+FQVk9kT0sJKDb+6t7tYKcnTYlJG+FirSIlEvVOE1Q1AWMtwXMOd9uXawgMohAa
         i3c3hDLmxRxaqC1FRZoAKYb/CA+1Pp39rtkF12zZNoyMc+zfikRZSOQ/pOsnqpAP/owt
         de5qO7cEGVfuUWW8QUO0fqS7sFSqk6LFae48HWwO0Cqva7dq1mzqRoHzpg7xKthzm8zG
         H7Kj3N3iVGq3BIyEqPWS9/lDJxthbibNbsTiTRLt2nuNcHybKEXLK/NFPu786znJB+V8
         ZWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374445; x=1797979245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
        b=YiR3JcxkeEleNAkXIMTmfvOuf5SvzIpKLWExi53ZD/hQ8GLdd+mcD6V9VlELfI388G
         uFP25Lmibb7Sit0sRB+FM05nsurDFJDZTa3FPenGwNR3+Xe8p1pylfLr+IvG8BbRmYCC
         dS7t5TPYUfv/LqMFyKmDG1r/dcdM9LaUqN9XW9KZEuzK60GT6+4BLPjIF66DGUTpChxH
         S/SutyE6NvCqkNih651VVsed8KAyiLQJ2zrtP2vJ5/pgTaUFlLJ176c8JqpEhtJtgwcV
         MSRJdvIAw86KRgsGQsRV+7w0R94lGn888MOLpPOoOi1g5Yi4Zcl++InB8fHo/0O/BZJ5
         QgCw==
X-Gm-Message-State: AB4q+uFFaG5XRo2qlqqqW/cASd+c62NfUn4d8GsCwLSIeDydQVodU1NG
	NnOYiuj4hfm/BGKFRSm5wKUXG1YQPX8v0urXG7oMSjSYB9iwQVMFJEaX9sNhbHnb
X-Gm-Gg: AZFdTZdlVoPGs4UaeKuu1LbTAYasdZwm3A8/VSW/8dnjL8bNhtGlRenulaT6M273Ewi
	h7w3oyGKukhRHud2p6EqaVXwkwcFZF43VmSl1ElrwiY75cMp8LnS3ZpwKuX4bkQSexRnBYvvOtu
	xx+8ExHC3vZ5Y8KCaImzqDixzsRdPtEZ3Le22knzHzegVVbDZXs9yT1Yp8NjufGIo+JCJ4xLlsg
	Ym7fRx1o+Qiv3J/VurmQUk5DtZ7PVfbH1fxlU2pEdN3nc5b5peOJmKGwbgSCahCvKcOvDH3TZr+
	KodzwIMEGoJKBnECAEDp9eRQJOgvc+ciwFIGOHAfc1uNGLHGzzo64uAQHLMBLyplTTWxBPkXD0G
	KtJZCejkOg4zgBk6xVTc2qjSfZHFsJtjaKkmINlOw9yVO6ZcuwjRq2EcX8uM6UVttWH8qzEmVwQ
	RY4K4Gw5hoz3QlChagyWZMc0AIQF2S2CTFs9KRoiDOMMCf4fwk1WcHLoC+wVEKmIt+fQl6vFct1
	d3+TWhI2jio/RLDZSXzDXOj/cnC1WAeKqclexTytoC4dD6lQGXLaV9TkrjkXKOx3QmduuR1Foi9
	9vypRK1t0h0I+NDeVr/zoF1K16F0TIvywwrYzN+1BWktHx+I
X-Received: by 2002:a05:600c:c174:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd936afd04mr7264425e9.5.1797374444739;
        Tue, 15 Dec 2026 14:40:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm88897575e9.14.2026.12.15.14.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:44 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 24/25] wifi: brcmax: add mac80211 support and debugfs
Date: Tue, 15 Dec 2026 23:40:43 +0100
Message-ID: <20261215224043.182821-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266748@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-25-wafgo01@gmail.com> <sashiko-outbox-266748@kernel.org>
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

- stop() disables NAPI and drops the pending TX statuses and frames, so
  nothing goes to mac80211 after unregister. set_tim() does not queue
  bcn_work after stop(), remove cancels it again after NAPI is off.
- The debugfs tx file reads SHM under bx->lock.
- The HE color is cleared in bx and in the PHY when the last AP stops.
- No radio tune for another 20 MHz part of the same 80 MHz block, so
  channels 40-48 work without the tune table.
- Each slice has its own copy of the legacy rates.
- VHT max A-MPDU exponent 7 and HE extension 2, like the vendor driver.
- HE nominal packet padding goes to bits 7:6.
- HE ER SU and VHT MU frames are dropped on RX.
- brcmax_chanspec() checks center_freq1 for 40 and 80 MHz.
- Link entry and TX header points: same fixes as in patch 23.
- The ucode file shows the ucode revision and verifies the code only
  when the MAC is off, no -EBUSY.
- The debugfs root is created in module init, before the driver is
  registered.

Not changed:

- 3 bit LE_KEY_STA: vendor behaviour, see patch 22.
- noise/rssi lock hold time, seq_printf() under tx->lock, u64 counters
  on 32 bit: debugfs only.
- he_color plain read: u8, no tearing.
- decrypted counters next to TX data: later, perf.
- HE Doppler and DCM+STBC decode details: only for monitor/radiotap.

Wadim
