Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519457;
	b=eHVYiYuSNClVV8cxnA71lUXbQY5hO/LueAhEEW3yrPgFWQblyiD+M3MXGBv4r3+jCzNg
	 Vz7tBD03HyH8SWP521BlDHq8DeRJAfq23Iwlgd9J/AKTovPu6Veoseoiyi9sW3r09sB0R
	 /n+9/YzkSBomw4AuvqlVwrbhdvHiL/O/zD7uTuJp4/X6EFKJi9GlWjF27mELXgQJYthgO
	 og/uen4uN+bKew+MeGCau56Z6LK/IR096Od/z0Zll0HM699UdODFMMqODXtvQNrYlRbwQ
	 fTTtatKlNpJ7vX+jE2LKHUbuwyj1IuBzXxX+jR3+QANPi6O5f0W+V5NCeek9cOkIJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mpQewLZoiicE3wup8C90qT6WQIQJ3SOPYG4Jn70LRyE=;
	b=s8OigdMsekcOZdgeR+0AplPotZN/lqnxys9Y1PXPEttufVjzWr7qwl40EdwWDfoS37Pq
	 RT9RGz3e97/yx7rlH0HGNweg3/IWRqGxu5xYF1PO4xjrCnTX+Ebq1+wa2vf4PFJ3G3I7e
	 AogEWJ3HxXAdycf6Todu8qJiPHa+KfuIf/5x7JUUFJyb+WxzQKMtUvjlhlalVoxX7ocua
	 HsnZkBc+UExulj1410iSRKwTCE6ebQKe5vJjJ858jX9leEUCgCCzgYgHT9hnyAfiQRITV
	 fyAi9siY8/Z9BGIM4V/jpci+XSSrFFthZVXGtd6cZvaZ5VSouKJRHeLQaJM60mA8NXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Zmtj3tU7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED64606A33B
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED64606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Zmtj3tU7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9130145e9.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797519455; x=1798124255; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpQewLZoiicE3wup8C90qT6WQIQJ3SOPYG4Jn70LRyE=;
        b=Zmtj3tU7P6TTcP3z5DFR/HEABaRMdabujPnsuWwn2QCCa7hC0AhoJJsclJG4HXcN1u
         3B32V7LwvC4CDLpOc5Z/GYQ4mJhcBtWU10K/5PF8mAHBmZJz0+SOUS7U5eIccXmHiXeW
         AyaZo96Bt+u7vnNYV8ud3yAq+ChVc4wbLHOYt8Hnaffks7UynlvP0QQmWqWyhmYYFEEA
         08n/j2hCXoP38xtVFkTUfDKqnTq7QzWpPHT1iCN2yp3etLkJ7aG82R9H56nIoahHSX95
         m30/gGiZuJScZkYHbXSt96C/15wa0Wo3mIgfjdTOQ2mgDSVbswDrrmre4pl+En6tTcLe
         mPMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519455; x=1798124255;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mpQewLZoiicE3wup8C90qT6WQIQJ3SOPYG4Jn70LRyE=;
        b=hSFrWXQGrb+Dj+Ma30PKk2zek4OCmN8gpFrio1TTzaDialF/VfYLndy3fY5TY97sVZ
         A5kiRcEa0gO3epPhvISSK+JVWcX721VGE7HLL0qMLvMoZ/mCPQ7AUvVYIffVgaWrNFMo
         VzXwrgrFESzpC/d9K+aX1LaQA7tklVKTXCfTcfR9u3RVvmPD5kNWuk3z5CRTBBtSkuZa
         UN2YXlQOZm3iKG0aI8N+eLml64/wHxwOo1waZEwcrCqAXrDYhFclkhw2V7/MHeW5Cb1p
         S0gg8g8gX+yqaLRDr/iJssX+k9PBb2Qxo7y8WT8j+hWFizdLhVANtjgNh77p/23RCFkZ
         zOuw==
X-Gm-Message-State: AB4q+uE0qoViUKVKRYCOHa7ET0mf4aEvjg0NDKa9VbvmOOIyRboYUvqr
	AEIdbYhbfnPV6fVv/b3s7woSvqjflduUT2K/7KGG0cAZijTUAj0ShmaXBVy5IHfrPyOcDXaKRM9
	opKH2
X-Gm-Gg: AZFdTZcRDi4Qg3YGgVg1vFcNEVSMOv2D04HVrBT3IBk82l3253fp7u20FnEhIMpEY7u
	jILQuW4go31r0ZsB4qZz/dnS72L81Oy0n9cJtU2K9Uf1ih3n+itcQCS3iRb/RY96GiddhnQ9W8J
	YjJtYI12Yfz/IoE4FhzdbvmotxYneQcCZGArHCrPIdUSDk36qOWJjkWQ2QXw1LZqTXdwftDk7ox
	3pzTXebs9OzoS9vCGcvLc6tWRZq8NKl5rNohbICySStLFz6R1emhxF8hNNuR4DRkfZIX8si69rU
	TE1NXmgJqYGQ0pkTIzv4tmkngtalrrU7oCv7vPOH9h62SsqC0HQ1XFNJ+1bJLV26eBQRkhe78mc
	yJsIa+Tlo7PBCCVG0kGGql3qiUPG22SXuV6ts4i0IOf8cApVinRvj9OJMf/f1UBS59z+NH3XebZ
	eLvga9ZZ+zUNhLn1jfc9o0ylTIo4GWwzb1zn4d72adgQiyNI8Y9kOVLmARG5PxpyZZMwXNj5oxl
	xrEezuCuAps6sMUAPDp8t+noJ9CcZ6AYjPfcxgCTvoQ6ICH8u21wMzJsler9cNYKPQCJelx5UjX
	QZBvt/5B8eX/y6XroOYsBwRgp79kJaZSno9KTO13ASg8PJ1SIia/gawQYQeZOxMsph4ZfaUqxP1
	L4Ag6
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr39171725e9.4.1797519455050;
        Thu, 17 Dec 2026 06:57:35 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm90516795e9.1.2026.12.17.06.57.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:34 -0800 (PST)
Message-ID: <992b5319-6ea9-4fed-af63-a4ab5ddfc536@blackwall.org>
Date: Thu, 17 Dec 2026 16:57:34 +0200
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3 06/12] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261217134102.1002987-7-razor@blackwall.org>
 <sashiko-outbox-275502@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-275502@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:41, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: missing RCU sync when moving legacy XDP prog to multi
>    link
> - [Medium] net: unconditional synchronize_net() in xdp_mprog_free()
>    stalls RTNL
> - [Medium] net: overloaded bundle rcu_state in xdp_mprog_commit() stalls
>    RTNL
> - [Low] bpf: non-standard multi-line comment style in
>    xdp_mprog_validate()
> --
>

The double run needs the reader's chain->legacy load to finish before
the legacy change and its earlier fp->prog load after the link change.
Those are two syscalls under rtnl - far beyond any OoO window.
In the extremely unlikely (theoretical) case it happens - t worst one packet
runs the program twice with both refs held. A cookie check can follow if wanted.
synchronize_net in xdp_mprog_free runs only when the legacy program is still at
the tail, so packets in the old wrapper don't skip it. That costs one grace period
per chain teardown. Making it async belongs with the dispatcher batching follow-up.
The unconditional bpf_mprog_defer_sync is deliberate - one cookie covers peer reuse
and the legacy wait so a member replaced in place can't run twice as legacy. Attach
always swapped entries and recorded the state anyway and the extra wait is at most
one grace period right after another change.
