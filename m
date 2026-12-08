Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768771;
	b=xYDt5P7MSwXMnE4k785bPzcNMdnfuw8CpC6b0+ufXCIPIEjIHPkSg5AylluJF0RLKO9v
	 +zLAs3Y6qOddIvUhL05GMbI76rZJJae8eyJYrptgbjcc+7Hb8V1YnkcGM4LCrMAUxf3f9
	 kRD8y/YXo56kCkP3tRkNe0zGme0Sh5RDzA78djZ9h6A/Su8DBJUyjRo45jDBRM8fr2ju0
	 KQBg7wlp9vBlF+Lajxi+kiRN+MCs+PZCC8vshBL+LTN9fne/OJftpR6pqpI46OXX8emEz
	 c1BbqV0Li+uHpiIvu/23Pv/ILwoO30M1Ig0+sL9XADlnmm/5TVleRD7b6HX3z6LkruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
	b=YUYtxn8ObDINQh4uEp6b3ghFP6cZJaREWrHitDYNxtgUl9tOyX7q+Gs0hL2hXJco3zDQ
	 5LfO/b8ERnh4mjPCV8uHpwkAnPmoyDZ91FhvfdYPh/bLAqbRFCp3UgWt7r27mnCwYZy/m
	 sLtoNGNs/qWpuvq4lmc6efg62Ck5pPngVGCg3VRoOtM9EhNRhPny1uS0RBkbhzqs9H0Y8
	 s5mQCMEO+/V8AJyN2szOjyT+V2lbTKKwgtQ0v5mw2tL0mOvYdaErLxgB0dq4zkrngBnzv
	 w/skiQ++SCBlbuUh/W+I9VLvNLrc7J8PUyC8FdloH2GFESdPYT8CByu6MhJaUFwxNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nQz7bLBj;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5629C606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 22:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5629C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nQz7bLBj
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so306810eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 14:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768770; x=1797373570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
        b=nQz7bLBjnTMjv2LsZJdvsjoyw6iCutu6bwqYmya6cGC0m1yq9eIDhIBQZsTHqd6Crd
         Gfx51zYlBfT/EdHRImoPTG8YwTzCLn70D0+D74tDuSAhwH7HEDLVsKzG0zw1vR5CPHVL
         LezAaOLr2tv/OQSpHVX2rfKIWtWu+aW2GJjWgUU/trH8iE4QCycCWzR1iPv+GYcUXMCT
         TxS2neC1eL9wqJcOcSGCPd/bU9ZKR205Sv9zUyj5Pp+gdfpmTI3iHk2vnyXitpHnpM/2
         LAu1/HeaneItxVJWCMZgHnkIN+6IXs2oXcniFda5+qzUDXvqgd0fMzTKSuJuVHOFskAN
         X5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768770; x=1797373570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
        b=mJmG4zLxkCgFQhhVAv5oPPg47KWaPdWMgACZZdWkKgz6JampDAKoCcnoit8eODcOx9
         EtLxBpRjJJQmBoIAHE1eer7EwoTOY2eV5zcJi1Cdmx6E8embOIyDtwuC42JuvrzBjuS9
         aLeeDXQqLylRknExNsUnOcxwuysbbWZ6qdbkm/NtgcKCrJKQBhEwRTqycC97ldt54VSE
         W6gTMqwEn2ACC2tYhbY4k6IIMV6c082QS3DwGJUUbJWtiRQ8CTNXETgOeAyVT8sbxuf6
         gOS6pJtzpvSGJ7UJhILs5KvVcJnpdZ7DfuFBhF4lG/4GXstnGHafLLgEFo9y4GDfytiu
         9w0g==
X-Gm-Message-State: AB4q+uFiYWJ8MWv6aJl2Y6qnIaVvqErI+oxe31rHb5UNgulUyDBqgdhi
	V6AdsAehNDhsw1BbUdkG8yZtUoVP37Q0qBlEVBJt+N5uaVJGaDcp3nG70Qzjlc2ymw17sBf0zbu
	aLdpeWPM=
X-Gm-Gg: AZFdTZeBoHVWaedmlUsLM3L6xY3jxTKapZjavqWr+g4w+AtsPDqrsddpVJQOUVqE2Rk
	xChSyQTzZ7qpyOSaO33H7czGWiZSu1QgzGw2nEXZqjsgM1LOHU5avlUHL+dxFn4/qIVqdOneNRw
	thRAC1wp/9a4IdYxL3S1HEqD6BHEdKCQFEYPBz/+i5FQbGpZ1GGyoivof91TMKcfsuDOfJMo8f/
	CLBMiImNzZhLp3dZqjfS5iAblwLEjCRa1nG/zj8nzcZiyILA/umi6mupFUIWqEk2lIjuPSyxY+V
	VYvtlUJkREanEVtCEl5S29PHnxHmE+XhjAwTq8GmYFAo/CaAUFEjkICnyyT7g03c2SOM3/tYjk9
	+7X3xCeQnYGge0VNV9gTLaDCXDgjxv+gCkV39iGzJcB3xGPMrCPGoIzhlE4hdm1phTEN4jzYSTT
	K+SSvIoTtcfHIQPaKiaVFwxm7sdVAyXVI9Qn7cm3V6MYkP5o4HzlcBVVUjjeC/Vohhhg8L5a58k
	d/+HsbqBnRz6lP9QEufkbE1je45iiRWNHSGmOlZjrtPSZESgRIhxF5g9CutzYrjOII8iVWXfcFh
	hofqAM+m7F+qfodb6C9wN00MjOs+XqfRB+NS60GQ819jI4j1jbeohKxWEUF4DlnNfJU8k40A2N3
	REeQwq8naVByWAvm3D7CDoXZi67htWbX/SSD8Us/+YlzlNE0L
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1012611eec.30.1796768770312;
        Tue, 08 Dec 2026 14:26:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm1122194eec.27.2026.12.08.14.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:26:09 -0800 (PST)
Message-ID: <3836909c-e1fa-4e30-a684-96d93acc4951@kernel.dk>
Date: Tue, 8 Dec 2026 15:26:09 -0700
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
Subject: Re: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message reads
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
 <sashiko-outbox-257514@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257514@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally break non-blocking writes in
> vhost_net_chr_write_iter()?

Looks correct, poll side of that is an existing problem, not one
introduced by this patch. vhost_chr_poll() never flags EPOLLOUT,
so without FMODE_NOWAIT io_uring only attempts the write once poll says
it's writeable. As any poll user would... On a current kernel, any such
write of an iotlb message to vhost-net or vhost-sock would never
complete.

Will add a prep patch that  has vhost_chr_poll() always report EPOLLOUT,
as a write never waits for a condition. That fixes the above on its own,
and is a standalone fix.

Then pass the nonblocking status for writes and reads.

-- 
Jens Axboe
