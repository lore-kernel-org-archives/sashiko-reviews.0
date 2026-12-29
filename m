Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564983;
	b=RvHDk3Kfe/X5dEieuAdtvzPy0vlwS14cSEvzGvrL8z0umlMKLuxrLgtLsSF9iuWeChpw
	 t2rm4EaXN6e5v5MiGFNu6BLCuADyH3zaS6Ql/979b8TQFTkbeQmx5xvr2hngxEhN5/ZRo
	 wmq6E3IuTCHA4zA/bOGAKe5VDoGJmU2ZnDu9J5/PMVBTMRztpCclRpAzinHgah6Dw/Ide
	 KXOcI59KGYdaug1fHQWBlfPThchMyEYa6DlZGmWn2wh6S9MirlnVCE8YFS1+/FCfToYMg
	 rJGHimFf3aryxRmbfrh6Ldpg6o2sZL/zlF+64OmZLojhZMzCAdIpABMYJqIgfz4WiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564983;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=RuA/Fwu6gLKWUkzIF3VoeI84VRitKHpFFQU3heRe5Mc=;
	b=VS7ZWM6a5SpT1l/AH6lyH7s1DJcVN/m6wJhw3bQU/FSjtnWcKV77t6K6qZGL0ZcO3O/Q
	 iqr4BeZKLXj+jnuNKZtZNdGft2UJJEwzuOVg05IqBCnLkF6TCwiWLLaYi5GUZZXQMyhgX
	 9oNn63iK9iRs+PxPofjc8Ts0OxQsKg6qe+8EG5TnEGmyd89XJXJVovm1vI7YFplPoZwe8
	 UxXJVRNtRsvMJwAa624mXBPAsc/ZtmZ1p4siALl94dOBpSsSj0JhJEY1OpBnOx8v2xwF0
	 GyghsKseEczC6bbj6oM0VNQ81P3e5bh06wfQzPUanOUIwVbmXwucQfyPFc4QGLLBwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjOu2mWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128AA606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 17:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjOu2mWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335A21F000DA;
	Tue, 29 Dec 2026 17:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564982;
	bh=RuA/Fwu6gLKWUkzIF3VoeI84VRitKHpFFQU3heRe5Mc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ZjOu2mWCKdsnmzqkAqcrROV6Js6RdJbWMnpTWBQdkiiHZZQKwjrE7B953gpFaxRSt
	 pONoYP9a02nPBahuTdXBV6cg7vg2KD3eoPuwm4Yzy5/caXX7ClgG8n7yVD3fjnxIeL
	 LgHTyoFCDksmBQFGfd/aYEN77TGXNgLLdWkFVfND4xEFwi9wAC/tjXdpDrOYUv3510
	 JgtgvAdovVHoPAfdY4ypyNLxENaKVMt8qG8VG2mznWshU92LAfwo/hQJmO6Wyu2JnG
	 9gt+o6UvCuf0yfsZK3EszPH5UCAKg9QkL0yXPJxyFFobuCSUdZnpFULL5Jt29QEXJr
	 zWG8j524GzJYw==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8E0A8198003A;
	Tue, 29 Dec 2026 12:23:00 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Tue, 29 Dec 2026 12:23:00 -0500
X-ME-Sender: <xms:cewza48TxM3WbTN7RLDk9kR40QLJoGjN9A03HVYuzfKjk3GNxc8iiQ>
    <xme:cewza7ihcaulF9XI1k6IeQvdTUnza9m1TlKj3I8Bba6A28yYGEoDLPcyfkEOQMJW8
    VUghI_P2vl73TF74YNXhcM69Zq7bs4y8uVKEOYg2chUd8ZL2IXAEyda>
X-ME-Proxy-Cause: dmFkZTFoPw7g/g6HV6domt/7qxIfW4sRk93MWphwH2h2KcJ1l5QPx9WQowy6dawvOX5GfQ
    YbB5v6Z7O2USNWeUHtYC5rEmdU5hevBDh7uH+cr2ynfZ6kJkEBSlQVMXzKVz+wJmlTWGqU
    CVnLumdlFfhjcblrmffsCB+X4yKBAbMheZB+X2XggCptDFi62Verzgq3xlTmBReqsslgft
    osNztkpGZGyBheTrSu2nQuMZDq9yJ3IpHG7Fq9kj73igtsWaTn8hz+wDdtUwM4NO8WfSmp
    iGlxnHVCbyy34JTz6RAkEesGcuvRWwOSElZfvHc9+jKzwtGXWBANQXnfxB7lHTFBLzXAqe
    TFkEPsU8Ls7Cssw9f545su3Y0HGjGth123GNN+oDOiAWq2o9m36uEupINUjXOY+Vwzdk26
    L+uxK5dbXxk9/Z2/yQAZqu5EsT/ipCs5Qu0Y6uS5S4L66j6JuglwIHEHBe5XoHNhlTNHim
    HYCLuwIBndlebogavSMR7o8YZcOCAk+MWY3Hqiuw0W8NgFOedxWGbWm6bhc8qw3VU4D783
    OFusNg0x8kM0vznIeGcQ7LFF686OJ1Lj2eqcZHGG+Cx6pyQf1zHiKPZuZLK9IvZlfhyYVT
    TOy//0UrXVlIvmDJ3BjhH/S4E9z/5c5UYiNe3eozukM/kMHK/tgsolqltETw
