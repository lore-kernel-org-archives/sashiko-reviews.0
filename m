Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682197;
	b=qgdqDfPFrTmaHQiob9lJ/JtN/9KgR93iLlidHi2ZZFVIbdD3wGo9gZ8P0FHkWubEn5Xv
	 EQ9sCpagUEw6NqR702tXIMamMZYhw8lBQFhN+eTPaUbE1SceeiW4ehJYdU26s+iaVCQMp
	 A4FQLJy4Fg9A5F9iGaw5L6jA1gCTnNoMgLbm979gZVL1FHdKeaXnad+jhXhDt7DbN5kmV
	 +Qd89O9MB4DLUAcsX/KlecZMaYGUhegbBbH6ZnDbos8/CCWh/M5NXn+uquGaYV6hXbBOI
	 CQgGBT6+An3KSrHh5BGBI+mKly3jyv3h3JP8Hn1mYGNiPrHWYdEY+5MzEt5FE9YQyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QT/ly1qZqUl+WlP5NArVIJGVXzXXDfMw+LXBGUT7SM0=;
	b=RdsYRxfpT0fI3qfQtXWgIREyujz+/EqfiPfN0OLrVFkIA7anezj5FpL5quBRXYJ2jLNK
	 zEkjBN1qU04QSb6Q+1kgNpoclf0VLC4VW/SCZ+VOFJ3IYaY8YHgfcsKfaNTD4mfLWZ8ga
	 9zdN3gNDsvs0n6+hTSTrXqh3LuTx+AAE3bhRWwItrXF/7vuLxf+nkqp6qOf2+uuFmYVNy
	 dSFABRWc7FVxSPVkdkS3uPMmLVVMvKX+NUT3s9ZONF74T1DcZQ3G+SN+D95RZY+Fn/3RI
	 QTO+Ki9MEYNOZl+gKoFGKmu+oW8CfAZS7nVP3uUzkoRjkIfAey6/rAHx3JmMiF32tLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhrtSvD0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B90606A69B
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B90606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhrtSvD0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso5918722eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 14:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796682196; x=1797286996; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QT/ly1qZqUl+WlP5NArVIJGVXzXXDfMw+LXBGUT7SM0=;
        b=jhrtSvD0p68LdAcr0yIRwIOiMDDk0Kqhfxto7kfm27zgPZAdEy+ZKojo4PXGcImgzz
         mZHclweyxvUBQ4MGoUii0SmqHNV9eS/F+0XNAGGqdHhjW0/3yrXiYHtCPG8QxXgcZEAt
         w2hCXpMNjHFFGggsv92IjwlWbBJReX90okCOaAceGVbkRv8ayoETzwKh9puXDPfFAEHV
         lX6/kEEhRojkdANT2SZeSzLEineCI1EzhfhApvB+U9d/A48AAI0qgC6CLz+lwj4NeMCj
         D/wdxh2DPMvRz9nLynDOYZ52URNwpxgrdrHb4rB0aaeC6cYCXuqH5BwFbn2T4Lho+rFC
         6DLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682196; x=1797286996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QT/ly1qZqUl+WlP5NArVIJGVXzXXDfMw+LXBGUT7SM0=;
        b=f5cRq0AGq4oQbyf2korViFqNbd/PoY2g0Y8aJAL0SDflSDqyqGJxOgdSV3eiTpn86l
         dedqpvDdVkrtfOlK4rvVyGYBvBH+yl2oqsaSPU4D8QobOM9rAuptkzBNztTvD4hgp58G
         kx7XrI6U+DVDfc16ZtopDFOAOUtYBBDS/doqKwzxj3olnkjL1q/gy3kPdO/CLgk76Hn7
         ffhTVYTnmiAkrSXNj/nHU5MoR8NzQmm+YQ9szFiZFPb5v6vW7W08zatz9d8bs0W9+Se4
         Uw7ho0tlzv8PQDEHJ7Wn5wDzjjj0HuNLjov4B6klqyRdy+kMWpGF6awK0LVG1RP+daQ3
         KWIg==
X-Gm-Message-State: AB4q+uEx6IvrZlCvr9Kbq1sPOPpP5Hauil16hOUKVnEIxpT3SQzI+DsI
	yCLK+2YqrtEPQxsfzMI5EQNw/3IGYgYgYWKb6rdUt9E0khvi0uja7NwIKGtL/zizqu71kYBY+JT
	khaKnj5Y=
