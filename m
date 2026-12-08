Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699878;
	b=q/GDaIETWXrBA6kRTMtfvnO7DvxJDfbjMjfqdCM/2J/xHfw1tsgAQW6vQl/7NTD4VC2g
	 gquPUg9QPbcQ5NFejOov2s6mdE6enogLnkYPlyUyfgG0IRN8hKqtNoENNnGjqoOkUsomW
	 q8RXl2OrCdfWUGK2bkELmRbSVMyH3ex7scgmFfXP2/HWQ1nOXzZTX3AvTelhFUfQArWTt
	 EJFfc5Rn9YKZ5BCJFA7lC3/jyGOHsjA6D6BsIvBWf30ZbGy+CIVQHXHkyZSToW8y2bODE
	 FvtWBa6MZK+GYSnxY/yUIN/vGOepElPXMT/5j96LAwbLXXiNWiLKgukIYvHTXhzm1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=YR8KZ1KXCxBgAsPWTcxhCrwbtYAHouXM2zPf/7v1520=;
	b=NEC+HyNKPDMCsXeISV8JkssF3kAmVBZXN5uNYFfjOB3ywifCqyOaR7cz0AAM8wT0YuIp
	 mXziizLTecwGv8jOs7w7KK1JLw/vd93xUktc43F4cFY4Qh2ztkf9gBnJJaQWXwOe6Zuux
	 nUqlwQMQno/WvnfNB/6r+0aCSIdUgt8XTlWDY+isSU4Z9Jpy9DZDErDteT3L0Mi4KkZfI
	 TSdbKGNRHTXpfk9KuSaEChcSqqPzx//3L/WzwVjyYquy+kvLRVn32PkLR4geZiEZhLpBj
	 +svIoI0tR6XvCz8NVnSRAJuuWlmAbrkKk7fe6vuEwUetpGcX3dImgU/vXu+16sxg9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZrXFxHqu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB252606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB252606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZrXFxHqu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so35341085e9.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699876; x=1797304676; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YR8KZ1KXCxBgAsPWTcxhCrwbtYAHouXM2zPf/7v1520=;
        b=ZrXFxHquTebAKHuzewql1Ck/yzmYqiN23jeyQYNd8HTSlrbkBZLevkgd7fS2x3yr+R
         FBhsT0KUToPoLPJSL98iXY+Mb6F7AoTk1pOocKxKqKvt8AjSEDQx7S5QkvB0umrHgyOR
         SwDJnqViIaO/tPgx1mUACkuk5gM+R7bCNH4IA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699876; x=1797304676;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YR8KZ1KXCxBgAsPWTcxhCrwbtYAHouXM2zPf/7v1520=;
        b=YKxXrYvYmyWz0v1n6sNFXf5ZvdwrC83us1DtdDhenw90Vk6HFNVg5LecphcC+PhWt2
         vI49ri7Vj7u3CWEM4a0+1FliIZqRW3tWLQBXe5G2E9uqxVBqoZzNdHZtA3OUtm3qAQEJ
         zXyuX9U7lwIjxkxkEpsKXiPrfHSCKp/1G0Nei+t/RtLS7BmcwhrS/EBynOjNE6i+TFdf
         MT5R9OjDxHIbhKsJ51YkZBm4+a2iK/VTqx7WbDMkhjOCfkYHla29l/nQpiIIvTS7tJMS
         JIFSbGt5aXQS/kmuF0ih6Us7dUBMfzOjF3PwjR3eCO6gPMfWbf5Bq12ojg5zGBh99IYk
         v3Yw==
X-Gm-Message-State: APuU4Z+7ezBdJwPMp4NDTOrF2+BCodE8PskFQ1HTB7dI8vDObccZxqzE
	ozKqvVJjRp0J8aIhsx/xHeSIhDtbiuTxxeFONnXZigB6OcQ2gBiBevIbmxS4XugKk0MGzHRYVGp
	aXux/WVr/Acx6jNk=
X-Gm-Gg: AZFdTZdZjRWOknZCQnDsS9Oo/ShK/a8DuWE7Gzt87Q3OeMwDIjrH2d7TjRZIRREHPWi
	thXay4dDAmygeJayweCiOVP6gp7k5HCkiAW6zf3MLgHCo2qrQeplE7Tor1tyzc6sKn9Rs+Us0Zb
	ylSBUzYVuhJGQ6KtmU075Ihx+Aosq8IBEUtRc+Jr1HT/DZHqolfa1NBLqUDYOYZO8Cu5e9qtDys
	OCugXJ3aSRjb4QBovZB19uqkRadXiHRgwvs/rNgT098ul5r5M0O0M13by+bteVPpYzqHok9yN8f
	22UWwLQT2iFEDmbIhn61yyECOLk+t/5Bb0D9PdbDcxBmo4iopYnu/fCj/8NCb+rNJvZ+tZCtvDp
	aDf1/Xt7QN9WgiqrCQ4Q9CiwhlConbU7CVW4K25NynLXKSOJePWsmrlko1BIH042st/SB8ctziB
	4HtHD+BInmdLNyQz3niGySHx1TE19Hi58UsHFWBNNqWlF3AMMcOwvKLorkbKlYhp9SrSJedRroX
	lvgT3HxA5hiYZgB03tsORWRpBvY1KAeh1hTHZkyrCZaOE5EKdn5A3N/fDt98fquzwA67jSqD4dn
	mqpw7Ux14fDLX1S1cPw793TIahwuP+kMgAA7Q4vXySChepqZAqMctdNDMvNhKDzH8N3mvWMPWGU
	X+M0y/YcVGyy0tj8qVsEziRiyON39NK0e+j+PiR+w0T76neLkXy1hRjipmK9wDzdg8zT68NGdU5
	8sFic6r37jIC2qLCLjzrP5IJGBDPOgwgSucco6+Tz9QUzy3SFjhf6hmBO/LEwZ
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr236188175e9.2.1796699876206;
        Mon, 07 Dec 2026 19:17:56 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm19811725e9.3.2026.12.07.19.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:17:55 -0800 (PST)
Date: Mon, 07 Dec 2026 19:17:52 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v4 1/4] scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors
	after a mode change
In-Reply-To: <sashiko-outbox-253134@kernel.org>
References: <cover.1796609223.git.chris@chrisdown.name>
	<bf0b160bf12518df4fe4d4f931341155e317259f.1796609223.git.chris@chrisdown.name>
	<sashiko-outbox-253134@kernel.org>
Message-ID: <axd24Bg0ybeiimjX@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

(Now prepare for answers to the 999 Sashiko emails...)

sashiko-bot@kernel.org writes:
>Can snapshotting q->limits before freezing the queue restore stale write
>zeroes limits if an in-flight write same command fails while draining?

Yes, but that goes for every limits update, not only this store. So I am
not sure there's anything to do here, but Christoph please tell me if you
want something.

>Freezing the queue before snapshotting q->limits would avoid committing stale
>limits.

sd_revalidate_disk() sends commands with the limits lock held, so freezing
first is the lock order that c99f66e4084a ("block: fix queue freeze vs
limits lock order in sysfs store methods") got rid of. If this needs fixing
it should be in the block layer for all callers, and not really in this
patchset I don't think.

>Should sdkp->zeroing_mode be restored (or only updated on success) when
>queue_limits_commit_update_frozen() fails?

provisioning_mode_store() and sd_revalidate_disk() don't put their modes
back when the commit fails either. That came up for v2 as well and I'd
still rather not add unwinding to this series.
