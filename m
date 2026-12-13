Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198432;
	b=dLOKeuNg+fUMydz+uz41CeaZrVVnh8hc3nzHtrXrYRo4LvLtHRvowdGYnKFlXGjnU3px
	 QM2kJ3fxG5PxtNA430FDSDEqxGWHNElLqBex+vjtQ4FickFiwtz9Di+osngM3e3gD/wSf
	 MAnu4hSVPO9FZTi9HxgW8qdRKZRVMp8l+u3K98b7gTqCwf5/gIoe9+daI/DspAZLaRuKx
	 b2peUlJ30c++An484emp4kG4k1y56qKPVvBOOji8TdVP5fAthj7YFBi4smbx3yECi6dEG
	 Vb5DSk/Uh+tMC8hgym+pvpcGz4kOkRpjmSp4RqyFjr15bFlKwEedOjO9JwXkt2fmrFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198432;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4orgav1hA+u80x8oOLzcwKVCjj9rm7KK39rOUDZqung=;
	b=hIoeo7BJRedsy/QUgO+lxoj8ZmBb+czyJme9OwLE01grACwFFZ+3ueKfT7CRzvWuirMZ
	 HEmccXEtelLLzWSEaQcGr01rtNjXxUwdO2g0v3IWViutmvMhqXbEYUNgyyFIU2P5njcW2
	 MCxm87cXXxLScIU0W+YExGSeVdNCkaxm9qe44roz0P/j6fZkw0xwgHc7aMjTH3b72Z7X5
	 L5TPQJ1TNNN1RhxuPJbLZp2TQo1TYHeTYgG5iPsV4ZVmepI9+DZ2/uIHMeV3XGxf26mBN
	 vr3GJv9PtwcKmUBfENi8aduGVcKznJjk9B1gRDDQTtxZI1JMDjuvb5HIXBy2h/8QSIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b="LPpX/p88";
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88259606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 21:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88259606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=LPpX/p88
ARC-Seal: i=1; a=rsa-sha256; t=1797198421; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=I42gsFfBqz/gBCZvMpujfABwKD7uzeGHv+AutHzZTP2Ukm+gtlkVJoYXo7OOcKpYZ4bX9qzwBR+gXY5HSIs/aQt5eGP+HwcQkJufDnPUMBs2ROLrWoOR+DT6ge4l0xFO3z6T3ax7gYikD/ANljRMWqB+GiGD3tQ1FUCmLZWP3wI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797198421; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4orgav1hA+u80x8oOLzcwKVCjj9rm7KK39rOUDZqung=; 
	b=dl8vRRAV+anHgXzFAsy54Q1gw8UMLvKQOtA8vlfGdxHLNhMffc+lMdgAt/oXkdAfOgUqoriAqpFpwmWkstrsiawVHIHwcTxKivGNC2EtheRX2pdTlGKQ5PCu1hXQE5cgXPMtht2gZaSjFkREeats2GW7Cus9Os6TnajyEcUG3KY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=LPpX/p88dToUENMp2+x2yBES+5FO9eeDNeJ1EqTFCrIStFK6ARxphkL8rcrper/1oWUg3oXSL8GSVDh8Hadb8EdL9WHQGw9EX1tBX2aQu7kaSsa3TmNk3Xx79ihx/HNvdeX+ggg9mP8CHYCcFjsawVXxrSKBFVI+spKT3bhnric=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=4orgav1hA+u80x8oOLzcwKVCjj9rm7KK39rOUDZqung=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179719841744373.66706331203636;
	Sun, 13 Dec 2026 22:46:57 +0100 (CET)
Date: Sun, 13 Dec 2026 21:46:56 +0000
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH] serial: meson: Restore the port after hibernation
Message-ID: <20261213-re-sashiko-meson-uart-pm-v1@iav.lv>
In-Reply-To: <sashiko-outbox-267213@kernel.org>
References: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv> <sashiko-outbox-267213@kernel.org>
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

1 (startup() before the line settings): the serial core uses the same
order on every open, uart_port_startup() calls startup() and then
uart_change_line_settings(), and startup() set TX_INT_EN before this
patch. Not changed here.

2 (clocks): pclk, xtal and baud stay enabled, as before. The kernel that
loads the image enables them when it probes the UART. Gating them in
suspend is a separate change.

3 (TX after a restore with no_console_suspend): right, the core skips
start_tx() there; queued bytes go out with the next write. Not changed
here.

4 (start_rx() on a closed console): right. v2 will touch AML_UART_MISC
and RX_INT_EN only for an initialized port, and reset the RX FIFO and
clear the error bits before enabling the interrupt.

5 (TX_EN): only startup() and the console setup write it, and nothing
clears it; it read 1 after every restore here. Not changed.
