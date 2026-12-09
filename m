Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859127;
	b=ITYVPIbpyo8X3fFQd6iYDU6nAMGHnvx7gylEjAXm+M6jgkV+GUUJR9dhIymP/fb65gUq
	 G4gpEEv4YZY8YaWHYetj1wJYVyyLmwzZjnG28dT8hVa4hWiioEDk1WWZu5OjRAjd3FRHp
	 aHZ3dJkFShQIF0afarWJ5rJnlHu2/pe47xbd8+D0X1CDkasm7Ky6HMwPZjdjDM3n4Pub2
	 Q7UJ7cNsFOcrDlFpZYTvHvgJDWxnsO/9vCndyMa5YwONZv/wA/leeBLnwMB2lhM7K8z8a
	 5XeMTpDQM6qXGanZiWDYzweNtZC0eDI31G6i9OjRBrSFTDnp2vsbn4uN38GXRmts8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=om382mcPFPyh+W5V6gqm9pb08pEw9Pq2HY9m7wWgeBM=;
	b=gVmXTw/bN0mfTw/zfgtYjyVcSrcuYxs41l+7GuPum1sCA9Oqr1s5kqe19R2bGE3bpd9U
	 c1xcu4vrhaxb2psutlVdvTJ9pKi7XT+yWF7oppmUKGJykpAd5Iz/dYn7pPjFgnvUNqxIL
	 7V2Z4y8/jFsQr4NZ7bYfcEwRHvHuLQEbp/Whdxrg7PpskyAOhAa6veymhAwA+UebR4G5/
	 FkVKKW1kqlf/DqN48BPt5T7fjE138uG+rvxBgIN3suRCYxZCjuxQf0GycfzHmED5o4v66
	 BQ22Ppt2fXGj1s3bt6/HGKV/IH9mKPaGesTrOCxFAPv2m+GvTavADlzxuYomBaCI9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tSRsNzcv;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D513606A327
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D513606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tSRsNzcv
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso3016984eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796859126; x=1797463926; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=om382mcPFPyh+W5V6gqm9pb08pEw9Pq2HY9m7wWgeBM=;
        b=tSRsNzcvonEnV8vUQKzuU2FDVuReZXuzVQYRvCNh1Gtn5a8grZLO5VcgmX09Thh0ru
         ID2/K4OVQ/nJIcVurm4I2GGFZepLSWIRN+m17OJJm7g81QC085b2V3YH/xMnNjp1HZL2
         sniFWOKziQvFKsjOWMrEcU5xYAVxMudJ49kiAPZCjpnBoG2Xw06LqYt9xH+CEI4V3i70
         67l83NJWyiiGsBwXFboBk/psNXmbkBwpwbscaMavY9vmaYUBbBcKRQPfzmfhxW388IKh
         dnuNcMw/ctLgIfuJl2qAT86FNEcHwPhxGRxHTI9dwPdnKC5c8L3lwS3bSXPqTayRonCP
         OQQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859126; x=1797463926;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=om382mcPFPyh+W5V6gqm9pb08pEw9Pq2HY9m7wWgeBM=;
        b=eg/pKN6ZQAJt9TahimRQlt8IVkerYP9fy7ZdxnbZAYLqzZnDiH2rASq7IwBW4uBxsB
         +4xQyVCjbDcZVo2HGnlJ+WqnXLMHciotf029xLGDzplWtGcnGvDpRnPJ73kO68QhwqGr
         aJXaEeL0vPTJDIBfOHkOnbrEwhuaexeZULfo2rPXwrCi5i+UH8XeRXyyOKTo0fh6ekVj
         YRyA5ORQFqB1eP8mC8OCeuFs9taIM2IxsZfjpx3AvnoMVNYfB8WAnX9cbwFZwTdj92hA
         ELY5tsMuk+zS1O5A0FmjRVt14BycifT+Z1EK5GQpu3Xjs1yHJlhOqieGZ0pSYkk2Wf1E
         cHUw==
X-Gm-Message-State: AB4q+uFzIZfT+LN8859I2XTJ8ISYFXAaP8WJ4lMeDL7mO7zW8HuUs21T
	GuhPwiXBlWOhh17jE7xdMsS/9FYZSNy4Dul2Piz6AE8sZA3gOOw5UoTbSTAHfg1FDD7uuzQ30u3
	O95wFGs1wZg==
X-Gm-Gg: AZFdTZcyv5wUE+CRqu6CGqEyKdSrr2Cn6Ap1fObBA8X08X3PMckdzqDEVLJ9v1aBbmq
	0z3/v/vbTyVEh1zovJgMOElhu4USqMjhDRcanBL10XbOWx+aNZEnuGLSk0VgiEsx2yUZJ9vPGyC
	C0Vx/t5KbYJi8ChOsCkNWgr7IEkDsyGCwWKFYOdm1J4yhutnO7moCWDVC7Be7wRCkz94BKq88v5
	3a+4q6Mky7mOTqKAZIPNUrMqcFEl0y4IGy/hQuJ0H2MtCIbmoc+zSnbmi1KBpk2L2gFsjGtkxO/
	SCfnB89iesawGl3ImPjQVp4sxD1u49wfzuDfcStl1/WDclyq7sSlLDUsVZ3ytgAAo7qMWkJd3Pj
	CwqWmQqwtgUwXJlTuAOKWxHkL+C9QcCG0GMb5N+/XgqNmvGD6l53lEdLpQCVtHQ1jMT1kfZLyTA
	JBgPDHNu60FZixkH5KSD9kwZVn0k/fwHZ9QW8g5MX+IXzRff1rtLIdGbFRZiBqnKynf3ktyQbwP
	K4eUYYM8UWMnnTQBCLj0eIyzgKUSXgsus7Qh3pib7wQQ/T/ZMPDv6RdKZ8LIXIa81byoiwKQR+I
	iJwOw2ry9GTogcuLUdIFvD4bkj5rNLvBOT93qGROulGwHrLdnagGKfTVMfZtc8/bqOrA0tz/ogH
	eU2UJfQIm3s6VpzCnLKtGfWCwxr9CAUcjb0PrhPMPvujUaan5cEkWmDlis2cUsrbNrXvP
X-Received: by 2002:a05:7300:4718:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389bc5926f0mr4326741eec.20.1796859126051;
        Wed, 09 Dec 2026 15:32:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm11207930eec.24.2026.12.09.15.32.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:32:05 -0800 (PST)
Message-ID: <7d171dbd-61ec-448e-b83a-46a323e83aa9@kernel.dk>
Date: Wed, 9 Dec 2026 16:32:04 -0700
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
From: Jens Axboe <axboe@kernel.dk>
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, Steven Rostedt
 <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
 <sashiko-outbox-259533@kernel.org>
 <5af87881-ba04-4711-be8b-a206e4a3d7c3@kernel.dk>
Content-Language: en-US
In-Reply-To: <5af87881-ba04-4711-be8b-a206e4a3d7c3@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 4:12 PM, Jens Axboe wrote:
> On 12/9/26 12:44 PM, sashiko-bot@kernel.org wrote:
>> [Severity: High]
>> Can calling wake_up_interruptible(&log_wait) synchronously from
>> devkmsg_unlock() allow a local user to trigger a global wakeup storm on
>> log_wait?
> 
> Yeah I'll kill this wakeup instead, and then the exclusive waiter and
> poll mismatch. Since this lock is only held for format and a basic copy,
> there's no reason to trylock it at all.

...except the copy is to userspace, which can of course fault. I'll kill
the wakeup for the next version. I'll sort it for the next version.

-- 
Jens Axboe
