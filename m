Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747310;
	b=hqUrHbEise9tmEmG0mDCQCq1u33MlK50+4JJyx/LrtFgjJN7UVxxOj8EDG5Mbs+SRuWR
	 VNWMvy6JUkTZ/EVIXl55RUzce2bQKma/4I8tSgGGV/6+Z41j99viIHbGhGxdYMCFiJSA5
	 WVh89U8s1rM9cIdr1jwJZq4Ts5mdJrWX4KARCUcahYymUBE0xx38fv6/Z6zgLvOedSSES
	 qV+aibTHy18ptXgHEuykcxaVTxcWKh7GbfSJ2voi6fOmpUbTZykjaBQDp5q8tE4+L65SS
	 zZLHesIrYBGb0J5oyYZhqHdFrSnXcg6VnGLr1FbJe//hpRYx25rbT3pxkQ57xv0sYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kXUzsxw/MwoRjqMlKhFTbcAQB1da1BMPbxEabcCRMzU=;
	b=oyZO8AmiHKq584IVd/TF0qKuEt73H/SiHBPTD3g/J+wTpuAbn6fJlgXwuHjBSenv93wF
	 78eCU+4+P2vmt9hh3j7vSvvpxe8xXMLbQOkWHqgMFzN7BW17ABEYwncXO/a2rvVdv0xU5
	 E/PUEy+lyj7v43vGqoZs8/XVr2FGHY8CmrP7YcSf4X+jNd6arTPtiIC4jsYMvvYtnxFVq
	 klsEutMthneVySqcL1JhcgZAMFQaK8cjXNBmns4lySRr6FuzEtjgx+ba/pydLhQU1qysp
	 MxqGajyL4/ajeE0sIfqbrsDArCkAIAk0Rrb0kZsSm8S0LEruXYOSx81BeD0afLtOcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tQfuBVcg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAD6606A334
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 16:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tQfuBVcg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso1493910eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 08:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796747308; x=1797352108; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXUzsxw/MwoRjqMlKhFTbcAQB1da1BMPbxEabcCRMzU=;
        b=tQfuBVcgVo9WxNcLibBpngSdUZ6wTvdGVfSl6Wt5qvQRQC2IHMwdqhEbjP2zwz/Shi
         VFVxaZ0yvXWV8SHFHkCwqPVnbbcLkvAeu2v8GjTNy44vSKdmRpbBfsMmaoewJfPlZkL8
         c0luQW15QJfrKnPPxAx/2SbiZnFelPAgLZ1Ssv6alG65PUUp4RIpMGYofUvv8R2LU7yU
         Z/BTX3vXfn1UtUk+pPgFCcPYBZiZNO5M30XiYbFXDR0Ed5WV8PdaxPgnFQp4Hc0p8DXC
         /Heloswnr1fVd3zCB6G63zGUQT6ggAmhrLe+hYtICV5gSSL08DPdjWcdGZ5iVMcfHiIQ
         6JNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747308; x=1797352108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXUzsxw/MwoRjqMlKhFTbcAQB1da1BMPbxEabcCRMzU=;
        b=q47O12/AspHyV5MLvR4DDCukWlX2tH9oB3OhKkpBH6dlF+H/9EeZEUEmPeTLfyhNk6
         iyUr9ITssK6MUkPzmqhY2stngT3bAioTaUAAtNN9Y6nf17kZ/2ate9azRv6uEJEvSkPs
         oLY6lqLZPNo89uC99oV90O655q44FsKTgUF5/ecQaO1hVIDnbCCAjsKS7JPeODPFdcxX
         ciHbBiXrdnvE6e+U5+4lG3r5FzleeSf+VteOuawj4P30/81L6aHXfp6dXt6/x07S/6Nu
         TJjzpSbFrPCCFQPqZWRw+ETbBcfadl7SviUOMhYMs9X5erI+ENS0YAT0G+7pBUS2X9W9
         2O5g==
X-Gm-Message-State: AB4q+uFrtE2CPHXYseSpDnEicXxRpuYjyVbJJiOpMR9M84flfBC6bWrW
	xVbuYACV+nDgOGBwQxO5ld5vjXUHQ7+6fl4nZFQIJxVLtSTO8R2wz8siTKLm1nxT42bLDqmQloi
	yfEqqCXk=
