Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546734;
	b=yH80tcfwSxqML2tPjEElwF5+Ws3nrj7k8stmBdfVfR2JSF9sj+8eiNyhBdtMdnig1nht
	 lU3DufSCE6BMApRniN/3/w3uYhUgNQASDRjemZ+ekDuhOSaM4srx1JJVSZSv89q1SmAPr
	 /uO/z8ijFyWJEpw3bZT584hF9OXAlJA2X21DlYZPQhin2SqIJjY7Ttyvxhe3wEP53ohxi
	 /3v4boHgYromlka/V3K8IUXgu3loB2cbFY9fY9erlkWyzICl6R4gAOMg9sly+ifLuT6Od
	 tqSToeU0esrhmpMMoGYEfsnpdKIG6824gTNHai4HNsXOiMlHIYeXR5gZ2QG8QdzpYtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8zMDjem6/hytRYEzTMuCkGL9/U1poKHZr1ByQWLPMFQ=;
	b=zKYj7J2X5LNGbp5Vx6mA/jeBZQbjfyQFbIDOzTGYiO2UB8iykaT90m8/GCfEBZksr7cM
	 5WsYQSf4jTomdSde1X9fu5U7dWpzkjsU6HMrr1vSIHYtstAIQCDLghVhgA/PlFBCSCazM
	 f+EMVxU4GIfpINfeg2KPEXtVPkc6mdNV1wQhzsszwJBMvufwe2+4rHFsY9ATO8xnJ0fef
	 4FWQJZfGJSfO3oOGNZv2lLAbMT3FFqilfqSmJeBp8RGS/goiiMUbF9DG8aaorXtVH5F56
	 VsLeGzzD2SoFZlNOqpqD6YFCOC08E7DV1NF/E0FoXu3bphJq0FTUdkTVwQ06Bqdi0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvcTPifF;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA7C606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 22:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA7C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvcTPifF
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso511399f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546732; x=1798151532; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zMDjem6/hytRYEzTMuCkGL9/U1poKHZr1ByQWLPMFQ=;
        b=RvcTPifFKzwa7Q5x1ixiT3hyFYZ5AKi7KabUIk5CkVP6akxfzLCuqW59jJcEq+0PY6
         /r1iUIQLrypN0Rq6VnE7yHspbe4nv1Z6sEqSpq8pXUiD2ZfBkW/0iXctwhsBwlaGZlEg
         vI4cGhqdflXQ7rX++CBTgvfbSZwfLeflNumSx3ilytX5xRTxMjdFrZXIXWmIZsyBPs48
         FQBINvqAv+ybcIxuFSxuV2cK80SnPA1+PL+g+DKYgPO4r1HvEC0ntB+rzwlwa/b2Kcvz
         6rj3raCdz9pRxaoMRxSKVFNVxdfnBeI/fAggQ62onitaYX2k1w7eYPxDYKyLT3oAN/OF
         MAsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546732; x=1798151532;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zMDjem6/hytRYEzTMuCkGL9/U1poKHZr1ByQWLPMFQ=;
        b=s3s0iMNhyW8wF8ONjW61plZs3ez9UPx9bPwafvORUBwcDLUYJzUsCpuiaCY3teh1Lb
         4xqQ7Rk2SbGdUcokr6kusE1m57gZH1xIMqZW3w0AgtpF9MeHNihXjrWjVHg7QQ3qYfix
         3bxVzF+gJjmjx9OxhQUFY8GwkuNNrwJ92T3kHyCUWqJMZi786uuB007HZntpwjFJTBSG
         0UIf7Qm+mAN/CdDcNA4r5UzCTX/rTLm0CJrSlM8uS6um75tNEkmElozDYoEaVxSvP/cm
         ddFrxJ2h8O9Z3t9G3OHnD7Pe7yh0K2FB1tyeFwTGtR3qzlvsvIR/hTfvHfAUQVO02/Vv
         HTsw==
X-Forwarded-Encrypted: i=1; AL+hErFGZqk2w32cQjd/4DRIJkRd42qj4q1jguBbi9VJhsNYMhHaqOddQkL21vLsQjHmiTb1wk2SWtw8mlGtsRYxXfw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjLomUNpzbG3C4EZrMRZsgFIYfnmEaLemuVXFfyPMJgSO+JKa5
	IjDxZOLGxtsJoBqJ6NIOlN1nPQp4q75+DTuHpBCGwmlhlbuMgvEMcUQ7
