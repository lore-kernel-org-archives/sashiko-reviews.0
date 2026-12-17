Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546544;
	b=KP2Ll0sDtrolYSB3QsGKdLigZHRkv2sVmOfEwN3aB6ygbown+LbgCD9ytecEAsn+9pfG
	 3gBuAk5CJ/9MbieDKzFD70Kj97gicLY/gT3VpDtgsWgkJ65Fo0W/wxhyRGQgPGK1D7E2o
	 NSC9KMRuerXu21/3zR+lxHfMVLqLKCDy7PqVt2qtSl8s21Jyv9xtKx1/M/abcnPqCVZXy
	 7wJwrvFHxz1ONu2hQowsdYbCehz6BjrfMC6pqKWMEusVuQwsCR0VS9RvJDAUV47+nqqAP
	 oR2C0bkrdtL5xEztbNg3Ss1Vx54dNeED4ouvCvcvMBIyMqFnC+LjNLC4q92OsHX/5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=rFVkqDaoMU7QelZBBFZRU1GdJ/4xD4HK7OsIgU/ZatU=;
	b=MzDD6pgsxl2MikiTHnGB9r7YMGRPAkNIGZgDbTWHSCXmpxjaO99n0f6sMIH6JoWzcYoZ
	 SAaNEV24bNRGzcklxfHrklsxk7WjXm6CQoXK3aXHZjGy1fi2rVQpV34Pokk9sh8gh7c3J
	 LxB9Bf8WdkHYhw06CSTJ2f+fk353Ux+LIExLFbQxUgGEW6hs6yss3jIlO979icBmRQNNQ
	 hSg4d6wg74BXH7Ij+6hTC8o3s2+SnPKaiJrI0YLYGJQ9QdCrvI8nm0BvU70VM8iFH16QA
	 wKh2Qm18NCkXWUH0Oeu6xNr4KbDsO/4ay0nZ9gz3iYY6W1TLUIhz6pxCMTrXjFEq/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JZ5c44tp;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A578F606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 22:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A578F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JZ5c44tp
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so775785f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797546542; x=1798151342; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rFVkqDaoMU7QelZBBFZRU1GdJ/4xD4HK7OsIgU/ZatU=;
        b=JZ5c44tpAQbzyCjurxyvuWJ7z0Y1zB5SxSYw2mmMmLPyBOTbzSaLqFypmpfOwOLhMp
         0acApDwM385uScpMicqnj+/8JsOHmj0DtVEz+SwJhiNipSq34bgqVr30XEMnA2VU3c/c
         WHRiPxs2ZiYOY5NYw6AnRcp4T73/hgft/0OkE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546542; x=1798151342;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFVkqDaoMU7QelZBBFZRU1GdJ/4xD4HK7OsIgU/ZatU=;
        b=1frsKuToP+3ditnLLunO8JVbuBnbzqd+d61MKm68mJe2vcDkCSHwVTvrN+AajJZF0y
         Z32pdqQvjczE1KpkGKES1Y3zQyA+ty04TukGDnjMvlnwJQT6zUSJV0+TlNIibqRmGyK4
         LRChyqsbbCyBrxE+5yOSuLDVM/f1N9CtdvRd4zdpjBXVuyikCK4S+hoUo5ofpKtV9UUg
         kW58h4OqP4CBCdYdRgHkIFfhoy+4980wDCZP9MZ930xY2CX++h08b7bs7bJ2LugvQMpf
         a1XmX09ghimDrf0yz9vU7d3Pjzcdbwjci5S/zzpVoyfyHVJVZkDyH/9hFILC6cEEVl2T
         8mfQ==
X-Forwarded-Encrypted: i=1; AL+hErGW6CEXlVq2zNa7HE8guhovcJNj/FKu/Pj2pXbXGZU9iWoyO1yzuHu2xe56H57Gza3+FMqonB85HNDFGVW/PGA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFx96pLUtJJC+uBOvzIsJ2eFlwzVnbGgxYunKxLTSpExAimLZJG
	oafVjqn0rZMDcrTsfRgrJ2pQ0L9WWjGH0I2RHAkFwUPkdD32fXU9Jkwp/BePkG8nmWs=
