Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798201616;
	b=4UEcFlhfvnG7b1B2OE6yP6e4SNmAd1DNHkZ+Ohw4dK4KVQiTZ5/Fi/LXjsmB0qGS6yk6
	 gUjtjrWXQWdG+SX+xSWaK5R2ZqfHOFDSKG59aXD0e+MzuIxXTiP1ymjTr051SxnUkBZhR
	 JHieMM8QVEA0pOXHHPAjLO7O7cmYUmS2X6JF6EFn1JTqsxnC5prfqbATu/sOxJEE02axq
	 GP5MZO9bpysKniABEp+6+JFQ1xW4jClZrFH+K7yNBEPtwD3XMpe0OH7DHtSPd6LqNco0e
	 YWZHROhmsXOFq1UB9tE5IJRR/GWlH5blheD1ovHQH+luU697ud4dYFEgOhWKWOXf7/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
	b=wZWvV5t4W7JQk5Zl3jbyEQun1BYw2srqEbKvYtP+DAXOSY+qEotyxb3ZfNF5yQmPc+1s
	 VR5YWFdkLFa/pJGLFxLNxuNtgkrsbKaN0X3WQ7V6Syz2atSULcVfhYkN7qqc3Ix5SmfEg
	 jcY5B7Q2vjCJ5ivbli3kAZLEmKudZSFWJcV0ydmv+SVvMR+IImm4eOAlqcCpEYpPg0QXT
	 J67nUoZTgDnJ4lm3R4gLixJRFykuJ+UPF/y4letRl/QcddoRXV8qGaXa9DfYyU4Hrs8yi
	 xG5pVS2i+HpjMg1QM/WNW63vzDLvqK6F/JPVE9UVKlvSQ3GdzR/nS2zF0a0jnlm3qNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKOgdl+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625AE606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 12:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKOgdl+q
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2202642f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 04:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798201615; cv=none;
        d=google.com; s=arc-20260327;
        b=EqLPzY1aIxI4MMcV0Ijak0IJmN6beRW5eExU4HgNX43bdlj8HTqOXWEdRGyxyAvfjQ
         2BK/wN7455QWin07oaJvYlMHkPMJjRguYKHRlbwHRVyk2onlw992BnM1A7fTLNuJpcvq
         VDSyoLRXTQMSFXcXhUSFjaDHj3uVFN7gprWi+XvPLL/Pc67B5W+lrdUHitTFGB+g17VJ
         JC5hoiDWfpxIIgL//RHEI9sI2zp2tSiE6i/bEbzvWMhV90Wbl+6fmxkk+ObEiZbGfya5
         gbPdn6lrpgPh8/89L4nZ2YlAAcC6M8Ba75LGxyq3s40t4y5aiCXJhkj31PUDebtyu7jE
         X9gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
        fh=tQf3f0en9ZB8KhXb8NoCLotfdVr+hy2jN4SeZTjc0oM=;
        b=k6S3R5t3a+w2f1RZfuol9aUlGJDdyC8ngKvsWzCJAaM0vBb8ybRks9Jbz4IP6n65Vg
         cFVcjT2FE4h3qcv0UcIcsC7kNMY6E9Azii6Dnl6qWebDH0eHi2oeTKS7gq2o27v5EJQl
         +HWfFQ2DOoaNB0JML6PuQqn3jaYdOWx6DXQ2BQtk5s73mj+yQJTaqlIgiL2PTecH5E7h
         sBxG+r4kF/X3ESHIvRnphwA/hZPXhPLSxw7DxLaFen9m+/yH8w0mMw/OslgOSz78QNSd
         1hQJDJeBTcK6oQeTGvZNn1wtS05/O0crGPGUBIppckNyb1gTPiaidtaf0mwVR5YW5GIk
         ALcg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201615; x=1798806415; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
        b=ZKOgdl+qG6GQyqm1uUEE1zPWDfzgujIeKs+LOob6LgRxTpNhSPGksmMnQ9QLfSSIw7
         LgQfAuDa5umCBvDEOcLegufZHQ6FOREKU/x1ZnmPKwitYjAIIEQYgPwWmTL3Yp9aY68Y
         1/378iqOGnw11XborSGkmO5uj5x+fFodnnOIKYfIDchIyLb7Dx0FeSV077iCMwtNXrpk
         dBEyTTsErdn0BkL2LZYADjS6q7HLjagg9u2UcljAHW51KAZVmM+CUeHCZVY5n6ydML1a
         R/A4EKr+/nba3+B4KJU/tTyPGjF5P3Qv4g8PCzDfYsBPFAHnpnIEK+Z4RbKGGP5XKXea
         nvqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201615; x=1798806415;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
        b=goTXPaGQ6t5WWRlquaUwgIOAXu8VKZmWKAIP2c8KL8GonVPywHtj1qyhWWhCemhSGN
         jxAJNHf9JI7mg+5G8VenB4FcU2BnIHkRJ5686jir/OyLx3b9bWeujHqLZs7NmCcxVsP0
         A9aChtXw9TeCno4i49nPRVOwV45mtaO6LFlnbjHIYzJocOECo7QTifW0aPhTkLYDMC7N
         sjBDi7E4PxH9I0mVSIK6L7F+fwGhbgMF5/pBH4/gUchfzsgUbfgnb+EiJjJfUp3VmCET
         QuJ/ZklLn71/5NBSbA9xXnRffx44df4JQvVWXVD6N3tHYG0zPFtH77Mtzxy5h1fGtCcb
         v1/w==
