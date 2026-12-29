Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526734;
	b=Nah/aJDtPcRG7wGSkx5Vws/z8W0YTWo2ktohcMV6z4GENTXZ2uvYB/EbIfZfAgB2y4oz
	 5HAB63TRkEn8/sy55xIcHGxlj0tpcBTx25vKK90cjsOecvm77vufClFa/7SrlMr/Q6iAc
	 gdUddOUS8+3GxUQ2gAZxVojBD3sISIi79sgHZiq66i80x6XLxiF5uFeqXKAntBWMOrI5P
	 X3oQK65cow+vTYYkt4PaKMHXWF/Qx6hRCKWvRWefZ748pi+BbH2kIFdfrbPXTrFHmqv9z
	 plJ9up8Lj5TpYNQBUkUwZAk61JtTte0WGPENKcPNj8vZxgPH4OcvbM/MYiLrRCvJqDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j9RO8nsixiDiCvb0FTTbrvPgoqGM3CBkYcYsOrBnKDU=;
	b=sMXuqeGhrb8RXUcTZRmgxOjlYL90FlwI7ir6/xFn9C/jd/aFJCG10buOrLOqP/q/7XWo
	 x5GNofAzcZtsH4aXP8iuI2HMrrX8VYSJHt4uaeU8Xf6b2FQYdR3NAPz6hguixfgKxIMO1
	 WQe79X9Cgetch7VoOAIfSeS20g+QinsYIPNKF6Pt0itdkUlWT/GdWortWfG09vkK/RenD
	 hSs8r2SoT2v/aT9tY/ICUjeZY2p2jOjcxm79B16Bxy62Q+KaS/oyBLc/BhxFyfc/BY19a
	 C1/Ym8xJzjNa/AW7tfDOeHFkR37WL7EbogV6w8nVco0vulCHSPfs1Epk+bsDkPvkeFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g6ZPLFkN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C347606A330
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 06:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C347606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g6ZPLFkN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so54009925e9.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 22:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798526731; x=1799131531; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9RO8nsixiDiCvb0FTTbrvPgoqGM3CBkYcYsOrBnKDU=;
        b=g6ZPLFkNs372EwZC7ONRy2nFZMlr6WTJjvlkBsAGRN5j3oNN9gyDlWlc8jm+5EqzU9
         DBiwNQrsGoUPQz/CNEnky874jAIn0KLYPBhCEDo8l+sXEuLw5lrPO76mUeeebMyKSFj1
         ewNBHWiJcxSForbsLA+HCh/J3v4IeZtAxMPzXofW2JsO9qC0h1GW7l+8R0bQK0cbyDee
         Xyt2/wXvrBVJTSCvX1OehjKjm3f6f0lMTJtO91TFZMOHtmv6xQb2oXqAEzepIIQ0nllL
         gLS6UnhRM5/qGKrqTfqlIjKht+SJXkk2584gJ1ZimwWF/Fh0MZYYhe0c+mAKF0KzIKhR
         zEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526731; x=1799131531;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9RO8nsixiDiCvb0FTTbrvPgoqGM3CBkYcYsOrBnKDU=;
        b=l7ILyiqwHFHROfC5+cZ6UAMWahx1bCGTYcDgwzMY3/+2f3OEKvctewdtxUbrBxfLrw
         RloXnZSyciuggG11amGzM6VrlvIFsyaOR86KHT2rPIhljH3LZVbxJyXVoFIeQmH/TY7f
         ew65kc4wsjWkMUagTgpkdV49Z2Q/BIluhdrXboR0GEYnqNhtfzSeqei+AOVzkSUshddB
         D9cf65O+K+ceWSzK/OHYY0IUpB5GefpB7moEC1bwpCdi+Wq3PaOYgU1pS7d4YBVytDwq
         KFtBtj2cmbXC0apuSKVvzYXJt0/noBk7sX4/VM/BicvZDBom5EahdOS3UWWsTEi0Lqnz
         sIYw==
X-Gm-Message-State: AB4q+uEUL9FftqMYZPWn70buJmgOCFpncPac5dxiCltYm5smaRw1ubcU
	r165ZtLEWUxGkVy11bJwBQHEQji73K+EmJvfG/rLtwwFuTKxbiVVBU+SX2kKg2p6WjcokK1jklS
	etnuTQuY=
