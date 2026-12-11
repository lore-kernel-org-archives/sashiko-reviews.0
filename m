Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010006;
	b=W5j8cwQ3i5HI2+Sgoy7c2UsNDskqQlW43UYvmJ5xVSLGraczwGYM+kyjTNCuihoBRH2+
	 /OjBXoGnrd9JxqKkJcBEFssQ2gtfv0RmOkDAyEo7o41cOfRgYGhPKGX/UBqb8imiA7R9C
	 M46B9drB08D6SUqwQrFtZ5MkxoKO5e2rcKmUPO2joEiR6YEzEYF3xSA61C7/rK4FYNRgO
	 NjcqLby8GX+gmsiGH70UkOw0ZwjVlcS3WpKUftLKZXFR5QKELbwdHB1cn0y5JQHEc8maM
	 SQMFymsG/JOVEO/Ie5GphSE+aTp1PTzE0lfFBFx2sl/UCXHKxYPzY4U5gbKYlB6AneA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
	b=XEHmRxeJqdTbvr+lnzDCPkZXV88LJqPeRdoH1gL903Cpdn92yHAA/Cw3zWcx6ZoLoE3f
	 nHjEPkm/sMpkDWkiVPpmZhoqQQkUSiVttYMGO1SVdsZxntGqxPi9/UwpV2FVK/cgtB6l/
	 Q+g5i64e2jbcHFzS+c0eo7Zgyp0tLOJViL7Ow4jVQpbhE0nVJUvo5ErAqvveyW2balkAh
	 a2PtzQukF7Y9aaJfTjr0VHhwH61q6u53aY86/lxYaD5nzAYydQW0bT4S5WxG6El+xIz28
	 GRVBsYzvxt2AaTiVpeIAlyYLKEqoEKgW2EkpyZJUbAKtn8BvhxCxTArd4uH/JfbWFUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DdoSEycj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8125F606A327
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 17:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8125F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DdoSEycj
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48ed0b68895so649380fac.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:26:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797010005; cv=none;
        d=google.com; s=arc-20260327;
        b=V1xPu5Qf5pGD3BBNLdfkeRgFAz2MfybNrjmL52UEVCPa0Mtj+PLRl0nRzN+gLq4Spz
         BksvXQ01ryGbqrJ/RR1tf7yKc86Dw/H8cknSQC3pBcoO/RGtThTUkttU66RDN0fCJZfb
         PzQR//EL2tzgy53/v5kHJQMToy1lsNa8IGuaaW30SuNRF3fOPozwPINv5NFklywCnU+h
         K76OTr9i9GF7uVt2LKkVdh3UgYy8mfILaOOk3YBKeS0qdiVqjGCPECF4uId+JUTtXa9r
         3rkG9sUE9LaNqctY9472vrQuF6gvKNMve1EAY/tnS9FsOoQgtjPSEWLnhHHPYq9/YRtU
         PkrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
        fh=/qU+yrYvr4MDoF1NVWDDCongjaKy85ReHk7GnUSfThw=;
        b=HBeBGSLaUr9jHHaiimcwHfT9V21aTzMXtG2k0SElzoJ4x7baQZw2Kw/vvOm1rfy9qg
         thZh4dNCAw1+xWx0PfNXo0dK6GHXB/yDuWWxGVZch54DfPffGjmFnwvreX4uPNpBGWZJ
         k6tIYgIDe8/ebJ+NGDi7XNhFS8Xkb91QPGk0YYMSpDKlnBZ/PpSr/M74AbFGQ7n0uol7
         xChOcFFAwlcX+IAwKXPYmecWJuXlR5oyWiQbpJWcwTgQ+ZcGTe+/GOTFUNbNm4bvJ7hW
         xWFujJQg+OUgWhirlSZ5R8cqQTWfd1DFAHCdgOMuZbasPxuoswBacXAwPmoUtMZMKCCM
         ZF2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797010005; x=1797614805; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
        b=DdoSEycj0M+tnu7cyArwM4tfZxebHRSpn43wMkHSxFuUfpimkP2dc9XZPN7ofnz4m1
         rN1a0uIjeW31jmrwvSa5MUNUc5KoHZ+JTAfqpZtQGwDoOpEbvTte8J3TbTT4nBhr4KUP
         byln/jtCxtc/iPLlwpEPfu+T6U7AqCbb/d+T2hTj95KJE6qpU3Ac9eWRNn/8rjoE1s9i
         kqn1LN+SvdG0qcevmwuj+zsPvJA1Wvw9HHxD5RHynkZ0LGBFZG0jrPhCMPzBwX9VomR8
         M/MpeyF2Sq6EAZacmZnZ3IhyoIjpd9QS3avUaEhvn71Xxu4UY3T4mKM3JYgsUv0lS8a8
         +9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010005; x=1797614805;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3wOfVw33LfZ2oehzUNOBVsbDUdKCxx5ajPKuB4fOpKg=;
        b=p9uFa+4wrWbsGZOcYDZRWiqC8WIvbHY6H3+b+uOFNUEReOzzufuoFgwmikcPnNAWAP
         v8qBFk6HVyHKJOh0M2DW3xnpc6+YM7NsksAsHY44t7JZjElLYgsj8DWCURRPRUhpDXEe
         KjR5bZkyqEi2rdBWaZjDZ2biMZzfhCJ297nqCRJDhcYKLUVfB12VhlFPcZwdAtGjjame
         2nwpknSmH/fB7B/fw0js5fUzLwTnCyBu93OP9a1p/YpUOdNL3+XFqae+JF8/OOXyfDc4
         ZNLYlrR8Go9IuZb1n3RlFN112fpvvD5D7+Sw0jf0UD76XaUu70FPWx3vUYH67UAynf5z
         VelA==
