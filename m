Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187236;
	b=d1bsbJA0FHv/a6z4Quc+lucSFXIdUKIPNctRAWP12en5vQr87DVkCs0zB3Az/+4WYGKj
	 xu1m8gxRggwzSp65KoUOb96u5+qncFU0/B8aj0woEz6DgK07HBCHZHq7x54PcSf24b3kF
	 DcSGw1iOmNIqvbvSQfRvYVTRZXZYcUPdb909jegqzh0wc8QBWcfyBvOGdd6/JWWpq06F7
	 yq1pN7XoyJXZtqn/vIZ1SSEVQheGOS+uk38SvNxqOXxdtTmhiX0R8E3B07BAynXD+iHeZ
	 aXlBWeveo1ngEE5KJY+UzNZkVZILg4DQCg4WtT/vNDymN1RiMdqw9aANMc5GLaoEAHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
	b=g4mtUjYm2GzvwiIcV1dVlH/TnOfKYhyrsnyMyvW7C0vXbmIB42uCrFFQqzXw9MIIMbNK
	 KbTpAnwfGC7NlQBQF0tVLDwmJlTEOtKuAn/0Jw0SZLosSff4hhzBz2yJ5WW3Ekggxn4KV
	 WU7hkaFzkeJH7sMVQRehSvscaktfpi6Iq50bHHtMGuCNQ1E9Jn3TP2UdhlFeChg1N+E80
	 MWo3wMsvEYU0XuOuevqtk1aBdpXlmeaFR6XgE2ScnuZ6g0UDgiswvCe4BtOOQcz3C4gAn
	 ua6DP0rSBXVZomABD0+T37KENSRlLVdj0PtqjGu/iklj8QgRg7WkD9+gma8Ji9pMLqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qc/Y5epw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6340A606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 18:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6340A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qc/Y5epw
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so3658626eec.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 10:40:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797187235; cv=none;
        d=google.com; s=arc-20260327;
        b=HYcpgbRw0k3hUSPJY+fympSs+/2+aUAy0nAQ+ihlsNEs1OT8owzTLdKnKWgHWAItf1
         5U7QDddrjT2chmD3ILjSzgmfgE4zF87VS9nXNLTkWUK1RtTeuTpTnLzJ9CehPN3uNaHa
         mDsXiiP9BsY6fnnVZgBDlg/+74eroK2u1uBh6lM9eXVVHJPHUmmzdh4IWZjj0jvFuk7H
         OHIKxt1xLv44cDNjiQMT7Oxl14GZ4cAYIaJntofFe5kz2XY58us+PiyiDQAONs6/2Rnf
         aHzwsKTywaS/1adDaz0iiE9X//lJHkK3pPxf4G5kIBt79PeNk7w5l/FWJhhOin8XfFzT
         tmCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
        fh=Gm9wmu1k8YqrdUHmcyzqJMq+MJRbGwMyGWRI+6dhf48=;
        b=DtixslDSStDXnnNuSBVcy9OFgomVmQZ5SRsD0McagkyKjI68aYro72zK6aAot0Gv4a
         OrSmL7XoP5tjPzCWQoYmwGT7q/w9pXSr+gnWkqvjnJRLx+5E+8CH9E8kH03DVWSx+7VA
         7Oa8NQR7eKeGfCcmNTGq2X+XNu3kRwextfflmEqCx98FoCl1yFAtaemX6HaFILQ/e3oj
         G29EX0LwWyHV2kFvBu0bYMcqt7XsAhYh1aX9UmozsKALlycjQ+oSMcwMzuHxLbgUZEsq
         mGabEX1WcSH2YQfkDPnr73NtsjgKwumcNtO66lbKN/ziaKqRy7ydkYsNDzxiNy7qeFRr
         spjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187235; x=1797792035; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
        b=qc/Y5epwiYxMhEY74of2KJnISjgmAmAFgYoscx1SyCdG0zYfSYKsoVIvfiJEgoVFPF
         xh/560CtlC3OuR4Z+JpaIzusYVJElu72IRSp08Ushy3PREo1lnfUszJOn8ubjiolrpcA
         GP8iCFzg978Cx2r0fHTok7U8fBAkZL4wYm+lnRxYlrp/K5yQrL2rXn+sL2m8JJHqJLAM
         kuSm4Lg+vOsmDDn1FIPCiZ2m8yRBIUaAn6FNDhifMVg8VgElg5Q8OSrmpvn0i2p4kAaV
         Hm6GoldL4j7Xu0z8obUxWki67Q6YhnDqH/b5k6bbPKXiWz6w88CgSDRKuFsVzw7l9z/m
         3yzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187235; x=1797792035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
        b=OJO3KIghiZZ8qHe1XOrJq/sfxrxxUjwu9baZ/q7T7pgARJ5yfAk1Yc3WX2/fW5gIxu
         ren/vu/MjDQY3/HlhzDXsCcvDBsTxVVU1RXX1OCrxrWHij/ePInHxBaIp8e3bUsdLvnR
         pNJtVohw1FHv7y+89pcWDAS6r5odf9MEIvspgCjnOmrm1j3xKWAk22TnaZRrkH9dkMrb
         JlKxr81ooYaJHzn09wyKU3KtBzqI+nTVFaln7uf75pvMyQSTaMtCDbi4SupsnmOEs/pB
         dLB477bdDvILAFXAljnqxZfecz/OP6P1eJw0ixDNocbApBygJ6YyJyeQBvMZKzkh80LZ
         uc3A==
