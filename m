Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682405;
	b=rcJrIRQ8WW0ShCgw7ajMKlLZ3uuTVPd94zlBOrkdsFcgcSBcG2MF22bTKBg0BVd7LtTP
	 Q5H4hKzAziH308LDWakjdkzz4LDtVfY2+7jeODLrrwlFf7syP+pb72MaV2S8kypA7KCQJ
	 3ALWVFKMdkN0qoN8OLLgfMFoESYZH5a7Hd2voHb9KClMwJjdZT0cANmfviqu587tJc7oi
	 BuRSRPZvjrnns6+f6orBJPRxeRoj8nzNNJbwzux2PioTfy3LfiteDhOJDhbEatSN4NKGE
	 yarLVQ1vTmXvUe7vPgo2m1bvG4mmObKYHbl0jbocKm1JoHtAJHiM9QMnN+PMUvlqkCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oiTpyoVBazc4qGZX4xw8VmfADXBwarPDcGWMmJs68gw=;
	b=1jbG8bdByFCt5hn8OW4bkEHVvC588Nb557J+0WCYxHLkrWy3syZ4wf3N40Oom7wq2iix
	 ypy0Y/MtNUgi7J+RDNXWYFcPQ41aTl47hRk51x5QOqarn1wpUPyFslirSMIWZ+S9kBriI
	 RINojFUwAUjznyLeguhJbRXqeHXYAix4cAjUMx8yASOPMWnOOL0vpsLH+VvUcEfcOgbg4
	 1Kj9sf0wrEESDN+p9aaoG75ed1f63f5BzfgQV+pFveacovt/rPJybJrWw0xCuplVKjKcB
	 Yl+vOQwU1tjJz1gZ77rXhdiIye7Uh26IOmrKYuLfkaPsTgaCAaMDMWTi6rnDswm0mvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZwAHwvLN;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60252606A687
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60252606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZwAHwvLN
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso2315019c88.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796682403; x=1797287203; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oiTpyoVBazc4qGZX4xw8VmfADXBwarPDcGWMmJs68gw=;
        b=ZwAHwvLN1Yc8smYTVQ03db+jKy0mVzRBgVAh127OSdEhv0hQZKnD9iDvLkV+O9CaIa
         7qUahC9/qVicDncjBe5zE7BFqCIjM8b/F3Q1dTwzWXTI0hm8x+bCxxsbuSZE+Ic49fEK
         8mg/S214ItyI4rNKvoXEP2xz1YEjZILFMfQIZniPSnKOJ5HmCWJxV+No65YUUsy2o8xj
         kQ67uwgbP1Ud4w2ueP+QB06PAWH/R20Xt/TZgv7nrErhFnMXFkIX94Gqqm/dj0IzwjCr
         Gfaiy0LxZcPCr3H3mR0nCIjl1ImK9SK2AZUkvurKm26HAUrFjLTxOmflJeuGi3R4fVZW
         A9xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682403; x=1797287203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oiTpyoVBazc4qGZX4xw8VmfADXBwarPDcGWMmJs68gw=;
        b=yeyIrutHlThlAvHEvoeKrQV+el8436aRdqAPdFbJsx40rhiZdrQDjrWOvhDj3hmnj0
         6f54xJ6kCgjHkzz/rW7ITftxf5uO0hUjso+11x/8n9vnEoYhBrLYoeNJ9CJEqad6MsVp
         M9O11ZpWyiJIMz5t0ZjS6a/cl75pJvYlXFU5/YkN6cY1aH6wiJBVjcOr+jTj2k926ian
         iIosBqKWPvOg6Qh3iV9c4yOnXnnjRG4JAe0tQqaS1L5CdNLbD8sCsCUX+a9yOO093CRW
         kaKBNsNfkO1sr+uykd5W4SOWZ9F+AnbTqAQPt0++HzOChQ8N3bip0g0lP34Sd7s0RK/h
         //Ag==
X-Gm-Message-State: APuU4Z9iMpQbV0HfO89RQXFV/nGXtyU0a5lFrYJ9+SQjRRlryl7SBEE1
	6uxyQSViN6pnRRaddIdgpWviO4geBS5EIzaTfK4wsfvggpBXKSZ+gq3WnY0k27QcXgfnIJpC1tZ
	FNq3ck4A=
X-Gm-Gg: AZFdTZdvLHseGzJvcEd/y5Y5yX0vR611NBeceiRaw97ho3EM1N5DxyMLdBT/Z4nfJE9
	n4GEQmlN58FrYaWyuWTWSiqR4XF3J0BLJaW8MOjKyKdVF/yNKS4+Y2UdCMYFKbxMHGpb26fqUoK
	Vg6WJZMg+SWqAaQZxKA6HtNNu871KOhMhV4zuO4kejvJ9nSerJPGh6g4ZOOMse4ZmE7RH7DhHCq
	CjEEo+rzEq73zjjPp/kJDVGo1WtJkh1pfbMKiRwGAJULz0TsB8kai5oHKvNERQc3i3I5oTTQYje
	XGJlnIBuN2Oltt913DLVL0tgJpevgBnNiihI+9qWSduum8G3Ki6Yd8PIXF2bZbeYx2k/9v/4Qcv
	eFYPYr3nInjJts9pW8zHhwJragc4l4xUSJELq0dYCuNyK1CODEISG+0udIexSfP47vg/Dc5sYDV
	IcWVH/QwwsCBa+U+U+qoTHDk5xecDaIXae7UIFhudVyaKp82A+azU2NETPMh7bfyIhKcqmA57rD
	5OTJMUlsQ4MdNehuwJtCLuTNaiAbUcn/xwzI6arqrpqbAOfspJ03VR0jCWvZr4EhQLnjLqFYhZj
	RH9wcIF+GLzP8qHwVjUPdkqM7syKT3J9H4O5E/EUxN8uOgcAmhGQLUrHKV0AMH4Xc4LDjJ3ORzk
	UUSyc8SG1JRIwBmBOkeI2FVaQdDjBEprIjPRmViY6BO8a49U=
