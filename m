Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746191;
	b=O3fDsUFA5jpQOLR+NROeBz76Puz1f6x6ymTnP5OcMifO1ntz93gzD5cX0jYSs1LOJk48
	 IUT+1tJ5fOFsdZBmh3P2x8Pb8EZpzkEqR74UR9bQU0Bk4HqFKXFuuf7PlQaJ+9m7018ZV
	 M4je6l7fSEo+qEUTffrOZegct1bX2InnM1HYsP/61rRqgEC0n5fqR+9ljwvi4MrjJmUeH
	 bxe3HWqQ26FqwLCvgfNZfVRVFJ01b+vQ9XorkzoIWmph1A/I+r1KKq6j0bcnOyH5Z49zm
	 0h46tCUoWbpbdCL4kwfSl2DRI8iysGC7NBy82/cpe7CW+iWXgZR5qW67RM4XOPB8gyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
	b=qkPbUdfL8uOvpIOuSVkIGRrST/O0OmzJNL5DF45BuvaGiHltVokGpxPrUGLuIeYZ/PXx
	 yFx1ubJTXEXQVOJWxj3zVVdfzlDSRg11CiMt2L+g//lhaRdQMRpFbVUQQkcfKtJG90wbM
	 Veag+C/JuQqzMkEoAnGjkRodA3eW9v2+faec9/acnFZJODifHAEbsfOopiOFHQAXAx8QV
	 rnuY2YqeRkf/KPGB+PBdbUg5bU5lqn2Wus+AmcurhsqQqREzAsMwQRZ2Cs4qD16gp3cbA
	 Zbxhv9rluAC2VBzwzMp1w36Mw5CphmWo08seqh4x41FJHVGDk+qHxRk5Tl/YWH1/t7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pk+SjZlK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E349606A336
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 16:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E349606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pk+SjZlK
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94961bfe1a0so143485a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 08:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746190; cv=none;
        d=google.com; s=arc-20260327;
        b=SsvpdouAtQf/9EXiT37biqv4fdoEC9q6Cz8AIFZYavU94h7qUC5igioMy/Bnyi1Y8F
         AuX0RmeNIC9YHhmClhfUzDNPE6LHc7IC8FeuK3kCqIAAvb91Qs56bOwFUpPooAcWtMXj
         O7ChcehIqur9b7NIOOYB6CisLWA0JFCozQVQpEQpsXLJK+tyh0/6tM+t/xJOjKvImRTq
         tdsx9PeiqFgC+BXjALDlW6DQb75/XMvlbOi3o4VcsL9dZzjGtB31NKaE4CEBNmbUsuFc
         CWi5oMnvIRiBKBfdfEXp5D/6QWwYCqRW+x6VEvJN4+yo0tudp3P6nGuYgabWZVxQYid2
         POTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        fh=u/R99ifiYUA94UNWv0D8oFgetzZDNfE4XVN1L1l6bKA=;
        b=Z8F3NocDpY8i1suvrR+rLI6LsyPbagU3Mhy99jPM9zO6cnycCeh184kUoyJyCBKuXZ
         iWLFrcKEmhOhtto6Mg9dxsmQPUhd0quttAVIZJ/he3WwCzNSJEzpY2P+ksHoxhXRJ+3G
         XCjEie0qDWFe8tXZp5XJwI9JjG1sLZq3LdfJ7UQxpkOarrbcOAsZG5tXpJJnUaVgLN8H
         9w2E+YrvcmBGgOh3hvFuV8Cd3Uczk/k6ZTB2Wa0IVragRy5dv5Y9zkfAl7be+T6rG9FD
         pdNO/+4J0/jFCLwp7Cum1FbEHezNzdsCqcDubgWonMCI6RGi2EY5uFFnNwMCSKQkb5Yu
         EqjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746190; x=1797350990; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        b=pk+SjZlKrNLwAwsSfmbVRNO7lyjwmQjN2bHFiDHO3rB9Nrxe1iyIW9Jfdcf85PoqMl
         KGtJ54IivvxuCc1jYYZEOEEMlQ9MEe2qgkO3QAAQP3VSJbernZSKcFcJuD2Yh7o7+L9E
         9TSI+KmOuIydZ2oaJHiiludB4+i6JLqRYXK8N95XEzci7Sg9jtDm2hcosuEUSOl/TJPE
         Wo1ay3txLdZgGpGvE9rvXACcF1uSi84JLnIY49NsCt5Q/3JcV2fU8BFJT/wK+v1mSD2P
         uHg99cz2GazfZlumUTsryiMP+LXVPhJxxYR735HwXbHQzK8b1v8mvW8xIfqlelQ4spDD
         s42g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746190; x=1797350990;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        b=dioYLNqOFjcg3ERcbjktZvPYI4fSYEJHEJUvSayEMAfryquj7uMClTmI0wWD1vP9/i
         x33er1u9i9zqO0C8XgLRPV8dSpM0Z7rqfb9V42kHKn8VvNyOHNLcIdDC06im5S2TjksR
         C/PRI42192HA5V6K7ndVtmK37jQHqjaPiwsodwITSBIALEvp60Y+KUznNlV/6rJVE807
         1xtPE3tHj6mghzs2uAyyedUQQ2xIgMUi8O8IA+094z+fQuqfq06Hu0E/0EnMFXV6wi74
         obXersK+xRsFkDXTAqDrBviJpd/oAnFQasxpTqE+54dlIJGfc2MbQ/MjEaqTCYmGp/lJ
         1vag==
