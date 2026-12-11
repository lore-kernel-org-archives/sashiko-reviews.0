Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960190;
	b=lMpoY66yIY8Oc5xpFwjzXdXjI3KOvCXvfMCiV8+ssQyBxolFtQqx44vuaYuljFMiKVqx
	 zy5K8q3vK4Lc2MerJFBu/yUWIvZSIliZ9ySMXR2+/XgZK383xeJiG6GA3aeCztksAryJ7
	 BrkfE6sgh5wPfzig97mHCbB7JoGfF9AAShRlWVhB5OG7vXZuPspc11lLdo6PfMljdNTrf
	 d4uRyFSG6YNDFN7qpbN9cnDcAXjhkD7YpAOnvE0kxIJroHEKgO3/KHrTahq5rAtL7TSTE
	 Mt2cj+v3zwBGwE9TmJAaJnUAeoeZrWv2LGffFoHFCm+4SieCuZU/pmHLeTStWo2tyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=E+zXC030JW4arY4BGRX7vHM8VaFDH3hlnHmaI8rPOSI=;
	b=bFu3bwfrSFKVXTGg7yAwaYIHWwbbLMt5ITfZtLxCR5MaApV3q1IOPZuGam6DmLen9ggN
	 CgFk11WzDQniDcPs+2UrhRwJvOQaWHrUcP9q8Cfa5iXLtV0YiTTayV8J3no/0FP+qNpls
	 Hn1YuvCy1pSWM3xrR+UkxNcypVdPtY7oci+yihajwGZAzNcIAwRBzUN3U5Bxyq2L62eQ8
	 sGR9qhne4gU8xB+Rj1DlDxHMD5sozChK9fDfRPSVHDTSgJBc0YxOS4PmyY9toPqIGtjGv
	 EwiIFHA0/Cs3djNUR9nBWshUc4Pb1/3aWic2KrlT+XYo0tttfn7QnbY8htcIBrKh/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cshdxI5j;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABB7606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cshdxI5j
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d26094beso2072567b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960189; x=1797564989; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+zXC030JW4arY4BGRX7vHM8VaFDH3hlnHmaI8rPOSI=;
        b=cshdxI5jAT9O+53kePvIYyHIMiyjoMlah+h5lieDMNmiKFQ1G4koFHemG37+EQGVbE
         /LB2X0zNpaKu0KAnEqx+WpZVvoPwN6DXELsva5qbVuigwALxmToc0XNKUfJdExeXnJPo
         5TqN6eBFUowzpSAvHN6yRENMPW17fxD6di0Tw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960189; x=1797564989;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+zXC030JW4arY4BGRX7vHM8VaFDH3hlnHmaI8rPOSI=;
        b=t4jSiELJrt84U3z2GPMyzC7uEFvQk+hQWeoBSQ7ui6jZmVvAMgspdGea6DG4kIj14B
         IYjh6xl5YDtnBX2lJSMaxkTLerOMFYtNmc29cUf5PRWCC5zXK2vEWQPDq58hnYn2iMhn
         BynNhkIDNkNEX7CMSIhOKas0tE3t2ppu4Y6YGmhyXeQ5reM78BhFbf7pRwUj+GSsIi8m
         a/jLqfJTK+ICDX6lgnLQBHXCKX0JoKTVt4vTlipQu4nKwaIo4bGVe/u/hcexvg73WYZj
         SVMTWw1L9IosVI6dIuLWeW0+FIiaKnL/NM5Xs2JIeve+LDwYRuTGhYbk1rV9y11oM+pa
         MM8w==
X-Gm-Message-State: APuU4Z/KwkEK6wv0JY3hl7vp1zzB3KSplykZViqVA+NJPciQV4nSVZIu
	8h5JvYAcwshDQIRgh9TfVo3wfAxKHG5i6HHz3jVIIDi3vzwWZi5zhqAe94l4xnxv4eymqivsf+B
	6nk/mzmwg71Of
X-Gm-Gg: AZFdTZf9XTWxKL4+sPvZN+FFfF/xnWYp/WPfNj/kyuZjRQA18YB15yM8xY6cckHC/3r
	T/iMNunz797T7WQayIdKo4q8+Zl3k2cdwhRxF5RgFCUC6hDJmxG6VKT/S5Yc7LPat6qir5pp22b
	G9ulCBv/Ne37/cXy0aD6ZM6x9RN7tUYX2lDHWusBTrpZU51LFdz37qZa2ZBZtAkGXwqC2bW+wWS
	HndDusrhkGDXmzGAI15vIawnhq2E62ZJBuTm3+DP5EAMWf8sgkq/z8pP3vY4VkoKYuQN1fOGFcy
	pLQzU5XgdkWKeZyzCjAtMZSkYxFnFAM/ObeiNsdob4LzFFgyhBD7JIwDpHYn7CAZQJgeeLNwme2
	f1KAJOdWef1dGz+yQAO1dWd5sM7cqKrZGU3JH3CwRDSYiYJy0q7m/NFiR/mVioGiRSjs8hlMVKx
	TH4slACFtHTIiiMwil4bplVjRXjEpGb0oZKPfT3oH+1UTM7jrct8s1eRiXPE0lricAmucp9piD4
	5chmrP8s3ATkII9YIvt9ISPDw4BVNpIezRk4x+mmG/Z0oRCUG65pTCunm5Qk5l6k6mvQtfCu/J3
	5QWos7NGJ7kdnVC9g8pxAxQuXefu4R7mZb2astW1HUslpTfOmneI5Rp46I4iss0O2a+IPezlEmU
	pUJcdvqFY1OG31tF3rS0KuiLONs2iHsf6UcRbhqqmiWnNsaVro6wRa7MGrSMIHKzWXj0HN3fVfk
	pZV2mkY7V5poVRWZjhb7BWZVgPXRK4OxjF2JMa+3XWwpsvCdbF9gWU7I46wbDasDqxexBUjguEz
	jXMfO2zaS5d0Gh+HJBhFmwf/zxRu5n5kGkeJgQi
X-Received: by 2002:a05:690c:f93:b0:8b3:5f41:3c1e with SMTP id 00721157ae682-8b75ea8082bmr7838797b3.15.1796960188987;
        Thu, 10 Dec 2026 19:36:28 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb67715sm5243647b3.13.2026.12.10.19.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:27 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:24 -0500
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
Subject: Re: [PATCH v9 15/18] printk: Deconstruct kernel.printk into discrete
 sysctl controls
In-Reply-To: <sashiko-outbox-253309@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <553fa6fcb90fbff886bcd1351187d48fdccb8ff7.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253309@kernel.org>
Message-ID: <axtvuMUugyQogC4Y@chrisdown.name>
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
>Can setting console_loglevel before restoring ignore_per_console_loglevel
>expose a transient state where consoles with a restrictive per-console
>loglevel emit messages at the raised global level?

This is the ordering from the report on patch 11 again, since the helper
is that code moved.

>Can saved_console_loglevel collide with the LOGLEVEL_DEFAULT (-1) sentinel
>and skip restoring ignore_per_console_loglevel?

And this is the -1 case from the same report. See my reply there for
both.

>Can a concurrent write to kernel.printk race with these three plain reads
>of minimum_console_loglevel and bypass console_clamp_loglevel()?

Yes. I'll read it once with READ_ONCE() in v10, as for the sysfs file in
patch 12.
