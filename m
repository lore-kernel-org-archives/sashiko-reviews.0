Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552625;
	b=G0onOSm55vnK6J4LmzxA4gd+A51u9qDbw5EGiike7jVRQECkm1o4nOsKF9RrcpIjWrBk
	 h4xFvvsHJ06+0hKvG+d/jiVTYMvFb3OJiSAlKayk6WOa+H/uyixuRDkiz9mDV/riaFWr4
	 BQB1gZwp4f/9iFJKZygJO95rEcc4xFjwMCxzsxNneDkGZ81sEM6PrhR2ppQpFiwcj/ct7
	 8X7NuHxp84znoNydWpEEhq0V1m74xOiyimW6+o5TYFcLE2p+lesejk7E3moBGsGoA3GiY
	 Pz13xRZBxYMb3g1kg7RNsg4ohVeXb+rMQvryswYfHzON4el4I3nc5H7w21AmhwxVkmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
	b=W299tZR1ecFMK+uZgLlXGpnEDhLVOXN+WTFf3IIbI/Pw6EtVQctbXMxNyVkhWPFKiw1g
	 8K4QhvbKKUPJTK589/0+eJOg8w/YAC9OKmXFCJM0CzR87ok45CBtVN8HPmVRP/YOnhTxC
	 aymbt0J9WnTARKkLtuvnkiNCBMcss7phQOYOIwcbcINRT6jO0ioUVjILts6kv9HYa5Bxx
	 8Q5WeTAj+6oSSSVXR9tfr97/NtBrMVDGUSmcJK//2iKGe3R4R/xdakdftMX/QNFhJ75PZ
	 S54fJm5q8VFvo/qa/yDS3m+bmYSRV7XRmmj23JnzNP81CpVA+P8/jN/jbi5wG9B+13Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCyuZVCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B529E606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 10:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B529E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCyuZVCA
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d556c05dso41754886d6.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 02:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796552624; cv=none;
        d=google.com; s=arc-20260327;
        b=M5OvW9P2HGhUABzkwnk2RkqgY4SSN13jXw0L7ZmaS1R/DSGy+z6SKdr6j090tebfIC
         /OQneKdwNvp6bKDB+t4xeALVvMcSiKMhu1Awyiu5DEu5emS1rArjNCT8VWL1GUVAsGXt
         NqVyvDhNPsfL76y81xpUhTfY7ZkCrCnfdOABt3ZIUxw7N8JbNyqj4rtNCUeOzpZX7B1G
         DLHwdWFxTT3zQxMvcs6p7sRBqZ+v+8pbg7qLiI8HlS27n1E98gu7crtMAC7gXGCGs+cv
         L1Jx6vh8+9ngbdl8b+lSHZ3PnEvu6JUTjGAZzJH5+hx+XsP+L0mMcXlhKOqcRzhq6TyZ
         e7bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        fh=7XL+Rh0mlD/TKIMpbXid2pQOKOLU8yqGMnUY8+L0QwM=;
        b=OZARmYPoTxxjd2AdcLwwZJK3oxFR5wI12v+MK44idtVnMA/t7ryJwbmXOF2lxBsaKi
         Kj+EaPWQa1+EwQIrAHvwKvqDDKvxSBpcE0B60j5UhvNZ3w1s0AXNZVHBNU3uMbItWIGZ
         XcnigeUYldYJkAoXTuJ2qz1C7TgEX/LBTSpdvK+vM6S/AVpRnyEVxLQ2OtbVqBDHckyb
         +z62wiiYkpNKoCPzKJC/denkAZM6bc+LdOJwpm99ZShgDUlB0S6tfYzUsQl1CkJ77KbX
         w03Nj7KSQDvPNdNaw8G967SGgmsWw64MxgbI/G2l7sywiROp6eow1T2Kcbg1SevqCIDA
         KseQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552624; x=1797157424; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        b=bCyuZVCAEOeIoT6tA3bEfR3xMcoT+KGqIkgHVH0vFzPUWTCz7xCVmiqGmaQyLGorgO
         Tiw6td4ACgJvb1UaYuU2bR9lxYX84LkKnZb3DkgLi6UgGA5qtKp3zvRTW3a3mH0gdbgu
         Sx2jCa1N3AtCmheTsG5Z+9bDM9JAYkw0tPeZu+dk9rzMCnBVRPS/z9mjKHW0AplethcC
         phbGk3FiwDipwlzqErIiW5ppQqIXUbw40JqQT1VWq41V4U6F0nice3hG264AtteX3nag
         ZXyat6yQ6rM94uqzfBydEgAwRVuz7ThebyZtxc6WPTemkE9fLjjSvG/Xv2m4WmYLtmji
         +fyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552624; x=1797157424;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        b=YBa1p1kjCwVF2NHFTtZx+pIkI3d+gkpypg+51yFi2QwvxjBdjF5CC9jZoQf2OKe19q
         y4+/DsAoZq7HcX7zq/U5WHfLlxvPS7tYJmDIgx/2rLFWhDp6kashI2CUBC1Fs5HQWpr7
         IDO9LerLldqW91mMgXxFpOxtRboOjfmwjAYUKXFBs92A0/IvZO0MFYjU+Qtla+CegmLj
         bOQGIXBUQ/+NLDKKLtC/ymbA5uNbgQcjqM4FBddKesTsxmo5LcUL4s+wUS28dJqc+Ahb
         80NMSTg6ww/dEBwu4+1cYdYkPdcSK6jF6SgE4FwxqdjXkai+/sfLVAsm6MYaR/VxojkA
         qWQA==
