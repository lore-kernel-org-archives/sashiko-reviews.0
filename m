Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374398;
	b=wzqxB67kNQntBx4MDhhW5SiYdMQHNueVQy/s75jQ5ga5ZwL7N88Stj63fqtB+sZ6PM+K
	 3eoUef1C4wthni4jmZKcgiFG2JaKVd3Mhww/hDaoSNkf/ouhmLl8nT0J/fx7vlHmWZxSi
	 XAihResE4axLzsCilqCO86bkrjJSuq+NBcqCPNz3PECKFcvPAEfwdwL4G37djqple6CUY
	 CrnQHzAFGBQVaclYGXRjVkNWNTPjE98NojtXYfgIf3e151NTBBfFlLf/98+S2GSL+3WBT
	 zzRAjBDvcNw0zF1zW5ZP7Fm8l5nbZx9Rr8mBK0isVlEB4s/a8QBb8gGGhYZC2nJbS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=euxGvtSDh6PIPTQ3XXn9qWOVHPNfIhPcVmc2dqOOl8w=;
	b=ydRisatglRE+fZdM8poo+OujIXryNgUkdVZiqN13dlZuoHFesOPRDvom+U8JOjL4HGZA
	 VuYOLReC8GOCQwU2z4jJ2s1s++RskT5mjujMlup5BQhLtXWcDRK/F3Ok67YHxDeATJmYA
	 6yOcE01USNm6hs9M+xYet+zYdZkLUK5Ktur57muIqz/MImjgSztHrH1hh0oY5y7pNhRxT
	 Iku50uFN1Xh+gyaZSgnP0HtBE7ZfJTBnscJkil2/oT/rKAWauFqMSuy5dwwPzAsz9wvVl
	 ra5v33TbQribC4IsI76t8S6qIKt0VAak8WbpHyCEk0j+1i3KRsxsESf2RTj1nPs5H4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyf5QOLS;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEA2606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyf5QOLS
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so9436865e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374396; x=1797979196; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=euxGvtSDh6PIPTQ3XXn9qWOVHPNfIhPcVmc2dqOOl8w=;
        b=uyf5QOLSOMUrmbV2rhD8pFp65jDp33nd2/dV5Ic6jl7r9juD4+2lwSTombA0GkWmXg
         QynT2ams7sgksolMsgcWfomruC+PsCYtlFFpjlhQHqKkO6nuk1DLUWEmT2RxQAJPeQVt
         UPvb6IK8O83YM+P3AVc21R5F6FLgk5M1wy3woGFFRpje9o9m8t3g5Ir1BSpoawIUVMr5
         /k1QtQvJs9JrKXI2xNyvIoZzph2mUuxZncWiC8B00UKyVr1PT6Sbw8Cj0ySk9kNmx87B
         o9DysowxhEpBKz559ETiFjVsh6pwk1X05aYMpmXil1hqTWdnjXcfCgk/9ShG0jcUqJg0
         5b5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374396; x=1797979196;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=euxGvtSDh6PIPTQ3XXn9qWOVHPNfIhPcVmc2dqOOl8w=;
        b=RPYOP+iM++/K8SHe4sO5QXWIUaL01zoJS9dwrNSBGhGRnpiAU9ugCGHxpUzWR4YR5L
         yjbtoxHCeXB28DjgSOLCLudpYA983Fp7CLv9gvbTWs8voIIZNrgw54uX8KpPwKz0KFQp
         RI7F1kfsxvqp5CEk/uo1i3nVHBM3PLx5rSNWEx79tbEhHi4k1WjuW81PWrJYU8oenfOr
         txbBhuF+ELqX8FWd6oKlY34gM4fMhUkx0kVJ833Tb/J1qnXjqWsFDVtuvUYWyZJZEuzM
         TJR2pVREbf23LICY7vyLPGnZoExWw+P0EVtbd9aZh6y6bJQGCaL/9DKrh2v2TJPXI+0+
         1GLA==
X-Gm-Message-State: AB4q+uFkLu3ZzD5M7E83rXLVcOCwSeOt2FEto9MshNL8w3fr6ee8Z3VC
	MvJD2uhfph4OzqNr3f5H8c6DMXgFt16f/Rl2TL+QnBvwgIWJRp6p14viUrWfVTmn
X-Gm-Gg: AZFdTZeclRjqqDK1/7v+1msE2A/Qot/6pFdH2W3dVu2Dqae2pglTB2ndjWYbjSkMwC5
	3oUzBcicjIajsyYReIKRisAbZIF91v1XLdt1VvUTANLsmh8uZOLLtcB1TSz2OFNI4r1csbAfIuO
	L67KRzVuabod9x4zAUTLGjd3+hoIU6hNrbGm9VQjH/CT0aPGa4cyWq+S+XSADqh//4jgCbOMJYg
	64PPHEIbY2rkxRtTcexCJRF+DSsn4a/WYN+vQBDk26P2tMweP9lUhPsMCAatCTBNxUlWmERrKh4
	9si+IfXjJSODNXCQ60wnBD+sJB80cb9v8RMgTCEBfdOCA1KNLnU2RoqPHApSMFqk1p4BjC79QBD
	WFzntc4XDMMCHZMqZ2gvH6Pkkt8zq8JlkB+m/U2sQ1vDjvotuQ6KqyILU+8GBc+QuAFTW6uISE5
	Kdaf8PlAwcUDCX08hlTFzEUpO9o6hQtpaee5/mQ2RzujoAZgx28D34T0UjDV/6pK5WpzNbF8XO6
	EoLaUzbtbQ9roQOPpsVBUYRiEoABXKOX9KR6I3mkpaoc82i8Eqgyyf2y5YC3vQwPtJp0/E2O0z8
	pwRV+56oD80EA+31+9zSL+epKWo=
X-Received: by 2002:a05:600c:3f1a:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bd936b548cmr7571375e9.5.1797374396529;
        Tue, 15 Dec 2026 14:39:56 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm98482305e9.14.2026.12.15.14.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:55 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Tue, 15 Dec 2026 23:39:55 +0100
Message-ID: <20261215223955.182115-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266734@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-10-wafgo01@gmail.com> <sashiko-outbox-266734@kernel.org>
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

- A slave port at address 0 skips the component right away. The next
  descriptor is not probed as a bridge any more.

Wadim
