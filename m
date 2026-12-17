Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501230;
	b=FfUhW4X8CETgD7R+otRJv9BoVE9a9CifnL5f5YXFzS+NEI1U8rmLi6+wyYySa02a/UuY
	 BllacDhfjpPt1caLRw7lekmWOYE+eCbRRzQYg/N4rU0B32glFvdJziFsf6EJELyGa/Yyl
	 8IObQazHZCqhuKkc6LKS8oJjVqgishOG0TwRWaJiVo+pDmkEbP3Qs/9//slRpzqYFhIBP
	 Pk9f+QSZRvYEtpWfYOCZ6R/MmxGa5o7VCkFAN2cYxxJeQbiLuNeaw4uEyv5/+nwbp2Fk1
	 vbukHGF9uHmAMn5IFR7YCQcjgtAWx+Wmminzmm/75f4D3dKKIL42hkY8BrYLmwmJIZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
	b=u7tE+84H2bO30WaxzDzjWElOR5x0HGwBuSjyvbpes1/4Hk/erQ4MFOnrYz0SgtlTZ2+6
	 ur45V/JGKwn948QsOY07po6tcGDgmg68VKwog9PKOKoCYv9hM/sOS9+tvsn5G9JQP4isJ
	 wL7i3DjjZnV2J3iG2HehYoe4dzQ0E45UcqWQ6Fd9YXkgnVNOiHCg8SBH3hQqmcv5vOsXw
	 pycFjQpLX2mEvOiPhu6LGta+EhsFPoAP0KgzR/hhdu7Q7OQmqOj5/UBB4Iv0xmoKdFqqE
	 B5ncHjdBY1xb2fqJgBKpfD++BzmlHEb8hmq0xNdfyjN0TffbECPVJP6CA7tOndzcpUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4FqxhXi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EFB606A6BB
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EFB606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4FqxhXi
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5604f82e240so4731711cf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:53:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501229; cv=none;
        d=google.com; s=arc-20260327;
        b=VCBr2MFF2AJYVJMCOgCaBG0rCXR+euhjEmDrdlDYiBawWvdVJ52BGws+2KnNnoo84I
         MW/ndNYgMGvpzkGcHm+XRSvYGQ0QJKUFOw1Ovk2A1MYdCIBI4bviT8T7Kw6ARjRYYycu
         R/zWJ/q2SJYYu74u87WaAgmlQ8ehOsSc8PYXLMBE2wUsGRLjs+trnAO1j7pQdRDu16Zn
         jeO7VHxffdqdaK46MWxLWl/RJL6ZwiDL4YyVQcQwtM9AG8ACl17NNBwjTvPq78QYIMgi
         VMOTu86KYeAcb29IDPt6oTcGG/4XVqUsWV0DN1baZ+u0fCYfsFf+0bjy9Umgzmko3lhA
         iH1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
        fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
        b=BCPwhpNgPCXOFmtTC9rni7+WQyaUzMPTb1whrt1mQ7IEdEFE6tVovX8OuJpMJ8+yv/
         1gI81hEz42l7x2/ziu+IMypAwnELnYOYhSUr2GYgFrXUOWkWDx/zXntRKXvOuZdAINGJ
         VmIyQxIEgq1OMXItn+XRugm0Zfh5LjE/hAezeJOrR4PJrqwEa6Yl4mfhzObNNfHxnxI8
         lwAb8ogrbmqiClnqsZX4E559dznT507ueW/80mFPYKamnD7t2fUQGK8LEm046kaN+tta
         jPsRBzoQLnTboXnHwBtbMrKEp9dzDQLIDMHzLeIuTQ9knZNaG7x04hocbtfOOMZPImQU
         pqsw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501229; x=1798106029; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
        b=U4FqxhXi2ehxMaIqorjk9I/IUKfnnOaJQTmPoh1nUFuYSLakwzLTzLxHVR2+H8pbsE
         xqkHvkb/MWwGL96HRpjQPmMR+5nHPAX+Lsork3UQ5/AX34gSj5hLBYfNB9Kjb4aTxXm9
         fnIvXADmPraKmDW8ecGAPgIAslwAGNZNxkZNLc0zvhInOrxzmiae6jbZ3YJCsQJSi0+7
         UlatUN7BZdgxRLBaOmnifex0H1OmO+qjzl2uOKjkfqDG6TPNdq3INeJIwSY+uhJ01JO4
         9MojHHa/mqosCfmjXCrMKwcHb6uFOsu7zmD5RBiiGY8nmityOqx8B4wjYn9wNFLw+wDx
         wSwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501229; x=1798106029;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
        b=sV/4K3/em3+T3A7veabvu8jd/lFHDHOGsOHoB9e/qoE7vpLB0D+C3R5Qf0/W+Z93Kx
         zJIje9kmJsxuctVeQspEv2Tsk6xxXmztgYRGjz0PYoQy3oBYqW2v11uYgQ8iomyz8/O5
         s/YJly5dgHlKX1MnkhcfQhyiHScAN0T4VHBHyEZK3GCJ/jJkXCbNt0/0ooTUtMpUjtyt
         KABESTWSyL63fu9iU/KzXIGNIDiX1/VoFiCIWDZHu5c5JVHsw7E9jHrS98nRbjw2wlJG
         wNeLP0wLYeXE1jTsm6z7KjU0mZ7lZfBhy/KZpvOGgu95QUkMLglwuZEL7K/ixweiS+pv
         LR3g==