X-Gm-Message-State: APuU4Z8oblN76EUc7GCVDapPHbqZSwX/MSmLXX6g7gcbJtTam3mZwFXn
	+iG6flqk4K2ZtZcjpYwx0YQ+QGM+AzyJrGuTxqsUWDIbHIbaUJ2Zs2/JzZCrg8upSaxZ7gDKyZP
	QxNkKpqbgjla+OLuoxZD9vr9E85HhC6Oao55n+y0FywPHiVLd5FojChPh8xU=
X-Gm-Gg: AZFdTZd6iUIEezeMYSz3TNoc2MGpbK33GW7b+Z4KXLRYfpyUpZWeqrD6gvqp+GSfMHr
	iAYsgdx7FsPDz7rFMTt+X5j/lop//Kf/LgoIxqZnCwzHwRozHZ7WG5gdNKtRwcHYRGVe9dNfzuM
	R/vBRu7ypyF9afABtO1FBtJgYiN/Xz+0y0qjANWIOAe2FSxBISIZSYI3PeQ7b+oSIRyvmm7cLh2
	iA/aM6mmo8Zgb/rxOHmfX/mdB6tcyTMWlTaiH+NB6feh7jLGRRNgZLXXVxe77vIjktFUVDM5trk
	pRXi5n6PlIDmjJ/eslzmZANeJt5GIEt50zLuQyOI+nxDXBDAIHGmGO/L3ydoCwsoWPoVwG4Jd1P
	sj8go9oUs6bHhzHX++FrGfaimhGgnT/nm9jBaDE265/Meph5zGGVH5770TxfeOjeOXQUkb76ytD
	K3BahnIo0HM2QUo1rTei/cdh33hTw6FsiEeHQlR/ivCE7P7TPFqzImcBwi
X-Received: by 2002:a05:6808:c137:b0:572:878:fccf with SMTP id
 5614622812f47-57fc6307308mr3405401b6e.59.1797010004834; Fri, 11 Dec 2026
 09:26:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <20261209030522.1257086-2-jmoroni@google.com>
 <sashiko-outbox-260020@kernel.org>
In-Reply-To: <sashiko-outbox-260020@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 12:26:32 -0500
X-Gm-Features: Aa3M54rz28z6x5YsiNJIqR5jQHPOStmCUrd4QK4rp2ySLfl5glhXAoaXy-s-skU
Message-ID: <CAHYDg1Rs6ymNciD4T7-J+EUngj7y5jd+29M6SdCcrZzBHJTgOg@mail.gmail.com>
Subject: Re: [PATCH iwl-net 1/3] idpf: reset the device before removing the
 RDMA aux devices
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can delivering IIDC_RDMA_EVENT_AFTER_RESET under device_lock() in
> idpf_idc_issue_reset_event() prevent ig3rdma_core_remove() from waiting for
> the hardware reset to complete, leading to DMA-after-free on a concurrent
> driver unbind?

This is a pre-existing issue and is not worsened by this series. In
order for this
to occur, irdma must be manually unbound or unloaded while the device is
in use with active RDMA objects and in the middle of a function reset and
specifically in the window between idpf starting the reset and the HW stopping.

Prior to this series, this condition would occur for _every_ driver
initiated reset
which is much more likely to occur during RDMA activity.

That said, we can improve it a bit in v2: I will remove the complete_all() in
ig3rdma_core_remove() so that this specific scenario at least goes from being
a DMA-after-free to a stall bounded by the timeout.

> Signaling reset completion without taking device_lock(&cdev_info->adev->dev)
> would let ig3rdma_core_remove() wait for the hardware reset before freeing
> DMA memory.

The event handler has to be called under this lock. It is what keeps irdma bound
to the device and its handler/private data valid for the duration of the call.

Thanks,
Jake
