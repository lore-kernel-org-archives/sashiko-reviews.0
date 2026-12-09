Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859009;
	b=oCML4ztSr7Q9C61TFb4khWAAZ06yKNtjdK2BiMiemcrNharQaKMymhuhCIZXU/k5VA3e
	 vfI8zec/2EDZTP6G9VH3mnk+3dfDtq9YrPo01tlJOqevRO5+5PD95ZYZmWgIifmbV+h5y
	 PY1DR8GtQ4UdoXOTBksJYc5kCeRQD8O6NAW5u8MIX0unVFZaTvmHPh/GR5lFPO1WsnZjQ
	 EOCYQCDCY5ekHOGk00gnRF78209dmAy9Q9bR58hcZVfvJmKhDbfE+YCRhd0mCb6bxrodX
	 Ib+1IWJJUSj4UOzNKMtgWWNvG89KjDa3rfz0sYI0aJJ8atwHY6/8fv72OdIJi+2KNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8M/N3YVRP5BG6qjd8OiwYgAS8BdhYM7yDMPdP27F8RE=;
	b=hS7YQO6K/CdrqL3GDGuZETlrKFiZ+TihHWnewUJ6pOkKJSlVK5gD9cbnLECNe7kdbIZZ
	 DxYAfZtNCEmGz6xYoRoHqlZvysZELU5lybrXcz3FKMpSIxDPn+qiUPUr+o+XQi4jazGgY
	 8DBkmmAGki0nzebPoqFy/bgAifdgll2PGQO+w1gPdkzbXZ6jMG6mkiSuFdA3V1meF/ZRu
	 iTkBtXskunIUJvjS8ySZcZGOZYV9jyeNizA38Sp5lIrpa9mN6SncypPbihm92QzQbgho2
	 gbTj2aVD6pliEPmf+CD1UCyrbqNAmgz61R6iCqUbfS9S0yV0XiZhdylJaCiWHVWv2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bRyVr5Bn;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D562606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D562606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bRyVr5Bn
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso3013891eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796859007; x=1797463807; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8M/N3YVRP5BG6qjd8OiwYgAS8BdhYM7yDMPdP27F8RE=;
        b=bRyVr5Bnicmqsht2/c/mrsCk7g78T62kuTOnVaeKhP8mOUjZfJvcpCEAxZkyx4OkHA
         h6HB+ETdph36JBKfD2G+KNUWGhA6B1sO5rlg37ArwQZ7f/Qfw8pRtFuGUufLi4glPDdd
         2IrU+FhECI8LMBpyiiqaobo9g5jekpfaONW89KseMsO2zgLDdmlO3Ias0Iz0iYfNEUGB
         BKtoaxMWeYFV6zn2ipn4FkTlOwqs6aUxGL7FP+jdpZxz3cmXeMPFGzs7CbMy8Itiw6tR
         kfsLBxBejKf3OKdgHLj+bhlWSRxC1Zl3D85WXDrl1dyNf10VmgNI31TWr0HRIdeAzKo1
         XnbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859007; x=1797463807;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M/N3YVRP5BG6qjd8OiwYgAS8BdhYM7yDMPdP27F8RE=;
        b=sjSbbV6Fe1tiqa5Kxso0QUyARRoTWPGYJLZ2GSpcD/cKKCI1sSEbheuE097fIFNQdw
         j90pAa9UuM8TTS7QiIdNeKijM7mo+msM8Ph+6b9xqDMrOw9DAMryLOKG2zuwuoh+SwKl
         qThJHcSM9cF+gBPJg+dvcA+62T9GA73ilsCy3cN/J22yeWwKSNLCn1XaZVK4qRqFL+ZS
         tCQvB0rD0psD+JCEILY3Ka281RIiJ1J8NI0aQ3YOca3fMMFUZfll1hkRqV55lAgv//Z8
         DvNtPhC6GScbpfQozMC01wBjQtc2/TiXWn9O6HeDjsKCh0gZXiyd+wbRxavLwsb+kiQP
         v5Lw==