X-Gm-Gg: AZFdTZfwPCCLy/CmR1prfpTbga8DHzAZcnwQRDLCF163jgilDrJvhqYXVJilkY1o2KR
	3UmSg3qhwfUdz2rp+vOBac3Ipmqnl+2VMEUgz9s/wTcR85nAnAlfKt8/9ThlwOuP4fdLAAFppNC
	evNoc8aS2i8bTuL7+bTeJEnQ7aA72Kfz+QFUMgAIwbhdnDXY1sVFDd0Y/9zPs1g/4hFspx05Kbk
	AJF+bKpzBt3xyooEU7QiqLBhypy0LaJFN9CzKjC/S1sDq6LhWJKQWk1e3Z8dk0GyddDUUhMWyBX
	5vRUmdPjV637r52AEwxI36BnNj7O29VeeqBi4vbzHGov/EhH9HjsFJwvgyuDoMLPaN9WUw3kBz3
	yA1r9AGQEDXOZOwkycR162Q2iCNohzfb/tZgQxyKGkmLMHhiAaIVyJ3xWn4ABCvkl4qf+d2JfXs
	G8v9PGP2jMDE0WQg8+iXYvFxUUdCRGXJshtLBuriteV3Z08ON0wu7Y4dbZ3Y9BnFRswUGARLxYa
	W8RMQsOOm0wyZZDj8Qnl5pkHOvm5kZwrkhRXrezQQc1px1rEkMT629iKdKE2InUUyvaMlBz2PeD
	avCsCplnAd/qMARopmgcTmOlVqOCNH9bnemGT0i2tHuaWkXapwAba+8BGkSQpNl7Ys8hDN2uFwI
	PCV1TWp9Vk+OQuc0MbwfCLlzIZdQkwZGbETWj4bO7V83z6xNauBkp7KQDndkkg5W8TH3f
X-Received: by 2002:a05:693c:8955:10b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-389abec5aa1mr2755425eec.8.1796747308092;
        Tue, 08 Dec 2026 08:28:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm88230239eec.18.2026.12.08.08.28.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:27 -0800 (PST)
Message-ID: <9a5a209c-b52b-4e3f-bb35-92aa62ecaf7b@kernel.dk>
Date: Tue, 8 Dec 2026 09:28:27 -0700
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
Subject: Re: [PATCH 1/2] Input: evdev - convert read and write to iter based
 ops
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-input@vger.kernel.org
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
 <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
 <sashiko-outbox-255223@kernel.org>
 <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
 <489adbe40aec601c50072a927bb419d3@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <489adbe40aec601c50072a927bb419d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 9:23 PM, Dmitry Torokhov wrote:
> Hi Jens,
> 
> On Mon, Dec 07, 2026 at 03:23:15PM -0700, Jens Axboe wrote:
>> On 12/7/26 2:58 PM, sashiko-bot@kernel.org wrote:
>>> [Severity: High]
>>> Will in_compat_syscall() select the wrong event layout when io_uring runs
>>> evdev_read() or evdev_write() asynchronously?
>>
>> That looks correct, but it's not new with my change. A 32-bit
>> task doing io_uring reads or writes on a blocking evdev fd has those
>> issued from io-wq today, and in_compat_syscall() is never true there
>> either. So that case already gets the native event layout. Separate
>> issue. Doesn't mean it should not get fixed, but it's not related to
>> this change.
> 
> Before and outside of io_uring, all evdev (and uinput) reads and writes
> ran synchronously in the context of a userspace syscall, where
> in_compat_syscall() was reliable. It was io_uring that started executing
> ->read() and ->write() asynchronously outside syscall context without
> preserving compat mode.
> 
> If evdev is going to be driven from io_uring, whoever added that support
> needs to fix compat mode first instead of piling more on top of a broken
> path. Note that we can not just record in_compat_syscall() at open()
> time, because a 64-bit broker such as logind may open /dev/input/event*
> and pass the fd to a 32-bit process.

Yes, things with ABIs that didn't factor in 32-bit vs 64-bit differences
(like evdev) that need compat are indeed broken. But we need the iocb
conversion done first before we can fix that, as the cleanest approach
is to carry it in an IOCB_ flag, similar to what networking does for MSG
compat. Hence this is not "piling more on top of a broken path", it's a
step towards also fixing that.

-- 
Jens Axboe