X-ME-Proxy: <xmx:dOwza7g0GzrZd33kcSwymEbbtlyqWnaIKcMKcyZyj5aJhiE1RtF3Lg>
    <xmx:dOwzawPTBBss-9rc2Uonqdsnr7xd9Qm_w6_OGslfyjgMPqaxtIIKow>
    <xmx:dOwza2pM4YCrx7Xq1f7YAQNdqhITbLikfP_NxkTOnOcVy8Sehbj5DQ>
    <xmx:dOwzay5LxQoDhspKBz2K6qvBdJwopbevsxv1Qhvcb7jWrhuE4see8w>
    <xmx:dOwza0iaQgFlf3a0N3Vy5ILC-S1rsUzuPm16o5WEpjqIr8T2pNveoPf3>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CEAA32F8005A; Tue, 29 Dec 2026 12:22:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 22:22:06 +0500
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev, "Petr Mladek" <pmladek@suse.com>,
 "John Ogness" <john.ogness@linutronix.de>
Cc: "Steven Rostedt" <rostedt@goodmis.org>,
 "Sergey Senozhatsky" <senozhatsky@chromium.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Esben Haabendal" <esben@geanix.com>,
 "Samuel Thibault" <samuel.thibault@ens-lyon.org>, printk@lists.linux.dev,
 linux-serial@vger.kernel.org
Message-Id: <c4183bfe-d5f6-4c65-abba-572b334a8cca@app.fastmail.com>
In-Reply-To: <sashiko-outbox-291542@kernel.org>
References: <20261229124402.30726-1-kaloz@kernel.org>
 <20261229124402.30726-2-kaloz@kernel.org> <sashiko-outbox-291542@kernel.org>
Subject: Re: [PATCH 1/2] printk: make the braille write path work without CONFIG_PRINTK
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 29, 2026, at 17:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] printk: nbcon_can_proceed() !CONFIG_PRINTK stub still returns
>   false
> --
>
> commit b44cd00d6e234b065ca2c37bd2d5868738867699
> Author: Imre Kaloz <kaloz@kernel.org>
>
> printk: make the braille write path work without CONFIG_PRINTK
>
> This commit updates the !CONFIG_PRINTK nbcon stubs in include/linux/console.h
> so that braille_write() can acquire an nbcon console, populate the write
> context, and enter or exit unsafe sections.
>
>> diff --git a/include/linux/console.h b/include/linux/console.h
>> index b5f42844f1a43..db69fdec28b3c 100644
>> --- a/include/linux/console.h
>> +++ b/include/linux/console.h
>
> [ ... ]
>
>> @@ -690,21 +690,33 @@ static inline void nbcon_cpu_emergency_enter(void) { }
>>  static inline void nbcon_cpu_emergency_exit(void) { }
>>  static inline bool nbcon_can_proceed(struct nbcon_write_context *wctxt) { return false; }
>>  static inline void nbcon_write_context_set_buf(struct nbcon_write_context *wctxt,
>> -					       char *buf, unsigned int len) { }
>> -static inline bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt) { return false; }
>> -static inline bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt) { return false; }
>> +					       char *buf, unsigned int len)
>> +{
>> +	wctxt->outbuf = buf;
>> +	wctxt->len = len;
>> +}
>> +
>> +/* Without printk there is no console ownership to lose. */
>> +static inline bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt) { return true; }
>> +static inline bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt) { return true; }
>
> [Severity: Low]
> Should nbcon_can_proceed() also return true without CONFIG_PRINTK?

It has no callers in the tree, so I left it alone. Braille output only
depends on the stubs changed here.

Returning true would be consistent with nbcon_enter_unsafe() and
nbcon_exit_unsafe(), though. Petr, John, if you prefer that, I can
change it in a v2.


Thanks,
Imre
