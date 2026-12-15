Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350915;
	b=nSElXB5v1hMPDywGpjIlOY/5miIcgMNCW2CrHKnvF8lIo0mqlBbEjLvUKt/fRk782mjS
	 n24hjx5+0Rm/xqkJtgiLWVNC9CnJfJUdmTdCzufHkclXJOPx8fItpcl4zvqDQj1eB3tvq
	 HKxXDNeSysx8lDLApXavcWivjeUW8oy4N/ereRN4ksNnGDHstY9oguwiXi3BEkR6naRC2
	 3O+15hl0m1AP8UvmQyEO1lji/w8YCRzsYk25fwk+zZZYfZO9Z4FarDL8y3yTUkJEzj/ik
	 zkpRng9JhWW1OQEaGQlkeXVmeqV2GLe21uyXtlkWulWer8I+b3uPBun9f/K1vAT/Sqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=p4Eqnu0toYl/Y4EbvOlunY4oHrkKSr0sWQBAjfVPRMs=;
	b=VO1ILZHDVMA04GL566QgvY6953AuTswU/U1mFkDplzs/W9MkbKia0FBn8BIKzXTt06Z9
	 FyiujkTWlubJLegEmpLu7iK6KWegY9MSz/E1ZLzJwrXI4my3IBBrmq01aql6DCPxS4IWf
	 BEcM0sFiNODtX0tQ3WGokqDiN5AovYkt/GCGeQILYzcuAujv1hGgFdUjdH0efYJooZxx4
	 BoQh0VeMSX/k8eOTRzYfGo+OrdpknQQ76gpLfgaZ6genHMAn/XDqUm1t0IVGCZDcGFD4u
	 RXtV67zTn3HfJe4tXc+CWE4+Eaq5KyEfKTq4QtPN+g0S9C5oRfT7SHYJatFmSATrt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CKETKNGL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC6E606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CKETKNGL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3edaso648358f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797350913; x=1797955713; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p4Eqnu0toYl/Y4EbvOlunY4oHrkKSr0sWQBAjfVPRMs=;
        b=CKETKNGLPEwrMiBCOlpXCcqSQYIRc0Z2Pd0I61VYQD6gJcaNzhnIYg1q89NcNHyZmJ
         iPHWhKx3QrZ2nbsqW3MvZuvuj6OxpG6bBbeU7qPeLC70yWPEvORQlm2xuoyyLWCB7NZz
         UWttOqkI301P1hQ5NrBtIkDiDqRtZu9ZK0Yoazxo0Ae7ZScevJLDDdWvsVRCrlSPTmYu
         X/ReJFRDDbouTVp3rTacJ9nWaglCHNMnAB+ac5au7PKDY9x5q3jfHtsqLJNjJzuGLwb9
         clHm4Ni76ZCtrxmuIlRsEH6SXPJAX1TO58qwgXM0plqa4cQKCZTAupYklra+vwkIhaQt
         qECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350913; x=1797955713;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4Eqnu0toYl/Y4EbvOlunY4oHrkKSr0sWQBAjfVPRMs=;
        b=2mnyBIDpinN+j5OqXPNCO6tuPQIQg9BiphLXPlQAq/SV7xuZThHzi6P41bx3QB/nRW
         hYCOOD2SL9WuiMFoCZbXRUr/iLF8u0sh6lwSi7g34UhZVnrT78fMOhsYXoPeHDHcwX3/
         ydmpagNugWTajWcKYLK9SNaMhTaT18CUW5tAG65PRh8rn71rmy2nodUk6d3i/Vgon7oT
         EG683fNQUC8IkmJhEUyXl6XF6XDA3hJTTUGg9D0JWP1o167g+0HP3iy14cdi/Eblh01L
         6jVwmfBmLX+bsywvpV5zmFPFeMrkJJ9C85yOgYI0c9yGEjC43InPtw+a7tY9+dRN3zNn
         Li7g==
X-Gm-Message-State: AB4q+uE0T3VL0ZgZabWvAfid0ty1ORRNCg4pQCxG9S8bRzwr8OV3bkm0
	DSSr57xmgqNjBMdVlQifTq/4F7cwytbwCFPc2ZtGGOSVLi3EwLuo1tb6JPjnSpHXcIY=
