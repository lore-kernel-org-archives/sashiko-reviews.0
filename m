Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960179;
	b=u+pJ9mW1otTDAnNWc3f5sN2d/MJ7MepYVvWTTItltkzUErKZC4jM11FzlPW+UaB9xjeW
	 b91uh4SM9aI3hD6dbNU4xvc5Hf2NYruuyW5UJkZwk2Fe98qq/mNordoc4zuWIIxyKhmbs
	 Txmzmy7UGfw1pYsV5RJ1vnnZVjicyVhyrjKnouOSnBfAARUYRqS/fMO5xqwU/WrcUsXhH
	 uxh9Wk+IWw2itzxTH3Fk3Pp5th4jr2niUK0xevAzpw3XV9eAzt8YQ7hlF6oFywjSQ1CL9
	 HHPTEXffsNg2jxJwJS3SaQtGfEd4fpzSEctwpNKiDfAYE6Q5fOhwMY6w37AS2kzaWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=HHBabYa3LfxTgXhHM3l2Rxxv9zBySO6HFCUn2743gI4=;
	b=Mib6HvSH8awSNlRAM6Tlt0Y1L3UJFM81rF/mWtZMdg+Wg4/HjKJuVo9o/cCvcMggXBTZ
	 zGi7U0E+al9oDlp4tM6DA4+jX/LTahAqJx5uDf4sz1GiIR2xi/VXItjFH2dLMg2Ic7gHH
	 5ZJlUZ7s3Pmu4f4ds3hyLu1nbB2ybwdvHIWTymCmvoXsYtnHfFjbZ3/I6+GLGWI0sdupa
	 g3A1Qf+k0n6xz4fpvwx74yiqMJ4QvH7D2k0uXTViDqK31rp9XI273lma2ocym2xyiIB0C
	 IwVRcp5h5WY+k+azcPBr39HmQ3X+xVSyRofdYK5x3RlNupnNy1zx7rkU9Oj/Br6Pe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rpdYI4H4;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44520606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44520606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rpdYI4H4
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d543b6b6so3191837b3.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960178; x=1797564978; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHBabYa3LfxTgXhHM3l2Rxxv9zBySO6HFCUn2743gI4=;
        b=rpdYI4H47FwyaEW1BJErAd8ZYyV9Cceh14DiqIOLh2irCgboi48EXKj6lKzkmRU1sQ
         0VvQx1xx80D0+fMSN92r3gkpkHNklaqA+htM7g9/jrvqNMlvYzT/wL/4VTM2zNDWES2u
         SP4qWHCco0jJBcmYeDmK6Ne4/PqA6WM6LkJWs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960178; x=1797564978;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHBabYa3LfxTgXhHM3l2Rxxv9zBySO6HFCUn2743gI4=;
        b=FXaJ9uwnveBkPK/hLMpVSYpZP/B+0gKM9YOWUDvvSJf21Qv0DN6EFU00OHalFEGu0R
         ig9f1Aa+ybDA6nkYbe6FZeozBNlzAP6FRPVRhgwBTu9Zxv3QDfvHQluQylYcblIO5eV0
         dGnC8y/D0KBsIE0063dXYEsMWNUtYoQGwzr8VmNNG3PWLVHdGUc/Hl4HunQF4mwf6mCo
         n2NkupR+Otwp5jClv3RHJ5v7Yu10QiLw/4vjrSrnhH9GmaXQ5k+ijxpde09LnAitma/C
         Wb8mLMUsgD0hA8LEb/11k/1admEm2mBgjWPOfF8lokkaDL7Ban2gBFB8V2RMgf6WHyhy
         YSUA==
X-Gm-Message-State: APuU4Z+6Bfzl/U5U1H7OL4xYKyo0gt92VFSyMopUGR2SjQVRYSHHcwF+
	mgHmiEYyrbwxS/6C5d/tLz5wY1CbN/EMW+KFi4LwMUU43lSpJWxhcfaGoRhRlQOCLqzGH+zJvRf
	rptZ7/nnZmJ8K
X-Gm-Gg: AZFdTZeK022iShsHfifVRP3l/dlOT1CUeZPuyjBJWA3ywGabzL7PL62GqXuyEIKI55C
	qIIFeM0GIFma88M5vVTFL8lp0mo1iKLiazVfjgJwxvnDXzAQq5zLiZia+YWGI52uJ1s4faLrbip
	6q0Dab7c2s93JvMKy4e3KJozBZyPxC4uY/EV+wjQsIhUv93xv1CruyeFgqGFWY3Lug/E0b9D/I2
	IaL14X0oH0tH6pDIGiiiYX/a95tZZanBPQ2Osl//BOujTqJlFzuhWnfskBxHK8rDCUEqNc1iSeW
	+CO3gUZdPN/Vz40kyKrg2LVKQeK93SVq75zebNhQ2zz22yLI+TGAtsfDS7JdbUFIobpjcG1Q2rR
	QDgn2tuvQQMXlRQJsyEG1A4DVpaB9rwd86/yqobG59ks9n6svSYXhKc1+xb5BnAoZSmrmgDTHlS
	tW+GIl5/vVMFxKxf76ew9O6mfk97SpNUyWtk7sST9WbI/O1ZBFnqTVfyzhUFd00PgqHXjXREgX1
	Ync7ol8pnBSaH+7lJWT+kGtKRauzbstgd3s1z1VWDWkS9agPCqHYjyrNFrCZKWM+D/WYhJ/G4N7
	gWYValp8VXtIKO9kkBLrdqAiY13yCU26dsJ79I4c4JzHcGPPIJttCd454l6aB4mJ6U/D2Co1iGT
	u57xIap1XLAZeGN7dnr2nRPBTu1DYUZ0q6ROhY/LAk3r0RthGtJVOk3Zt4iyPG96eHBAWr4Ul0y
	NhGvnsbFmvmPTN970uaAhvVxDdb1Ag7FUXpGjuYmy9fPdmBcRY2rOu/k2IpO8y+gAizrtcsGhnm
	SsT8DTiPAv56xFPczA=
X-Received: by 2002:a05:690c:6e87:b0:8b7:5996:cda2 with SMTP id 00721157ae682-8b75eb2fdeemr5483837b3.101.1796960178322;
        Thu, 10 Dec 2026 19:36:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6805056520dsm671323d50.0.2026.12.10.19.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:16 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:15 -0500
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
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
In-Reply-To: <sashiko-outbox-253281@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
Message-ID: <axtvr25gWQdwHibM@chrisdown.name>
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
>Does returning LLS_LOCAL whenever con_level > 0 break callers that set
>console_loglevel to CONSOLE_LOGLEVEL_SILENT to suppress console output?

It does for vkdb_printf(), which is the only place that does this. With
LOGGING set in kdb, a legacy console with its own loglevel can print what
kdb_msg_write() has just written to it a second time.

As far as I can see this already doesn't work for an nbcon console with a
printer thread, because the thread prints the record after vkdb_printf()
has put console_loglevel back.

Petr, John, I can think of two ways to handle it:

1. Have console_effective_loglevel() use the global loglevel when it is
   CONSOLE_LOGLEVEL_SILENT, so that 0 also silences a console with its own
   loglevel. kdb then stays as it is and the same would then go for a 0
   from loglevel=0 or kernel.printk.

2. Leave this series as it is, and give kdb a way to store a record
   without printing it, eg. a flag on the record like LOG_FORCE_CON. That
   would cover the nbcon case as well, but it's a separate piece of work.

I'd do 1 for v10 and leave 2 as a follow-up. What do you think?