X-Gm-Message-State: AB4q+uHoumSqtg4d+wOF+ioRlh4NKRD5Odh7sJFSPf1Og6k1mLmHMbLD
	+WpnAGQ/mjoIrMvPRQUo3hdBwTs1xuN2zZDZjJf4d9gw7YhgdyPuf3ohfatmkjMoScfq8t7YmBV
	+Ukyf3e0=
X-Gm-Gg: AZFdTZdcEWbDHQ+P1/Cs0dCOPsvnde7JNWvwWs6+UvyTA69DhmB6Ab1C4lUneECeFqU
	n9KHv5G0Rr2dtnm9sy5iQ8EMWgzsthRIgjV4pLyTcDyrnJuIKGl0VTttwBvXTRGLJioSPyuRcV8
	z3ujM9cnu0fAVn41KILrtHJcLRZ8+Y65nMiqEW7sWohTMoI9LA5nll3YUTMPIk0mbqP4GqtUQVj
	IZjSnu/7pBx61SWfQKIl/XRiqzZ+L/Lc+l2/etUzTwY412UQIedb4ahc06oaLtm7t6VyJHxf3yg
	NELk0vF7yGH9acN8YPaJV5AsshIUJq+DrDGosIKCbi+JRBn1nHh6yjW8kl7mqqXvI6lO9vhll8s
	9v1WcGI1dd2tJEPLTWc9+aySRTJydJchRO2ozfECamuKQu0Qzay6IRhEJHhS5BYC6II67TZmZiK
	oNQ80xRg8FDiAsyncMr5yDWIYbi3REbTBzNSsOl9Ju0KiTQ0IQKzdcpC3qoOaTE8E8iECc8tIoC
	ImHhNd67cE5Qp9mRhR2XdvrY0KJf9xS8jfaRnkYFXiM+GxvZwi+fh5jIphIVwEhwRrgII3kzsJH
	E1Dd331vFPhfIt1hRl8pG7pJFAwN6ljYcO+bqRbITUe/tAwDXcL+CE5P/cEppk098G+SzMrb7IT
	0GVlb8yldViJZ5r3dZ5EkCRW72WBue/bB7Oh+PHeqeDmqw0E=
X-Received: by 2002:a05:7300:f894:b0:387:235e:da0a with SMTP id 5a478bee46e88-389bc5b43aamr3867836eec.22.1796859007229;
        Wed, 09 Dec 2026 15:30:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm11853764eec.16.2026.12.09.15.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:30:06 -0800 (PST)
Message-ID: <a6f84901-3688-4181-9322-dc610a1fb0ee@kernel.dk>
Date: Wed, 9 Dec 2026 16:30:06 -0700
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
Subject: Re: [PATCH v2 2/2] Input: uinput - convert read and write to iter
 based ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
 <20261209-nowait-input-v2-2-a255fbfe60e1@kernel.dk>
 <sashiko-outbox-259402@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259402@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 11:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does returning -EAGAIN from uinput_read() on udev->mutex contention lose
> wakeups for io_uring IORING_OP_READ_MULTISHOT?

I think moving off trylock was a mistake, I'll make it work instead. For
the next one, I'll get the waitqueue woken when the mutex is dropped
with events left to read. That will ensure that a read that got -EAGAIN
because of the mutex is retried.

> [Severity: Medium]
> Will returning -EAGAIN from uinput_lock() on mutex contention trigger a
> 128-retry poll spin in io_uring?

It'll retry, yes, and then go to io-wq if the mutex stays contended.
That's what should happen for a file that is ready but can't be read
or written without waiting, and it takes someone else using the same
uinput file at the same time to get there.

> [Severity: Medium]
> Can input_event_from_iter(), input_event_to_iter(), and input_event_size()
> use the wrong struct layout for 32-bit compat io_uring callers?

Yep, re-re-hash at this point, see reply to patch 1. Not related to this
series.

-- 
Jens Axboe
