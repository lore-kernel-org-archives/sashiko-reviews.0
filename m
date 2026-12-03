Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282128;
	b=V6bCBYWN+7gnC6P4rO3vwQ4enG8HSb4XfaDxYauFrcSJJWDyqZjObgdlcudrlO4bMXmD
	 +XIztHVsbwC3UEw+cz/EmL3LDQiPvtlZmc8P+WxrySX8+wsrGf8e47g3k1Ut/XFDd9xmC
	 93tYSvweFsnALOFok+lKfEbBGWAjU/5buAm1thjN4kBpNQZL8TjS5huk1/OIlFvpDi0hu
	 Id0rPgZyBeRoGyF7igH14FQmWHequYc2K5t2VSw9EFHZ4IEgGc9NTZlgP7KmxXOv7qAoe
	 rSAvwV7Q9qIICdITyNNIDyJIK9UbPivaPrgoQ7wyfAz8Baqh+CP64yGfwhnyTZS+GzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
	b=5Ew45y4pKwGR6tEFei6xpyaaOFn/Am3/vkJo0QKExsJSeHWAoU9FJZiPTpYYwRl+Lfez
	 7v3ASIEzwhoeUX+/loEo4HDzZcK+DL7MaBQvZdV/s0Zm1SgcjQTAI4hMbKnAddDElLuby
	 ywpcfOmfNDnE5UvSYU0D1QbxVJEigMWUknK+rS1M5j/Je/BB4HHh5em5na7ChHgi1l2rv
	 +cBVRR5iHpldbOHl9B9C50VsH7mACdnCXvmizhhXK6Pu85F7zRRA3zhyefU16+bIXOjM/
	 fouVpT+aic/ZRGz2nNuvEE0aWJlc2uYGB15H7NCYSnj8KT0RTxvqvGA44xafgjDBVkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDyeXLQJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D635606A336
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 07:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D635606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDyeXLQJ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7669369a91.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 23:15:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282127; cv=none;
        d=google.com; s=arc-20260327;
        b=DZEzwYHtZoEBTJXqDHce3U+ynedxabuaB0/Tpmq+3jkT+DGcWeWsQA7F4vc4sgB+wn
         L/vwBHFs5rG3TIK8fGFCFJZFMBigWiHSf2M+iEKjm6oO3YnAxkxe7CtsPxejs2Wuu+Tk
         woZUZjI0p05uE/Izp0PIi1zMTE1lBm34dtLMGDmmZdxw8TRtp3anxNxkIOjlTp79dNtT
         uRFGWJsxwC78IIaEg/tsgrjJYZ5/S4xQW+9CmwpKBGeJZx8TF+IISMbXmBuhHDRuYUxp
         3JCiKkasCLMDs3FxbbVWQ67dApi1P/Y2jx5TFNWc18XbWVZ0M9wiON475jqfvTUaNaM3
         Z8Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=AfLoh1D83ICCj1hjGOsns26kxgIsmNbDqKbPHo2MfuHFdQBIYfiu/0lQ1j6rfxirCh
         zlNsn6RMaxTJ43zTONS8ajvpQ9aQkdHQ4rO+Bq3f1YpguCPuW8njJM71CySxXvSpzuL2
         Jwt6FvSggsDDsNmOpsIEZqKHkf0jLjb8r9HMmL93iSY8JGa9Xl2GzKYwRxxISQaIPIDl
         zhOXj5TLdWgfogTAcKzoz/pwiPOqwbPGwJFj/leVfkkphmwaMJfirmetyDWbwNUGmk+Y
         syoMmZJL7MCvkXz4F6OlJPLmjlJXJtLpognimvk07ZU9h67J1TY6hb18+89HxLX7gbou
         MBfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282127; x=1796886927; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
        b=iDyeXLQJp4gUapP8nkiLd6TbJWwdeXvE/1iH16PpHL8bQwXaXROl3/uHu0WQwlChAI
         iooc5ZaP2QSFT6aAoyxaAS6TfuO0WptR0dW3A3N+7W1hYzQ3PCBQMoEezVJwDh1ok/Md
         S2CcrJSkjrczzZ5mJ1mCUpFeKJK63FG3NTmY9xlZNzaYnBzuT5XamP6fmsgMbzvNnXzv
         en2ozymMAHOODMx1yHZVY2bYjGLBkUF+TwpLKeOh3EXd2dXYZgZSiam8oH8iBFkwXSyf
         8uKwc7BnMXdVdT2Q594h4zzLjT2u2KTZ+KTfAigDNH+RveNR2/TtoipbziVrxbTi5IGJ
         kRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282127; x=1796886927;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
        b=qwFJbBV8Zfp4+El93t4bIka8C3DLhJYPbqrQl6LXRXcjW+668Nlz+XrJQZ4D+/ghUt
         Lb1WQwBJWsfJZsfOFdCaiLrUSDsJolyDinGj1Kq14tGZmMNDbaxHMIhas0HGwjEYhWwP
         X6uYqGOVOrj+LeTcMMch8zUMO507LRwVs9lJCoAY5qBrFWn0lJsuKOoM0aDrQCMLLkJl
         09gVfLTIapZlTLkxB/EK5VMJwLWGc5BGB+2X8/qqpp+Bd2RND+9h8Cl5+I4t9qKXBiE+
         yjuqkPLAIUJGY5MnYvXF2Q0c1IKtPe2X6Ko9nutufiL+rWZN8/smlA7xrofekNJ6X/T9
         LxGg==
