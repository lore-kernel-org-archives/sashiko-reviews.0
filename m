Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954055;
	b=czIAsPPyTRrxMRng2zpclwhr6qgl3ijvwZ2hU5a2L+HjNIcWZaYkohcObsejanz9whSd
	 y+Ia90mYv4PHy4wQZF+boLS1+/RAihOFJLwOPaoAUczXpDgYfqe6DrpIFVD/po5f+OdsG
	 LNS6FRsyCApIKlrxduv6w69SX5wwv4fOpG/11jjjRSulkZEMuIzuep6ovCWzkSPw9HO4a
	 a3aDJrZjLq+drm8jCCKxrJqsk6uT6hjFZmwje+XdTxcAoMn/VQtsu3dXAt5NtJ9E9QpMd
	 ZIF2BvqUmErDj3hjeXaDqYP3rr7kPwGycuXqiia2y4vac7kSFILa5VzmZbf846o6s8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Xqxtrn6xo5UMTRTVumedkC2FZ5lPwkxSOsmwF/kcUh4=;
	b=Dhx5OrnBCNyGDLeJZaaf4n+8oxGy5TYtWQfyQN0eVmEzXiD3/tjKtVM6AH9LLU2YP7hA
	 fA9hnYHWTvPcGWJBDMRqCKv00mXqUWn7c1UY84JFz2yvaucyC3lQtL477cgDSErdwLfQk
	 eb3n1ZdRWMw7ZbmpMkpW5JaEVKAyxN4gxhr2Wh1HIeLwoF4aO66Sznf3tMb3MbtVwFZ9r
	 B/Q6Ik6r5DwX5YFIc54hk0ui5W6XgU5IV4bcOBGOuceR2/RsWxeqe4c8eX3isVJOfroEx
	 bKrEgYlJVuJlrNZwODhaSO0x+ET+cHnxCAjpXhI10LgVVRVYD1thP+FmiDreGfDtaPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W4LIeZ01;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67B3606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 15:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67B3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W4LIeZ01
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5356025e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 07:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797954053; x=1798558853; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xqxtrn6xo5UMTRTVumedkC2FZ5lPwkxSOsmwF/kcUh4=;
        b=W4LIeZ01xksZOtbY8F6na6b8MhmJYgXf7WllKqfa0NL+rmeRnuptlOquQOdMH+Wp0d
         7uXAOqdSm6Kr1MfOtWB5WR2ET8a1e0djODx1wgIHaWNRS1+1+YP9R60gEvrUmkWDsGCg
         QzcrBpdYGci0Yt65SJrCmbJs0wIYWYDUEEJq/rVZ66na7XV1dFOfhK+IsYytOCtM9H5h
         AjNIoQ1Ugq/0mWz9m4l9Ltg7GaTBkLWxnfg+z02jk7f6U2R6SPFchMNh95HDmgun5eoi
         k1MteqHwe/TWPLQ11jyjNvhdYS1Nw7tOiLBjgU/kYZvY/kee1AnwCU49WqrzABWIzG6/
         F5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954053; x=1798558853;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xqxtrn6xo5UMTRTVumedkC2FZ5lPwkxSOsmwF/kcUh4=;
        b=Q4JFfIAix6XNBGhqp7gsFJAKaWDeEBnNGdnrwn2JHO4x8K/nVeBGolKVZlb+cuEIUF
         BoVqAAW/vapSVFBhTqL2D7wCv2NB+DSwFhn9bcjpLUuMI6NkB/QXQKy/Af8zhH5P/13R
         KB4AXDTAuXtVoTA1rnYFS7GoTUjPUIu4igQfyeHNAwE/7DG/E91y/WT0MxJSgDvKUAqk
         XnEvpDJHHB+HngVyfYU82t5tjQWWYtEWDfJ2eCpv9IpwdSZukihrnuJLhGDz4deRxp85
         NerKykF+jnEQwUqMSJb4RO8kuVoVSsxuTZrkuzkvvqawLrs7+VaUBR6bO5HYCsWvelUr
         KY0Q==
