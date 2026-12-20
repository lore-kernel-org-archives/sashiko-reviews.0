Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810891;
	b=k4i43Te5rCgGqMMwgzv6+FL2mIlZK9qTHohAe6hrotHnJv+gBbo+7E62jCmleSD1Z7BT
	 rkubC+/afwPDAdocvYMr37ayzxhZ3wYqL+QSKuvddCNK+T/PGi6Bzw2YNfslZ1rJ+66K7
	 H9dypbyZ5C8s2X4Djozaek2b+G8dENhZjFipDFaNiMlILuLhRxpqkrsFReRkaYLl8sW7v
	 0sFmRL0TLznsfgo9VUA6Rkzf6teZ3JvB9fVKGS3P4Cm4oZhPpHFugSxuCunUdIgwoFccK
	 pGdDZz7JljmDqvh85UMJYr/xYC4A6hooiHSKkOeiOGfT1Z3OG/BUGWr2AM5OwzRv3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=AbrzBgC1VuHDWDi/CvQ2Z21+TOel+k79y6IKyRDNp/w=;
	b=evsmElZSp5Hz1XpUsarGUaUYxJ5F3TE/0ZeegTJMrn/JJ1FrDpIu5waOMVfUgiTASd2y
	 YhgDgoGRtFLDbfWPmKTAUlbK1LJnO2Vbs9lkgIldI+HDAU93ThvAWLwj6TZj4CN59jzw4
	 +S5z2zbjbp/eTqvK9aQNos59uqlg5fBjbnm/qEm2BG8sAXUpTTfSeh1j6pscloNyrKCu3
	 kxUrNu9YOVeplnsHxkYnSMUbQwR9+dCB9hxM/oCPFzokL0ecMJGaRbeJIOQFx8N/O7CAa
	 6JOy0yKSBy9KrhOnuhNAfBBycuMV98WkguQl3et/NWZGLoeLT0GTWnPg/Bon8TVp5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ozQS7zy8;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BD8606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 23:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ozQS7zy8
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso1169978f8f.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 15:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797810889; x=1798415689; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AbrzBgC1VuHDWDi/CvQ2Z21+TOel+k79y6IKyRDNp/w=;
        b=ozQS7zy88OrtYuUMYl2h2kME/+a1QlSQOgMZKSDhKgjikM6nWNkEqIlulPv3pZXT5s
         zTAjay5jMu3MCYC0aB7f54eVG29/SFCc0SreoLG7Qy7bCt7CoC5h346rlDv365awaHC4
         4DNW7qV99yrlApabVwdssbpJx8ZWln6YhrWCk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810889; x=1798415689;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AbrzBgC1VuHDWDi/CvQ2Z21+TOel+k79y6IKyRDNp/w=;
        b=MNzdSryf5mz31D++Mg6ALsBOsWPcJIt1VBpM0nFn/Z9lzugyZ/jwiyKCxliJ0dgRVT
         30xOwwSUdnaoavnKjica7D3/R5H+Ug+izIjyIaspnJuDkDeIcfAVGalypvKZNrminPXl
         BXVc1nBXRXFJLGbFYjlvURYqnrbp0ZqGvgaB4LErHc6zY+8ZSeGwOVrs0rDiBJqheBFo
         T4z5SFvmFJJEQHLCXXNRAtr7wlH2Et8VS1CXM6+5ln3mLXZbBoNtCzZNekzhhcuE3oow
         Zz8jpCPk8MnrO/E4Jps79LnslavbK0L+H1rsAlUaF0jmxWVkcp0+LB/UA+j31vHpDcz9
         f21g==
X-Gm-Message-State: AB4q+uFbZ+48jBqHf85332YKXBQ8nQ64JqfeFNwFXOoEWeg4KV0BqSrU
	Jp+y9oAXi8BBZcyxpX0dgiZ+EmumUA2E3E7ocafenSCHcUKIZh3NJ+aJwq68bnPyvmIsn23Urii
	L1tcU4bK8ISHZ
X-Gm-Gg: AZFdTZcihWIxOVqbWr6+Ti6mRBus0XRM2zAb5ZGgj9SaMRIFhdTz+vKwam6tx3YrLzA
	nOoTJAvuMnRNcHjIi7xMujXf3QTOwUhd/1Uk+VAxiOJVff09o01TZpvfEm0T4dOUpM/NvH9s5VY
	2IGwLzdf2+Ses7tB6eax/8ou7cDvsrm5F5+LNKzLDVsG6ujPeY6v6B4GtoLMO90JGcA3BljissZ
	3KXbKz47QXj11CDnIVC3ecK1GdQdOcFzjlIwZ/zDnbWacM6f70WF/ZPP405JE65QpLI0AO3tWPN
	mK0TvVX0gcBYmbDEvUfn7LxUygF2ECrvDSBuaQLsyT0HzKzQc4LLWfELJd62dPPhpVFyzdt4AmX
	BjF/0315Dv+hiJK5bYo7KHVavlblalg8ed2xX1TpIkgtoHswmc7LqBLbKPKGpJ/HGrKoit7ZPrd
	2r2xNVJpIzIXqtM9VzMSV06XU0pLRvLARO3Phuk7YeMZQUgQD8NCmvE8CzylPPWzsQFAoSgZ4jk
	OkhTLvT8lIQNvdHVqdVgwo5d/zOo3maRbePwwOCgSDT1bUgqd7ch691/2b1TWT3uDzV8ktLQcEJ
	R6q/zNpx8kjgNpnKEFukPPc1jVswvJwXyATAVc1zz9824gpyBA24PyiBNqyFa04S8aOUviGdUbg
	AKL+Av/YAWu/laE82rp8/wxPOPJiivxpWdMJ+OV/TMUW/y9PEtW53wbPti+Ekd865L1G95Crmph
	py+GOx7VAkKtU7zRsvE8dU8MefIc28nQ3SRtRZNtRb/JRCNWG57I8DGk+/9+qpOvAcgvvWw5fOh
	VtoPoWe3mMOlwmlrOne7QYHnVzxtMuqMg==
X-Received: by 2002:a05:6000:4516:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4eee4b01dc4mr6451901f8f.54.1797810889535;
        Sun, 20 Dec 2026 15:54:49 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm11361037f8f.59.2026.12.20.15.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:54:46 -0800 (PST)
Date: Sun, 20 Dec 2026 15:54:41 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
	senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
	andriy.shevchenko@intel.com, gregkh@linuxfoundation.org,
	kernel-team@meta.com
Subject: Re: [PATCH v3] proc: consoles: Stop repeating the last console when
 the list changes between reads
Message-ID: <ayhqwZIqZUp9rL2q@chrisdown.name>
References: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
 <sashiko-outbox-280666@kernel.org>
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
In-Reply-To: <sashiko-outbox-280666@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Can a single out-of-order console defeat the iter->in_order fast path and
>degrade /proc/consoles traversal to O(N^2) under console_list_lock()?

This is a totally abstruse and made up scenario in my opinion.

Yes, c_next() walks the whole list for each console until the reader gets
past the one that's out of place, but that needs:

1. a console to go from behind the head to the head and back again, and
2. thousands of consoles behind it has any effect at all (even with 4000
   consoles in my tests it's ~100ms)

In my opinion it is not worth further complicating the code more for such
things, but Petr/John please let me know if you'd like this improved.

>Separately, when *pos is 0, c_next() always falls back to a full c_find() scan
>even when console_list is already in descending list_id order.

That's one walk per pass, to find out whether the list is in order. The
old c_start() walked to *pos on every read anyway.
