Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798604300;
	b=oOig7v2vPfm0plQlPC3HjQ8VsXisVS9yX934aTFBCpkgoJrXxrjUtyCbwFejibu4CYb+
	 kJuTqeBXz701Jt+RBh7VZBNkmcD+4f55IiY+4pamdDJPJtO+ds7ZIGPSY1XTDJNXj7xG1
	 e53/+/S8W0Tx8XFzTW2UY9lxXOmYa82T04h7v6aawHqW3HBe5ok2EXRjesvBpGlBnFWi6
	 hICCyY8O5e4AbMxvwU9jkb8WRQp4tRJV2nPqZugYUMEOWgdlNC/P7a8j0cSqYbLUJCuyY
	 /e9dCSTRs3OVzcC6LUZ4fyRvqraJE5pPen3n4xidPmhxS4BuBJ5m/ZGwsvWsCIhddlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
	b=myUT3OZE8GL9owt8j2sEpMZSkmPRstXCfHTfNcs3CcxrehI5VRuD+CZ4RPjj6AAb1c8S
	 o7Bx1MW+mE99sD9CE4xQmbViZ/gfDdfrtryCYjjdYKdM0FfIl2J+vDqKnI9otkhpBhb6v
	 VItgCwonk+rXM20Aah0a7V+LP37F2bQpvNQANCkuVsDmBkqFZY7qZlq9j73TCz6hsGBaC
	 2zBCkswXillxSoLINd3x2kB4jqQQQgihCjK5Yg2wyObZZhFuDqZthzxcrFF3W+/YamfiD
	 viMw4wbHuCCpSwSEWcLNy7DjTNo8swlrrpjIxRP/0JGc7vf0gbMSjgGCpEBVGUw4jmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4PUILoG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF03606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 04:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4PUILoG
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93a40a9a01aso906349385a.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 20:18:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798604299; cv=none;
        d=google.com; s=arc-20260327;
        b=PZDywb8ChVOu5hW4EAtM+mySMRfg42Y2Qasjkg3WRGnW1UfCBLA9IoP5ULMQI4zv6g
         mpmKI9Gezk4g8+LHeNqmm73/Gzjtgn9L2OH4OKCBNi3L1mVGf6Zr7APj+JY869QjmLBA
         1x3GLiXm3YxFAMqAMmirgnlHstZpakGcTPHNQAHA3UmUyjofn8aRLxhK/V9LMWLY7aGJ
         yHEx19Ttn92yA5rL79Haqv6F34GFbdnBQ7FWRon4bQ7NvQHU6vvcSDO2HRlwHBewgUVA
         +uHBn8QROgdsZZhDsoGUNoS8zBtIoUrZKBpNBDkSxdmxa3K57pdUUIldKteACRC7Whxn
         C4xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
        fh=WlVUBH3ISxBVSLmNDvDMmEz23bpaV81KLWDE/fxFr4Q=;
        b=dB5g0V9+Q8l5NNUl+ySmJ6lJQH8hmuRFsB7JSddlxh/op/7Gvf3LDJ2lsAgQPFeBlI
         KI+oQiWPUKMW7iKZQusJiE376aOunTzzhs0YYWp/hdFwQ2rOjAFnoPNR/ZgcXp9usNuY
         UqJ+xZB3RSeAyT8uw4FYrG8WX1BREi2cL/+BWQ7Aq6D2JYsujuyJAC8DJ8u3m0Fw2reM
         RZrIw4hmOFa02/A4YLf3lbT0T1uBlP4Cg8uOGOU4K0OgBOUeLZLxsgdiv/V3NYN00d1u
         2MVuvfIP0LIDPYWAVuTjobUDUXNXFc9FIkrHb7ZJsulBd6fZjICNciIgjUipa40Sa9Ji
         SuRw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604299; x=1799209099; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
        b=j4PUILoGF1eTk2kOiyvZh2dIitYfScqe7YaWhYuB1YVDDRdtGYtCQrgEOU0tF80N+3
         GG6aTEY0rvnPhTMsmFThdr6kNtSKUpIgkfxX/fc0jyV1LkPQJaaeEaXYIN9E5ZwoNPak
         FX+ibmxcSY2WwcwXOjnEfbhdpbpNjYuXaxNXNg5SdMu8KajaCKmYAQg0sCkBZItGIriu
         OuhGTTbPp8Tl+UTjivWBRJEHasMh23RuewSDzyC9Be/01NrSTbJWdL1xJrnmePS+SWfF
         pnKewQS8Ma4oiFYZFlZ28BKGSjQaRM3H0Qwirs8NtMmCJ7GA/wIqcdbU61RPwE/KOS4B
         1HNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604299; x=1799209099;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
        b=zGw8Ih5+5VxmSmLTaQ9oojC9BfHDkiltnsiFu/IEehBJ8Cgm0PHTQ/PGAe8p4QK/wz
         zNFBlRnBjqTIQ1PA/ZlXpNsRnVUarhhdjEQmxILts5FcQBnQJflFPNsyJi5Bm+3DCcdo
         /umXcBwX60DQDFSGoQ7fFwdFF4wu4cbNvewSBUCGVRrd+3vYL0qmbESOwHrp1V6JYFcP
         pm6kRQtZvN1iMlTF6/5VZVc6nDa1Wt0WEF44pbzZLeCR+0FjTTrCwALc5HKxLF3dHrSk
         D7hos5vBq5e2kfo+wxIDv9+uwcfTwik91YNjtp/tcbmhLsIW3uvZugeOQo2ehH/nVv39
         MSmA==
