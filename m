Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725671;
	b=J3E4tAjr7XHPeZr1BabGV+rxj2E2ggPS8lFIYxFXZRFR4NT63+NeZ8TNs4DmUo+bpO+W
	 nXaC8lC3d4BQ7sMRn1Hv92WLRaojyG+h7TQ/kKtAkqoR9RbsyMFz3HFO7xfUUL2zMq4cQ
	 A57BjKo9mfVu6hEAule5+JKqgh9sPvTYF3+JlJWTylX8Koc8c9dlrF2fMd0kyv/nzCHb5
	 wEaHYax1i7ZCrnJm5i2jeU7SUbmKYYwNh2RzniL6W9PfbwfC/bf090/3R1aEJaX+iPqBz
	 nZzc8yevdP9CCOcZFI7vFmWmxLo5uSGU4ouxCmZ1rLBAR/sY27j3xmBmlW+hSYY6TSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
	b=r4ede06Sztjk+5Haaohq/vbyqaKncfoRI91SdVD+BzlYEkGGgpNcvz8xsysObZUzqBed
	 cFAv4uccXzsAhoD4oW0BrxaGjIJQbm3TgCfi4gLzkb89k7eF8QPgxIy5jS5Pboi83AyIR
	 Ih+/+YjiyCsgB0B3xPR45Ifr+ZeQboPgXfRom1WiQueCudyChMdoiw7Y0a89d+ImEfIjJ
	 4SkVJS70flKO7aUy4irtcor5euGs0UwtJNo8LZfF/RmIXBuz9yfse5Hyj2GGTnHVbzGsM
	 X4IPy92C88hCB41478jJ5KZZ54Y3ub3u68XG0eUmMFUBm2abm/CPDZDSqKiQn9JfGAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWuQN+hP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD83606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 10:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD83606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWuQN+hP
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d556c05dso9227626d6.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 02:27:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796725670; cv=none;
        d=google.com; s=arc-20260327;
        b=Zgas1FQE3FBnB+h9YOn3GCCmpeGSmNjMt5oLWY6WoclpVDp8rHZAJFQItpiNLetwBF
         w6OIj6zqQ+NhxlDbs0vBmsOgy9msR6203c94ycEl7nYy2vZMOm0DAxZZmlBAWEm0kJjV
         L+trlRti57ujaiTYgQh/oLaUAglzS1t0am85k2tVoh+DNQbp7CN9fDn09MWYuSh0xd3N
         S5wNFmwkXVvPyhVQs8Eejy8wYWDTc5YpuiWoipo4mn2qHBvYkR39Dq5TQOJbpyhgOcYc
         w1grukcBQWvVCs1uKsslMglytnGUZkwrniBL5UIj1tr0mtelLwCyFkVmA/7c90xQy2iO
         zTag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        fh=u/R99ifiYUA94UNWv0D8oFgetzZDNfE4XVN1L1l6bKA=;
        b=m+jo1CfPIE+3X3YzLqKq+6dIr/fJqjMjVcL0HXhHu/P1Y+Kic+1qmXSUFnD0Obzw1P
         SGAH8WhyRlzrQFi+CIi9NGLOTTA8rzDiL7ZaELe2eYblA6rp8qghxJk3qdKFBseqtpbN
         2t1U4J5hczdtoL/k+kGIqORX+UAxiluIC2b07sX2eZBo4qIHuvWyLt9SJQln+ZFORXVp
         oHx0S7q0QEaSUxRVEtGbNBUhcB8u3xqwSxBQf4PZUTQ0pjJmaRPWrygmnFKfrFYMXtAy
         RgpjaMTfkeqvIwExHMZ4lQ44/IlaABKniQchVOncGHjadqxYHaD0ThQp/6imOX6GYb9C
         20/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725670; x=1797330470; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        b=SWuQN+hPiXGu+wxD6XTTzqrXqXZoNR07VullTRtjTfkl/kawKM/TLm/7JwmD7GAWyW
         uisO1FEFTyTzIk5fkbheiMjHwy89tjfGdg4PwZlmRDTu7I+PEdAETbQspY1pwJPnNOXt
         zdiK0RdmF+uU82tYwP2/ViwlI0vYwbqEHUjN7wInpaxg28TpIQE/mlVQSp5LPAHNWJSg
         uP6mxb9XOG4Cz+gJpShLIg03Ciz4K1CPy6PMN40H6S31YAgPrHbwP7ZmUWSdAyhzue1b
         FdUH0aKZRkI1T5NRLlmptlwJjnb7+K3/xLHw/0S7uOmBwQvhlBN/QM0cCYFUHcjPaYFZ
         DY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725670; x=1797330470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        b=Ltdz1SshehcMFBSXlQHDXn0oOWo0mnLJ7e0OjcLMjWCYsxyAV+doZc/akN0ttZmW4Q
         5GLJD16WrxEao76y3MSwNnX3CylDlYgi49lsNUG0dJwHcmH6mZnm2IWJ0qjfxpakOEaF
         OWNFWAMR2JVbSet6hwXND1FQ0qOc84xSFMogc04kZoboXoQE81Z0hQd/rXokXePkjfJN
         5puuzTE0jXI8Qw2QmOXUbNChtTUsFG4dRo3Vi8Lk/3lvDBOmMkxSFHHpP/0R+0b+leDL
         Egr4r09Hlg/SVJVABcLzwBNwY9J5h9sR92HXJWtFcmD9xc9dNfOzeeqeHN995Ki0tQuP
         SYXQ==
