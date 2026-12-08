Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739125;
	b=HDNsI7mP5wmqVKK6xagvQPk0JXAsRgOEN5O96jgnz2wn4ehgaDFn4/uoAZENT6L17oaD
	 HUC6HBWwwU1qmK81ml7uoFj5LCovMjjmbYmB0hczRmXyzVgJmyNcMeNz6sXqfP5tF2+No
	 O7rG1Oi2pQEQG6qMzZvxXJdMYVkroCjzBrE/XcZYHdUpKxuF+qRgwOs+fLfFNUboFz/l1
	 kRQDKVGr+iqMShvneRpB+PXty0UfYyB+3Dj1ipbi/veNtD0y7U9/ftLEOuDgjLrisZTmX
	 PMJwbH/43TbooXPwUr/G1rFoqVCdoeHGD0me5FHAr/Q7h8uH8EM+oyuCo1Tzx4txWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
	b=rp2DcusgrsM6VcPbup2ztDFVeOTGLeHoWPWPEWmeRVYb3Tf771vG6M8gqaF9yOFFa+0u
	 pCtPUb49zqUmwszdvrUiplu9Ppu2e9nv8BMa2DwDViwEEroSuJRyqBnLESZWDltuyo/l3
	 ggyQukaxaksBlXArR06irc4b26/qtHtIk7nVBaHju26GPMkbAcohlQXFdyOwXOrCRdjH1
	 3/ZIDdeEDOXaq5spc3h722c+C5z0qwZGEZpRnaOHPbSDJpfgabDN5MsjJ9kASLYNZ+5al
	 JKUZTFaxvZIL2KR7o+bY+IKn4Ctj7a3rshUtrqpwl8SlHszRKR4doxV1q04aj7xp9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AgwERKov;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A366606A68F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A366606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AgwERKov
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so6244724eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739123; x=1797343923; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
        b=AgwERKov/7OTeTos2yinGCWoR9ly/+zoxNg06KbitccBD71GEtq6pdFbj99tt7SlEF
         2AFh3wV3czY3qFnOHBdJYoXL1Wf2HzC+CboeBZfnCqdCSerhBd6qNtECJPGk0cjIh+yU
         txKPFAECGH7Ht3p3Amoq9dyFmLsXX01yJ6FkhkD1qxMjDNvycqTodq/OUft4qZLdfG6a
         Ixg+yZgBhw/UCyMkXADy+rksF5NMkGjbw6p+8+xf7NL19yMYfGmLZb0v6Ej+BdQbf/sQ
         qNO7qlc+AD3ApkzY0WtHMAJXxRs1NfY29ifu6ZrNVQufGemC2a90N+jH7eZiptCHPMSQ
         XATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739123; x=1797343923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
        b=0+5/fDVNW6u9/8oA70s3oDAf1n2d7i50k5apbXgLZ2CP88iRzabxdobWtImHXRyPl9
         Zg0JyM6oLlvpCR7RvGsUSS6zT611jUrC5PrcR2yj+w5DIkpe/A7fjQxgnEXlD4lW3SR1
         a9sCqJZn065HlAKJtW/GxtpQwaOMUZ2HRcXDNCTQDZgLpypv0RavHouAr+bNwfX2coPT
         U3/KGFe+8gDSRk539cxh2m6JR6lza+gnWuQ8hWzpS1vSJk+yv/FOWr/n1RA7K8f8pkV+
         CdwoT/B8dkkbWR6rsWTcVVO6Y4IrEAZxiyhUimA/GuyxLYJSUDfgH/XXrnAhLdDW/Jyk
         MjBg==
X-Gm-Message-State: AB4q+uEYH0z6xJV6PcE+VMXa/g961oB7VMXctawvkONiSWki7g6Y9Yq2
	kK85mevnOzuqKZWQijNChWGHHj1CbRNt7j9jHtyURF22ePm9dmIWhNu4/abt9c3+tOh9ZKfWZey
	IjuqewBU=
X-Gm-Gg: AZFdTZc587Jqvd124pPR5cGmhapeyFqEi2kzp8rA+uVZJGT1sOVxe7hlXRfoWhbbNSj
	mik+nP5V/FxMT9P5mZ3/GJx6YAGdT6AdWaVAHRQ0+gV+j+QgZzOFfPAQSeVsN6GHo/aCMgzYQqi
	m/azWlrTqaZR7BubilrI5gTysLS5k8UFgWXbi1tvtufcA8wlgH721ivpiRVMOfS4zOexIYp/Jhb
	bwbHKdCk3u65PHQd2WObs1UweiNcMKdh13spe0WEKjmBsUSj+gB9SQXEfS8jIYuN1z4kAi9279V
	yHLH6FdfS6AgVkX65TYnUk5eAEETE9G6Qd+jPTgIeTvnfYzWqn+jCrd/9FEdUxqDiWTDbAFdc0w
	/gp9HQpmtV3EYy+ekG5GP9Q1CamzlgSoXPaK6I+clk321S/DteJrBIh52XD5rgkuPe+hpHmPdBT
	aPy6xoXGYjcuDh9ZRsikqEOJjwD619N/3NLNY/+d0DTHAm3I+iPCclTypdpPvShTWOFvN7qawP9
	XTz69bFcnhWYD2B1BT89l8RAm2BAXmh56SIf9B+Qv81wCHocfN6xOJrSRGCxis75uDsCVzlpWL3
	nUsWC/JHG+DYHcJJ0H81r6mYPUekxRH/21vm1+02vgjcLIpuknsa35+DlrCG0qbOxpQq80XiN44
	Uk159BA2ozfTP+oJly9q+mgzbfNRLGKZKAaVrkYvvXnLxemsPIc4AvuT47X/5QxfyiAtc
X-Received: by 2002:a05:7300:10c:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-387521c5cb1mr13140405eec.25.1796739123458;
        Tue, 08 Dec 2026 06:12:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm9809548eec.10.2026.12.08.06.12.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:12:02 -0800 (PST)
Message-ID: <1f41ab13-23da-45a7-9779-f5de04f5abb2@kernel.dk>
Date: Tue, 8 Dec 2026 07:12:02 -0700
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
Subject: Re: [PATCH 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255841@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255841@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can skipping the flip-buffer flush here cause spurious 0-byte reads on
> non-canonical VMIN=0, VTIME=0 ttys?

[...]

> [Severity: Medium]
> Can a race on TTY_OTHER_CLOSED between this check and
> n_tty_wait_for_input() still drop trailing pty output?

I've dropped the flush skip for v2, so that IOCB_NOWAIT flushes just
like O_NONBLOCK does. That should fix both of these.

> [Severity: Medium]
> Can a blocking n_tty_read() of more than 64 bytes block indefinitely here
> after already copying data to the caller?

[...]

> [Severity: High]
> Does n_tty_read() skip n_tty_check_unthrottle(tty) when a read fills
> count while data remains in read_buf?

These two are the same that were reported for patch 2, fixed for v2.

-- 
Jens Axboe
