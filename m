Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414273;
	b=o+olIPIuhJLHlZhliDZ1utN/2AOjNRFx1i+5oRUG+38KCJIfaa2369ZQ0JsO0pKQmk6g
	 kyYD/6IgbfkM48e1NlMSckLJwlKEDQaXAb++ibmNn3N2R6nU29mhgiAaIiZPWZYmmO+4b
	 DL7i4poxLdGhD3LFemdyWrJPumSD84cpgsvFCvR6GIN3I6A5JrRbRNwiCD/izg/hc3C6M
	 oiO1+8HpuuEXEx03aqZ2jgT/w+qGxmTmOjvfMGysmHlqqTrR1BaPHye8LipmR5WlTbopU
	 S37W2usVxD70Xv0wAd0PbtSxk7Wm50PVChhWCZzC6kG9O2MmTm5Fl9N+gV2PZ2D5OUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
	b=iQwSuSZl4LaFP4acepyb3AbNOkkXPtQ2wEoC1UY/nHWX+74jqIPcS6SPJECuQ/l8gRSF
	 B1apKEU6zOpkv1NOHTO15mJvcX7fCOFLHlEv2Wt8Axn43iJK+moQoUgeCSmMSa+78yxoz
	 iAuat9hiyFr7cnFIV9oy5LDDDabHrWAstsgJQcL/4JcRx2xhSGRJILNNTZgPa/eZfg2mW
	 CpCvFtSahB6LFE751HxO5FJ3c1cHufTaKgkkZk57eUWJNzQ18rDv5YDLtABdy7Egtijy1
	 3GseJciT6H4JzSbHfzzYdPhGOtrlOZT7XStJ++d7xExn9RCP0CUKEg+VmjuekGf6MFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GnSjKDE0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F1B606A327
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F1B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GnSjKDE0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f048bc09d7so41975ad.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414273; cv=none;
        d=google.com; s=arc-20260327;
        b=Hu6QDiOnrEteaodjRG7k9xaQYQdCF8nvmJrlBpiY3zMOt0Uy0WEHLhJi9Lk/cC0nZ4
         03SkYjU0ZTQajaRWBAtSQJAiu9psiYTqXvpmmD/aWWQLLajN/v1Uv3u0hGEJ1+/MjZlp
         fdoNb4YgG3BcdYiqp/SIqzmPoQX3FnTi6hIzZZBxi5/n2et4mPpCs9z3iubV8Q+SHoBv
         mkWHneteSlsRMofokQFWS7OSnbAJYIgjvqv8/OOwASZ00op+e3Ug/08Bpo1kUUbiNw9j
         NSJ85u1Iea2V3lvy9z0nodHnSvkv5ElqhPP+lTNUUxalZwko5wADMaparNm8c+2IGrEg
         9AQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
        fh=Ut8PbJpHzCycCc6i/3l829KxmPIN5jzD4LJpTN5Thxk=;
        b=mPO6bZPhyidJNZBjrt9WIK2v1gOG16sy44fGvSpJK0DF20nhexCR2oa9fp3pxcFPAn
         TxH/2SsntX9zkWK3ex7pnyy0T0Bw8DUgLgOR4sEAzJTeq/6GBnnGOC1T857Ll7TyVRDD
         xxBCAJh2LhuchdpBhAtNRhPyiji78Lbm2APbIrqrS3NHPKPBFkmgnUWlkxYvAucs8mCb
         EHL4wbQFFGH5Tq06Ea2Yk14h2TYkLxcnqzkwwMiukwGqyki7sUsW3CwU1z/aek2jFtT0
         v/e9LxN912vSwhNjA45LmpMrVZ/VJnXos/cYDm1ONfksHOy7hjPWRTu9T0McXzZvPrqU
         W0EA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414273; x=1798019073; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
        b=GnSjKDE0GS/olzIJh45tnbES2rTBkBNhGi1AJyzXGl+q3rf9EgvGThAe+2Ndgk7YFp
         ZQtutKoO8QzfHPTURuGq7vXIqV8qJARv8/kgqerCsBTrZRn6qiUxF4I9psRmS8JrFsmQ
         MZH0Pnu6b9t9xAfGD07hbcK9HkCQWOe7/uCwps/5ZCnA0CER+37h2ybL4BNw20G/MjYE
         xFo8XNEi6MJP5PTWDoMxKqTVB6HksAiXmEkyWBgDlK+YJaqwHtNwTZ8RX5soR4NoTZrg
         6xCoyVLnSwnGVaISVmWtOFbSeq+4Yr7geS3WKd2Nye04kt8VBd/WLlNOT2ajb5QmQ9Lr
         FVIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414273; x=1798019073;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
        b=vaWUB7jF4e6L8M+i1XNGyZxS7es22vAqIM69pggnAdmtBwC7zS9yimQaYYfPou656J
         O9mGQFM3sdZCv8/d9PyLEiLeAEWlirP4iD7qWOymq5f8t0ZAT3FEDgtPzeHwu71Xip+B
         GzDrKJWvRK5My5RywjAm/Brp3toXyTWpqKyq+cs/q4pCR6KKe6dxKVWQm3tHYZRm4Sqa
         lwc3xSg6h6SS7mBj+7ytQjvW1F3OFCZ+H28pIBvQnTko5jLjhHwjIvAEvbEvqv6uYVYG
         ojKGSJqEh6HLGupEw7n4BZxVpBPmzGCCdwa6o9VoOadRMobqQcHgMjGc4IKtwxdYTN9I
         /MmA==