X-Received: by 2002:a05:701b:418a:10b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b5d7107d07mr13394802c88.32.1796682403249;
        Mon, 07 Dec 2026 14:26:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm38814286c88.9.2026.12.07.14.26.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:26:42 -0800 (PST)
Message-ID: <2c8644c1-674a-441b-aa03-fa1d8ac03d27@kernel.dk>
Date: Mon, 7 Dec 2026 15:26:40 -0700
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
Subject: Re: [PATCH 1/2] HID: uhid: convert read and write to iter based ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
 <20261207-nowait-hid-v1-1-78bec4a8b6c2@kernel.dk>
 <sashiko-outbox-255234@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255234@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 3:04 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Critical] HID: uhid: iter ops break documented multi-event
>   readv()/writev() UAPI
> - [Medium] HID: uhid: uhid_char_read()/write() block on devlock under
>   IOCB_NOWAIT
> - [Medium] HID: uhid: UHID_DESTROY -EAGAIN loops 128 times in io_uring
>   due to EPOLLOUT
> --
> 
> commit 3bfc2d4e43e5babccb3b600552eb2aa43c64ef85
> Author: Jens Axboe <axboe@kernel.dk>
> 
> HID: uhid: convert read and write to iter based ops
> 
> This commit converts uhid's read and write file operations to iter-based
> read_iter and write_iter callbacks, sets FMODE_NOWAIT on open, handles
> IOCB_NOWAIT when waiting for events, and fails UHID_DESTROY with -EAGAIN
> under IOCB_NOWAIT.
> 
>> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
>> index 37b60c3aaf66a..f152a2ec8ffa1 100644
>> --- a/drivers/hid/uhid.c
>> +++ b/drivers/hid/uhid.c
> 
> [ ... ]
> 
>> @@ -650,6 +652,7 @@ static int uhid_char_open(struct inode *inode, struct file *file)
>>  
>>  	file->private_data = uhid;
>>  	stream_open(inode, file);
>> +	file->f_mode |= FMODE_NOWAIT;
>>  
>>  	return 0;
>>  }
> 
> [Severity: Medium]
> Can uhid_char_read() and uhid_char_write() still block on uhid->devlock
> when IOCB_NOWAIT is set?
> 
> Both call mutex_lock_interruptible(&uhid->devlock) unconditionally.  While
> uhid_dev_destroy() holds that lock across cancel_work_sync() and
> hid_destroy_device(), uhid_hid_stop() queues UHID_STOP and wakes
> uhid->waitq, sending a woken io_uring reader into the contended mutex.

Device teardown isn't something a nowait read or write should sit
behind. I'll make both trylock devlock for IOCB_NOWAIT and return
-EAGAIN if that fails.

> [Severity: Medium]
> Will returning -EAGAIN here make io_uring spin 128 times before falling
> back to io-wq?
> 
> When io_write() gets -EAGAIN, io_queue_async() arms poll via
> io_arm_poll_handler().  uhid_char_poll() unconditionally reports EPOLLOUT
> | EPOLLWRNORM, so polling immediately returns IO_APOLL_READY and requeues
> the write with IOCB_NOWAIT still set.
> 
> This repeats the lock, memset(), userspace copy, and poll cycle
> APOLL_MAX_RETRY (128) times until io_req_alloc_apoll() exhausts retries
> and aborts to io-wq.  Unsupported event types hit the same loop because
> io_write() converts -EOPNOTSUPP to -EAGAIN when IOCB_NOWAIT is set.

That's what happens, yes. It's bounded and the request then goes to
io-wq, where it does the destroy and completes as it should. This is a
once per device operation, and the only other way to end up there is an
event type that uhid doesn't support. I don't think that's worth adding
anything for, nor optimize for. No human review would consider this much
of an issue...

>> @@ -800,8 +809,8 @@ static const struct file_operations uhid_fops = {
>>  	.owner		= THIS_MODULE,
>>  	.open		= uhid_char_open,
>>  	.release	= uhid_char_release,
>> -	.read		= uhid_char_read,
>> -	.write		= uhid_char_write,
>> +	.read_iter	= uhid_char_read,
>> +	.write_iter	= uhid_char_write,
>>  	.poll		= uhid_char_poll,
>>  };
> 
> [Severity: Critical]
> Does switching uhid_fops to read_iter and write_iter break the documented
> multi-event readv()/writev() UAPI?
> 
> Documentation/hid/uhid.rst specifies that readv()/writev() handle multiple
> events in a single syscall, one per iovec.  Previously, vfs_readv() and
> vfs_writev() used do_loop_readv_writev() to invoke uhid_char_read() or
> uhid_char_write() once per iovec.

Good point, that would be a regression. I'll switch the read and write
side to handle one event per segment in v2. Ditto for hidraw in patch 2.

-- 
Jens Axboe