X-Gm-Message-State: AB4q+uEaxV8Fd7IQoOQtizgZiOF/f2G5x712KWC0q/ihA3i4VoZpOqLB
	3CuKFcQnEZAFgkU89PW0ChH2PbqeebyigAdONpQi/mOIz8WV5MOc1y7wfSH9QyvnbybMx7BJgJm
	WCMWe15TZdgdjii9v5S7+HikRMYBQdGoZ6bdSSBE=
X-Gm-Gg: AZFdTZcAKcoX0E7uK+HVufJlzD30IpzFbWS+pomvu5xQH+uOzdO5fyEq58enN3EBesu
	NKybJLK1w8I8BY6fYSecOnbJW3VcJXR9c56+HaRIQaMnvXy6/QdvE9Rny/nG5WQMq5SyZqZakh5
	7ygLBMjLCOw+SfL37YtppJUH5InqSyM63u0hgknHk7XsbnmP/MvxI+6cFe34ktPpLsxyknaVuQz
	R9UnC3TZzd7wmL6D2ns+r+Knhow2DWD5GnOO4jsRTO7vPaqJ0zgwscttadzfpt5nXSGGMPZU3r8
	6C0o0mHzkUrLyeKSaMLAJi9h74HETo2JqHgqueiGV4+fzDE3JKrC7TmYfadR28sNuYnx23Dh7gt
	AoXHC/wtF5msPXUU1uXvW+EifwcdF0IYe2pOJT/RgcRAQx00SitxG0Xs/rA==
X-Received: by 2002:a05:7300:e82a:b0:387:312c:1d5f with SMTP id
 5a478bee46e88-389f63d12bfmr6330409eec.21.1797187235259; Sun, 13 Dec 2026
 10:40:35 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213063823.1524567-2-oss.patchbox@gmail.com> <sashiko-outbox-266370@kernel.org>
In-Reply-To: <sashiko-outbox-266370@kernel.org>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Sun, 13 Dec 2026 13:40:23 -0500
X-Gm-Features: Aa3M54rkMvwTg50-V7KIJ4aL9tSHvzupyK7gkLp4w_HeSykNAlXw98VMm7__Yhk
Message-ID: <CAGG=RgAJq9axemcLmF0vLmD++OnUoeY3_EBqPMpsHpuKUKGu9g@mail.gmail.com>
Subject: Re: [PATCH] iommu/virtio: Set vdev->priv before filling the event queue
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Eugenio Perez <eperezma@redhat.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 01:52, <sashiko-bot@kernel.org> wrote:
> [Severity: Low]
> Should the Fixes tag cite 169a126c6e88 ("iommu/virtio: Add event queue")
> instead of edcd69ab9a32 ("iommu: Add virtio-iommu driver")?

Sashiko's review seems to be right. I'll apply this to v2.