X-Gm-Message-State: AB4q+uElwlIifJvQwJhUPfTfWF44+XtDi7SHZhuFZEezVNFpLotkI19h
	IMAoBYIjaaUMJOmYcLXLs1e9Fm09VOodUV4tJaM10tuUBBs6QaKZDC6mgjx5XKVOl1N6HNB+Fim
	BOpjdsGjiSHddR0TMUOUVcNkMLLor5M4=
X-Gm-Gg: AZFdTZfkFfi9tOni5xALwse8g2Am2tsbugagBFFz0rje7HknjP85yArpYUAGl91Nqbj
	AhDF1Kgi1pdDVUBUsj9zREvhKoe3C438pzmDWf7IvDmoS99U2FeCLtlI45uzC/Gm6KhWwAGuB2Z
	DAmtEf6lQCOHsiVcZRxX0eFA4VLPG+PD5JQfXar+OwISrKaA7zZ10QUGx8S2e5tUMDoz1dpcPRo
	JFjpklIueAB4t7HelR534Crqgzmi/Hk5GLHvKAYVAz/5iqD7k3zfj6H2A1zpQ1B2NN2L7snHXcW
	yDVwJYCTmzxskphE0e+/SUknPNVDJdqyVUOBKuC61oURfeLZBwy5zlcGE+sHzDq2TB+1NPlcY0F
	wR+6tsqzC/tAubhmQoTCTXZU4kAtot+ZA4xKTm/VK1DfY9Jg5Ojpk+vi5ItUiJweien7fYl93vS
	3IRdjmuisir9ZdCIkIwFrcXftkFrmhBu4TTjYxcdAXbEAwo7c8Ar7GVgo26L4cKi6moyNHFg+G5
	B2miHa0clCSJes+chqYDCYm
X-Received: by 2002:a05:620a:2247:20b0:961:e6ff:8ed1 with SMTP id
 af79cd13be357-961e6ff96aamr1159796385a.2.1798604298642; Tue, 29 Dec 2026
 20:18:18 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-289205@kernel.org> <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
 <20261229191618.GB1108563-mkhalfella@purestorage.com>
In-Reply-To: <20261229191618.GB1108563-mkhalfella@purestorage.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Wed, 30 Dec 2026 09:47:55 +0530
X-Gm-Features: Aa3M54qYh0dmY83xmIEvv-Ii3XTedAtrDzfool_15pbtmQabWWo9lL-HbMbZrmA
Message-ID: <CAF+NdqE0s5Ebvbc7_pNLjendXFXSxUatUPgSzGvf=P9wB_e1DQ@mail.gmail.com>
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
To: Mohamed Khalfella <mkhalfella@purestorage.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org, 
	kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me, 
	nareshgottumukkala83@gmail.com, paul.ely@broadcom.com, hare@kernel.org, 
	shuangpeng.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, Mohamed Khalfella wrote:
> Your fix is addressing an exising issue and it should be
> merged and not wait for CCR patches if it is ready.

Thanks for looking at it. From my side v2 is ready, unless Keith or
Christoph prefer the flag in struct nvme_fc_ctrl instead of taking
ctrl->ctrl.lock.

It touches the same lines as Sasha's AEN patch [1]. If that one goes in
first, I will rebase, keep his ordering and retest.

> IMO, a cleaner solution is something like ib_drain_qp() for LLDDs,
> which returns only after done() has returned for all outstanding ops.

That makes sense to me, and I agree that it is separate from this patch.
I would like to understand the LLDD side better before I take it on, so
I will write to you first if I start on it.

[1] "nvme-fc: mark a completed AEN op idle before it can be resubmitted"

Thanks,
Soumyadip