X-Gm-Gg: AZFdTZcsrEm17m/Q2xQ/VE/qRtSjfyNqPd6MRmLKNIaOtvxOURkZQ4QnF5nW+aLQTqy
	71J+QA8Cr4MNHwVhe9LTTGJMsYb0sDbNXtUDYWNFJBR5ZCths9kkqwSvo5mM722SaiST2yl3f91
	lJKLVBWWLFLXa8N8yuWC2Cfzv6lWpqt1h8YypFAPIAp/ZtTF9Cj+5uABUSZN8MkYltz54FghlPR
	NHDqEpDlfj+gt+yi8ZnoxCTCNbagYv084w01T+ankQZDGIMXIBKhY4tql4+BZ7gmboLEYi61GGY
	TIONMFyUZGCCMGoojNOsBJEcvggyZlNx6twyOpw1d0H0jRQTJB+DGhCMsARkYQSxjG5DfeJOTVd
	ZdpK9nEbZLjXYdBe3tEF19igo7lP+gsO83APHIjM99VB8fKjZlJuflt+x6cX8fsCvzwbMa0WP+d
	H8bMZkHGIROr7Gx9t6v5dYdrg/tasUNbtK+TXaNKaz4RMZpZY0TX0gb292vbaABGcwOrgQDc5ED
	VxBNdcY5/HCd5xc52EDGHp8ElktNvDTq/yBl2+yE6VEY2hyDQcOuD2JiO/5hu7Fd2C8GJfoBEUz
	BNbhe6eRft0I1c0fhvKRxwbB8b/5Ca339fyIYj+oJXL3Mt9WTCBc7ywlPPOLGQKBFSUYpqVeX9s
	IPReTkH7htZCCK8JK6m7qatm1Gq1PUc441bZqxvZEvPqy/kv6VhPLU1mLgXViVeMQhU/GfawJpE
	hpYqptZz8O5+8tto4kYRIFzmBEuumweCcgJje1JnTqtgAiMiLnEis225MQiq8guMBFYohxOHKg/
	nWUt0pqiZ0QZlN5csGbXHIL6yv73TFaXF3Go/3yXqwh/kjH
X-Received: by 2002:a05:6000:3109:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4ec1d79d241mr5838217f8f.15.1797546542075;
        Thu, 17 Dec 2026 14:29:02 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm15504827f8f.33.2026.12.17.14.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:29:01 -0800 (PST)
Date: Thu, 17 Dec 2026 22:28:59 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: David Laight <david.laight.linux@gmail.com>,
 sashiko-reviews@lists.linux.dev,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
In-Reply-To: <ayP0iyF0WFnGkmYj@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org> <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz> <20261216163448.523dacd7@pumpkin>
 <ayP0iyF0WFnGkmYj@pathway.suse.cz>
Message-ID: <ayRiK1_xa-8Frjlp@chrisdown.name>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi David, Petr,

Petr Mladek writes:
>> You need to give people a chance to update any startup scripts.
>> Especially if they need to be able to run old and new kernels
>> with the same userspace.

Nothing stops working with this patch. It only adds a line to dmesg the
first time kernel.printk is used, so scripts shared with older kernels can
keep writing it. We don't need to have all the answers about deprecation
now, years away from doing it.

>> Even a message might be a problem since the level might be being set
>> very low very early in order to avoid too much data being sent to a
>> serial console.

Perhaps we should override the loglevel. I also note I mistakenly printed
before the new value is applied, let me fix that in v10.

>> From a point of 'not breaking userspace' can you even remove it?
>
>Honestly, I am not sure. But the /etc/sys/kernel/printk interface
>is really horrible. I believe that only few people know what the 4
>numbers mean and how to set them.

There's a fair amount of precedent for removing a sysctl after years of
warning about it:

- fs.xfs.speculative_cow_prealloc_lifetime, an alias for
  fs.xfs.speculative_prealloc_lifetime, warned from 89e0eb8c13bb ("xfs:
  restore speculative_cow_prealloc_lifetime sysctl") in 5.12 until
  21d59d00221e ("xfs: remove deprecated sysctl knobs") in 6.18.

- vm.nr_pdflush_threads warned on access, reads included, from
  3965c9ae47d6 ("mm: prepare for removal of obsolete
  /proc/sys/vm/nr_pdflush_threads") in 3.6 until b35bd0d9f8a8 ("sysctl:
  remove /proc/sys/vm/nr_pdflush_threads") in 4.15.

- sysctl(2), which could also set these four values through KERN_PRINTK,
  warned from 7058cb02ddab ("sysctl: deprecate sys_sysctl in a user space
  visible fashion") in 2.6.24 until 61a47c1ad3a4 ("sysctl: Remove the
  sysctl system call") in 5.5.

Removing it will take a while for sure, but at least speaking in my
capacity as one of systemd maintainers, we will certainly help as much as
we can.

Chris
