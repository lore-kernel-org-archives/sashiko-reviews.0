Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479484;
	b=lNvR+59kwfW8H5U4ZX9QsZmF9gDNSDzbrCYU5FV7CR9ajpRva6ve1V5R/yxlaGA96Hsg
	 XgfHCgsw6Z1mJEnXbx3fkDIuLmigkzydbI8HNeS6+ayZwa1OXt9EsKs/bmgPhw1GMy0dc
	 LQWSg/sucwRx83xyVf+iJyDNrnPCVuymRHyUj/8z60SSiwNYTk8qBFfElG6+5TCxbqaG8
	 SwWU+qIpwSO1LEI0+qlRF1TbgxY1zi5EUXVhKByZ5/DbDlHAOzG1Z76XLhjWLlxmKv/1Z
	 khUfkhPD7X9/68LTMx0TfonFXavTLE7fx57VYGzk8jjZBLp7OnrWiCutjEGZCh1SD5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VgQmJoMi2mKqlK11YHhxseLSPS0CLqo90uUJxgGx6tA=;
	b=BUzq2PNeLGRcg7o0fhocQLFBvW0BScYjumXtH5W75cFEbKiy7yU4KiPHkBTwTy7GjAJy
	 0J5dHzOmHWemconlu4G9kx1I250LumhNzAZXrQqS2SKt1E8nRe0dhBWrd8x45LReRXsrL
	 bH3YJEetC/SSEfVNzYERZyX+ofZD4P+BdMF9X91zGx410zipJafK9er3GAGtgC3N+31Ya
	 WQnl/4iGdUrCEmOmtizC8viLIdTXmMMNHKn+EZW8Cc9KYUf3STVHb9ZzqTow7WD1cI0yz
	 HC3Dh+UyAIzHBXdlsU6nUC0pN+8a0UFhcklJ4BFT6nxXJMiVvRWabvN+Y8v2YSLWZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qdR/Xnhl";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C686606A330
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 14:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C686606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdR/Xnhl
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b00804c30aso12181671fa.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 06:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796479482; x=1797084282; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VgQmJoMi2mKqlK11YHhxseLSPS0CLqo90uUJxgGx6tA=;
        b=qdR/XnhliaKcr8YriJa7O/1CXl8aWgGy0YsxBVtKPfEnlWtZ5izTykp2uOTHzCO6xg
         QtISNMVMlkSw6mNijXVbhnD2Nm0f++l1KDFtrY1HhdzUgYey5S/+k1BWPCBCULzO3Zhw
         TqVi4gu6in7pKJ39V3mFg9AXEuFIqODDyWHMowcpDM75PL9lh3DUaBhKt0xsxKlNAL4F
         ILK4BcuhI3ZwnY3S2pU2AM2r8JOAfZxkfsVXeDFSc1/YTvV8fhwkKQAsxxhJ4wKPbuTP
         d4bm2XjmdGbMrk3XLPI2XFkxbyIA1BBrCYDCS6g+tk2rWmdRab6ifV0gXJkiS7wtXfe2
         Rlrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479482; x=1797084282;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VgQmJoMi2mKqlK11YHhxseLSPS0CLqo90uUJxgGx6tA=;
        b=1ZauErI0ku4UfzC/0RifhfouiO+F8lG0ah8dt/sdPheESCn+5c9XagblTKMcQDasug
         QSI2uf9l9rrp13tgaCGxhjnm+ciPggofjvir7/U8rNryFHAxl3kiU7sceOP9JsLUC/kR
         oK9BE+elKHt9l3hF5LUPWlgSSK1miMY68kYJ7Xu6aIg77ESGMZK8VFq2Hl1IyKVrQuox
         aSd5uUB0MsYWUF0byjFGzAI4w9mdVsG/BgmKqJYq813sKC4H/bwDuGR36JwglUMFBlR4
         TfBlivWrX7DbQ9eMiuDb00MA9HHlPC0uNxjUa0g96UQxkzS1zNZhOIJF7NmPtVcOWP2y
         lJcw==
