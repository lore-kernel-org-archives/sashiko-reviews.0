Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739344;
	b=SKLsB+FQvARkweLG/GUS8cYRGKYYF4cE4PAFdBxm+bfQ8Wh9Io6yxyN09uZ0rJEQv+Vd
	 n7SlyUsoT9g0vtnodVU1aeeYtOhyFNsJ7Xj/UnNTG+qP44pbYSoBwexozWssElQOYCPzj
	 QRjmlkVDNrOOlLRe+RvvkJiJWejUfTShoGkC3YN2BMZv9Jt9rjwuGwf4DX1GlVTcZI38M
	 IU6U8lTsWp4YurpuuHVdVJPOpHgl6Rz8mHJNzC2R7VWyShbKDgJqdBiv87/yBIX1HDryv
	 7E1Ckwkh0gKLiAWk48PwoX7NiB8fIo5HrmgA6xx/h8uYLZTIwPYmr3MLz2/iSYep9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RgBAPd223fZYywE7loIPyL/jvvt7VjxjHKZ8NYqgGao=;
	b=cPNSLyNe7jzE2i5KADJjcB9kSIQLqnhZjgIx4Sa/zJTj7Vq554a7/t4d/hO8G2x5sleV
	 ryf45Jn69IV0VvKFh4uyAvHlRMMKJU+Q0Ix0dAYAQ1pMIrxNUPsI6lYVAzH7kk7rEuMj1
	 O4N90XjDxtagebwcQre+O4WAKzA0Zmhhi0mBW2QLZAm/OEfkX+bt08m7Ka0CpG0E3iiW5
	 ETE5qScxGTZAeyfrkbMXpPFw0IPDENzcCS15ve6IpSUnBuRUDCWPBou7G3mQG3y79tluR
	 RfBNUkoKj3rk6ebbGbgJkntVc4ys1mOTfxOeh0x3HKC0xVBeAdsgNFjHKzntIx9uZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hVdSjTGi;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5294606A339
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 14:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5294606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hVdSjTGi
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5adf7eacdso5640674c88.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 06:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739343; x=1797344143; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgBAPd223fZYywE7loIPyL/jvvt7VjxjHKZ8NYqgGao=;
        b=hVdSjTGinXCXl2VwvsQh5VmQEy4AXPXDs6WXb3wtFyXb4pCneGh+Q5yXvj4pzpA9vc
         YG0p0rBtn1TPNXGgzx0R3KbmzADj45abiWyeduQmVObdKnfQmdeJH5AlBR69GEM0hbMy
         ciqnZuzneNfH3/vSVDC6sw+vG6MWbTbxW4EZkogNd4GD8GVyyHM11puzoXRWylM7LbbB
         eCLZQzKqbRQBkoz0VBJOUHoDxs3BtXpK+9NQYUJ32AB8e4ED2UAjePnZMRi5ITytSjOS
         J+cbXPAA9ugX204bku5y1UzbpfOHT2ODt8d9b+DuPxER19ROjplglOypZ0ObRwe1JA3D
         NH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739343; x=1797344143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgBAPd223fZYywE7loIPyL/jvvt7VjxjHKZ8NYqgGao=;
        b=UPXMJkTOBI35gn+kgeHfSWPHd0Q74pbUxclebGSFWQSB0BEjaBeery5jNocvtqxogW
         dCQnoxDdBh6LWy7A9a28S5aUSdQO4+ZXs98TMgaA82dzF62Olq3Vk9A5GhBq8ZPZTnPk
         EucwbyBnKrdVAufssbipqT2Ci8qG7QVpvNeXGGXJRlE6h1b0bXFe0e6s7Du/diFY4LhM
         md4N25KrEm/ry1aSq6J+tP4mwTub5qzKRUOh0PnwRmqrjWYDGpAgmQipSl+Feq02GWQu
         PM0uceH5i5ZUvd1vBwQA/sWksU3Crx8jabCGRT/ugtG5//wXOL514vVBSWvXl30Tp/rV
         DTBg==
X-Gm-Message-State: APuU4Z8DTFt1MUNmqirzk3oGaRT9o+iMt+ItGdmgy9z50WMLFRPsU0fg
	oeKVHIBoektZL4kUaq4Y69oDc+Gyz2cxcMemVvB6ZuTKxOQs/CKBovTnFauP73TLzJQHX4qq6EQ
	BCapHtXs=