X-Gm-Message-State: APuU4Z+dsRXXrifDwE5glropTv4fOBr6MWmEZyYfhcyDwiqAhaD1ofRW
	RBdCdtUGdGG3x0hoUBfLSyUAlMveFCPPU7jmtkD+EDesgIBVioklfscob/Mq3bL1dlvuCRCHZxF
	0x8Ic9N0kEQSzuNH+wOVGHlioHIVz92fHLHje
X-Gm-Gg: AZFdTZeUK95vExAdKH/2gdhs6udo1x3YCZrm07ZYGafb+sHdHRBu0xnCJ4/gUCy3Jr0
	3OjEHT0yJqIq1SRaZHxO6x1qK5GKFrrsfdbstztUdReSN+gfuSX803VtOa9pCiXBtZfL+XcC1QO
	LAP8cHC04MP+45+RomXpjjvJRd22yFqcpb3jXXY1gv/OMhGysGsjEHDTkiR6t3EViSpn6pVybHq
	GhY8vCdH4trXoAJrMDKmxmHK1UIdQCTAfn2MokgdcmZ71gQXi7+GHhZrKTnE7hn4uUmYsaQKvCp
	98sBa6XR65G0rXxMJQIA9IgxqhTLxTv62k7vkqLpgx33h0dWyoK3qtrMjLZWcW7kbAorarwqY8/
	X3EHuXJe7wtmKBsxHc5jceFOXE83sFutvN7QN2jZw+ttI22QX8p5A0ttuIGDmyT1cP9sy7hBDaJ
	Kv+5R2urrymu2xlmnAr9YJ408dlbqjYJQt4a1dxB6DP6Sk5fMJ
X-Received: by 2002:a17:90b:2792:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b41cb0c476mr38090277a91.49.1796282127111; Wed, 02 Dec 2026
 23:15:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203063435.13517-1-phucduc.bui@gmail.com> <20261203063435.13517-3-phucduc.bui@gmail.com>
 <sashiko-outbox-247250@kernel.org>
In-Reply-To: <sashiko-outbox-247250@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 3 Dec 2026 14:15:15 +0700
X-Gm-Features: Aa3M54pqMI1yb-jBSmnI8aR4yxzpEuDN9b6KARijvKTOj5yBDrivvBoe-wE8fUw
Message-ID: <CAABR9nGrkggpBGn+3tFbHdQaHv8hMv4JPa-xNJD1t2pR9+4bxQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: bcm2835-i2s: Check clock enable return value
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> [Severity: Low]
> This fixes a clock-imbalance bug introduced by commit 517e7a1537ae
> ("ASoC: bcm2835: move to use the clock framework").  Should this
> include:
>
>   Fixes: 517e7a1537ae ("ASoC: bcm2835: move to use the clock framework")
>

I don't consider this a major issue, so I don't think a Fixes tag is strictly
necessary. However, since I'm preparing v2 anyway, I'll add it.

>
> Both callers (bcm2835_i2s_hw_params() and bcm2835_i2s_prepare()) already
> return int, so bcm2835_i2s_clear_fifos() could return int and propagate
> the error.
>

Good point. I'll change bcm2835_i2s_clear_fifos() to return int and propagate
the error to its callers.