X-Gm-Message-State: AB4q+uFEgKyq0LgPfrDzfrRyz2s+xl21NjMVw7j8Ve4Sa5ihPDFohgXv
	afxFZ9qEqS1+atfolO3/HlTqg2UunO5pKj7lm1L4k8GY+TJf3ZbgUjxpr6f4KUV+gjmyPQ==
X-Gm-Gg: AZFdTZdgpeDtYtNwfcRIRDpAHueoyff1UiOYXuysNXVElUAEgKHNDsnxVeaYnSz6IoW
	8+LO6RfEW6TQInq7QpyiGHVr6VD+Jgf7UbhZBqfwlDWs4q7OPmx5jNvCFHC+R/w/DTME8hUVpzW
	+wRv2gVwypz2ymUCqzqy+S978jQf6qgUplGSrUaXwEyhoW9GHV6PYiUEwcyBSqzboELqmhLGLaV
	OW1tYAnjoc88gBeRXe+wMI8/zsUMqqBziaLig1BF+UPYJZ/Vn3a8dyxddAx0mQbcmfYDeuXErn2
	PET9wesylsi7fNuoAODdjwLrClhc7WGXgzS0DRmp0gY/MTu59JsClPEcShsC8yzsKoUpTHVUowd
	8tFObhhf25+lJyLUJt7320R990YczOD+oHG2oBnjp/p8YYgw5CWX9Z+Z92g0XbPWk8DBPGyibe3
	dZlvvys8vkcgIYT8DjPSiMVRKrFl5Mu0HPY7bG7UZfkMf5i4bLtmcr7uGKYa1ch0ME80nHyRbWy
	a4FXO7vW88AzsGupB1Wrfjtzlj4YHNUkCZ5roYo44e5tQgiI0gTOznd0pDpEOeBpk6fSiuUPtMp
	/OWIaTwjkicinEDrZWrVSFgDHHfKH6S6rhJ65afy0oSqjLQwmCCjPRc=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:4ede:6fcb with SMTP id 2adb3069b0e04-5c38616b8damr1155141e87.8.1796479481584;
        Sat, 05 Dec 2026 06:04:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384abe58csm1460087e87.84.2026.12.05.06.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:04:41 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject:
 Re: [PATCH net-next v8 2/3] net: cortina: Add CS7542 CPU network datapath
Date: Sat, 05 Dec 2026 13:53:41 -0000
Message-ID: <179647882170.6.6820387330319858360@gmail.com>
In-Reply-To: <sashiko-outbox-251080@kernel.org>
References: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
 <20261204-b4-cs7542-ethernet-v8-2-4b625ce9fe82@gmail.com>
 <sashiko-outbox-251080@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thanks for the review. v9 disables netpoll for the shared TX ring,
takes a reference on each port's DT node until after phylink teardown,
uses GFP_KERNEL for the probe-time RX pool, and uses DEV_STATS_INC()
for the error and drop counters.

The linear and scatter-gather TX paths share the descriptor helper and
write the DMA words in little-endian order. The head is published once,
after the complete frame has been mapped. Updates to head, tail and
fault use WRITE_ONCE() to pair with the lockless reads. The shared lock
still protects mapping and completion against per-port TX and teardown.

RX now uses the refreshed XRAM write pointer. The IRQ handler still
acknowledges the latch, so a stale latch can cause an extra empty poll.
The current RX lock and jumbo skb allocation are retained. The receive
path copies from a persistent DMA pool, and transferring those pages
to the stack would also require changing how the pool is replenished.

The DRR bypass command addresses the port shaper, so v9 issues it once
per port, outside the queue loop. The per-queue DRR enable commands and
the existing LT/ST programming are retained.

I'll post the full v9 series separately.

Thanks,
Fil