X-Gm-Message-State: AB4q+uEretwZCMVUaPtffdRW/YoDgx38OyMcNh5KySwwnfRLfwR/XLPz
	ywg5uc08Dx+14H7WmRs9EDTofHlx5egCdpL+BIZ6GdUCa/0fpjrrQkGkv0GUCX5rP962H0yVlDD
	su+6K+i0bA6WWCTMLdzH9msVZUc7qR6M7NtWU
X-Gm-Gg: AZFdTZe8TLhYq9GX56P11OXesIVUCSDkDo2Vd66KPFFNOaAZxOyQe7NKOLVsaac3MLa
	Go9meJ+ZNvtCPYSUNhjBTH1NiLPhC+ORqmBG/44glDDU27I0MAARbUF8fZbHBXn2QGWP7YbrGpT
	yCxUXzMS84ZXc/xWHKvX1bYP0dSqVO0BEr6FMg8/L6xIm8s4bgKaDSL/7BERXX/CcD3qIBrQT4A
	CMRcFgiW9hoOOsvk43fZ/XNLLw5k1cf/q0qhC8q6596Z1y0OEkELNylsKj5WO+0CmAdvD3NYLac
	1g4i4MhY/ZT698JmB0PPGcXXx3Bi3iIDq5WKZtsv9TyYk2z5XwkKbsBP+BahYbehjFf2OStVAzS
	1wa+5L/PlLHfvywN7dTQfCFyAN8XKUYFd2up9Ny+jDS0fn6lus8FPW4h54bENNuncdaeUTwdMXh
	YEw6Gv+xn7IEIViLJLyu6lai1TlUfCQ8067LoNVA==
X-Received: by 2002:a05:622a:350:b0:55d:2cf5:4231 with SMTP id
 d75a77b69052e-56050848de7mr19429571cf.3.1797501228574; Thu, 17 Dec 2026
 01:53:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216164442.1778955-1-pavel.ondracka@gmail.com> <sashiko-outbox-274765@kernel.org>
In-Reply-To: <sashiko-outbox-274765@kernel.org>
From: =?UTF-8?Q?Pavel_Ondra=C4=8Dka?= <pavel.ondracka@gmail.com>
Date: Thu, 17 Dec 2026 10:53:31 +0100
X-Gm-Features: Aa3M54o6jW1rJTnd4ZgqNq6XBYpeW1CMA5wqjm-xmvigsqIYtH6tFmRi9ap8Dfo
Message-ID: <CAA2dy43BvdNM_LsxgT5_gaWqYxZzfN+BjmoxN4oMtYZCywSuJQ@mail.gmail.com>
Subject: Re: [PATCH] drm/radeon: Unregister the DRM device on PCI remove
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=C4=8Dt 17. 12. 2026 v 9:18 odes=C3=ADlatel <sashiko-bot@kernel.org> napsal=
:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/radeon: radeon_pci_remove() unsafely tears down rdev with
>   open fds/mmaps
> - [High] drm/radeon: radeon_pci_remove() causes fbdev NULL deref and UAF
>   on close
> --

Both issues seem real, but currently even unbinding an unused GPU is
broken, so IMO the fact that we are not really handling outstanding
users during the unbind should not make matters worse?
Pavel