X-Gm-Message-State: AB4q+uF8PfKT1XLO7Yj1XtvGjZ4rkA0b9qOR3PQe1CqJRdHN/PHiITNZ
	wO30uUhUYTawQMIP2oO8Kj4kNTLnI9KKucxVirZ7Lx3c8385zRiWZbNv+IWbIaE/zpFuaq8s05h
	ivuL8MrDHuGkPx736maGo85RdgV+Du/01G8lOUIogoQ==
X-Gm-Gg: AZFdTZcZI0SbbGsha/6lveLo9xEziHQFF5NI78iJfofVpAcLMsrsg9phgXTJlZIouy1
	qE02KArBkL9LNs4qA854ALN6vbI16owv174ispKWAE5m3cV/7r5GifW0YcR6U+Bj3T0okvU+sZS
	Q2Q2ET1OXEdm1+VmJKIb/ZqemBQJoXpiyk5mqKp1uMDr+SrqQze+CVAzQMMJ2RRpKaQRhjbSYDI
	J8bT2yyejhORBIdY2CA5zSKX5bGKkL7Ek8bQqKaR7h8QCKQd8DN5vIE4uTA6svO69Z0+FPwP0vJ
	K28ATBBzKBporaEGsRRplS0rMzhPPyuW828yP1UCmjplkrUWXJNfi6LIHb/Fb0zIC3aCFXnAbCa
	h6Phu+pjNvEA6AVJt0nO9jtzpyYE/NK4p5qKa4gFRTVSRe3E1JJhfCvJPmFo4fWRXWvKTaycZeu
	DFdabUCU0uba/+jZ3A/4SCCZtZFz9CBu2dgH5UGew4T1HTW5JEfM1OYOzfxcUsQoTnzEyIU0d1+
	dV1I4BJxFVzBb4vhdkfA4foc7Tx+geMdUJItzr/B2lGPGZ78ppr3xmYuQ==
X-Received: by 2002:a05:6214:300a:b0:921:d9d7:a15c with SMTP id
 6a1803df08f44-923b47f9173mr31428916d6.11.1796725669871; Tue, 08 Dec 2026
 02:27:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
In-Reply-To: <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 11:27:39 +0100
X-Gm-Features: Aa3M54p_fTRb1eoeF3PPoP9T8ovVpobsvr23refwsMSCebpkj66fLVEyiaV8Pdw
Message-ID: <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 08.12.26 11:13, Oliver Neukum wrote:
> If you really want to do this efficiently, use three passes
>
> 1. usb_block_urb() on everything
> 2. usb_unlink_urb() on everything
> 3. usb_kill_urb() on everything

Thanks. Sashiko asked about the same window on v2 [1], which only
unlinks and then kills. I couldn't measure a difference with a CH340
receiving continuously at 921600 baud, but blocking first closes it,
so v3 will do the three passes.

> I would very much welcome if you could centralize this
> in usbcore so that we can share the code.

Sure. As usb-serial and cdc-acm both keep their read urbs in an array,
I'm thinking of two helpers in urb.c:

  void usb_kill_urbs(struct urb **urbs, unsigned int count);
  void usb_poison_urbs(struct urb **urbs, unsigned int count);

Both would do the three passes. usb_kill_urbs() unblocks the urbs at
the end, while usb_poison_urbs() leaves them blocked until
usb_unpoison_urb(), as usb_poison_urb() does. v3 would add them in a
first patch and use them in usb-serial on close, suspend and
disconnect. Would you like cdc-acm converted in the same series, or as
a follow-up?

[1] https://lore.kernel.org/all/20261207194052.24897-3-ms1qaz@gmail.com/T/#u

Mateusz
