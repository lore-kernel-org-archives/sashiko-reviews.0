Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374443;
	b=q1KgVrHrNtYqnEeulb2v0RIV2jIHc9NqA2TRNuAlvQNoYJ+/J1ObTZuXgM2b7x/+0i1j
	 bJe+cAOHNHzwEAlqkW+aPu3vZvG4aDrD51bmbTVAdPTdlwyQDZfFFB80/f836AISl1qa8
	 dpjMDeGyJueLrp/xpx09DrbTGsdkDia0WuXmVkcSR/ZSSKD77Cn6fLUuRS5xblTrpuXe0
	 XvnsQPWzpU8NZJ07liMcZ1E2wcwJp1zJc+9P2Zf10OUi8eBCffj5yn/pnyAp4QImB06Sn
	 ElAITZLuwLLlh8jGAdjRGFZjSWsiXg0flMLqhU0kP+UPnZoeB3feaz1lc2E6463NkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
	b=N05GXGR3rG2iX/cQt/AS5iIz/3v5gXxhUeKExHeUEwR0sDJQtPkdHnobPH0ORA5Ph0a1
	 OVfsjymtZ1Eab/Vn3gxlCdB+UrqE6TvssUBKAPAn0A3z6qbZwUaFxp5GA2K4hVFFmuqiJ
	 efQun0gi/UIQZ/WLfj3pyfAC99YKsHeAu7NVKwMBnYxE54Px+meDx5RlBFPapr2auniIh
	 Ksam9XZogzc+3VJvu9vDjScXmZBpbAtzESTvGLu9IVIEwhJ2tVoyAD+misgEAXEhMBrDM
	 GRHas/xGpY8gq82uSFZXSL8tJUlcVw1g/mLsP9yUZBS4H/DB00xI/t/1/p7u4thx5fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6wwi00e;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B38606A331
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B38606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6wwi00e
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so9065975e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374441; x=1797979241; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
        b=T6wwi00e/1+RcFD8vTbpLIR/bcLvHY7jrA908jgo/G0DlLzbVCJf2v8FlGASFMZs4S
         JFMcF5KONi+a7nO9cOSxRGkqg9prQjMllNHVpigMpAjYUaF7kPcDUJHpgA+1mzOmxWf5
         I6G0Vf45TCiCAHtan+KVDimtfklmsLQmmgBlTgQO9EB3U7w8/qikrp4gejS0qH5LrFwF
         9I5TpX9Mt6/f26zrZWS7qsGevAAbdsDTBvbt7PBpdN9FSfFqK2DiQS/AK3Aul7QPDqbD
         Iqe4wk/YUCZZKnp2yTnF5DwVpdMKfwhCTTPLszOQkk8NOMnUhhn4BbTyKL1y2DgEHVbj
         rKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374441; x=1797979241;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
        b=VkoK73dUfQ3gjA81Um+CY6jlYDvmFCTjg4V9jwuKnWU7aCs4jIQtCWbq9rcb6RTXEu
         b4zKO9OOPrV/81HlVMDfnAMTZVDTLCJLrGIfFRS/V33RZ2e9YSeCi1OCZJnQ4EaCf4MR
         D3dRNA3Igvs5nZphy2WP65s/Dgzw527WK7cOhcENdqJdnZHXGOO7dHqv2XAl7GQFyRDd
         Iac8LENO+ru3dg/VpaZaJ3uhwanHY8bCrxdChxaT3A6owOZ7Nt+F/+OpfWz6QfUgS4kc
         uHsNCmNy1peAJUyi5WC8/+yTkVW+5i6V9yIYGfNOxqyniWA312HdGm51Z3EcqtE1JToF
         2Hrg==
X-Gm-Message-State: AB4q+uF6GJrcwyCko4OFnaeaOsNmKuUuChuGBVcMeU66kMtI3+35W7Fm
	NGfO4dDcUoeVe0QHUn2gbRPiFMV6/PkdpxwwcwgrbQr9CIDks+RXoBylCYNpRFg1