X-Gm-Message-State: AB4q+uFr3it4itd3V17luPx1bRMcIC+rom2cUqTZqf1cvuMaL7vkbn5a
	0r41TF1baU7ceuRYb+9ryU5h7KaFVgzdrnLLsX5G4Q1PyL/66ohTIikHYukTtTf++tY=
X-Gm-Gg: AZFdTZe7sabF+P04ZF93QTMXuSRFNMsjt62/rwIZKx9SPtUhRfI3KGH52xgL5UDtINf
	7Vrz4c8qL60FICYRDAMOKCgMDZ37PS9PmAqW9M2OXqP7nyqXHIhcZh8X3JpcZ/TzWNsgo63pGph
	W8ZXiQX5lXAbginslE0ZoGe8dEYMOLcGtRVCOlDGRrK2WpiSP0NtgT3b9uTDlOljbstUv3WZzQs
	SBWIWIp51o2F98CGhwsfJhbGz4CSrvqLsWRe+O2RJqoF1l34qvDLUQcBLdRovWeJMma2cWeN8mn
	cY34CNZLcEbyG7CqWYBov9cg4Ds+F6YvXZD8IOcC2zaTGZPeFXtbHPQZPWMI42vgxKYV5IkeUpN
	vz+2bNtrTtOMADevvPdmjSjkPRWsS91JH9ZSubDT3drS6SwToC8zy/Ke/gccrW1phW0XQWZzfAH
	5ZZW0FCjLA7uiPqYf3ZItuzqeRWVI0iG2fq59Kw2lmf7Z1cXQFzp6ekMJd0aVx3WsjP2Dye1AkF
	mor18yi35tE7DYPabnWAdDOzPsU4vi6xZeWQPfhNo/CJOsA8HjeqxHF/T1RGsMt1DkuR3GHUrxV
	akizwrHOS/UUny/LcdrBSLxELoy5lFsSFEQZkE8zjiMefqsCHxK7
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr43782195e9.20.1797954053077;
        Tue, 22 Dec 2026 07:40:53 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm19900262f8f.12.2026.12.22.07.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:40:52 -0800 (PST)
Date: Tue, 22 Dec 2026 16:40:50 +0100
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
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Message-ID: <ayqaAnZWoWJX9yaT@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
 <axtvr25gWQdwHibM@chrisdown.name>
 <ax_-0yFytjSOwPhQ@pathway.suse.cz>
 <aylCv8hWcAWACSqL@chrisdown.name>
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
In-Reply-To: <aylCv8hWcAWACSqL@chrisdown.name>

On Mon 2026-12-21 15:16:15, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >I personally prefer the 2nd solution. I would call the flag
> >"LOG_IGNORE_CON". I think that we could set it automatically:
> 
> Ok, I'll do that in v10 instead, as its own patch before this one.
> 
> As an aside I think it's needed without this series as well. With LOGGING
> set on printk/for-next, everything kdb prints shows up a second time on
> ttyS0, since an nbcon console only gets to the record once console_loglevel
> has been put back.
> 
> >+	/* kdb writes the messages to a console directly. */
> >+	if (kdb_printf_cpu >= 0)
> >+		flags |= LOG_IGNORE_CON;
> 
> I'll use kdb_printf_on_this_cpu() here, so that a record stored by another
> CPU in the meantime isn't kept off the consoles as well.
> 
> The flag also needs to win over LOG_FORCE_CON, because the sysrq header
> line which kdb's sr command stores ends up with both. So I'll move the
> LOG_FORCE_CON check into suppress_message_printing() next to it.

Makes sense.

> One other thing thing to be aware of I think is netconsole. Today it prints
> the stored copy once console_loglevel has been put back, so with the flag
> it gets none of kdb's output. I think that's what setting console_loglevel
> there was meant to do anyway

I agree.

> , but please tell me if you'd rather it kept the copy.

No. I think that kdb's output is primary for an interactive debugging.
IMHO, it does not make much sense to replay it on consoles later.

> (Also in terms of future work vkdb_printf() then doesn't need to touch
> console_loglevel for this any more, but I'd leave that for a separate patch
> series, lord knows this one has been through enough!)

I agree. Let's leave this for a separate patch series.

Best Regards,
Petr