X-Gm-Gg: AZFdTZeWCyT2iVx8Dj0mRYGovMg5TKLksptYlHj/iWYpOgSyWbj8uNJWyJMwNhNDNBC
	MkZvh6dfj0QvPf7BHmExhOzPEkWFI7aNC5HM9yNXsBFLhR+fdhg6c2HxLQfU95QWAOKzt+qxx2l
	Gb+/COCYLWZAP/Yf9Py28Udc87xkF8BP0VM/ITn2OejFGzEGsHlDDHAXB59FuCaq7OHQYqnJH1L
	VQTeXU2ryaLgYFV7/JDBvsT3c9jZANMhSB8sxh9gqOCQIvSqGPIDWWZHTCYwHcrh2fTQ/87TlFs
	PL0AFKZOf/lJ51Mxu/UfbhrREPbg1GVrg35PUlpEwC2eE00ubAknWDnxoeluOOisx8P+YeALKrv
	F01pvzNecQ+jVUNMKr6DWcRFp+j6WwZ7go0f9tuDpI8UNHhrgNDplG9xYnv+AUuZ4TsUeOXnruM
	qCHCr09Sr40h/+Of6spHjpx3kG9S3vs9myeDqlKmi0V4izxH05NvGqOEYsgtC6ib+aLwUli1+Yh
	W1YgMhywJTjGakVvHYXCQxGkflkzbeuT83YmPHTvIDeoCGnN/109us+BgRXkg5lGxLzO+T9SZ1d
	Y8J/rDaGxn8FeVothXrsi29U0O5E13UbOUsXJTb0DfkBCDp0eHnmUkswamZ6Qz6BlJXc22Ea8Cv
	CsAroUkiIlLTXjFPS1qgsUPrszYdl+VMq
X-Received: by 2002:a05:600c:8b74:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd9e0be438mr54974945e9.14.1797546732104;
        Thu, 17 Dec 2026 14:32:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm1247670f8f.29.2026.12.17.14.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:32:11 -0800 (PST)
Date: Thu, 17 Dec 2026 22:32:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Petr Mladek <pmladek@suse.com>
Cc: Chris Down <chris@chrisdown.name>, sashiko-reviews@lists.linux.dev, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, John
 Ogness <john.ogness@linutronix.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Tony Lindgren <tony.lindgren@linux.intel.com>,
 kernel-team@fb.com, Joel Granados <joel.granados@kernel.org>,
 printk@lists.linux.dev, Breno Leitao <leitao@debian.org>, Xuanqiang Luo
 <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <20261217223210.35aeaa5e@pumpkin>
In-Reply-To: <ayP0iyF0WFnGkmYj@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
	<7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
	<sashiko-outbox-253307@kernel.org>
	<axtvvtUrDj1iA3eX@chrisdown.name>
	<ayKNH7ysjjCKWmzb@pathway.suse.cz>
	<20261216163448.523dacd7@pumpkin>
	<ayP0iyF0WFnGkmYj@pathway.suse.cz>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 15:41:15 +0100
Petr Mladek <pmladek@suse.com> wrote:

> On Wed 2026-12-16 16:34:48, David Laight wrote:
> > On Wed, 16 Dec 2026 14:07:43 +0100
> > Petr Mladek <pmladek@suse.com> wrote:
> >   
> > > On Thu 2026-12-10 22:36:30, Chris Down wrote:  
> > > > sashiko-bot@kernel.org writes:    
> > > > >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> > > > >fires on writes?    
> > > > 
> > > > v8 only warned on writes. v9 warns on reads as well because Joel asked for
> > > > that [0] given that the sysctl is meant to go away entirely. It does mean
> > > > that the first sysctl -a after boot prints the warning, though, and
> > > > 90f3c123247e ("panic: only warn about deprecated panic_print on write
> > > > access") went the other way for panic_print a few weeks after that
> > > > discussion, for the reason given in the report.
> > > > 
> > > > Joel, Petr, would you rather keep the warning on reads, or do the same as
> > > > panic_print? I think following panic_print is the safer choice, but it was
> > > > your request, so I'd like to hear what you think first.    
> > > 
> > > I prefer to keep it even for reads. It will help people to learn about
> > > the new interface.
> > > 
> > > We could always change it later when people complains.  
> > 
> > You need to give people a chance to update any startup scripts.
> > Especially if they need to be able to run old and new kernels
> > with the same userspace.
> > 
> > Even a message might be a problem since the level might be being set
> > very low very early in order to avoid too much data being sent to a
> > serial console.
> > 
> > From a point of 'not breaking userspace' can you even remove it?  
> 
> Honestly, I am not sure. But the /etc/sys/kernel/printk interface
> is really horrible. I believe that only few people know what the 4
> numbers mean and how to set them.

I found a sysctl.conf that I think I wrote that changes the first
value to suppress INFO messages.
(They were taking too long on a serial console.)
But I might have looked at the kernel sources...
OTOH that is an embedded kernel that will probably never get updated.

Is that one of the few places that passes a 'vec' to dointvec?
Having a wrapper function that actually validates the numbers and,
at least initially, only generates a messages if anything other than
the first value is changed might be more sensible.

You definitely don't want sysctl -a to log anything.

David
 
> 
> Also it won't be sufficient when people start using per-console
> loglevel, ...
> 
> Best Regards,
> Petr

