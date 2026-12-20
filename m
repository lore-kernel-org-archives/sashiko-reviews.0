Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798074;
	b=DDPkMmkkx8GsJ5SoDKQw606H1fvhQQ0t83z6lZQaK020LI8xbyJnNJauKajRPEKNYEv9
	 0Ozt7C8Uss/pzAuBmIokSoEz66nueDyZ4Ct85j78JtbMfpEqoZDSZnzY8V/sJws2CEp3V
	 gyInVuXCr3r87E3IMX3aM75VDkebOZTVCKE9XXC7TTlnBLT0p+YCaX/56CUoidRMtx7mw
	 sqm4HYa/1z2SB5nTowyO54t+oKsZUSnX0mc9yPkUErEB81aW/gOhn5PPUy2se1Rx8OqNr
	 IBm2cWdRmhTrsniYxOj0fvuLcZXzYj1RJJOk3YTNut4C1pQCaYeuJhnhPOd4kIsQ/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=XPfFOWAm2IyQtBwYdeByzlll8DstVR093j4st6jxHKU=;
	b=fo386llzxo0z8/wttNoYc7mwCBgBW4YBiYRRjlrxomOUnRSNY0BMjsWiqPnHyzkaCExd
	 FXEgA38f9NzotgNb05MWdMJZQ6ab2cdDxk6I9KbrEd4f1vf0huOgs0EGAgG4MA8t1039p
	 QdklGQkvLePuENAKW85ZCr83wJoqADB3nGzH4EOayTiV96PRljC0UYdxJGFNJ380cL/nk
	 UHF5kQVR89ylVxDmXJHBZzplSKlufhuYZ/riZmeyrJJjQg+WH2C5/mG6sCPK7yNPbym63
	 UrCD7+rw6l4tbIOiMvot40aKjDfOVHu5ETGyqXVtynmEotab7rhLQ22WO9N+8ZWgCWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AtfF+8eM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7862A606A334
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 20:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7862A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AtfF+8eM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so413695f8f.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 12:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797798073; x=1798402873; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XPfFOWAm2IyQtBwYdeByzlll8DstVR093j4st6jxHKU=;
        b=AtfF+8eM6Hgj6JSHBs0lkK3BEIgU+kVsy538cMKPxH1wAJEAgPWW1V0hM2CmK43OpD
         sQnhVx2tPbUB09HN8W59ukpFU4NpyOZ9O6d66s8ndCdtHPNJg4pBB9jJ54j1DbyfPM0w
         AvZxvaiTz1IwYUaayd2edJQwOpwv90SuVkhxU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798073; x=1798402873;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPfFOWAm2IyQtBwYdeByzlll8DstVR093j4st6jxHKU=;
        b=DExJzgy0mdqeQDLE18UGyi0VDWiZYDC8Uw1kr/Rom1Pol/hhX74RTToaTGF0l5dS8k
         zlrscAL1pDO8qv4Gvus6VtMSM69jOlkjJrO7kDMOLW9viKboDCgwJRf21A9XxlRCNJNL
         Al+zPPWPsJ8IxQW95rMmNa3oOzttclo4P0Puefwwku5f+sONfGpCh2TKuwT44lTq/VzI
         g5BmSVID6jb937UhxjD31wQtH8kamsVzyW974lLIAi6akMol2RLFgrgGZzO+GDnpXbov
         uR0NeptipEhxbnQEReybWI8ZmHEC+60chxe/HvZmiusWpoQOVpH9ZvUOig5RK3ShxEuj
         w6lQ==
X-Gm-Message-State: AB4q+uETzbC6TzrRUfYOUeLLU+65oCBl5iJKFufH1ujH7KTkTIniYCWm
	6fTxl9dr85QJba9A1bZAKZrv8XoPiZbdcsxKv1QYevLd9RPNIfrHgI2wGbkECBZznfkCzz+nQkk
	i611IQbTjXhEW2zc=
X-Gm-Gg: AZFdTZdOtD+uDxAx8cXqSl5v0dF+nt67KnSQdZf0ppAOtbMeDYL2SaILwYAyCEG/OgK
	gllqhya0lCodztlVtUw7+3IuW6ljTc7dPwiFZctz3FW3XzuZNnLQU8OR0l1GGlKfxlVMjV4KkYS
	lXeWf7W8lEZYg/L8kqBrOkvLQyr5fhSh1IWHQSS1ZGsZLuivw68vemTmmJum4QBNmgMsuJroeZj
	cTe0Em8X/oVI1KDi4P27mm7IWdEWKnd0V9fnTwI680TdcpRv2ekKuc3Z721+NILX5es4uc8BUa9
	pJT/ZK4H+BjZwauI6gQhGJipUV5t5zodpwYeo9Q6gqLJjpRBPeFw3dEkTK4Rk+UWB3QvYxOV8/o
	cnYblz/jhMLF+8BUpeWXPJD6Wi/dpTxoFR8cQEMf3VwAzHv14R+i6ypUcMqjSlvkSfCQmAfYuFp
	NtSljv6E3r8Wf2EweeZKMod7DL1FKQEHIPrP+xG0gAeAQwytkaJgfIYsQ44YUV3tmO57/Gp+1ek
	Alp58vZfieF4af0TxUqMLOYucwGsfbX/Jz/hqP2NTU3PyetQuXJobirshgcSnzZqZOtZWjUmlZB
	d2+FrtlpJ6K+rVXeUnGLAZsUOOyQJALIP6miV9uMIVJw37h4B7Dh4qoeNfZ9une19QW6LQbt2BP
	SZHr6QfgQA9l2XSOPVXJom2IHI05CdBseko7r+ZgIM2VFFkRgMth2+GOjOy5+uHOtz6TFNtV3gD
	rlrYOIhWqOfyLpxqfMNEtwOUBtzbdReCsZ9vCcQJYK/7aBZxte7/c2QFjs3u7KFZhRLBeXyojvx
	MfnzPDZL5ps0SG+JFvu61YU0xXZvOD46EkAyd9jyrE=
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr8256337f8f.22.1797798072860;
        Sun, 20 Dec 2026 12:21:12 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm11149063f8f.30.2026.12.20.12.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:21:11 -0800 (PST)
Date: Sun, 20 Dec 2026 12:21:09 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
	senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
	andriy.shevchenko@intel.com, gregkh@linuxfoundation.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2] proc: consoles: Stop repeating the last console when
 the list changes between reads
Message-ID: <ayg4tXP6F8m2lduv@chrisdown.name>
References: <16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name>
 <sashiko-outbox-257490@kernel.org>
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
In-Reply-To: <sashiko-outbox-257490@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Can reassigning console_first()->list_id here cause an in-progress
>/proc/consoles reader to skip a console that remained registered throughout
>the read?

Yes, that can happen. It needs the preferred console to change twice
between the same two reads so it's pretty unlikely, but easy to fix.

>  Fixes: 23308ba54dcd ("console: add /proc/consoles")

Sure, why not.
