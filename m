Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960195;
	b=iMCIrGSx2KY1iu5+GqpJ3bkYYFoY/DCEFLHkShs19YJH3ftx0yLAUFirRUeVOGhNSMZf
	 2NPBx4dZDfWzGUgu+hndy5mz21tjXPvNp0QolCO9nibblXB51+nVDHT6DQ57eFpXqAmQS
	 RXQMLs8B0Fu6uCmreN61I+CTB77blK3BKOERmd8xL+U3nkrcl735UwRsKX8jqFrNJcSgk
	 c723zaa4LJBprwwn13abMNxKl11cAnUid2+Z+aovpMQiK0OOSHDUk5mKph4SY/R66UQPy
	 xdpfsE+Z+GdG8nmz6C5uizP0OOqJnH6VzKc8WtB/NqJx/hSLtc4r4m7ybjFHgzuofEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=fS3FsJ5Lv7ds5Du2n33p7jEvcw8DGYrOOs/eqKs/2rk=;
	b=IDcl3og2iHq8R4lzdJW6kLFZihuaN9LDUppq9G4EhCOrfjTiT1q/4zlQ1kK/ojTjISHo
	 HVfoohxl83ms2SiFEeKymCcY8L5oOWGb7LS0Lue8IMF3CmHgrAzPylEPP47d8osat/OfI
	 KqM5rehecegY65kfhZp1HC2Onl9lDd6L+txI/ZLPQ8QO40UJxNe+JRhckme+JHVF+vEwb
	 7+xsvBY6lrNUo/kK4jm/Dh+B+EqfoILUFBzFzmjMsTZB3OSDNohX+Ziv72/h+KWlqhYwp
	 Il4/TUsqKQfiZUFKC3dh60LPZl7Tk/PzAdxt8tj1V2Lhf2Ttv+iFaXGY+WTEes1b4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aetsM182;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065C6606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aetsM182
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db23d8892so297277d50.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960194; x=1797564994; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fS3FsJ5Lv7ds5Du2n33p7jEvcw8DGYrOOs/eqKs/2rk=;
        b=aetsM182LFBIT+y/RHDfwkQR9qycF1BRhOwvKNZzf4DLPw2JMMia+b7c67GeOtZlmm
         fTX936bFfx3TL9CFscogskKKaaS2aPUzyPXj65SWYEaH/mWka+3TWCfzAZ2TJa5xkcHD
         FJHjnK0i3dZQnXUeqpoBPCSmOAo5Xt3lSrlaY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960194; x=1797564994;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fS3FsJ5Lv7ds5Du2n33p7jEvcw8DGYrOOs/eqKs/2rk=;
        b=VafmNLqxip6rcP2TrOKcJQjtXmaYKnOzujxh3SeC38V/qAhmPbrPRqwfQU0JC7nn4R
         ZocP1zDizjCzW7jc2e0vUJQ4AqiNPa2VyCXnnI7IbOtezJvOsta2jv6gpWWBC4rXqALk
         JybNloC0FduxCI7jK/0RN6EjsdE12a9uqBJOFZ3jRYSYDScEfSQWdAQxrxt6sTMfFWKk
         w44f2GxeVtPPoPRoShAUSf4eeVAsNm2LWJOWxGU69LzJB/XPzOnmBn6t1JuxbbCKXYTf
         4k/NQcI0iRjL2E+vsp1WAg1aMYiAUbAkwse4UeLJ0rzcjcv6/jLNbnRub7H42BQiWbiQ
         4OFA==
X-Gm-Message-State: APuU4Z+adGmaCiU1zaBXwOi0xbVgdqwTVcxZwRMOgTCQv6sD8ApFGFA7
	zMEz0Z+rPeJ08ZCqkapgBgJZurCDyheqh5i2XrPQfVE3aEbkRWtLQCIFY5Ez+3R1hOniuzBjtgB
	wKFhBwA9W4v8K
X-Gm-Gg: AZFdTZd07dNBfMjUzHJuKs/K6KiPO6ntsgfToxigBWmkdrbJRZ+G8e3YeLYpxWJ36c0
	XGgh+F4SNRvtsBNxDfeaVGxMaDyA83zs0ozqinFTLMJ+E/F1VFR6XgY9zbpk3GIVIZK9yfkkwYP
	JNIEId7AbZhcY5VYo09UB5qpz9n8RWHAGqLmlfIZCo1ItdtFPLy6Bxe1UP2xSeag03fes3q87Bi
	OCDHAmr5b+Cxxnsu1HMfPeJom64oCHJMr8Halm7Sqz0Wj1Li7I5RhFDmke52TUulNUhfKZRxFRM
	t7mU5CPdz7zpfQjV8auAPJCJQABfEnYYC/o/Q/Cptqgd5Hlo8DY+HaK5RtY6xCjJXPsUTMbBCBM
	EMXG0T7tpPb9iWc3CDcHu+/Aip7bW+uJa2+bJtljmcS2nU6VOI6UqagMKwD/6n/8qkm4z42eBpk
	n2PRgfBEjoQKn5s6Fe9H1Xzx32kaSNFoGwQ7EZQDbT4neagy6SGoWAMuc3k7ShwKrQzM62bOUeQ
	b5cEBcM4SGJmSuysttSVxzlR/ial+wQ6E80gz1ZG7SbBydrkyizNk5rk7ljt/m7Xh4cC1zj8qDM
	8aBir/vSQm77wuinH49DrpW/n/HkqNjsqOOvW69AucLEF8eYbRduzZjMA0k41QIxb3CKIx8jCZj
	N/mRHtZBM5oro4fa/pH9QJDbGgmek1VSvPoIPMKtsDG0BCKHd7qBTbaUCTO+XAVI+v13G8TL62L
	isFJkMNwQor+jLRZTjW0ZFdFdfyrf1k8xr2eQlxwBY7LKx8FVSmwtyFV5Q1x5fyp+Y+smyC7e8t
	9PJ6oG3CqH4TIbRXiI=
X-Received: by 2002:a05:690e:1918:b0:67e:64ae:90be with SMTP id 956f58d0204a3-6805014ec49mr1098573d50.66.1796960194019;
        Thu, 10 Dec 2026 19:36:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050a99c00sm650204d50.8.2026.12.10.19.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:32 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:30 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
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
In-Reply-To: <sashiko-outbox-253307@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
Message-ID: <axtvvtUrDj1iA3eX@chrisdown.name>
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

sashiko-bot@kernel.org writes:
>Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
>fires on writes?

v8 only warned on writes. v9 warns on reads as well because Joel asked for
that [0] given that the sysctl is meant to go away entirely. It does mean
that the first sysctl -a after boot prints the warning, though, and
90f3c123247e ("panic: only warn about deprecated panic_print on write
access") went the other way for panic_print a few weeks after that
discussion, for the reason given in the report.

Joel, Petr, would you rather keep the warning on reads, or do the same as
panic_print? I think following panic_print is the safer choice, but it was
your request, so I'd like to hear what you think first.

>Should Deprecated use a dashed underline instead of tildes, or be moved
>under Tunables?  In this document tilde underlines denote level-3
>subsections, so Sphinx nests Deprecated under the preceding
>Troubleshooting section.

Yes, I'll give it a dashed underline in v10.

[0]: https://lore.kernel.org/r/cgllbp7fdjyk6lcelxpooxkwir6bp4qgvavapdvy4i2ozn4kt5@ufikgdkym7jb
