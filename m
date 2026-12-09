Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857971;
	b=Hj9cuSACm+fDBmaL8cRPi/wksexYI4nfjExjUiOFygNrJyx5iVLxf0e/hurPf5bYlJig
	 /ELL7l4FneacR2fQmjzKtJO95NOT22RxDDlT0DHD8i4e/8y09cwrgFNuqmfxkc1cUoNaU
	 jMCSqtX2fGoLgva0Of4+tGqCEw/naYZD6P1Tb7IugWFe2qwn9ifpITtqahYOD64oxL+wB
	 aEI5CD11239vAX2UWNi6RRF7KLKbY8jZuGDZdXgSMa4wQ3/0KwoTxERSOM466gW3R160w
	 mZGa3tH26oMPnOXI9HGxMlzVraYblGovPoc2kshTNRkg04e02lIClMr1o7XqJmYVOLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=of8JFoAIH6+acThUwIXK1knp3LPhK118xEgAq9qwvvU=;
	b=3n/pNbQigbtTpB3JEGOCoWSCq0CxV1RjXzVILxAAaj+xhdNPJ/+wU+Dzel+UjEyMZ2xs
	 Z64gHjfPEtSaSJykuYwz0ENBA7lF2v7Smjh12N77rHqXzudSjKhRZYuihbYDKwUtz0jxG
	 /a/EqpPEsvowtlbZWLArRhrX7kJADjBr04WFfW2ZzIb5pk8nu5O5G0Px4TQeTgMgmcYc6
	 poQMa4jWN7MenMsYK9RSns6qRh6wAYzDO93YTZRjTP0BfYVgKNYWPWw24QNNNehZvySIu
	 XF32vlOQGlhf1ZU/lKc0pXIqPILR7C2r/PuSB1ZWqlzp1OAnL5Sp4pLdJYMMFQhxovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JrMtHEbd;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE56E606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE56E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JrMtHEbd
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1442774c88.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796857970; x=1797462770; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=of8JFoAIH6+acThUwIXK1knp3LPhK118xEgAq9qwvvU=;
        b=JrMtHEbdCE65sPty0xRHK6Dpa8wYf7ATzjFSEy1BcIqftX/MI9LUUgfOA9JDOEIxOW
         2w3/YKL8wNRz+HhsuRwBiyaIpVPTNCQXzD8WQgRLxpNXzYG0Ie6v6PLHNXfdmUV5owqJ
         yCHS0mtB38LddjFPwNZ826kxEIj6h81KtvHsEAN6yfHt+ImcvFuZZnWym75RUm/7awe+
         WoCWeVD+Q6Z46O0pNA88HPyAV52NAKK4rsg1p7fv34WBV4JzSxGEEGYjpYKPlIFLu3WZ
         v/WX7aaVVmcN6Sut6zcswrZiFOueTgjgwKA93sPER/Rze7yt38fyfQMYpuRfnXWzRNKP
         GXqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857970; x=1797462770;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=of8JFoAIH6+acThUwIXK1knp3LPhK118xEgAq9qwvvU=;
        b=bf8uoDp7xp2+9g0/YYS/xjmGPuMYHLToMP2PpUucTmZmru97UJgyut5iSZgJJnvjzx
         YUwz4pdYvAgS3PFyRS59ahcFrQLRV/oibEPG+EHmQdYVRYPpShZlN8bdfY6+k9GBsH2n
         bFyxPDVvHMe1vZUrUnVoBCPAcCEmJeHr54aiB55mZ6f/lwPOZumCtCw46f62RLpXAaHX
         Qf0pZ1PTjmQwIsPGKYnVlfoUZ7eKxt7eULViPFxXSytnAlNZ9PH3PlsAE+l7cU4lq5QR
         5g+0PEyoqlmNVh8Mwl6MEcFMrQUciuLMPIi9bu+OWce2MewlYuLeUMVV4B+9dQIDsrYk
         MI/w==
X-Gm-Message-State: APuU4Z9e717kPoEt6bopiv3y7E56+FUOFUdJJ4RW7WNuTlFDfzyb+xbW
	E0iJx33+sHPICwNrMBpJlyiebRudQHyQo4Tj4hvcxfVbgA82V/HoW/4RU3V1TqOjNoesQb9tALJ
	uxDdvsxRL8g==
X-Gm-Gg: AZFdTZeHsay52bqHv6Eq9tkFLdyIfXQrv0BgFVFkTFQfQK8N7gxcYHrAPScaT3exinP
	tvXpjlk5Nr6EMy7fOpbOBtO6VkhNo4XDz3fS/yMrXFB0+Bjie5nz5tExvnYRCOlOsr6jd2rNxsy
	HwwhPzwVg9cT8NmS3iKWBhO6OqYT8sUPmCUd/iUqYz8nl0rVdqG4T92bvONt6g7t4Lwhlmn95UH
	eiF9U/wZsba5iQYWXaxsanWZW7h95LNKF0hbb0JXQrG5gg7zxGCw6xQo9jGadrT+PwTp67+e6yi
	wo0OIS2DUXczoDOuTNvrOBDdJ8cSCZ2Rb21YIAaFBPOwcWAmjq+O4dbTiMl1tODLdUrlMRYdG4x
	SiGR1INkO355a+4/scfnKulhPjd8714L94n2dmt/T1eEJ1JgH3gbg8yS59Yg1ASLdY7sfR8Mhx0
	LzgwuBxGwhl65JSXtXmgNKm4Exb+LiWvw3v6Hh9I/duCMV4G2Om7ocl8qM2F+rvhTCQFM51dje1
	AT2UtX3lGNvwpZf2U7//gZ1EnMf3BNkAh5SVjH+rjyIWq/5V45okJ+yaJc6OhSwQaqARqSGqHwt
	IV/lYkGHqgBNJk9fQv70iKAwyvCF7VHuIupx8e9FvULtHLvk9n9lkL7ZAWr5Nc3V+e2IjNP7t79
	pgRFmWpU9wdJTq0ma9e0l0RduAjqIPXbO8gWka21VQ5nYblM=
X-Received: by 2002:a05:701b:458e:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b5fe8a39ffmr3558937c88.26.1796857969662;
        Wed, 09 Dec 2026 15:12:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm11871581c88.7.2026.12.09.15.12.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:12:49 -0800 (PST)
Message-ID: <5af87881-ba04-4711-be8b-a206e4a3d7c3@kernel.dk>
Date: Wed, 9 Dec 2026 16:12:48 -0700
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
Subject: Re: [PATCH v2] printk: Convert /dev/kmsg read to read_iter
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, Steven Rostedt
 <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
 <sashiko-outbox-259533@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259533@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 12:44 PM, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can calling wake_up_interruptible(&log_wait) synchronously from
> devkmsg_unlock() allow a local user to trigger a global wakeup storm on
> log_wait?

Yeah I'll kill this wakeup instead, and then the exclusive waiter and
poll mismatch. Since this lock is only held for format and a basic copy,
there's no reason to trylock it at all.

> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally here allow IOCB_NOWAIT writes
> to flush legacy consoles inline?

So? printk() doesn't sleep, it can be called from any context, and
that's what this ends up being. IOCB_NOWAIT is about not waiting for
something, not about how much CPU time the operation is allowed to use.

-- 
Jens Axboe
