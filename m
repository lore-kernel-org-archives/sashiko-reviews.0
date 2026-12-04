Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=38.105.200.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411960;
	b=4UpPAHA3Wnboc8VCt83zfT5hs3hQ5VQiDALownZMvidsop6uEjVkhjtUXAKQkgyU1hOG
	 vrkWYjNTD37q3fDD5881i0UVp+t14j3z/3lRiDUFt2CrGXwWbwgv/QN0kC7WvXGXJZnc0
	 Muis0gAGkOqxMmsXH7BvuGvqmWrNZtzVuOzAqY3UQlSbVqXVFa0oUIOf9GjDaclKHaIkJ
	 RuC1rjigoa4/nJsdBlqGQeLCY/GWzvLuLJCP/pdxc+LD+g5iZxatlS2gVd7iybo+A9QBE
	 UBAc9rq2x4ex+imnZafvFT6Xa9V6P+t7/0HXD5cGoFTfw3s+C+sKvBwpV/q05yDCRRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411960;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
	b=rFP23SUjINqylJqHq/yyk8OJuaSTjniNhK4SokpiqCiqFJ+22oZ2BkZbwe32v+I176nH
	 DnZecOMTTZlNflDcxM0Ed2OZsUHKdS/wZUTjjYWeG3P6Yuaq+aYofR42n+95T/t3E/Rvz
	 lz5E+Hp6Eb6Rr7f3j+pyzezbD1qDmhjDDfHE2ycA+TuzDloCrjxGUNEhidWN8/4tRkmsM
	 Z+9Tw9uqKaM2JWxPTba7mrkPsq/ljyexJSC4kQTNT+SlNc6ipPJiCr/xIdLWgn8PKp6kn
	 0s7yDUpfpnGoZ7fcBvhwJqZehnCofbnsG5+Sfz2ZHscGerV8VHQG5jQl5SWMTS21iOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=Cl6LxyHe;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=XIh006nk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=38.105.200.78
