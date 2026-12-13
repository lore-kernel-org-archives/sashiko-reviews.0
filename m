Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198304;
	b=tx7dWfk606AKAw409SPa+5/Csf0d51rCzHzfYhCbw6uBh7xFj8TG2t/ATbd7tTGVaUou
	 qW6C9UhgfK5Y82E/kSZy2GQQhk4smOFY+J5b06CQBLUniXvO1zPZjn6A6uP4T3ICQKh7A
	 ekNHUG47+O9xBq1ejlTtmWOu+4PRJM5k3rdVxSF9CB8KBX+DUdggRnmwz9iC5dpLX4f5M
	 Nvn1eN4FiYHPmf3enJR//v/3sN81ViBhrQR7VlPysmxk0BE59gTjc5bZ5NXjFnjesh2v+
	 CqCUaEjEXZiZ3Oc/kQaXtanpYA0TdkP/qvT+icBZVJTm5MoOm+GXpE3rqpIEWbJVFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p5yTyzcW3dSyTXEfv/sWE4Bv3pWNiF3FhZIkJ/enckg=;
	b=TVBP1oVXRB6A8+zt10/gR1PZgtBXBkrJs+t1doR3ocycM+RkOep4JoeUxy/Zss7yci74
	 /cXmVv6j/61EqcVRPVfJ7DbpEqT2c7xswcb3PEy/ajhtkopICngTg8UqAm60jNuanQUEx
	 NDmdc5UM/4dhsr0IxyoQ0yLrKzzvg6/t8xusABTKz/hiVDmqy2VaDSD7kC67P3nlRq2hg
	 a1lREWl267ER2n6w07HTwgILvleCI9140wPW2t+S5Y8ruDQYZHORSEkSLhb5nVSYI1ifY
	 fWMZY13gWUB0SlptJVwHP6rUYo/scoRAXWPqWjLVV/gJfbMw7rqv8vlnI5IjP2oCHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ak+zxgG1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838F0606A331
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 21:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838F0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ak+zxgG1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1689838f8f.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 13:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797198303; x=1797803103; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p5yTyzcW3dSyTXEfv/sWE4Bv3pWNiF3FhZIkJ/enckg=;
        b=Ak+zxgG1vjT3tAXMsThlPSXrdHj6VMsVgArt8DXgw4O0wWmpbSDwjAx/r+ldZPG80+
         iPwL3z0ZjSCDg2ud6GmOXQi46OVJys588Isynw3w5iNocf+SSIHC6zFP3pQNUu7tCU50
         jkrqorOxKIgNZffsaGhJks2qKkuCjFhQ6EQxjCAI8zRoCopnxducRG7hz2RkXfm8DjnW
         048VkHMdLd72g3OIwqWLWDSOb+UMt11bJvldskgMaLmuOC9UxG+/Lw3wp8f0FweHThRU
         kjh4iyvMp/kpFhV82j7f3pAY50gLEzHcSGf1olDC6MGyJeCwI04Km8M+cBNeDXvTgz6w
         4Q5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198303; x=1797803103;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5yTyzcW3dSyTXEfv/sWE4Bv3pWNiF3FhZIkJ/enckg=;
        b=UnUeKMuGpr1iIVRzf7MPX8mAiSahpnz5Cv85OGE6EKo2dUNAGvHwSJZCcO6lS1XZui
         ej05DfN5AWcrjpkpkJHV7uUlEyp8ZBzNGZAfV38TKrFQean+30NE5X6Mz2h+Lf1H+A/r
         EduUN+VxkZ8ab1dFlQwow29znQYMqqun4jqJK3VXSTbyrVWmgdKGioGRBcBcYxWw1rTC
         QEHyhVmaTSxJsLwi1MqwESCBAj1p3N/bYTCpWjxwDua2wVenxMdwPJUpikneZXHFSzmy
         6kt/BNMTW5eR36C0aoh/VRQtmP5o+i1UmkQNoMMKULOyPvbNTkG80/xWyjuv5mdIYYH8
         6ktQ==
X-Gm-Message-State: APuU4Z/Kkx5nBG/87BDIKxck4dLbH0WCXn8izkT/5anHrB66SorYCu6n
	caeIi+mh+OsJeUwT3X+OByLtiHrQyQt3zOSt0GKlVHBM263uaKQAA1bpQHwtU2bjwoknwnDLI9U
	oAdMlzAM=
X-Gm-Gg: AZFdTZfdGL1sTLD1XZ65g5why3VdoeZyEqZzOGc+TPvUphXiny3BsFx2ULYklowTjw0
	QpW0J8zxK5FZiJcPJswfJVBVHkm4/39Vlnt5lDNqPAEa5ba7WAMmrPTS2TEG55ch9klYlYMnoL+
	88XLiATA9rNoiBNfQSwAI90+QxyWnZtcEsF5yBQQPG1XpR/18uAYmUbRvSMX4qMLJOetgZmMWf3
	n+32fg6vCDfbjBILiLHxZPjNo/rQ3tcrlKco7LIOBy4WQQOhhJTtrigAo2EGzhgCgzB8yTFXeEa
	gnphntomzFxBCJ27bJhnEGjzacO8y2UgUdTL1J6yZl/riuEShm37gXGQZgOPcQ/P4keX0/eT77G
	XKp1at2fkcqSRKsrwSWZ5zd5hmyoJmsc6Ph66G+/j+Ys8hC8njcNT4Sd41+UZnjGV5kscALtyDK
	7kIG6whlevMMu8t5/nKi4TEgQcPnIwnyFg+3GUcW3wZY6BnWKtVv7vIRwM+jucwEN/HeQHl4KTJ
	mOu9v1ck3/iw0wm13hF11d35v56Fhe8rp+nGLs3Kru+wFzImk/9PiXQzrnldsgmJaEd2Hne/pEB
	CDx0BbA+I6xeF1HS+mRbG6GW4YhfhIQBB0PC0H1lU/hOC/MAgoGXNlbdn7I=
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr72311925e9.16.1797198302788;
        Sun, 13 Dec 2026 13:45:02 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm229416685e9.15.2026.12.13.13.45.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:45:02 -0800 (PST)
Message-ID: <826cfcd8-e343-4bed-913d-e3d88451bf2d@blackwall.org>
Date: Sun, 13 Dec 2026 23:45:01 +0200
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
Subject: Re: [PATCH bpf-next v2 06/12] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261213211334.3483437-1-razor@blackwall.org>
 <20261213211334.3483437-7-razor@blackwall.org>
 <sashiko-outbox-267287@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-267287@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 23:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: premature XDP dispatcher eviction of legacy prog in
>    xdp_mprog_install()
> - [Medium] net: XDP dispatcher eviction and slot starvation in
>    xdp_mprog_reinstall()
> --
> 

The dispatcher is a best-effort direct-call cache. A program without
a slot still runs only through an indirect call so none of these
orderings changes what runs or what it returns. Both are one-off
control-path transitions that already reconfigure the driver so an
extra dispatcher update there is noise. Losing a slot needs a full
dispatcher (48 distinct programs) and removals after a failed add
are already imprecise upstream, e.g. a program attached to two
devices while the dispatcher was full. In xdp_mprog_reinstall the
current order is the cheaper one when the legacy program has a slot
(a single update), reversing it would slow the common case to help
the full-dispatcher one. IOW, I think the current state is ok.


