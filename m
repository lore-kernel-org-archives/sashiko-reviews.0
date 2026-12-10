Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938809;
	b=XHmrhlmhlQix79KMsd2pac8GrFz3Aru8cKJRx8NK4NuouvDIEz+t0epgxliFxbWgZll+
	 IiJX7P2g9sglv7zBuSH1cHXP9PuaCOBXAoW6/Tt3DV8gQsiM9KQdqpH88aMnADmgBeBPB
	 pptqwFKi83e9xBwt26rXxTAIs+aSfuxasxoz2brq+qVXHMSnChARbvMr4xhINEAt8D+2W
	 VtbL8aQrpmClOdvjM+jgpNT9u/dwCwW5IDamrHRxWYSSWkZFPnkYXWfUGJVDoUcFb3Crc
	 o5Hnj5ED8YnHPNo1K3BsdvkickTHfdO87LIDaaR7W2OWtwLmwAUp1d/oQ8Im+mChLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
	b=m52/OyM2dTAAO6BoNJOP+YO8QvZl+88mlD3ATVcQdEGdzkwclN7BEFS+MoM0tm0sqC0i
	 74t4pcyqsR1C5a8FlghAPDXX0omvijUYQTDrpVwmAQX9E3WFGK0fQrL5W7IJOkiicj7jQ
	 QohezVBr0aRwHRTA1NFZP1D9D1gCmqjbVgKWDtGHGL+w2Zk4z3B4n9zPi42rJtjTpTWvn
	 a5eH1PDeDMi9AhJBJCFNUtj6+EiZWRbIgkFXdy2ghlO6sLZBOSZw7Oj174CYLEPCce0pQ
	 FiAyEj/KaVoSyY8frm2fhJOll/qOJLMHC3XIrqD80CwdqIjXkGyztMjMgdCM/5KHNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UF5wzBnI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55C4606A327
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UF5wzBnI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso45888eec.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938808; x=1797543608; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
        b=UF5wzBnIje7XvI83LeQqORb9SlUr74M31PkVwtWZJL33hpoK+9GohIkhhoAut9L1Cl
         OPzNFTflzCo9xEx7s/o1fmH9M6wjaQ/KfCNJ2Biy9bDE+elU78hTscRmcLRrXd3mg83j
         iUccjW8njOghwRgARV0Qkh/XKHPndnem8ifv6SgATisE9RbHygQlD5l0/GK1M1awh3qz
         D4blOCZUDkTXtrLYwRSMRNGfEEUHLsBeO70NjA/aw0F0YtKHTkxBe4dh/h/8rICAr7/h
         L9BF8lWvZxCcGnMs+9q7bb5I5/365kD3k9H2EmCKK1PMsw5w8PkHwEu9il7jFVOqHmyg
         oZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938808; x=1797543608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
        b=12A5+m6f7beyGBlkctGgkHajXG2ZGSHODiCb4ORXQQCPkG6J/RR+txd0G6MMJ+JWrN
         R/zN+ooLzBluG1zoH1FCPwEFUidC5mz6VIF5ODesfQwQtazaM6VIFWSso3ss4BI2f9hA
         0SznUZnDsnQG1ZGUGKBFgXIWI5N6WtUmN1ojFiKJAZjvejEVoepqYrrWn9JJq5Vb44no
         51XJ6LM90GGhWUcD8lFtZc+R11DENdMLSjh/LzB7MUpMyc3SG+3NLLC7FZJ9rmZ1XujE
         nrwl3r9dc+4sn2YhQL2Z1X9KQr847vb1YSEPIUQ+6+fi1k88FUDg/A79OotmB8FULH5y
         uLlg==
X-Gm-Message-State: AB4q+uEwunTTGXyFb/g3ICwHNGQot4yDT0vrUKIx3SBtFaDlm6AhTI4c
	nsjCpykUtpJJY6MQksPQ2O3MyH5HQ1kZJ/YV05W33QtuQ3k6Vcz4rYOQkPJrFy7Q9TwJgqJb8Zc
	lXdcxAjE=