X-Gm-Gg: AZFdTZdZSJ1gljpgwRtKm5d68h690IKAFe9VnsvwBcNRn0QyBBdEE9m2eniiucZtAzM
	wViNHkaaogPUkZDBJM8F1gFpc+l3/Jxdf6ek7tzazkihjcvb8RFOdvrnRZ1MpL0wsyOFC+8GCwN
	4mYlfDfSwAlK8hD9KVxBjQ1n9lB+SXclv2cMUI4BtFPjB6NI6sm0+ftG7+Gukd2+ze3seg12HP4
	gyh1RTAbO2Szu6KP8HHs6JQ3b3XwLYQLBsaNQg27Uf02tLxqjDTJZnZuc4Hq/S512tRXpQeJ/3i
	zvGzxXRBu27qOm17x9T6PNNwqMW6qGGTEEDvanpeA25WQ2qneY8OwiXpe5JsZnU0K0/azkagWSA
	KzvPc8vak1P9EtXlQkJAT2d496nRcyBoIR/cTPU/pstDqF4B9ZZVQMkPofNyf78FI2szfhUG3hJ
	ws3G1+skZDbcPcedXrdDWjf6z8WV8S5ixp4xERDuJNlk4jGS/d8AChgM3f5EhNKW9IW/+JTl5pw
	H5PvCZkCpwT0ZsipKJTOmwcNELyT+VZPLv7REoAj5e0isJJqDgIVr2SbqDX/RQHeoXQR+aR27ur
	ldlTtk++QCyUW19TcLZaU61lYRt4Li539cwLEs4FRKXgxV61VUqgIZPeGnHOsWK7Bu0=
X-Received: by 2002:a05:6000:29cd:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e909e02230mr4403833f8f.6.1797350913203;
        Tue, 15 Dec 2026 08:08:33 -0800 (PST)
Received: from pathway.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66cb03sm3866206f8f.57.2026.12.15.08.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:08:32 -0800 (PST)
Date: Tue, 15 Dec 2026 17:08:30 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
Message-ID: <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
 <axtvtO-0BtVRlwSM@chrisdown.name>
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
In-Reply-To: <axtvtO-0BtVRlwSM@chrisdown.name>

On Thu 2026-12-10 22:36:20, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Do deferred sysrq workqueue handlers miss LOG_IGNORE_PER_CON tagging?
> 
> Yes. Only records stored while the handler runs are tagged, so workqueue
> handler ones are filtered like any other message.
> 
> In v10 I'll tag sysrq's own work items as well.

Feel free to ignore this for now. It is an existing problem and we
could handle it separately.

This patchset is already solving many problems. The feature is very
userful. Let's not block it by fixing all problems in the touched
code. ;-)

> >Should printk_delay() and suppress_message_printing_everywhere() also
> >account for is_printk_ignore_con_level()?
> 
> Yes, I'll apply the same floor there in v10.

I have got a bit lost so I decided to make a summary.

There are many variables which affect whether the message will be
emitted on the console or not. I would split them into three groups:

  + global:
    + console_loglevel
    + ignore_loglevel
    + ignore_per_console_loglevel
    + force_minimum_console_loglevel [*]

  + per-console:
    + con->level

  + per-message:
    + r.info->level
    + r.info->flags (LOG_FORCE_CON, LOG_IGNORE_PER_CON)


Now, we are making the decision in three functions:

   + console_effective_loglevel() / console_effective_loglevel_source()
       + console_loglevel
       + con->level
       + ignore_per_console_loglevel

   + suppress_message_printing()
      + r.info->level
      + ignore_loglevel
      + force_ignore_loglevel [*]

   + printk_get_next_message()
      + r.info->flags (LOG_FORCE_CON, LOG_IGNORE_PER_CON)

[*] "force_minimum_console_loglevel" is proposed instead of the
    console_loglevel manipulation in syslog API, see
    https://lore.kernel.org/all/ZzM0T5b4uKIN0PM7@pathway.suse.cz/

It would be nice to do have one function which will give the answer
whether the message will be emitted or not so that we could all it
in both printk_get_next_message() and printk_delay().

suppress_message_printing() is a good candidate

  => I would pass all needed information to this function, e.g.

  bool suppress_message_printing(struct printk_info *msg_info, struct  console *con)

for:

     + msg_info->level
     + msg_info->flags
     + con->level

Note that we have the struct printk_info even on the printk() side
in vprintk_store(). We could move calling printk_delay() at
the end of this function after releasing printk_exit_irqrestore().

That said, this will be less important after we move printk_delay()
from vprintk_emit() to the console emit code.

By other words, I do not resist on this. Feel free to ignore
r.info->flags in printk_delay() in this patchset. printk_delay()
is rarely used. We could fix it later.

Best Regards,
Petr
