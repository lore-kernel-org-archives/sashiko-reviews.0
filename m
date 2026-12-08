Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768474;
	b=Dto81m07TRAIgfsQcqcwJ/kNdq0yNQa/np4G3ztNRmFAgjnw9pYlIn8F0KLzhL2zFfb3
	 mKRYIxtzn8OXvDn1d/0bs4WOM+BDHa/2dmIuwWI7/MmVi0GsIbN9rHem6sTsBi1YXnRiv
	 jElmgcZtJ38EUDa5yFMb6AW6ortttJjfigfsEya10RDpDuq4F8jOPErm51Nv/HHfeClui
	 ZXW4EMuhNUUxjtqibbvqc6Z+R+zp9xpLtCYDY0yVUnEwmXRIYmB642K5cjJxkrBhYWOK8
	 AaHl8TxalwmsZPBJ4rY9/9nylWJ08tVBBVO6w24UteMAvxqgadldtfHBxqR8EeKwgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GkXGBLGb1uS534k/s6aWls6wlmeULkes+BASgQwN/U4=;
	b=4JYpWYYPF8Yu1IDFoEgCbuoablRD1uyEvB9E9C/5pe4HZavbBH/AiT0P8et5xk/aihp3
	 qfYDrx2495Ej5ykGgwJl/6OufKY+kpJi2m5o9qhY7dJRR3dKUVUmaCtmIyytZ5la+zEiM
	 oqn503Bvk6c91++fl8r7NWOJurAsO7PqL7e/KwNvSU5C4nqwz86sKSb08C0TELpqEzOc1
	 hKsPnB7HLDFzHilvjW5OuckugGtZANVK1FythgHWYUx8PgzqpevHN64Un0CfJyTmyFY/a
	 /iI/WqdVaJTHcqjmUwap4TsjVq7iHmG4PVkjkmt9Ic5m2zVacHxD/l9cxJG9jM49Myg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ou1tASM+;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A332606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 22:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A332606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ou1tASM+
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3866a784546so408462eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 14:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768472; x=1797373272; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkXGBLGb1uS534k/s6aWls6wlmeULkes+BASgQwN/U4=;
        b=ou1tASM+LQX9eAWwqJLAY5DewMh3IannSiqW8YM2FAMmkUIvm9noFmQ74jvj5xYGrd
         Ccmn4vhsbDtnD/rQHsdMQpbH8764EgCz01/Z/MmwUHYgHx+cyOMvQfOMZle5We8mbMaU
         lyWqzNmMtBiovQ/JGMZREOPQbRlDKKij3Oh1Ap2lsFTcUjIo0wLrIoBVhiJZF8RJ0hYf
         vda4TCwz39WSxZLXkTxxpx7bH20q95qMaMbmTWvARQ6X6x6Awj59X1OGKjt5OAWiNikN
         y1xHojhWpcjApTTTlHCXJTy8gpZjKmV2EIfxOwDxxaSBus90IhIDt1hQ/li3qtpJ9zYM
         L86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768472; x=1797373272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkXGBLGb1uS534k/s6aWls6wlmeULkes+BASgQwN/U4=;
        b=rLdC5CHPva2qZ7fRw3aFp+R9Ex8I+Fe/pfVXK4r0ovZhr0mZBuS5FKeGrCID+b4XRc
         M9evuFW7/A57T60v9SNJJqySgnnLkuEoexoU5fk6LHucPLb2q7CztU6pbKvSp2dAe+rW
         7FHxdKenhgVeeyMbP/KBGupL31kFYz0eV7eCdqdet/wQ9nqzgCRTMp+Xol6YID/5FqOb
         kjsebtBviC6RbsKdQ5CE9S42vLj6gWNE99RD8D2i3m3L93M2ucR3HEkoaz1vdG7w1Lab
         zYVXlMAYHyRoqT/YbEzJy7wcYNDfMEJIMPdO/WQPhpHj/0zWsXVsKinPMKmCGYeKE5KK
         Tlkg==
X-Gm-Message-State: AB4q+uGgEGZHkvlOvadlv+zMh1aJzucCu/4JdKZBba1A2EbOYW+Pa4nB
	/n/1If4OHzp10A2RdxtfCIqENadYZYZn8CtmqkIsxpIjgiAnwbwiYysjr8Xelo7izuBzP3ZnN2Q
	4gpkpTow=
X-Gm-Gg: AZFdTZdTbQdMBnMVoQ4F1lM5bhK3pYqwHQlLcO1deuOO/w0hbZYAYGLscyCdDIBslpP
	9v1pB5LYcxGf1TMoXaZ9SXWugyPIgCMBVZKwafOjFrhSi29QILUHo+kEFWymo5PZyNKHZ/LTuF4
	vaADJqLd3jzCt2/MwF4M+Wrc9AEYdse+mOJIj30RSHDaW5HYq9F1rIHWoWwqdesCSCopjfyLrGn
	WVx59kANbL7zC14CNN/nor9f2HjErglmtVI0CtQnsA7pICWPCJRufvE3SqIHbKl3WM7xhpngkUR
	xLy7kw3IFVmPIFFTLmDq9A5bFX8bim5MMuPDGAM94TxfgThOkkPFBcirpSE9UPfFFikrLTIdL6d
	9XiTtyDXoTerN5f76VS/sCHdDtTVxzSqXCqnVPm/g2uSBvJNtbI1n6NC3gMjrGlXPYt46AYFjbm
	xJRQ6hFs8f7E0IuduBVYHAovh5umB9w/fFQGDI9uxyfcIVe7Agi+OsC2AvS4Lhi0+1nB0tl3p93
	llhMuNJLTaXaN0TFy5xQB6080DvlNbI8Z/zUvid0W+T7gqKCDHdMMNeQTcRQ1mtePOIOujr1LtA
	PZoo4XuM39uaC09YD54HDHxkXxL4i+H1CXtONVxw7lKOMe38mLzWCm5Rqi5c5B7TRqiXotkyGmB
	uGPjk+mXewiIs8uR4IliowSQ9pJmmaOHzBLvLw/kJagFH938=
X-Received: by 2002:a05:7300:214a:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389c0770e6bmr54991eec.10.1796768472415;
        Tue, 08 Dec 2026 14:21:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm825290eec.20.2026.12.08.14.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:21:11 -0800 (PST)
Message-ID: <04f41c21-8968-4928-aad0-83b1f34231bd@kernel.dk>
Date: Tue, 8 Dec 2026 15:21:10 -0700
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
Subject: Re: [PATCH] printk: Convert /dev/kmsg read to read_iter
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, Steven Rostedt
 <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk>
 <sashiko-outbox-257521@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257521@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning -EAGAIN on mutex_trylock(&user->lock) cause lost wakeups
> when devkmsg_poll() still reports EPOLLIN?

Yep looks valid. Poll only checks user->seq only, hence a nonblocking
read that fails the trylock gets -EAGAIN with records left to read, and
nobody wakes log_wait when the lock is dropped.

V2 will:

- A blocking reader drops user->lock before it waits for a record and
  retakes it once there is one, like syslog_print() does. The lock is
  then only held while a record is formatted and copied, and O_NONBLOCK
  reads go back to taking it normally. poll/epoll users never see
  -EAGAIN because of the lock.

- IOCB_NOWAIT still has to trylock. If that fails, it marks the lock
  as contended and tries once more, and whoever drops the lock wakes
  log_wait if the mark is set. -EAGAIN is then always followed by a
  wakeup, which takes care of the multishot read and edge triggered
  cases.

-- 
Jens Axboe
