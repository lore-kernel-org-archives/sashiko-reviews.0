Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211321;
	b=DU05CemcZ1HI8p0nja2bk88UoZ8ZYapnb8nQ4SPwDbXWKetBI8Yex3Iq8CL3NzCXrCZz
	 VPxvHUbzczkLauQFmI7Hzq64rYrUnCn/W3BlF61w+VObJ9y8S2y/Opt9GvrJl24+i5fof
	 A/RWleddI611mpY5V34I+87pRQNpOrmtfmVY0A9gYwJCiTqVM+3p/GTVYu+vTggKl3WAt
	 46nP1EzrIftbqEGxIOCQCFwUOYEwlXzcfrdUS4WgT/Dh3ivR1PWhgbaNAbAIHExyEn7lP
	 kVjdC4rxykcg7WRML9v+HYwCTDzTOA8qngcgU9IYvmzVNWJO/txhAHYddnaomvh6UBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/icT4JZlPSp+B0AlXOi4/exFVd2zQYUuE0AzaKpHR0A=;
	b=vLAta/WAVaBHgRBbcofqW2bvt3Gjxz3I9N8Upi3QodzoR5fTOBWBYZDuHdWKaITLzgQ6
	 K7rSIowiLIpdA/AJW+ys2t4+cuOAOHLdiHqzY2oYe7XzyD5s4cg8/bqY1A8OueU9KTq2A
	 VuxjoSU66S4/y3h77EbuKE+u7LGLX8pX9HV5PyMY0zCwBKn6RaBDRcwLDZNxoEX8crbDm
	 oewLRfrOpZJxkNLCfCv6AuU14cOZ4L1ecm3rAr1IIYlJ+zY0e4VfS6wDRgKPLc8F6Wm26
	 2J1hhYJ3aPRDuyXwXL7VCLbVDS6PyncTVIeF4C4hS+4KkYQxjxrQWfIG24nqPJBJ8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVNwZRg1;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E754606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 01:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E754606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVNwZRg1
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94bc68130cfso74765285a.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 17:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211320; x=1797816120; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/icT4JZlPSp+B0AlXOi4/exFVd2zQYUuE0AzaKpHR0A=;
        b=SVNwZRg12mC/hjin6UExLHCfanf+D1Llm6umkjsDA1JiJKaJAO1gmM+xvJhyppPpgz
         BHQZPfdCX8S7DXFJE+6bkgaX3PSA0DYySvgK14JhCpPIgDuenswR1vIFh0v6OxTUsBR/
         YjoW7MxNykrZVha7mfwSUz1jXltD4v/d9XKA54kcqTNkIOy9w7ySJHvqyERoyETNcMmI
         Wv33Rz9zs9OEuL7ecPzX8NlrE/nrswOgMwDYI71IUk7Pf09GYIrr90HQHCVaz2UN+XSb
         yVxONM3Kl/3O+nDa1k6GRl7QbmdUjqGaQFcZjVRMjLHVJedF7ykEwPKet/XMlhPeJnr3
         KMuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211320; x=1797816120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/icT4JZlPSp+B0AlXOi4/exFVd2zQYUuE0AzaKpHR0A=;
        b=21bGAm6MlckSC8csotq6j0GH78XjxV1hc8mu/3wzqTzUXFA2dKL99J5QKBEjMHRNu8
         7f0Tpuz46djSQIH0o1O3xJsL7+6HtWtGZSJGZ3JCNxveh4MejUYDH2AbXszwPJw2ltEM
         2w0Ux9yoPZvNfnbK+H2Fe4Gg99EJpbmrbsRqXV5QxxDHfy/ptpRdzjttAL0qmnUj+l4Z
         UlqKH2ZfjyVmnVtqUxhdct+/f+pBWIkygetjdmkgaY7QWiPWu3nL7ckUPQcfkbPhqKhw
         87ayOct5g/evw+RROTn7YB+jHc4Jz0qYGqvVrCYvA1r0K1RMPo9Wal6reQPYiLU4Fgwy
         O67g==