X-Gm-Message-State: AB4q+uHATux3a3qyZ8SZiBc8zC9g90RuKpRlG0UG7Ej6VfFYdwwxPTYF
	Iw5bS+NbjoYsObQVsXqYO4jIAEs+3bnW3blKG3lWZkkkPQ7r9trc2dWENwTHP6Ew9dtr+wp4qyi
	5EFi9voN5/5/8TuS3fnd32rgBFdic3U65xPQ1109BD28ifm4hqZJ1mnn1NK/RBw==
X-Gm-Gg: AZFdTZfw3omenVNzVru5c5HvY6M9l+pwglGNvFbvDGlKD9EQ7dtV7mtNr20mm/MkxdB
	BOLcY1gxcv1omXp3V0gK2Kkbfk58bjxbnYddPUBbNiEwmgpFFalWwVhNLw0WR+dfktutZhMhoIL
	E5K6a0wS5UypMuagdcQKs85Qs5nA5ZjxXnid2/WxTtg/J78Z7ZjNI2aISWbhK5hc9e+92YreIMh
	X7tADutjubA4sHRP+AUlHh00s85pcFcJMzUBhQ+/vncX/rmzJpphzBzrkFZdoQFr5i7uGk/zAqS
	IXrjaVciZrM/8V0qAodfMDXJ9OnMP3nRwwLlB7yClassxB1hX3hU/qoi37yE2PGwOXlE12gZ5kn
	VC8MuowF0pcL7/90ew4FubNZ0OUhA/1x/oBjiLueU/9hQb7RpgWSfQlgSgEHg7TneedV492kpGm
	TFoOL6oQxBtq+qTPJ8
X-Received: by 2002:a17:902:d490:b0:2eb:19f0:6e2a with SMTP id
 d9443c01a7336-2f51ec4e94emr2195175ad.8.1797414272147; Wed, 16 Dec 2026
 01:44:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-14-stani@google.com>
 <sashiko-outbox-221491@kernel.org>
In-Reply-To: <sashiko-outbox-221491@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:44:20 -0500
X-Gm-Features: Aa3M54qHtMtVDRbGnuMtpXeOZpNH684sqxJ7B5EYDfITBrUkHImuxg-78v7Ve-U
Message-ID: <CAMGmCKc6P+9uZv187cuvxN8TicuZ0mjidui-qzpck8ESJkxZhw@mail.gmail.com>
Subject: Re: [PATCH iwl-next 13/15] idpf: psp: add psp work and tx key
 insertion completion
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 2 related pre-existing issues it does not
> introduce:
> - [Critical] idpf: double free of vport->txqs in
>   idpf_initiate_soft_reset() [1]
> - [Critical] idpf: use-after-free in
>   idpf_ptp_get_txq_tstamp_capability() [2]

Both are independent of this series, I'll look at them separately.

Stan
