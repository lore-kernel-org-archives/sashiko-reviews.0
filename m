Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938897;
	b=wYpxrB9rg1PjBjBxiSA+iST1M2aAH72YwbLPpM+895eoLe+M2D1yF1fu4ypWJuoOj801
	 V6JMhyehz7Cj5Tpp8y0tWwcf+nEnYfJRSLadkMFacGEggeatocP0q3jlMuok6s3uVVgCA
	 AKICy43guFbvxiMd/NDv9P2cKyDOUkvBKCMFyf30yZshpbCsZoa2MsGws/U3c9/mS8xJH
	 SgaJwVuhi113nnxTN120eteclFzTX+Md4vhXIa+k6wjiNDPY5Y8aqFUTdO302UBjxDYML
	 B6jEC/Kx0p545gSX5UBHsYzj8Ck/gh3sthYgq4tmZ4X6ZuiVftjFvUZZa6WESpJq5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DNr/w/pIJDWRI3+3V7V2Pf5HS3/rQzFFazB6v0MWY08=;
	b=r8FrvoKid47aSwAdvqRp1kJlDZgvIvZP2B9U/faBC68Ly5zNfEAPsx6q8uX2tbNYgZeb
	 1sqMfIxsJp9hydD/T94wGrJskFlBtDvTtjtVzsYgW5BiYGgaiW8TQhcp3eS2AKgLAVrF3
	 uU6/itRQ2RVgNay6kqOMbol3/ro9RtypcBS6u4JS1VLZ5lBa4OE1+32LaeKJbRQ9IEmie
	 Ov1L0hV56sR6DHR/n4xcGR3S5wPgE+LzwfSZgao40+h9KIgeHfJ3aRaGwehOB/O6mFhwj
	 d1Za+9ZH+AdRU0dJNLAEu4DF0dlukxPpkZGc0XpmrkvZuJYUb4NC2hJGW2mCjE7IA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DnHllcU0;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FE9606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DnHllcU0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5df1f13so357705c88.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938896; x=1797543696; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNr/w/pIJDWRI3+3V7V2Pf5HS3/rQzFFazB6v0MWY08=;
        b=DnHllcU0/7zcpDp1VQ8bYYf7n7O3lMDGrEkqpp5UUs+d21NI7FZPDHq+jX+H77xpDn
         oxlQ0QzOsoz7VPe8E2Dw3dJBnpwxbOyLNUQ3W67kTmF/IKLpF+DMJ2M/FOVPaPpdcH34
         k4KCegaTTiaMUTOsYVkKsrHGbWk7gzbft7dOaPVLVNTub/ub+syk7ofPk4xCChB7BVnG
         HayDEk0aFFqFflZwd8QiBD/DGatH2VlaNMnLqP58bdMPu7/aunokv3al0YyCz/oqmTCE
         XCGiDlLXVR8lvi72yFoigYUTYjm+mzQMZWW1lHrvRetTD3ZnvxFnpcU747V38DW8ltiH
         3EmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938896; x=1797543696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNr/w/pIJDWRI3+3V7V2Pf5HS3/rQzFFazB6v0MWY08=;
        b=eLQDs+tu9oDc3thB8WHFHw4bZ5UDthNM7WQhnrlnTwpyQNHLCtmQLeagMOxodKknsv
         IhhghPWHe/82prRNBTbXVRvIvwPy2vMjph2jIrMPwXf8axQSxpqnBtkO1FaMdBlhCYPU
         SUYOwBYNtk6JFGjdPJQZE39Bfr9lxYZkoBstSMHIQVEG3+s/tXLqCDSzc8W8YmkPFHQu
         rd0OF1cvTQKbpc+iofqe7B+JI+TyCcpb0ybruxBiNdLHVt0qHjXwDiz6H5GrRNiuKfza
         M+F9MdhtggJmiKoX4wO5wwBH41ZGe7PnbfN2Cq6jyMG5iMobSCLIiGm4IRjfsTmJdmLT
         sX5w==
