Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538003;
	b=42tbVnong/38l6y9kzGExn89GLXC0lP+axFlaxGyb6Gl5bHDcbkroEBR58jdoo58dGB2
	 MgfZzOWa5KP8Kd7sWQQem23n7dHRPlQsv/2oeMgJrJFXX0AWABvswv2Jo91O92/b+35MJ
	 x0jwqlFhbZ0MDWOpAbPES3RrNJ9ePamCj+JD57az/wnoLZxG9Gacm53PUqh874voifQ9G
	 4S2QyvuKorwQ6RFOokoO6nTkUeIbAqIowMA0mWLwF7NtfvcRx68EWFrSBnpaPbFCGWrW4
	 hotiwd3jfd8GAMpddAhAkSjq1isQL8KugJtKAJESGioyZor7rZCu+4fjmAYEgucuHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mGn20qjFu9jnym2MGuQ/uBxvyHbMZ9pWrDQ94aN+KbY=;
	b=Ur9DDCSTaKpcIQSeDwezMBh3VZdW6ru+t/ayy0S3gnG72iRiB9F8O/sNfqYXE11Vzo4k
	 PJ+2wdka9Aldoa2ixGdo0WGs2zNuu0iH/2QwE990HWn55n+isfGS0y42m9up8eV9Y4uwZ
	 63lt0gUb1A0nSuL5i1rMkKikAYrgnkFFF75E+JqLpPCouB2mzmJboalXTFzT+WTgHtj9T
	 qQO438H8cprMH7KejG4a1QRmcTs1c+qWuAElxxFfSzpBNacUheqzdfVZ4dJIhgrjUNWIP
	 t2EV09h9HcAtspCGROrzPmFNKDdQrDkVS8TG+jSLxqFNRfcI9To8iVxE5MYSfVssN5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV8zsa+K;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CA4606A330
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 09:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CA4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV8zsa+K
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso2937970a91.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 01:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538002; x=1799142802; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mGn20qjFu9jnym2MGuQ/uBxvyHbMZ9pWrDQ94aN+KbY=;
        b=XV8zsa+KmHlYXp7RsQ2hG1hPpsX4EG4AGYM+xYz0fdWofL3v6Jxns4Sjo/UN8CTLei
         R4c+P0hVMhXigZ2jrqGKLGCw4uiBeR1Xg9uUyrTBR57x71GFsLKqwVG8LedcrBujxW75
         ZSnNRbJoo30WgeXVA6XKorlcEGoGWmDu6ojscYCbMXEMF4lBA9nU46+eXf7jKuIeFYYq
         +89y+9rMB5E+mfNx0bx0n49YVMFz7WeePAsWRJbWZXAHFo7r+YKT/qEj06fbPwJQrjyh
         JQLRjSlnFdAj3P4Fc8tLhYkZpinR8di23GuJ9HIE+ld8HjSJ3EzvL1V9j15TNIzUTNxX
         wcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538002; x=1799142802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mGn20qjFu9jnym2MGuQ/uBxvyHbMZ9pWrDQ94aN+KbY=;
        b=jjT+hHDxUMnZH3w/Hz6am6PxDh/o6Bc23Ajjhb7iBoehT/XpMZnjsSucv/29/vNzqg
         +7pKvlcsrZBB10J+M6a/1rT9hJYfrfK/gsUfTqLbLSp2yG/OW4PHpyo6EJ4g4VZQOmqo
         8acEhfDJ7KTa6icQF5pqv/gs/uWcTsmboQsRPdel/B8+ZTIrObaQK6pH6LwaUfXjmHnb
         NC4yVXDcBiJBRLuaZZoRjEw6c2S8+klh5ritApUb/UES2MnBG5yDIxaZyNMGF2ymvBSN
         Qnl/w4/KEje8Uwk9Bdm3Z8s9XKFytVW6Saj0zZkoh3P+EaiUdT9YE5JLpHnTl1z4KIil
         9zOg==
X-Gm-Message-State: AB4q+uGGra2KvMrbrXFT82vpqjX5DZicSzdWgZlpWVuNgjkOLqt+wm40
	0r8DXwyhlPvcrDmQglPasKVub+oUnJcBFyAZw42WqBHLWSALlzskdtC4A7i62KKoZ3Y=
X-Gm-Gg: AZFdTZdUlwElAjRk9sgmPLJ00BV4NKX035c1a1sok9VgAVotBixQy4WiX1u3h0EaRk6
	LmfjfFSUpL7ahUhuciLD6o4hwrUgmKgNAAx1TLyMbiJwG2lkC3cgYCpTHxKzYkJjUMDR1j+7efi
	V/BygEFNBzZPYSsqyTH8dBGnq3+beH35li5OkYLR8uCuHFaE/pqEqSw+XSrLlHJjfcz/DGZsafj
	IsTgylccBfyLdQwAp0kkOAQTTrhCTHyX6qWX/H8pYAhE60yvJSgZp1/uejSwlLp2amKu68qM2/6
	amFcDkOn3GQ8/UY7AL8655LMpLJOOACoHsj4tlzJvJogSDP6Ke+N+EW37KJdaW83tlqyS5Z85IU
	cWpE6+5/z3UuY3NohFaLRduzLNSgDAoFTbrUpUtDa9qeXijuo/6LdWQEGXZ25rLTBUwlVGKtfgy
	ATGC1ugLBi8L/8fLgvCjJifE0j63+TwxkfGQ4S3118tm/k3arIQVt4Oun4XeMhfxkOwqTvqlz+u
	H8l8oEMMGzocGyHM8iuuJ99OG3zswC85djf1sq10UeGlsnQ5kA0Swv/IDlADp/h/O+ILYGzu2oH
	b5JgzdLhjGI2+h8oxUJU7tz1JNwAITLBJHQd7XiYf1jCYJdfbMaUUsze6Gztk3Kj
X-Received: by 2002:a17:90b:4f91:b0:3bc:7687:e45a with SMTP id 98e67ed59e1d1-3bc7687e819mr5450972a91.18.1798538001939;
        Tue, 29 Dec 2026 01:53:21 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm50258153a91.10.2026.12.29.01.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: safexcel - disable ring IRQs before destroying workqueues
Date: Tue, 29 Dec 2026 17:53:17 +0800
Message-ID: <20261229095317.2922962-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291164@kernel.org>
References: <20261229044835.2617900-1-0xbeac@gmail.com> <sashiko-outbox-291164@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 04:59:12AM +0000, sashiko-bot@kernel.org wrote:
> - [High] crypto: safexcel: single-loop teardown leaves cross-ring
>   workqueue UAF
> - [High] crypto: safexcel: ring reset before quiescing allows DMA to
>   address 0

Both points are valid:

1. safexcel_handle_inv_result() selects a ring across all rings via
   safexcel_select_ring() and queues onto that ring's workqueue, so a
   single-loop teardown still allows a higher-indexed ring's IRQ thread
   to queue onto an already-destroyed workqueue.

2. Calling safexcel_hw_reset_rings() before draining/cancelling the ring
   workqueues zeroes CDR/RDR ring base addresses while DFE/DSE threads
   are still enabled, so a running or drained safexcel_dequeue_work()
   can trigger DMA to address 0.

I will send a v2 that:
- splits ring teardown into a shared two-loop helper (disable all ring
  IRQs and clear affinity hints first, then cancel_work_sync() and
  destroy all ring workqueues), and
- calls safexcel_hw_reset_rings() (also disabling DFE/DSE threads and
  ring AIC interrupts) only after all ring workqueues are gone, before
  disabling clocks.

Thanks,
Yuansheng