X-Gm-Gg: AZFdTZecWNowhkvtjaAEt1raRwpReuJeOIu0NiezF6JF68hSeyMVjTjs0ToUm21No1y
	ad5PqBT3GTNK2k6gaasoDxUbXIvDotvLbhzEx9MLo+6vgeBijVTkc8RODoUZuOx1/4Zmmfkbtsg
	Aleons9xXAteleWiSMLY8Nel+HPqWiYIDVLZ9u5hs8D4l95382jN4ukuIL4XgTFy8cDaiGJ3R38
	YbNG4nRoXEBWuZO+05ZvrWkk7nEFiDDo5ZoD+KKdQhgoIcP583hbxDUHWvLfcOZhfPVnb7Bv31K
	p3W//VxsqZ5QYnQJQD70SXl3pMRcWaIOO8Ef+qN1cYjcFilQJYSSO+mKZeoI9sNW4xqtrPzjacs
	fNl9uZ7utvVrAz+EDNj+K+I/FV46alXHADqXT1Xkhpi88ewivmkD/37/0Sd3l2GXKxHyCIlyp1T
	HrdJW2LQv6B28m1gYFrNn6Hvu6m1ELtuS5NntMrddUFAhqUWsx7wg35fDULzkzs1t4HwmdBq11C
	K50ZSd6zitOXrYeIixNv8VvczlzkZvplUiGQvqvXdyvb79T6AFRG9U4U6HCx8bBlfecD2rqKLsw
	nWtVREclWk4Z4IsMsrHrccYYSvqmTsAmJhtkC/eb2zO/HgKqN5XxKOjsTql1yi6achfdt3qj6zC
	ox9pRA9UN/ARUNNgxys3Q/Q9M
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr307649815e9.9.1798526731300;
        Mon, 28 Dec 2026 22:45:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f? ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm32477017f8f.3.2026.12.28.22.45.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 22:45:30 -0800 (PST)
Message-ID: <5d60cd39-9f13-44c7-8936-4d9ec1ef91f7@baylibre.com>
Date: Tue, 29 Dec 2026 07:45:30 +0100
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
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: Re: [PATCH 2/2] crypto: engine - do not wake the pump only to go idle
To: sashiko-reviews@lists.linux.dev, Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Iuliana Prodan <iuliana.prodan@nxp.com>,
 Chenghai Huang <huangchenghai2@huawei.com>, linux-crypto@vger.kernel.org
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
 <20261209165444.627291-6-jmhautbois@baylibre.com>
 <sashiko-outbox-259268@kernel.org>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-259268@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 18:24, sashiko-bot@kernel.org wrote:
> [ ... ]
>
>> @@ -55,7 +56,17 @@ static void crypto_finalize_request(struct crypto_engine *engine,
>>  	lockdep_assert_in_softirq();
>>  	crypto_request_complete(req, err);
>>  
>> -	kthread_queue_work(engine->kworker, &engine->pump_requests);
>> +	if (!engine->retry_support) {
>> +		spin_lock_irqsave(&engine->queue_lock, flags);
>> +		/* Nothing to start: go idle here instead of waking the pump for it */
>> +		idle = !engine->cur_req && !crypto_queue_len(&engine->queue);
>> +		if (idle)
>> +			engine->busy = false;
>> +		spin_unlock_irqrestore(&engine->queue_lock, flags);
>> +	}
>> +
>> +	if (!idle)
>> +		kthread_queue_work(engine->kworker, &engine->pump_requests);
>>  }
>
> [Severity: Medium]
> Can clearing engine->cur_req be folded into this post-completion
> engine->queue_lock section to avoid a second spin_lock_irqsave() on every
> non-retry completion?
>
> Under queued workloads where crypto_queue_len(&engine->queue) is non-zero,
> idle is false and kthread_queue_work() still runs, so this regression adds
> extra lock contention against crypto_transfer_request() with no wakeup
> savings.
>
> Both crypto_transfer_request() and crypto_engine_stop() check engine->busy
> rather than engine->cur_req, and crypto_pump_requests() returns immediately
> while engine->cur_req is set, so engine->cur_req does not need to be cleared
> before crypto_request_complete().

Right. Only crypto_finalize_request() and the pump use cur_req, and a
pump that runs before the reset just returns: finalize then sees the
queued request and wakes it again.

> Also, waking the pump whenever !idle still queues pump_requests if a
> concurrent pump run set engine->cur_req during crypto_request_complete()
> while the queue is empty.  Clearing engine->cur_req here and only waking the
> pump when !engine->cur_req && crypto_queue_len(&engine->queue) avoids both.

Agreed, it saves a lock round trip on every completion and that extra
wakeup. I'll do it in v2, after testing it again on S905X and under
QEMU.

Jean-Michel