X-Gm-Gg: AZFdTZdOrLOJDfN77+CG0UeykU3Mzty8iKeWc/Ccw0ULdY3MiAaDDqaXkQDtK0CXte7
	b0DcdM4J5k+4J5v1vdrILCDt6PW1fL90JkaQ0YTsDSSBZ3mH6lLQ40CDGYYmMVud+QE8pp2InrJ
	W45m5mReMzjW/i8NENzrdxQanHyeAvcKFRu13f/vu6/2oVgkvWo/a2BXmuB+6O/tpxniAl5lv5Q
	55sybTnKdEqo7T9A7GiOVeDqV4CyWcmkGuuFbojE+bbgfPqTzl2rCWZDE+sMzoirfeGp7LGozqF
	wuEVHV3FotohDjZvGoLos7OnFR7Bmagg4vKy9mlxo0Nin6QPHdipy2+X0G+hbMc4TfqrFVyBqSW
	tbwaMny8rUVXtIuq9uK9SHbLksmS2qtqZG7pXet5K1ixq0wfudvE6NTPxOLnHDcfO75gRFxoZFd
	00hZ7uW14OXafYWj64KpHsRTVgY3a9WB7skmELouncZE51ZPQIHhDy3zgwugv+cihQmwx6NLIvL
	1tTa+ZShvlbQI+u6g5ixFV6I3EirS9ru0IpQgOp1stmfGU/kAEedjR9Zu+lMEobKcDL9tWTT0gX
	UyxOAjZ44VKqvFay96hZMlCpOcraH2XfAUVhyjXK49HDHYfu
X-Received: by 2002:a05:600d:b:b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd936cc60emr5768405e9.24.1797374441553;
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm12244825e9.1.2026.12.15.14.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 23/25] wifi: brcmax: add TX path and rate entries
Date: Tue, 15 Dec 2026 23:40:40 +0100
Message-ID: <20261215224040.182788-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266749@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-24-wafgo01@gmail.com> <sashiko-outbox-266749@kernel.org>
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

- TX status: the poll runs again while statuses may be left. A status
  for a later frame gives back the frames before it as not acked, so a
  lost status does not wedge the fifo. Queue stop and wake are under
  tx->lock, and only queues stopped by the driver are woken.
- Control frames from 10 bytes on are accepted (BAR).
- The TX header is pulled before ieee80211_free_txskb() when the ring
  is full or the DMA mapping fails.
- Rate entries: a BME error is handled (fixed entry for this frame,
  write again with the next one), no empty entry is written, the
  compare uses the requested rates. The change counter is per index in
  bx->tx. Entries are written again after a channel or HE color change.
- BME: no new copy while BME_GO is set; on teardown the channel is
  stopped before the buffer is freed.
- No TXH_FIXRATE for frames with station rates, like the vendor driver.
- Fixed rate status has the rate flags cleared; a suppressed frame or
  A-MPDU is reported with no attempt.
- The A-MPDU epoch key uses the full rate index.
- brcmax_sta_link(): after a failed MAC request the AMT entry is
  cleared and an empty link entry is written; brcmax_sta_link_upd()
  writes nothing then.
- brcmax_tx_alloc() frees the BME buffer when ioremap() fails.
- GID 63 is only used in AP mode (since station mode was added).
- NO_ACK frames get IEEE80211_TX_STAT_NOACK_TRANSMITTED.
- Frames longer than the AQM length field are dropped.
- If the DMA mapping fails, the next frame starts a new aggregate
  (last_ampdu = false), so the epoch state stays right.

Not changed:

- Link 63 key without MAC request: the vendor driver does the same
  (suspend, write, SHMX flag, enable; no MAC request for 63).
- Plain access to bx->chanspec and bs->he: the channel change runs
  with the MAC suspended, worst case is one frame with the old value.
- txdrop without lock: debug counter only.
- BME copy under tx->lock and the unmaps under the lock: later, perf.

Wadim