X-Gm-Message-State: APuU4Z96UaeVeEOV0c5PXAAOCoXoGlOmBydPKiaYNGGLoqYVIZldFN/O
	WojB+fJ2qbC4iz+5CHkSIG+ocy23IXOZBMqJYq13qAQTAZSjdmpnreApqUnDcxx9B9D/cpmTgw0
	0u1ddsUMqaPrDNw1SJGttHVM1Z/X5t5o=
X-Gm-Gg: AZFdTZd0808V8a42q/EIptGiUV8OkKfRFzhO8KxR5KnL9jM4MOhbUOW43n6+s7ayBUI
	t1GdzEN86gsjNzxoNSXiqFQZgUac/QHnSUuVuEraf/xBvgDB1ymkLfF9GP4AGwW8SqRMt/T/H5j
	pnJV6ck4CcRYj8EAKR06TO+vS1XkhL8S0cgyUsIbF4OH6Z+BzFsgQFTHBxYWh4ldKa5n8AyKnYG
	WVfosGjatvklIy44ENAYf+6p+RgqzFdPygoROKgotZ+ECx6Nbr76zX+2imt+fxOBlc3tRYBnFLP
	vvn/Pk8ellmZ8tpB/aFVOxr4Pyvsd+OdE8Lvq3EzOt/F9PodnikPBxqHuW7unFMteQ2sPLTZLjW
	s6/+o42s6Y/YkD1Fjb6xDjAarKmCQ+BIjgPU7R5LvakdKQ0hynCqnUR++6187Z4Z2XG8LT2iMoj
	Mseq6kooImz0si15+YF4U7NZKXf1GyBEEd8TDpYL0GcrRSUEeUPHqzy8nGY0SmwZOVVIjZDpr0w
	TELsJ5M62LEdKbVJQYJg1QFq/qJ8msNdRMuVA==
X-Received: by 2002:a05:620a:2952:b0:93f:102:566 with SMTP id
 af79cd13be357-94a82df4176mr2169048885a.67.1796746190468; Tue, 08 Dec 2026
 08:09:50 -0800 (PST)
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
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com> <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
 <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
In-Reply-To: <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 17:09:39 +0100
X-Gm-Features: Aa3M54rYhWYrsUKpVY6zi-BkOt9a0aeUz4kitySF99Wwm27V7r5FnaAC6foLB9k
Message-ID: <CAJVRaEW_JUwc3zWtLVaQURfkeagy0h3J0+0byUuGR21QrFaLvQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 08.12.26 12:08, Oliver Neukum wrote:
> please do the full conversion of both drivers at once. It will show the benefit
> of centralization in the logs.

Done in v3. Patch 2 converts cdc-acm, which spends 2.0 ms instead of
17.0 ms stopping its urbs when an ESP32-C3's port is closed on OHCI:
https://lore.kernel.org/all/20261208160626.17200-1-ms1qaz@gmail.com/

Mateusz