Received: from mxout1.mail.janestreet.com (mxout1.mail.janestreet.com [38.105.200.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5246606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 19:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5246606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=Cl6LxyHe;
	dkim=pass (1024-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=XIh006nk
Received: from mail-ej1-f72.google.com ([209.85.218.72])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xZYoK-00000002I1W-3kbz
 	for sashiko-reviews@lists.linux.dev;
 	Fri, 04 Dec 2026 14:19:12 -0500
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c525f9b4ccbso116644866b.2
         for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 11:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411952; cv=none;
         d=google.com; s=arc-20260327;
         b=UpL+xHX5q1rnkcB6b1W5OWFfBAqoB+JHHvhEBhUPAohGcad1NivnjZxB2obcXgAYBS
          KJcSOxUe7wCSXq3sGqVze2GC2KdII1M9yOG3CYWbInsV3pKRHixhlT+UzK+nPbwbqJDY
          3twXf7WEHMMxMbLTSc0Jq5cx9TfkWdkcD+A0oAd061GWx3pytkBzL0Wnu3VRA0RfwFnN
          f9ivs+5OSNv1vK4ulXKPSxeyivszRk7f7CHlmKVWKQPdSQgXkSu9LQv1qbAKY/sy8rL7
          uhe8mNf00zZA/brlfV5/IjSjh8HoqdezBCLAM326WpToXu/iLch9KAuJNd+NRsTCNSvq
          /J8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=cc:to:subject:message-id:date:from:in-reply-to:references
          :mime-version:dkim-signature;
         bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
         fh=zndZNPCVKbbmW8E7yT4NWrtglBEaAwNgHXZBc+/xRQE=;
         b=QuOugkR0B6vQsVn7eJ0r9MWJqn5jmYXRArgY7PgEaA7HwlV/aVchnpTvXf7efMeGoe
          zuVjJpBsYWOAYrb4MC6qaFXsu4jGo+nSmcfeF8j37OOHKzlryw1rR6J9swkFkeupAhg3
          S19eaIyG8GCtB1rof1DgYupvX74YvDX8O3LPwlwHK904ZvQppcSyB+2TTojBrMTL8rl/
          hWyagGxfroVVzAwBrdRbTIwhqBgg2DM/SF/C/kFHRLbIldezn/Lo9HnPnFGg2kbM3kv9
          HrjRM/9njwva0UQ3ACFPgNAH7Xc9pvAQUV/IarbatxSTMMEXvSQaryINgl4wDsrWJ3Iu
          2lTA==;
         darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796411952;
  bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=Cl6LxyHe2+Dz1bhQRPhvjUCFxGjG2i2hfKNSpgzH7fKKJ+lmvuZYvsUPPc1oeirmZ
  DtmsND0r6XkHdenLj59zaFm60yQfptxvHgVp3ShEhusJ2vJS6QvMrnrjEdFbgjso+p
  ESeRykH9ypoIVgLB9IXXwBNDTYhXZieZy3aETB0AhnGK+e+couCndkGrkSU3P57vrx
  IUKecdeiXLL/Vt8TvMRjSP4w+7hGgha4M1Qlo4cez6jdZKEViM35zDYk97ZyfKdVUw
  ++zDsxKsVt1u7NOKzZVa1g5o9nxQD2hjP6Dem44pGW9SGKdqMTwp2A98IOHIqAbYMh
  yjgcmtdBhfUjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796411952; x=1797016752; darn=lists.linux.dev;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
         b=XIh006nk+81giwhRwO4uXhdCranMESgObsmIbOwFRlqF77SiAFCDphZIcv0xCIlux5
          geDV44/3wz1saC6+w96+wa6XJABNwPKNYUPLpIUTDf0D3a1BhSFcL+oWLHuW3hExZh0y
          2z1vd2MrOCRe9txp+819w/cf/F1/V5ZOuOUCY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796411952; x=1797016752;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
          :subject:date:message-id:reply-to:content-type;
         bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
         b=jB60hQjzzMOddCYVNlhrEgx5EEFUubfuA9qTVwy9uKi3QRDDxtj+ZWDLnimjz73Xbe
          8EkGp69Vj3d/Ld+ZVDISQLePrAAt4J/m7vpEEx03WuBsah45qUd5frekg6QatZajPgNK
          /DAdgPzXCFEtHqQzu1Gx/l7cniUZ8GF7Sp6b7ZJwKZddr60r+GnUZ3EMcihof5uA57JP
          ujreBl60Zu/mypwk8UDF2NsJ+FauUI9hqqx6s/kG0ZDeakM3d/GSgftJNB8/Ky23Ud5r
          Cj3VxLTYBghTqhvkhrNr7c81mf5LIn7yfpwevws02pZtlW+yZouzhyaQClMSTqX56QXO
          rnAw==
X-Gm-Message-State: APuU4Z9JniznIZNmODX8BtLkEWoQpwO3rF2Ap7ij0oAwSnBvYX4F6cEC
 	wgWudYUThJSScG1VNdVsdK1Oh47mLM0KXl+Up8XhMCd9L7nRb5CV2n1KEi5/0kIybdHYnJcESUR
 	8uYG61hU68J4eEh95TQRXk+xzv4bZkzkg+AuyXTnYuD9hapTLzC4b+beayx2UTxfwXt9yXymDrV
 	rFjJ7UHs7Ps5PaAF8yIKxMUiHZ0euDPAH4RhdghCSpJczWjKiYVNYTiA==
X-Gm-Gg: AZFdTZf3GNNKrqEhMtG6hdciGZ5kLlsdFoxx0ABGONPmfwtVNPgN5U74QfgWgwQy+W3
 	XVQrr3oraafouQVJVGnWl0OATtfJBsjDv5QLqkfEE9of336IGWm4bRI8273J5U9lffLi0raWr5w
 	ESN7zV8P1X5Rc7shf/JI3IK32lKxZZZ3mJQXwxVJlwvSob9/BClxtnlibO
X-Received: by 2002:a17:907:3ea1:b0:c50:a7c8:9541 with SMTP id a640c23a62f3a-c5262002fc4mr221742166b.2.1796411951998;
         Fri, 04 Dec 2026 11:19:11 -0800 (PST)
X-Received: by 2002:a17:907:3ea1:b0:c50:a7c8:9541 with SMTP id
  a640c23a62f3a-c5262002fc4mr221741266b.2.1796411951735; Fri, 04 Dec 2026
  11:19:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130193139.1401044-1-ehagberg@janestreet.com>
  <20261204174621.3475573-1-ehagberg@janestreet.com> <20261204174621.3475573-4-ehagberg@janestreet.com>
  <sashiko-outbox-250383@kernel.org>
In-Reply-To: <sashiko-outbox-250383@kernel.org>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Fri, 4 Dec 2026 14:18:59 -0500
X-Gm-Features: Aa3M54p9XyqWohYJ7aH3aSBaZdkatd-uUyY1qhRjplsrxhV-KcV-JBpZ-I0Cjw4
Message-ID: <CAAH4uRC9h401NCjsoH4fkTXJnLHGvWAvC+HNxV1BUj78Pzv4gg@mail.gmail.com>
Subject: Re: [PATCH RESEND 3/3] md/raid10: keep look-ahead bitmap chunks when
  resync is interrupted
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io, 
 	Jason Chu <jaschu@janestreet.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026, sashiko-bot wrote:
> [Severity: Low]
> Should this look-ahead abort handling live behind struct bitmap_operations
> in drivers/md/md-bitmap.c instead of extending the raid10-local workaround?

This is question 1 in the cover letter. We kept it in raid10.c because
that is what we tested. If the maintainers prefer an abort-aware close
in md-bitmap.c that takes the abort position, which would also do it in
one pass and could serve raid1, we will rework the series that way.

Thanks,
Eric