X-Gm-Gg: AZFdTZdnO2BK2hKCLkPA2V/uV8IYfta5fTGjTzIbAQ/ew+NUa+FSyx5hoHQYYHOhmRP
	OFxc+SKWexHLbFqsARmLFjYxuZzNutcE/I94eQVDWQLSE/6+XUhw+zb9OymZLFh1qeE6ecbBsy6
	9LoVkSz4Vm96g/fqB8OZMAOPBOvtFUnfSbfeczRw6MnaNXOC8ICkIWEqv9Za8/dMM7cRpOK3fTp
	OMl4PvDut21rYN20UIWQZNdPQdifsQ+XfUE4aij5ZH4NMHuzx/nJBiRfsoQNYbivHTOh+1qhUiM
	7Vf3NC4mbzvS7C1zLJ0iw6xQvP5xC7AjvCN2B/ROHlIf65CzpoR8ZLsGOVXQIKQHAuuRgzBXGIe
	QQaZ5weRCIoCxGfsOS8kVc97k2h80SCqdVA+A57MVzrecSw6/eqCyQ+61wRS5bC84GvglZKzIWa
	eV1wLvNEvjWyUlCtf2SypACtsTHRi7NBzdb5Db94leo70gJfnN34M76W1q+GNGxT4TvgYwqJrq0
	x8XqHZBE5xUdsVygi1Dt+D9lA0GyKhjZE9IRLUI1wuhRoOu/5Xs9H5Lp04KIlQtokc31XeAmakG
	T4Aha+3b5KbV/e2nX3QmDhfE5xMd6xBLwVdMH/nrb8cbaE9LK660smWtcEi0WxhUyk59rS7wxED
	yIe0FU63epSIYN7ASCgW9NkmcpxXdpfj/ntVRX6wXhosxtbY=
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr11684303eec.38.1796682196311;
        Mon, 07 Dec 2026 14:23:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm43870760eec.15.2026.12.07.14.23.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:23:15 -0800 (PST)
Message-ID: <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
Date: Mon, 7 Dec 2026 15:23:15 -0700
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
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
 <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
 <sashiko-outbox-255223@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255223@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 2:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] input: input_event_{from,to}_iter() use in_compat_syscall() in
>   async io_uring
> - [Medium] input: evdev: evdev_write() blocks on evdev->mutex under
>   IOCB_NOWAIT
> --
> 
> commit e46f64960cefb67d4f0e7e19ea72a7e26d3c5023
> Author: Jens Axboe <axboe@kernel.dk>
> 
> Input: evdev - convert read and write to iter based ops
> 
> This commit adds input_event_from_iter() and input_event_to_iter(), converts
> evdev to read_iter and write_iter with IOCB_NOWAIT handling on read, and sets
> FMODE_NOWAIT in evdev_open().
> 
>> diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
>> index 8bfaaa45e0b95..74a67f57b916f 100644
>> --- a/drivers/input/evdev.c
>> +++ b/drivers/input/evdev.c
> 
> [ ... ]
> 
>> @@ -486,6 +487,7 @@ static int evdev_open(struct inode *inode, struct file *file)
>>  
>>  	file->private_data = client;
>>  	stream_open(inode, file);
>> +	file->f_mode |= FMODE_NOWAIT;
>>  
>>  	return 0;
>>  
>> @@ -495,11 +497,11 @@ static int evdev_open(struct inode *inode, struct file *file)
>>  	return error;
>>  }
>>  
>> -static ssize_t evdev_write(struct file *file, const char __user *buffer,
>> -			   size_t count, loff_t *ppos)
>> +static ssize_t evdev_write(struct kiocb *iocb, struct iov_iter *from)
>>  {
>> -	struct evdev_client *client = file->private_data;
>> +	struct evdev_client *client = iocb->ki_filp->private_data;
>>  	struct evdev *evdev = client->evdev;
>> +	size_t count = iov_iter_count(from);
>>  	struct input_event event;
>>  	int retval = 0;
> 
> [Severity: Medium]
> Can evdev_write() block on evdev->mutex when called with IOCB_NOWAIT?
> 
> Setting FMODE_NOWAIT lets io_uring invoke evdev_write() inline with
> IOCB_NOWAIT under ctx->uring_lock.  evdev_write() still calls
> mutex_lock_interruptible(&evdev->mutex), which can stall submission when
> evdev->mutex is held across synchronize_rcu() in evdev_ungrab() or ioctls.
> 
> When IOCB_NOWAIT is set, evdev_write() should use mutex_trylock() and return
> -EAGAIN on contention.

Yep indeed, will fix.

>> diff --git a/drivers/input/input-compat.c b/drivers/input/input-compat.c
>> index 8860a07302942..2aefa47d5e935 100644
>> --- a/drivers/input/input-compat.c
>> +++ b/drivers/input/input-compat.c
> 
> [ ... ]
> 
>> @@ -60,6 +61,56 @@ int input_event_to_user(char __user *buffer,
>>  	return 0;
>>  }
>>  
>> +int input_event_from_iter(struct iov_iter *from, struct input_event *event)
>> +{
>> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
> 
> [ ... ]
> 
>> +int input_event_to_iter(struct iov_iter *to, const struct input_event *event)
>> +{
>> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
> 
> [Severity: High]
> Will in_compat_syscall() select the wrong event layout when io_uring runs
> evdev_read() or evdev_write() asynchronously?
> 
> On 64-bit kernels with !COMPAT_USE_64BIT_TIME (such as x86_64 IA32 emulation),
> in_compat_syscall() checks the per-syscall TS_COMPAT flag, which is cleared
> on return to userspace.  When a 32-bit task submits IORING_OP_READ and no
> events are ready, the poll retry runs in task_work with TS_COMPAT cleared.
> 
> input_event_size() and input_event_to_iter() then use the 24-byte native
> struct input_event instead of the 16-byte compat layout.  Valid 16-byte
> buffers fail with -EINVAL, larger compat buffers silently receive 24-byte
> records, and async evdev_write() misparses compat writes the same way.

That looks correct, but it's not new with my change. A 32-bit
task doing io_uring reads or writes on a blocking evdev fd has those
issued from io-wq today, and in_compat_syscall() is never true there
either. So that case already gets the native event layout. Separate
issue. Doesn't mean it should not get fixed, but it's not related to
this change.

-- 
Jens Axboe