X-Forwarded-Encrypted: i=1; AL+hErE8cjXmGRNfIk5qtNny43+mq/w7O8unc+bR0gpYpNfueDvGjEmYwzR3aqeGOJr8O+G6a39RpGUnVOamqTamn/w=@lists.linux.dev
X-Gm-Message-State: APuU4Z+wtgJy2hOMP9lttjJnbjEaj5KrXFo/2pllUkC76yCLQ1R5CtAm
	1HdKUs+ljlwC8mAMRFNj9LLMoHLyP0B2GzekXa+Rgs475sGIhPFujtgL
X-Gm-Gg: AZFdTZfgW48O60U0v6Vt9L4wsazLZt3jLowHNZhGAVwlO7ku4h46JPoiJ+63+6RD1DV
	w1fb03xmZC99oAh5amD2bbfzpa6dniVVvZ8a9UhhJs3yQzyzwns6wj2RcloN2oZQ7twbJp+50P+
	eLKnhdSspXc6yTd1EySnjpGEBzJqMPWETSA4KjeVywr4B02htI1GmGbEDBrZ5IZR969YGfK5yLW
	PWmt9ZxgjRgRw8H6VPB96BBVUVoaIy5j9Yw2o5j08Jw+Al6v15YkFM4kFFAbMeVYDTeiXiRcd4X
	Ojd8u82GF+fgpKJXD9qzY96GYIADl7d5W8eDSV7Mk6vcOhwvZas7nm5ORB0T29PVH4OwIJtOGGO
	7THRRZcMo1FSczraph2Pkj2bPfG84ryCkYsw6/nPhAA6TFIyM7f/XFPpBixdEjj/sgOkLUPBw84
	LI7U4BpsK3oTkFQaE4BaefVpLXauH7RqzeOmXwODHtZYcTX1/smOdayLeEdI2qhHo5MTHQDcufb
	JtwwE7aR54F0Mq6O8rzD8K5LWMJISAXWtEb2p+BL+1+5pdKnobbLYy+oTNwe/Qe+9qyRlWmzKT7
	dBzj2DnW99LEeWbTOlCwKeEbAYmEi1WH1+UqI49oX3FvB6aU
X-Received: by 2002:a05:620a:4726:b0:94c:8faf:fe1 with SMTP id af79cd13be357-94c8faf12dfmr489839385a.63.1797211320201;
        Sun, 13 Dec 2026 17:22:00 -0800 (PST)
Received: from [192.168.1.210] ([2600:4040:5e20:f100:d5ce:3ac3:9873:c6a3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c00b6sm273113285a.28.2026.12.13.17.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:59 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: linux-usb@vger.kernel.org,
	gregkh@linuxfoundation.org,
	konradybcio@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 13 Dec 2026 20:21:04 -0500
Message-ID: <20261214012104.2171729-1-return.of.octobot@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-267555@kernel.org>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com> <sashiko-outbox-267555@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 01:03:28AM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc3: err_recovery_work() can still race with system
>   suspend teardown

Right. This only covers runtime suspend. Around system suspend the runtime
status stays active, and the shared interrupt can still queue the work
after dwc3_gadget_suspend() has returned. That window is there without the
patch as well, but the patch doesn't close it.

> - [Medium] usb: dwc3: -EACCES in dwc3_pm_resume() marks controller
>   DWC3_ERR_UNRECOVERABLE

Valid, and new in v2.

> - [Medium] usb: dwc3: work_pending() check triggers duplicate recovery
>   on pre-halt IRQs

A work item that is queued again already runs a second recovery today, so
I don't think this one changes behaviour.

I sent v2 too quickly. Thinh, before I respin: which shape would you
prefer here? Holding a PM reference in the work as in this patch,
cancelling the work from suspend, or not scheduling a recovery once the
disconnect has been seen?

Thanks,
Adam