X-Gm-Gg: AZFdTZdep0cdATdot0bkaiurfYz/TBG6cLnufgeyhzmm67Azwhxsf8+NCsvmHTve2Ff
	IZxIGDqJi5qtLqinw03ogmIVYAHv4M9VgX6dW3Zg1sytkqNeHHF4/Jn+p8rZI7Sts1MPNoj35uM
	v5NMk4bp0st8LEDmnwTZ0uRs0U0wQfgbm+VorxfFcVvVzqkO53lAQAv8/XecTH9ImzYJBMK6EbX
	29r8JZIsNsaB12Wd1cYjbE/av+kFbYwW/KCKSEntsBCQoQM/UmUUbVSUeRNmrVOLyEwvokGRgV5
	6878He7JNy14VanQXpKhMO5S6gmfoJ7trdFoJU0n++KzlvNKKCmR5VMCAxYDdVCL6oUvoKYqtCD
	TW7aKqEyepFRreuT4hrZsj2lOg+weO5X+lN+Efy77XYAWLjtqDQ0HyLXosbBQluoAkgy8ORH8WZ
	DN5TrrQBhjaffIcgAl/v38E+D/G6qacoHGAN1OnT+96Ei4dDpvlPUwULQHF1MZ8hzOwpfue7Pjb
	eX/yUW10/HyZvk/9802jyCMuYvFOW2hpwFW0F4x/6t/OJ1QxjGY+fkD0P1pEilCH2zeof/SLqbN
	DeW1/H2U97MNsqKIz9GAuuER7k4nMe2302ck6pii+LZrUJC3HjpzERhbKlWuxt4cqJgJwqpccZI
	ZuX7iStuCjXJHQRHZ4F8PyqB2k35a1iLV6Mh1/DPsmaOK2qOkyhSc2rs4fgEJyCVXPNpJMg==
X-Received: by 2002:a05:7300:6417:b0:387:43db:4d9 with SMTP id 5a478bee46e88-389e3623321mr419748eec.16.1796938807602;
        Thu, 10 Dec 2026 13:40:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46ae440sm373512eec.20.2026.12.10.13.40.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:40:07 -0800 (PST)
Message-ID: <5e08a137-a551-44e0-a2a3-fb4fdb891f18@kernel.dk>
Date: Thu, 10 Dec 2026 14:40:06 -0700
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
Subject: Re: [PATCH v2 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-3-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260592@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-260592@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does returning -EAGAIN here cause contended io_uring reads to spin when
> n_tty_poll() does not check atomic_read_lock?

Same as for v1. That's what a nonblocking reader gets now when
another reader holds atomic_read_lock, poll has never known about that
lock. The io_uring side is bounded, it ends up in io-wq after the
retries, which is fine for a tty that has multiple readers going at
the same time. No need to change what poll reports for that.

> [Severity: Medium]
> Does gating want on !time break blocking non-canonical reads with VMIN > 1
> and VTIME > 0 under IOCB_NOWAIT?

I'll change that to return -EAGAIN until VMIN bytes are available,
regardless of the timer. With the timer set poll reports the tty as
readable from the first byte, so an io_uring read retries and then ends
up in io-wq, which does the blocking read with the timer. The selftest
now checks that the read returns all of VMIN for that case.

> [Severity: Medium]
> Is a memory barrier missing between mutex_unlock(&ldata->atomic_read_lock)
> and waitqueue_active(&tty->read_wait)?

Don't think this can be hit at all. I'll spare you the details to avoid
arguing with a but, will switch it to wq_has_sleeper() to shut you up.

> [Severity: Medium]
> Does this post-unlock wakeup miss pending packet-mode status changes and
> hangup events?

...which is what a contended O_NONBLOCK reader gets today, but it's easy
enough to sort. Current version issues the wakeup for a pending packet
mode status or a closed other end as well, and without a key, so that
it's not just for EPOLLIN. hangup issues its own wakeup, and the reads
don't get to n_tty after it.

> [Severity: Medium]
> Can this unconditional wake_up_interruptible_poll() cause spurious wakeups on
> every partial read even without lock contention?

It's not unconditional, it's only done if there's something left to
read, in which case the tty is readable and that is what the waiter
gets told. An edge triggered waiter can see that more than once for
the same input, which is harmless.

> [Severity: Medium]
> Does returning -EAGAIN on ldisc_sem contention need matching read_wait and
> write_wait wakeups in tty_ldisc_unlock()?

I'll change it to wake both wait queues in tty_ldisc_unlock().

-- 
Jens Axboe