X-Gm-Message-State: APuU4Z/Z9ilej5YHAR3UVUqSzv2ngrKKujqwE7mtMG9aU7R7/pKn+8PU
	B2QZHz7mSFWOSTFdPcmLmODb2KTmws2EIsbFUT8k/NM6y0Eb5sT6UHdN3UQtQtr2B5Ns6BFG1dE
	hX1FKiT4=
X-Gm-Gg: AZFdTZfEe0y6/bu099Skic/PkjnyJcIcW6skK/oXQ5Q7tW72Bw3hilos420694h4k2s
	6HpewbwynCaZG111OQH5pxBPBiS138rTm2JD7DsgUES/58Kwes5KCRKoIgUHpIEzws4uwTwuxS6
	hj4cHTd/Uj9SwWlDkghbmlD+BnVKM8gHZDF74LEpgnwUbkheMPKJh5fvCmhkwX1rmCiGLAoiE5u
	klS3aTzW8xvaegcJJ30KzJgu0lNZYe4Q+o0rugN35fmtnwiePyp8ItHeSFqr+kQQ0iIs+x7duV+
	/slaESg7mWIU9EGIjLieYC/B1VrIgoXmnZLYXKruydPhd+VBwOXHLzkykcZfl8GLy9cfeBW+z9d
	9Urve4eu1yrClf4+8ayMjF5PwXnbKXiIJFz/UKnCcS0Vx302FNMu6bZl/nH5gXTWMR6/4v+5/2n
	0ySQ6XxDekkS+7nocKQKxcMH3TNAQl+KAGf+1Bs8eeamWOmKVVKqDiz0A3Bj36hZbK47kGWRcHj
	TnISAZlDeApW26s2wzz/iwDvLPdCZP7ciroyiPsWvtEOsBezKmjQZI1HH4JuT3NR/BBL58Xbwwj
	OjBawRZN5IDdO4t42EQttTR71jTWZLuVfrFlEZLOlyqQUnfDsy/cp3idH9Kble6lAtwT1+1hdWl
	rZfjL4OMQ1GqX259ik0YGH/5+FFqazx8nGywTbLIhIrZPFbfPVRoNYKvfcUL8WwBzcgi3nQc=
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9a8 with SMTP id a92af1059eb24-1b614dc7fdbmr717593c88.24.1796938896245;
        Thu, 10 Dec 2026 13:41:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm766208c88.9.2026.12.10.13.41.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:41:35 -0800 (PST)
Message-ID: <11b43b64-8b24-46c3-b224-b33dc665d5a3@kernel.dk>
Date: Thu, 10 Dec 2026 14:41:35 -0700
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
Subject: Re: [PATCH v2 4/6] tty: set FMODE_NOWAIT on tty files
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-4-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260593@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-260593@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can exposing IOCB_NOWAIT on PTYs strand a concurrent reader on
> tty->read_wait when a peer close or TIOCPKT status event arrives while
> another reader drains the last buffered data?

> [Severity: Medium]
> Does n_tty_read() need wq_has_sleeper() after
> mutex_unlock(&ldata->atomic_read_lock) to avoid a lost wakeup on
> weakly-ordered architectures?

> [Severity: Medium]
> Can n_tty_poll() cause a busy-spin now that blocking ttys accept
> RWF_NOWAIT and inline io_uring reads, since it reports EPOLLIN while
> ldata->atomic_read_lock is held?

Ignoring this repeated bs, already addressed.

> [Severity: Medium]
> Will setting FMODE_NOWAIT cause pipelined io_uring writes to a full tty
> or pty buffer to ping-pong through 128 retry rounds before falling back
> to io-wq?

It takes multiple writes going at the same time to a tty that's full to
get there, and it's bounded. They end up in io-wq, where they wait for
room like they would have before. That case is not worth doing anything
about.

> [Severity: Medium]
> Should tty_open() avoid setting FMODE_NOWAIT on VT and VT-backed console
> devices (/dev/ttyN, /dev/tty0, /dev/console) whose write path sleeps on
> console_lock()?

I'll have it clear FMODE_NOWAIT in con_open(), then it should be the sme
as today.

-- 
Jens Axboe