X-Gm-Message-State: AB4q+uG2IGIzKpkC+AgS3kQo4beJCfxjDtRT6YAUe3FnN9dArbeB1zV8
	ce+3UtsMtWf4HfkfVCQW3Ym5Gtjn6QqGUQyD5UXbi4VdM82c83PKQtVTA0iYUwSwx6RSqif6yOk
	7rr1K1wZG5S6SaqPDDfnTK1L2gx8WIIy+j2VD+BY7/A==
X-Gm-Gg: AZFdTZfAKpMeWB+8QseDCVWTHlNxdhiJof31QVp/X9ZMYj+F9lYELIXqlShJSiWLUxc
	4kAMLNlLQ+9nscND04aLTxajkhNOUzi9L4/Dx6kLypvJElCfRJqARZ2HUewlgYDek2XiskJXAvA
	33jF4Mefng1m9q6TD6le4jTMB8tNeHySx3Wy5/xtkhBc52WooIlejHJM5RV58+0wHJpuNl/lV1F
	DUY5g2yzfckX0JT2VzD0wLVOAOuZtUXIZHAU5thf67Umejt+M9E57hZ4X0hW9SvmUAVKAfAYlaX
	D7g3gCzQB0b2ohbHvW1lc8hm404yuuwdoKkQjLP1aFVciR/Zx/2P78Kk0ObZx+PAGCrxRxK+C9B
	zlxW2so4OpPCL0LI/MfEDnAdIiJ9kQOxk6ZQLoMsUYnpIhdq0JZd/jY2IO66gZO9k35d9nLMQOm
	Ubqq2sBV9H2a9cB7yOY3PvUj3O/+AJsjO7KRODCK99zOjxBwlOYzk0XPgwP6n/c6YhDUKox5QCT
	GGQ8a3tbVCwoGkdy5QeeYWzQJkSzJdukF0ZcIM=
X-Received: by 2002:ad4:5cc5:0:b0:921:ded1:2bb0 with SMTP id
 6a1803df08f44-921e247e70bmr109900016d6.21.1796552623755; Sun, 06 Dec 2026
 02:23:43 -0800 (PST)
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
 <sashiko-outbox-252017@kernel.org>
In-Reply-To: <sashiko-outbox-252017@kernel.org>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Sun, 6 Dec 2026 11:23:33 +0100
X-Gm-Features: Aa3M54rmHTvvTyDQiDgQ_bdQ0b7zdNHOqcv6-kB9sD5LUxRmQQ1Qw5EMo-YcWUI
Message-ID: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 01:32, sashiko-bot@kernel.org wrote:
> Does queuing 32 read URBs introduce a close and suspend latency regression?

It does make close slower. I measured usb_serial_generic_close() with
ftrace on the x86 laptop from the cover letter (Intel xHCI), 30 open and
close cycles each:

                                 median     max
  stock, 2 urbs                  0.46 ms    0.61 ms
  32 urbs                        4.7 ms     7.1 ms
  32 urbs, all unlinked first    1.1 ms     1.7 ms

I haven't measured EHCI or OHCI yet. I'll see if I can get an older
board with both running and check the 64 ms estimate there. cdc-acm
poisons its 16 read urbs one at a time in the same way on close and
suspend.

The last row is usb_serial_generic_close() calling usb_unlink_urb() on
every read urb before the usb_kill_urb() loop. If you think it's worth
it, I can add that as a separate patch in v2 and do the same before
the usb_poison_urb() loop used on suspend.


Mateusz
