Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326430;
	b=exZgZtnL6dsGEV3Ir8t4nBryLKXz9HgshrhtjrtU6TGDZ1hCVUfVu7E4ZxM5f44iXQxN
	 pvQhMWBxzU9OtZDVzBGpIsLlS+GCmjXzeQ/SxGoSzycs/F16lIPNbe1/O1GQNXixsJmdk
	 YY9hRr6dZPR5Xjf+cQUxkb/0u9Bc3QFZZSqUKu30OHUa40yDBrlpE2Qqao4BMH4wzqA/z
	 dlc2S9VW7qnYVqFMbYnurgy6TllVoazylLOmH9rAogUdCWSyDTsj3WP7WfsBhVcSY8LMg
	 uBhpcfN/HMrFYUkqTS5C0Emtt+EXiUYMv0A18l86m2rlBvD5VgOWQVSvN12pzPW4lRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Au6Z+1KvIMjIlm3l/qHCAunY5KT2rmTLgQT5IQ7vKZE=;
	b=GtJhZY2oA+LMrVJgQWeuAIwEvpKdDxH/PxIy4Z+Ze/omRc/C7K32hEQqlCdDz0cP5fr7
	 8RDf2XdIkHMWZnH0kRT6w3XUdJc8KwP8G5z3dqZRKQiSoDZCh9G6KhpZF5fgF+A3mZC+y
	 0mYR2B+ZPqGBDOMC93l1txvirVcbT9Z5CV6LJ8uazTmysZx+bHJl5CTDBxRQIKPUl8Azl
	 k/RSda5srMb7qfZGgdPhMve7QabvyUfe6LZ/4pA/3TFXGVfhCyEU2WDWXC/8T3kXvGobg
	 jOCWrCoSmbgtL4QjxRyyp+pbo3AsT+SDUIOcZ3SLy9YADH0wA7E7lq9CoHSjB4Saf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=RY8UgfZF;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BC2606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=RY8UgfZF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so24232335e9.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326429; x=1798931229; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Au6Z+1KvIMjIlm3l/qHCAunY5KT2rmTLgQT5IQ7vKZE=;
        b=RY8UgfZF6MMg5BPPduK3bJXigHPt/Q2QygXrFq7zUTJznBII4+MusGpS69gXPE+WOp
         Ga5z3sCDeIklRWZIp5NJaMhQGMHwFr4y7E9WSRKeHNDEfD4kTgP2CS3GuK9tH73alOjm
         lyfPK1NowMibBOQpvfHimRxL3iWOTEoS2MvA1TM5o6VKpn3h4ZUhQESm6EmricAflBp7
         6hd+pm+eCuDlnh9Juej3QrsW253ptCqlZMCxKJZpCV9eAAK94QNd8jQ1Y53/Lyj5/PAu
         TFA5TCDfc5dnAtQmhUmtAOEsLaaxm/KrunxfVsSTM5ET8szmOputssk6FQu6oaqGK58S
         WcYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326429; x=1798931229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Au6Z+1KvIMjIlm3l/qHCAunY5KT2rmTLgQT5IQ7vKZE=;
        b=QxqJsG0GRuXHjBhMRKDqfxg4ZX8QHTU+7Std0wNoNxojEXLPjVb9g+2JQJfLA3jxtn
         Hey2A/Mnpa4Gf951s7qL0bBf9VcYjjlpLcZId3Iwu3wQ78gJILP3do+cAZhTUlGvAoZW
         wBbfoyVDDHtXSuIsNUNyUpWTqxQNIpiHwaXhCAx39Ppf11C5/yACfLi9Yxz0aOuZ5Lkf
         KITGxuKpbUVEtviqKKlylO1rdqSpw/ylcXyzQ7FPqA0A9sOPITxDyWI7MR0eZG9Ij8ss
         /EubMo/y9izvag128SvcoiKnYDJU9FNGndEsUYAR3EnXb3VT+M8CRFtr2mkHxwcx/8HB
         NARw==
