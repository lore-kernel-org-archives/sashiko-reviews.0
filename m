Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738983;
	b=fPSCxAwO3cOiY/SWm2DUCqdY6pDtALx0UTgkrbJ2gTVAzk56a6YuuOkrwicVQTzAFSLR
	 UzUdXVw5l/CQXjsLXDgtrywPj//nZ7UmiBztbessPLNahCPED1UENJzecDeyMAVS4crdK
	 tIryRKugGsLFJCpMqMmEx1Ch10lmwkTo2nV4q2EnnZeDWnbYctOh9CDIkMxIIwQrHLo2M
	 Xot16+mSYaLLw6GGRYZqFBeUDM2ziJIPex3N1ZnR0B/Gslx/392j7RjyPPAEM1wrpy4Jy
	 ktf3LGybqZvU+sd3d+M74dRJPhBadWHBu9hmpFmJCJvr4sajQxWQDczuIDGxz7QUEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
	b=MLss8cdxPliTT4Dta77Nb1t6MIGIijx3v3Q7u1fzSuOJ+yOoDSbFm57W186kdgCG1/LJ
	 nMte3fGoUrf1KOna0i4Cy1Q4ahvCiN6a/PJYbJQPIqP1Lr4fchdAa3vRKvIqyxTqOdRC+
	 MTKnOECgq7R6ViNe2HdHtUp4z8eaK04AXwIuE2A4gVvSb3ImhgdybWRUO/+tM8xZJr+wD
	 yUy0vbSCAssgA9K8ZmJ8NoZevs2dcInc1gvHEf/o5PCAUsowasxY9V0VaBAl4i/iRY8PY
	 plGiq24IKXEUnSTgXvomSbB5GBNsteaBnEFIX96nv4juAd3X3s0MI+qZ++Eyudo3TiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="FG/Mzr4I";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35F8606A33C
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 14:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35F8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FG/Mzr4I
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso8234252eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 06:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738972; x=1797343772; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
        b=FG/Mzr4IXyGXtzt+3jvidLadVIYAORG4tBcCKDvT1OcH6vDlwlS+iZN1f9mRrV2i+5
         2Dsb6ZbDiE4CiKbbC9e0MsAsLk7GTkKe+pHYvCXYADNsVN76yZJ2QZMg/CIv3CNwcUS6
         X+5Mr3TPIk6TKRUIY8q34zsi795bVPt0e1tFhrjJxblBTbSTjIbDWsIT80HEhNXQQqUB
         10hrXwt56qyjTE9mt3k6Mi/hUtOduC3rWDpsOBXMiy0YO6CewubR/izcpOamJErfDWzW
         F8rgy0KSyYcGq8ftbQKbGjtqxkEX0NnPu/xzzJ6ZqHKqdaGx3WddVJhtkkmEx8uDfJOl
         /wRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738972; x=1797343772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
        b=IiPsa2uBmG7m7uibyA/pqHiIvKho+rUphyUtkxznHJKgifFJxSLnbnsrRheRpf5LA7
         QVHpUiVK15QOR/guRgPJ/oWwC6VniWXqvoXdvvDHi5dudJx2wViJSr3l9IgsZhimlAYu
         GRGElxcodMFxalyKXCk1QUqvxpmsYBL0GwvabsDty9e2z9ddVZZ9bcDo3Jjf7ytweq0h
         cyKQptJ3In+w22QDG+aTHpjiVrVoK7u/C7GnT6k9IwJ0ii2kWjwXsdT862/ylt8s3tVH
         HT9qfWqP1epqh+dnWnYm2BgCd+kMQdHl58ubi6pzeP17qM3ehDnb8fNeb5mIwXvvvLOD
         EwZw==
X-Gm-Message-State: AB4q+uGoQ/K36JkRomja5DpAEjiK5NUsH7czd9vkCdYmwFcAT0di8nkB
	MNzLV/iX0q/opArzksP3mKUxl0VCbN/SJ7u9AR+u49d0ULBvsgdkg4nrjfmxAZET+60QWKGmsNO
	B7kWSkwQ=
X-Gm-Gg: AZFdTZdIob8lvM5UXt5ZuKORT2zcigkhbr609mqUQpbziKidIZ9pBaII1fSY58E+Vow
	R+hHna206bulJlRxM8bCR29VryoTiFeuFDPGSUZ3jUhUx7eOQC9rVD+dREpFCp29RBJupW2/wuM
	WiD4hKuh+RSpWz5sMOkwoSSzpzJmJVdVpn3B3dLvEEgoRWHMX1OFc9UgDlumDfRcZZeoHOuUopp
	0snC/lIIhZX6fRbqkznuImQZg8v42ZxxwH7R5vM49UaV2GIRCW+RbdcvhWpFhlU7oGzccPWY9ax
	UA+mkNjzqvhrfZrAd9WAkFsJluhtddCSfCh5m35MCPil7s4B53nCRrQXqwkfE/VcnritjVtm07o
	aa+fyqLrJR9zN2xA6u3edGqw63IFrbT1XLwdeVfqqPI3WdLh3Mh8qZapFJEDlEhegRIAqQKPPpn
	dOiUe6H3dgf8l4MHfP/b9LKyuhF7JRo3xb0vkCq/vxEmBJHo+slcLJId6PHDTOeRlyXme43fykE
	/K76mGqUn7tWYK4QvDRruL5Aj48NnAwm5lnwBBCFlB6D2aN4OS51OlLhVCwPiwTnuKthznrQjrV
	47Fg7Zbjt1HPIMGJma/C8rbIZoexXujXZtR1sV9hd+t9miLLsdNwbVvyGKK0S3AE6p/vq2mHRgw
	/VZCMM4tmYxHjp4T9g3ll+io8//inWHBzFSaFEK2cNm0nFB0K4DOcIudhBMzu2lGt66TN