X-Gm-Gg: AZFdTZepukXEe+bFB/WsTdtpAk7G1slrzszJKUg7IWOAHpXTPy3SEwxeBQvXISRJd1Y
	+fBuiIjjZKjkQ3PmXXoZAUAk2kGmw3xItTpaEK1QmxrRgKMl26rkNnt1RKNxeZf8hB+SMEadfJt
	IpTcIZfgUQUX8qKyKIdZ4V7h2VXJehTQ3sKed39RxZBp0rSbxNiUU7nkg4yBGcbSfpDrFuG0y0L
	xqzymyBEUH07TwEWCDJSjH+FIcL4eH/L4D2jUQl7VNyYRXhJVGRE13aAebYXt55mbtnbohHPLj1
	0NM51khZ7YJ3DGQdh7XkZ6IDs1/3BSFyOK6bFJWmEy3yuiymctr6mXkYOjT6dQws1Lm3fP+6QKx
	fZj4PvMofGzElxnjLd0pwFk/QaJvBR0aXsuF5YviwTM7ZIqAEebaTZNLP1hKIyx89GciWSUQN7n
	GVCVB9vZv/4/z70votnYGcVTyTRGAsbLvOD1OE5whK0JntirbYHEIzrD1SXlBQl78lC+zh4DUGV
	MajKBLG+r5eNiz+hYdIb4fBSPf4//2NDOvFRjofIoSLN72soozYchSG5rjMSmtDRwJ1tGWKStZ/
	+ak/p/JyDio0W2az1qt6IFLYZ7iaiLq6QkN5izLGY/biKQNdylc7DSASdgmBRirhzNf1jtdAYQ4
	Pu9lqGs+xPXah2tr+lqexMdtJImVRsNkXX0zf3n0j1Lp0L4qcWHGGVOD/ws95ahWr5geh
X-Received: by 2002:a05:7022:7f1c:b0:1b5:f446:363f with SMTP id a92af1059eb24-1b5f44637b1mr2521484c88.25.1796739342627;
        Tue, 08 Dec 2026 06:15:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm48689977eec.16.2026.12.08.06.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:15:42 -0800 (PST)
Message-ID: <7aba906d-451a-4a14-8e04-59981ff5a637@kernel.dk>
Date: Tue, 8 Dec 2026 07:15:41 -0700
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/6] tty: set FMODE_NOWAIT on tty files
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-4-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255842@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255842@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is the commit message accurate in saying io_uring previously punted every
> tty read and write to io-wq?

Not quite, I'll reword it a bit for v2.

> [Severity: Medium]
> Can enabling FMODE_NOWAIT here expose a TOCTOU race in n_tty_read() that
> drops unread final output from a closing pty peer?

[...]

> [Severity: Medium]
> Can n_tty_read() return a spurious 0 without flushing flip-buffer work on
> non-canonical VMIN == 0, VTIME == 0 reads under IOCB_NOWAIT?

[...]

> [Severity: Medium]
> Does n_tty_poll() still block in tty_buffer_flush_work() under
> ctx->uring_lock when n_tty_read() skips the flush for IOCB_NOWAIT?

I've dropped it from patch 3 for v2, which fixes both of these.

> [Severity: Medium]
> Does setting FMODE_NOWAIT regress blocking io_uring reads on non-canonical
> ttys and ptys configured with VMIN > 1 and VTIME == 0?

Changed in v2 - an IOCB_NOWAIT read on a file that isn't marked
O_NONBLOCK gets -EAGAIN until VMIN bytes are available if there's no
timer. That's also when poll reports the tty as readable. Will add a
selftest test for this too.

> [Severity: Medium]
> Can concurrent readers on a blocking tty or pty hang an
> IORING_OP_READ_MULTISHOT request when n_tty_read() contends on
> ldata->atomic_read_lock?

This is what an O_NONBLOCK reader gets in the current code if it loses
out on atomic_read_lock. Nothing tells it about the amount of input
that's left when the lock is dropped. I'll improve it for v2 though, so
it'll issue a wakeup when the lock is dropped and there's input left.
The single shot case ends up in io-wq after the retries, which is fine.

> [Severity: Medium]
> Can dropping tty->termios_rwsem around intermediate copy_to_iter() calls in
> n_tty_read() (from commit "tty: turn the line discipline read op into a
> read_iter") cause a blocking read larger than 64 bytes to stall after a
> concurrent TCIFLUSH?

Same as reported for patch 2, will fix for v2. The termios change part
of it isn't new, a blocking read drops termios_rwsem while it waits for
input and carries on with the minimum it started out with after that
too.

-- 
Jens Axboe