X-Gm-Message-State: AB4q+uG0A9P4sP7eA7HDaN2U76wSCzAsIISOQJEoMcGudK90r9tno3CJ
	TgVjqkou5z71e/dGHISHLaMD/TQmrk9lSYNOZMt4DpOE2dmewkCWAAU5P4PAdv53C8SdJvPRCKu
	LOoN/uFat8j8=
X-Gm-Gg: AZFdTZe6Hl+V9/B0YZ0LjfHT5C0q1VwQPnRdYu1+kOBqY5gmTk+u0vdHqdE7m2AMykF
	lKx0sbppcUzCq2PgOttMg3Cd91gbNsKlubqyHxllrboBgfO85idNbyhPH8sN0OdC9mzlJ6hPwrw
	t1xPeGHJIuOKQLIgvKjPJmeKA0UJttm1w/5ZYNV+EQMbtmljSyehidd8EMyDJme5gsd0kP8DZJt
	KZsQqtygPK2wONnJU30kydDqf3keSI/nXM/lEzuTg16ZVEknThZ8RHrhLvTarJbz5rwXzGyCK3u
	b/3jTY9k7osJmn8pKA5DeAgX+gkF8MCULh7WZHh1rXJzpAVPqShjNJDqQS5NFPfrskzTl3JZIcW
	/MGNPVjVYqoBfemr1g8GLo8l7JJNq3vUU98oKSekHIax0paxWh9vNXmnqU6nkU6EqTWXjze4eyZ
	QrKSz/Yv9cO5SR0Q3/yGrulKuQatGlZjzKeZ/TaFQh6HC9pFfOtYQ7LczjAX+JO13O+dOsxKnoS
	u9K0jUxA1zM1MuXgIvJLsoAZbEYNzlHgt3f3CXfV8RMxVOtdhB0uYwr/+6jTcchzVYa6AlXCEk0
	K3JBhev7SMdD0gBCX+Y97F2GoLKpqt30eSh/WzORDvFhQmrYt67SjVxK/IzgrlEcblDvwTdziQR
	LoLSJ1CopfShw1NyVQxXRAPRQKbCZ+zUaq4AUIPJ+s2FzXmJuPsT2LjfX6+gr7a1BPeCzpr565e
	jEHmiQfK+QcHj+iYCRCienng0/1pVBbAQz+u0BjyeLAK7NFmgHtsbWV25wdaFs5FIXUKtQpSHug
	ak/2GaGWRjIyTfMT8+xDXJEWTnVbHY9pxLDxyn6ZdHYb0N+mBqRgI6Lsacaln/MpaPNqSE=
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4effe8b98camr30764720f8f.7.1798326428808;
        Sat, 26 Dec 2026 15:07:08 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm29360921f8f.51.2026.12.26.15.07.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:08 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 07/15] bpf: Relate two numbers that a jump compares
Date: Sun, 27 Dec 2026 00:07:06 +0100
Message-ID: <20261226230706.41834-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288976@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-8-sebastian@sebastiandrazsky.com> <sashiko-outbox-288976@kernel.org>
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

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Does this call bpf_equations_clean() on every peeled trip of an
> inequality loop?

Not for the loop in your example. i starts with 0, so it is a constant in
each peeled trip, and needs_distance() returns before that. If i starts with
an unknown number and the test is at the top, the end of the trip before has
mostly cleaned the table already. Later trips do the full work again if the
test is at the bottom or uses a new sum such as i + 8, and in loops over a
packet. The worst loop that I measured, adler32 over a packet, spends 6.7%
of its cost there.

> Checking whether a difference equation already exists via
> bpf_xreg_expr() and bpf_find_next_diff() before calling
> bpf_equations_clean() would avoid these redundant normalizations.

I tried it. The tests of the series take 0.04% fewer instructions of the
kernel. But most of the loops that clean a lot take more, for example the
one with adler32 8.09 million instead of 7.74 million. I think the reason is
that the two paths of the jump then copy a table that is not clean. So I
leave it.

> Can needs_distance() avoid scanning the equation tables when neither
> operand is in data_deps?

It could. The scans are 0.02% to 0.03% of the cost in the programs of bcc,
cilium, sched_ext and tetragon, and at most 0.08% in one program. That is
not worth another condition in this function.
