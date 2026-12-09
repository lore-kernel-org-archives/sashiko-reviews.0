Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858286;
	b=oSm/niSK9UmSh7XndRY0O/UGcPVpzDhksfm4by7taj8zTpbfDJl8BJ9W+LGZAt2nfEBo
	 62ylC/Xqwdpqc2p4/oZAEG+qam4Ckg+zqwPkGZUgkjhtCWR3wbIn0T9dd47nxdjZuWaDm
	 ZsJIzgTBX53dWmmKUGS1ilpMX1ZaFCwY38dwb8ohVykGEt/123zcOt+BB9T2bBIFx8PO2
	 MlI9JqIl5A8zjGC1sUO/sXPwZbn8bKPa/pHeP5mPQh7mYx2Ykg8WFjIcGcSmhBmgBtsy8
	 x5El4/HQlxlkSqGcizaEJQH03Qdx7jLz4hGIKI0mjo2tjVsnWXEWD9QeT9roBmTP6XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mFNRnorMWs3h+sixL3tGUaZU0lmL7oFZZSf8Zx8coSs=;
	b=A6YoDLJJzEutcOhBL9gI1deRrugiNAkcC5GN80bOUo/xjvdF8QKhmZl93iqxEqA8rr3y
	 uNF+GGY6xe3ytOAFH9eBdsLaFjRhzMEpjuQoU4l5+dLFn9YSUiIWNLZ5tD5SRQ5tj5AjU
	 bvxxPpAFGrixMgoCTDN69clLHL0Kf1TybyEhWYSyJQ+9GpS9ogmkjPCAWHpud3ZEyDtMo
	 iR0fwZtoeFMLYySoZ4gOld2XISdz/aufUVAAzK+qVQuxP3DN8340ZD7p2v1lXYUSLmj/y
	 fgtskImUZjvbZRMkSvEnSfRRxx4BXfwFzIXQM2RjTB5YISLnIGEvIA+BEMLuLr6WKIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gylDVhLQ;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BA5606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9BA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gylDVhLQ
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so130754c88.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796858285; x=1797463085; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFNRnorMWs3h+sixL3tGUaZU0lmL7oFZZSf8Zx8coSs=;
        b=gylDVhLQqDueHlALMv6q6FeKoYw3UJSkoen+p7pLTootewS2XU8ZpyGQcJlJxNqSXT
         Ph7QI5FGFTbB3HfPIianWRryjUC0ODZ8KdoN6MuTegSgieLOO2qr2k9YzE+4xJ3kUnta
         474yATbrGH1F1Cocbr/o0raHvrab7eWBwCXJXhbO8SNo/5b30Lm0A3REtk8sJxjzPhHx
         S5yjjtHdtwYXbuLQOAviK8mg+hXlfuhE64CpMv5hibFbPOYgd7RWc8moLTevqmL4y1l7
         cWxiChHJRmC47GqekjkEyh5+6GObBuYzjdmZ/gvw3y0a0vQKqxuxDwDDfPqKzvm+x/7y
         Hkjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858285; x=1797463085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFNRnorMWs3h+sixL3tGUaZU0lmL7oFZZSf8Zx8coSs=;
        b=hu27h750hxF3VE6xnxYH5AiUre0uIRUaAyO91FIU3e4y8eJBtcElhLQAavDanCwBQd
         HyJYQLTR01UCuZjZRscQOp3oPdywf96QOG1zm/1dAj7Lt8cxsZHYksXXWObil8p82KXw
         W1Y3o0RVF47kdXZbtDWeEs1GXKGBUkUvRpGuroNo5/ZBW94IXk+JIUnPzUON6JJddTsQ
         Xh9zkAlAVtyPyXFlrGatMhgtzO5b7kNu1N+gwPSnmvd7pu6kB1e6YTs4gjO6WNMJr8R0
         SbNgR3FMyyxIUZOenDV2/nBClayXSYKC0gz/eujqg3uNhNaNiW7+hsMRB87PMzIrLucg
         crbg==
X-Gm-Message-State: APuU4Z9ICkhfQjFAtrHS+BgRsF32vco8YKSB/jlW5YApujXZEw6T+1W8
	tLcirwT/4onMT0kkaM+6hDAdJCCvRuKkN4MGWQVvggumeRH+9DOCpn5Gy0I5HRHBUbDtx4yuET9
	tk6Ouvyk=
X-Gm-Gg: AZFdTZfgaWvyTGn9Vbi6YkWOxFRzT0T/uI0pLFkauLWE8FPZE7lumoCy53tTcLnhnsc
	HaX5ihtrzGv158kMsYiwyNJQd12pMOGQw0GBJ+EbU1EF7z2f+8k1UHrqLFcW07Z7yOttE0sVsuv
	mbto4bfbSs2Czu0QAJz0aRquSzZzx4dahD27Q4SrrAPXNgGAM8U2jqbuNnvGj0RhwVziicGdg78
	uyh6sOdi8QcgGiH545KzErOuASBUdkF5zI2wCZagFfgShzZBWZCVfoekAsWtzT8Gv650f1QWtI6
	GTwbv768Mx2Wg47f3sW1v/cPUPDRKQ4YxufYIeV2tPJg/GB3gWCEBeP58D31dti+OPhAfRF05AQ
	1gzBP2w71ehqL3LdEkSADm3WeH6BIhK7n//+wfnLxZBwSsjYDh9sB5OLWnR2CW76osIhkQa5ssZ
	8CpZBNUddknAazZ2bCiXMugUtxrn6/z5o2nf7yR4zYBCxZ4GqihoiSGGKikVk4tY3l89Dx8sQAR
	TfScbaeU2ivUuo+6AY0smlt0H3pIf0batxPJjy2vhvobkyTs8wfuLBAdDuMjmPdoPoky58wFZjH
	1ZeuX1YeF0SKqbv0T1YytbwU1qVFQaI1RdfcuoRgdfpZClrDpVHwt/4ZQWHK6QgEaW9IZlOqNH0
	YzZh4ATZHIKp3cSXwp0Qj9KlK2AUUEixkArH3MwLJpcUAH9E=
X-Received: by 2002:a05:7023:e61:20b0:166:b307:5855 with SMTP id a92af1059eb24-1b5fe64fcfamr3715983c88.0.1796858284813;
        Wed, 09 Dec 2026 15:18:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm12916344c88.2.2026.12.09.15.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:18:04 -0800 (PST)
Message-ID: <97b5c18a-adc4-4e50-84ae-7766a9cb736e@kernel.dk>
Date: Wed, 9 Dec 2026 16:18:03 -0700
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
Subject: Re: [PATCH v2 1/2] Input: evdev - convert read and write to iter
 based ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
 <20261209-nowait-input-v2-1-a255fbfe60e1@kernel.dk>
 <sashiko-outbox-259415@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259415@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 12:01 PM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this return -EAGAIN for a zero-length IOCB_NOWAIT read on a blocking
> evdev fd when no events are queued?

Yep, fixed in the next version. An empty read will then never wait, so
IOCB_NOWAIT doesn't change what it returns.

> [Severity: High]
> As reported by Dmitry Torokhov on v1 [1], can in_compat_syscall() select
> the wrong event layout when io_uring runs evdev_read() or evdev_write()
> asynchronously?

Won't rehash what I already wrote on this topic yesterday with Dmitry,
would help if you kept up with the context...

-- 
Jens Axboe