X-Gm-Message-State: AB4q+uHxPTWD7llc5ETGJTs01EzU8kC2MQyv5q4h8bgwglro+frllcM4
	DyO50cUYYuxAhO7plRTYKzGbpFRp4h3bH6Ah2SpRrVI57U+4seSRGpUkxkIb7/aBdFAcB7A1RW+
	Kpvj+0erp60+KSEMLspfkUMLhpHm7kBt4OW+6ufs=
X-Gm-Gg: AZFdTZfwg4dc9u7yT7C6x5nV157NbBtR9sCNX6QBw0xz5pFwVz8YXeujpEVYyhfMBQd
	KvnfdNK4by8CGFy8oAvKwR1qRLOXG1AofL8IL3bJaQ9LscN8Qs2m+BB+8MuxpdZUtuCwtFqXjPj
	XJ5AOGlZtRZ6OddB+KV56Gdb567Hhci1FdOFuOxR5OqbMjhreG44++sd4rSZbVyr7PCgTV7Hfkr
	vU8tBElmpxCRTkJXLAQotXpBxntJ0q9PitPIgiOf6EX0l1m7OSAxuo434myjnOs/sGO96Zo7Adw
	Cy50u1ahLyKM1hsva1i2RR0dAotbAUlWhrA3LJIQdLNPQl0Rx0NM0DK1c7acu38EpEdwMpzlFvk
	JvzHM+Ph7CObECZHCr7E+aVkjuBAm/o6VE1qyPLo6F8CLB4Vl1lkEhbjJ925ayAMVOlHPLV5dfr
	ifTON7Gej163aL0Ic=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b83:6e2e with SMTP id
 ffacd0b85a97d-4f15b8370e1mr2107162f8f.6.1798201614528; Fri, 25 Dec 2026
 04:26:54 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225032700.373286-1-gyula.sbk@gmail.com> <sashiko-outbox-288127@kernel.org>
In-Reply-To: <sashiko-outbox-288127@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Fri, 25 Dec 2026 13:26:43 +0100
X-Gm-Features: Aa3M54qFvWRvUJzXyVt1P9h_oK-H7XH5MQVo4GBzeo8cNUDM3bDHySw16nY2BtY
Message-ID: <CADpv5=3ZCLmo-R=w346VB3Cu2Fz0d=OdjKS7ZrsST=8_t_Xmpg@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	Alex Deucher <alexander.deucher@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"

> Should list->bo_list_mutex be acquired interruptibly here?

Right, the wait was interruptible before this patch. I'll use
mutex_lock_interruptible() in v2.

I'll wait for other comments before sending it, moving the fields into
the parser would make the mutex unnecessary.
