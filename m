Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866195;
	b=jfDuii9keC6PNcmUkTCc5udu+WOlYFHvPPn8dBmmGh+ArCmYYHjYO2zXark3FTA0BHmg
	 oj3XNMZQ5y4RzHZeBcVMJZaX0oQzUN9YO8Bad7TrysgR7Gh7MLK2RgMyqkI0Ri3QKZSG6
	 +u8i3q251yEtYr0STnGVPrsOihD67nZzyTAbpyvyqMgObwx2lpODuCvvbUjBSONWZoqZ7
	 xgKWIW9oYrE1OVl9bxp5+Y8sEiVpADGv/Cq1yncXrXjNWk6tF178CKEpqka+I+JK4H80K
	 gKsrWG5R+qAB90j8xIor1XRbHQ41t4LqPSAUApXZNSy3WdtHiwLIW4IDbGMPYurnrnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=L/RSGXVmaykhIFwqTlNw+DFA2iyb7zwXhuEVeRuZzSI=;
	b=qYMJ+HIlcp6LQQav9S+w/LpkHB+63T6Q/tXiOy/V2JevwzbB2A0Pdv61S+dciP/4EAql
	 L8RabXHVKRnZIVacz7MExMRjBT8vF0qRPKVGDbAoeFwPJBxt8pXVgW5GLCEdknUD1LOHI
	 9tFDEhCcMzDSUNNSCbK81SGv9Ozm6BUT34ZmmpXrexd3kYjxUMHK2uAstfgOd2H6e0zTI
	 4IjtkGAJ9lJhzmvGp56rrmjlRSmXNMGSkiLfPK82fHFQZPaEfxSprv9UIIpAR1Q4hPkzd
	 F6afPGn5+LR7zCcEXK2rWmSmnhpPvXhzgAdp77M59hL1bPoNMdyAX4JnqeGTcwyB3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oCd0L+Sb;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3398B606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3398B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oCd0L+Sb
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso37666945e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866194; x=1798470994; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L/RSGXVmaykhIFwqTlNw+DFA2iyb7zwXhuEVeRuZzSI=;
        b=oCd0L+SbnPvnJXvhGdb0hZdxTD2ZdsjmFIx9jirKq6KKAhCEw137J9SI5bmPvNJbwV
         18uJPUWGOEM+9yi7GcaNIJUAMCbedF04G0E8eyp3g63NRyk1FxW0fOL9sfaTKLWujEeP
         2TPmPTGftTiIrTl3jGi8Af8ZO0s49kGyGOvJo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866194; x=1798470994;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/RSGXVmaykhIFwqTlNw+DFA2iyb7zwXhuEVeRuZzSI=;
        b=PuK5SmA1OYvDZr5G9kf3W5f2Pt8otnLABuWaTtK2PkggDvq8H9OKIu4smLpwdDQfPn
         aQ929fWtkDcudLqWEqF2k0PbO8r0YKQwfk1dnu7WsnHjLIu1ZAc0HU0ZvGkr6Ld/cq6t
         8uIPFdxBbWNmXZnzIF+kFIaGdMJyThZ2fgMngWkRSyeqU6W7ARwPD5EIe49BNJ03jr7U
         TraT4r2FeAkNSqRp2OtAiC+C6iVPah/h/yurrf8DrxXr4AGAEQYNv7NMyFKIobmbuZlm
         q9SH6QWl3cZtLDVE9NHu0rwxlwxdJ4FE0rAqBmKVEyOQgggjTtrMDdko5RgW1JNHZqXW
         aZeQ==
X-Gm-Message-State: AB4q+uHxoRE5FCM1183cQp1tOQCsT/uZfSttOOC2l3AL17FDHuGoK/GB
	wl9bJKS8JBSIJQ5EUSHDOmxqYd9+GGUtY6QEwxqwgOfI35/Mw5v5GZDaEty4ZKnSNxc=
X-Gm-Gg: AZFdTZfENKSGwHD22jYyFmUS6VCw2Ku+rsDcfVgU8JHRDOeRJ+Fu2RV6UIzg00yXghC
	lEFw+HCzoUboRdtXQYl5rzBn60E2EnYCxmg7Pe5VQE1qVAeGYjoy++g1g1ipaC1QJBB7yD9kTSo
	jns+zUMFYfb6b1IFF6gOiR2xuxfM+tnQYSfd43xREph6NYL2ZOP5NOoswsQmUgWR/OlbVFgy3IY
	TkYMafKlem4TB9ZuMtkvAV+jZgVyCtCTixwyO2Uq/N8WnkyV0hsF+nP6LaMtK/v3Mee35kfLXj6
	QXeg28N75aYJGd38HiicsrlRoTzMbY4Muvkmhr1e+oTRCzPFrJskMi5ALRuKDX7g7DYdZasfgoo
	gAg+Hb0Bh5Q6FWUOmv7kB69j/grUUJ/vXx0wU5PpXMpoCxVii+cVrXp6KCeOtn0DyGrGaAZQn2P
	apaF1OmWOvVCQ2DLpAbUdvQmxIcpIP3C7Ndlu6+iJut4T8AvpJhGGitX6gFK2+iZW2v1jYyaMwJ
	OBngL4wE/e4drqWQp9gKJwJOh3p03ZfjB3Q0BEWpQh8XgAynJDBEqUQNDizxaaj85ZWCMlsu8EM
	RzZpTx1nnnSpFBcOz4oUahkELPVKjF8xTEEcD8Lzcg3/OAI1HD23gNyDgMiZ05omHgg4+oC/DkQ
	iXooR8wkECmmWqOl3FBtClqc4Odh3HuMZZIVQ/JP7bUYrN5oE8QwFIyBLI5O/CZe2FoFo7pC0Ld
	L27ZUOBQaQaPugqHVSzrzJvy0t+YltAFQ32GxCtFmWyGa7SmlBgUt32LHmIo97joBjc/Ns40y+g
	zjWCjJcDA==
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr133413515e9.12.1797866193669;
        Mon, 21 Dec 2026 07:16:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm227600465e9.12.2026.12.21.07.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:33 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:31 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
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
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <aylCz-PuTsp4Yqe8@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz>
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
In-Reply-To: <ayKNH7ysjjCKWmzb@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>I prefer to keep it even for reads. It will help people to learn about
>the new interface.
>
>We could always change it later when people complains.

Ok, I'll leave it as it is then.

Thanks!

Chris