X-Received: by 2002:a05:693c:83da:20b0:386:95e7:8497 with SMTP id 5a478bee46e88-387521cb576mr13347371eec.28.1796738971770;
        Tue, 08 Dec 2026 06:09:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm57213021eec.23.2026.12.08.06.09.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:09:31 -0800 (PST)
Message-ID: <f4b11d03-13c2-4bfa-8a60-17a63030a4b9@kernel.dk>
Date: Tue, 8 Dec 2026 07:09:30 -0700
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
Subject: Re: [PATCH 2/6] tty: turn the line discipline read op into a
 read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-2-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255840@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255840@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
>> @@ -2232,11 +2199,34 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
>>  	old_tail = ldata->read_tail;
>>  
>>  	add_wait_queue(&tty->read_wait, &wait);
>> -	while (nr) {
>> +	for (;;) {
>> +		if (!nr) {
>> +			size_t n = kb - kbuf, c;
>> +
>> +			if (copied + n == count)
>> +				break;
>> +
>> +			/*
>> +			 * The kernel buffer is full but the read isn't, hand
>> +			 * it over first. atomic_read_lock stays held, so the
>> +			 * read still returns contiguous data.
>> +			 */
>> +			up_read(&tty->termios_rwsem);
>> +			c = copy_to_iter(kbuf, n, to);
>> +			down_read(&tty->termios_rwsem);
>> +			copied += c;
>> +			kb = kbuf;
>> +			if (c != n) {
>> +				retval = -EFAULT;
>> +				break;
>> +			}
>> +			nr = min(count - copied, sizeof(kbuf));
>> +		}
> 
> [Severity: Medium]
> Can a concurrent buffer flush during this unlocked copy_to_iter() cause
> n_tty_read() to block indefinitely after already copying data to userspace?
> 
> Once 64 bytes have been copied to kbuf and handed off to copy_to_iter()
> with tty->termios_rwsem dropped, n_tty_flush_buffer() or isig() (which only
> take exclusive termios_rwsem, not atomic_read_lock) can clear
> ldata->read_buf:
> 
> CPU0                                CPU1
> n_tty_read()
>   down_read(&tty->termios_rwsem)
>   copy_from_read_buf() /* 64B */
>   up_read(&tty->termios_rwsem)
>   copy_to_iter(kbuf, 64, to)
>                                     n_tty_flush_buffer()
>                                       down_write(&tty->termios_rwsem)
>                                       reset_buffer_flags(ldata)
>                                       up_write(&tty->termios_rwsem)
>   down_read(&tty->termios_rwsem)
>   copied += 64
>   !input_available_p(tty, 0)
>   n_tty_wait_for_input()            <-- blocks despite copied >= minimum
> 
> Because the !input_available_p() path does not check whether copied already
> satisfies minimum (or copied > 0 in canonical mode), the reader sleeps in
> n_tty_wait_for_input() while holding atomic_read_lock and ldisc_sem instead
> of returning the bytes already copied.
> 
> In canonical mode, if another line arrives later, it is silently
> concatenated onto the prefix of the flushed line.

Yep looks valid. The cookie continuation held termios_rwsem across those
copies, so a flush couldn't get in between. I'll make the read return
what it has if it finds the input gone after having handed data over,
rather than go and wait for more.


> [Severity: Medium]
> Does this loop introduce a performance regression on streaming reads larger
> than 64 bytes by churning tty->termios_rwsem every 64 bytes and keeping
> wait queued on tty->read_wait?

That's a deliberate tradeoff. The copy can fault, and I'd rather not
have a reader sit in a page fault with termios_rwsem held, as that holds
up anyone that needs it for writing, and with that the input path too.
The first 64 bytes were always copied with the reader on the wait queue,
this just extends that to the rest of the read.

> [Severity: High]
> Will these continue paths bypass n_tty_check_unthrottle(tty) when the read
> finishes on the next iteration?

Yes, also valid. The continuation always ended with a call to
n_tty_check_unthrottle(), and the loop doesn't reach it if the read
filled up while there's more input left. Fixed in v2.

-- 
Jens Axboe
