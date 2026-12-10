Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938612;
	b=ke7sa5hkYg+1gbSzKhLaRtsvkmd2JWszIu3QcURQoutKxAZu1tdjYU/2KwflK47rikDy
	 1M2jPG4iBa5WbpHTi63vOB733J5zbp+Xc6K2R1u3L55Sk/x8lcJd5K7pe0w5B23Ep/Az7
	 WJHh7c9hXMeOjtGQ/pw8NlwNpxV/nlRraiCIweTJN4GLyqWVzEg+UMA54kx+e4ta7hexI
	 2A16+fdxPDgaNO+h9NHRQGXKeVCCIas/MM1NKXAWb+n7wrzfXCLbPcNLp0uXeu6awHS0w
	 6BL++BpQEXvo+ahPAW5R7JIGJMEQN0q2N/8gZKDyo7Xt5FKTA9F3E1o+x1HYsC/lV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
	b=pTY8q2XPdQ5Z/jzA06viLpe9lk4jWVagbxNEVBSIyBQph1zJRhHUOER4hevnrmf3LYbV
	 deOArR4jcOYWrr3+qJ2QV2mtyTDbigSeJ3AhazZAKdqgSeZiStEViw6d8aeREWJvmx4lw
	 6baQg/lvafNYHGPcUnkLv6kZP53osz/XYNuvalxnKGHDBJh3Um6TCGJN4cFZFYOUSx6Zs
	 y7CiwXp/eEZOIU42BM8iq/Vdz1XkbwrhOV0A+GpjUSAnVoxkoSW8nat5nQY2M1ynh2NVd
	 1pRZYXUMClqfpsdj+TQOCk++PwTVHHW4RvOMkFtQE4k+mjpujMw3QGsz2dgsLPwtMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="VyjVKj/9";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73536606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73536606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VyjVKj/9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so402783eec.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938611; x=1797543411; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
        b=VyjVKj/9RheTYy6F3U8kAxts714H0aSOk5toQcsPpv3vdPgz/LTbhbybUVJqgjFQJp
         dLDHKbj8lZKEbGEwnHOFN+GS9tDiNCUz9Czml4Fh0eI5wavLcAQcl7F3pTxrlQoRwOuD
         F3IW80xPPr9UTK/HBywwU+I1BYXGzsMe6UGqkomeBEe/FjiJmeMnonnNEUNAo1tM51zb
         k/9fhWbrKV2NfzIGY9KExLnmWnFvOmu8FiPlCI6L2mtsFHE+xymLER+zymc3zl5o0RG6
         jCayZFOl0HDHS/BtW3581KkHgTeJPKT3CDQ65ectT3DDWTDwKBe2Fb2DLNhAsup1s7Wn
         pQEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938611; x=1797543411;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
        b=Fm4R5AqX2PMciNpH98SLCR9mpoS8+gMXD+nFLjDioj6qIm5Fmx6JVR9x76RBOpxdLb
         YDKtCcA9Ld+4x8rFQJa0dk8vx0I/xD4VpcoAE/W6FvlyNeQVNhKFWQLDCi/tQlca90t6
         CQvnxlJwRvM2E/pPkSBS+EijSL2Spewt7zXlF3bv3Uud6fqcnVhNbQNLtRETZ0OrqA9W
         n0QOCsSoKusqqDrbb3aNbOHhbc8BTJrIkb+CuXM48PHTRzYQLqG/J79ZAg1ZBYTt1mQL
         h7aKLvSnDpwQkXHZBSoRhBtHL3dTr9UV+xjDc8+hYRXv2nVHmtuydqPTz4c3S9H8mvf1
         86UA==
X-Gm-Message-State: AB4q+uFikXisU//rdPgWBJtThkvhghR4/t8pZh7X8fn45gJ5AERzpUeg
	mcuCvotv7M3xrMvKrG74npNDrMc5+vHDsuyaoLhzTSVYQSeLlvWhuBJ5QoWeb3/qS/Xl6kYWGP1
	trValH4c=
X-Gm-Gg: AZFdTZeVuOE5zSLtmhKCd8ERR5hqpiWh1KRmCkygq8ZpgrUKHldky/NTnHKgUQJ/y5O
	uThGq8ATr+kURgceEO6fzYpspyQkK6aUJx5nqvcOb2INyiZWXAQWEb1uQFeGw9KkIse2jiCPiTE
	oWmF0ebgFk49N/a/6Z4lMEb7UKlsSNdQMddEfoMHP4YQp/TBaDCu0J74w3lRe/6Dp6xOe9awkGD
	23ZDsOXeokKqIJs3mhwJLuxn+OzBxujG9YiJ+TaMPXBF2xekppkhqLXZtIvECSukuIM1DMer0yN
	3Eo9/OS+B+UwoTVdYVG1XvJZkE6YF0ZSX/4Hys+sjowCPywdtrBobm44nmyFypn/kGQUT4FnAbb
	2HLAjue2rNdGGEJH9eCwh7QH3MmwBTs9wgKl2jjlhLkdSyePBrgfTvJTH4wyshpy5AbYz5BAcjV
	1tHIAJ57V2S9DKXhzYVWZv7KdDx3tzY2mD0DcjjBlH5RbhJU3iDYYQ/zKgPTlIQgrWMTgQv44iT
	jN20Lo5TT1n0rScaMup1pPvGUSYtGRMV93KZWXNfhHgt4H5mgCLLAdhROZgsJ1TyWNWo4fwNPPK
	ivjn2wWiNm2dXfVvKVAv0yPdqVuTXhLSguq023VwQ8+wpRbWp8eQnSfVIliRwwT78qoVUV7zJVM
	hIFV/1ljxqhKnWtV6hmsoog31Nek3CZIaPxyjzCjgV3Gqw6qc
X-Received: by 2002:a05:7300:220f:b0:369:21a:dcca with SMTP id 5a478bee46e88-389e35bb81dmr427785eec.10.1796938610479;
        Thu, 10 Dec 2026 13:36:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46a4941sm373929eec.16.2026.12.10.13.36.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:36:50 -0800 (PST)
Message-ID: <1e6a7324-cd5c-4b04-b1fe-73cf0ec7c0bf@kernel.dk>
Date: Thu, 10 Dec 2026 14:36:49 -0700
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
Subject: Re: [PATCH v2 2/6] tty: turn the line discipline read op into a
 read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-2-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260591@kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-260591@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Won't dropping and reacquiring tty->termios_rwsem every 64 bytes cause
> significant lock churn on streaming reads?

Same answer as for v1, that's deliberate. The copy can fault, and a
reader sitting in a page fault with termios_rwsem held holds up anyone
that needs it for writing, and with that the input path too. An
uncontended up_read() and down_read() pair per 64 bytes isn't a concern
for a tty.

> [Severity: Medium]
> Does every normal read completion now call n_tty_check_unthrottle() twice
> back-to-back?

Moved the one in the loop to after the check for the read being done, so
it's only called there now.

> [Severity: High]
> Can a concurrent input flush make old_tail == ldata->read_tail and skip
> n_tty_kick_worker() and n_tty_check_unthrottle()?


That's not new, a blocking read drops termios_rwsem while it waits for
input and compares against the same snapshot, but the copies add another
window for it. I can fix it for v3, though.

> [Severity: Medium]
> Should wait stay queued on tty->read_wait across intermediate
> copy_to_iter() calls?

No, and I messed this up in my v1 review reply. The existing
code takes the reader off the wait queue before any of the copies are
done. In my current tree now, the reader is only put on the wait queue
when it finds no input and has to wait for it, and it's taken off again
after that.

-- 
Jens Axboe
