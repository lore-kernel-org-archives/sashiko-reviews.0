Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836138;
	b=5pOG8KkXwSkrs6R9orAOo7t6d1qbaQvLvX53tqxhhDApUcx2zGJscrWWuBhQSjFBI0mi
	 fN+/0iaIlkbymVQw5WZ81ULuPvMV5Ytket779gBeIlm5mOOyeTu5R1WfVRUvoo5z87vM5
	 6q64wbnTt0fF3AiXmEHph5d0mxuzdpwrGlPSFoOnjUG7pWWxcrCpphfaKJ3JlZVCmm498
	 tLVy1SWgZmrvqDWbSwA0uazxP7otrKg9nM6UjD763RQM+WgSlQC2kLYFcmR+T11aV4z64
	 BrTtd6m3+hbjmOuz+zLonv7Fikc5xJT9Khj/ZWFiZpy42AnQJeskrV8LxRsU6UIfnLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
	b=RozdMDusvy9NMD0sz//2aDL1aYnXEsJxRCpnBT58ywMApLRyt9LuDnGSjoddgz0ZlBKU
	 nWx7XpX2t9mI0xxazu1E1XT4oloNG+V/o+OenCxnGqNhZtzBZbTAitf8bkojgpqXZTBEn
	 7U1N6/9sznTapuDObhNv7xV9YSZXHYPIRQsAPXcz+/Y7Rak/TCjeKxLGeoC86+wXWnFuV
	 YO7AHyBlfzBDauDdNJ+Odht3w+NQgD0HeaONMiXkB1/lpmmbEPX9pManY1cuOmPqqOttv
	 arN9YiC1rFeBjp7pUXeOjggazRPvzhRn5I18kYNa1gz8yE5MQTWXxZSf3oZMaRCC7xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/V/zHJQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745D4606A684
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/V/zHJQ
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56074c14164so105880641cf.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 12:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836137; cv=none;
        d=google.com; s=arc-20260327;
        b=byZdFI2pvSnprQ2Kynp17GD/x18WgKHtV3tJVIwJVzb+5C5V/IK/jxstO4UamRIEeZ
         PxCrJo55rWTjxOlXc7nZnyUV2bsX8dxHCLfaTrinoqzTyxgP0wsvLXpOISoTjB9mCJ5w
         lxhf3NqmHn3Fs1iVS0Tyjs+rN6v7bZib1zn5ScYEcec1RnCTJjEuLSCcMMrRdYXOvC2p
         Lyp1ZNHpZar4u4uOUomk42qyLSni2OGdUobs9SmA4qC0T0QxUeI2x/YU5VS/XPJrR3MJ
         rbMrLmLifk/lf7wkvZfxqcRgz5kyDyVBDFph23Yv3XVkeYp0UmljKX1C0slx8Jx+rQot
         e9Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        fh=AdwDnNu4zFJsdmCb9OqmDCQfbR4Epa/bHbVAR5eyN2k=;
        b=aO/Y+uDyWviZ2KWqfQDiy4E7tBiJo44QN5Icz0RmrC86MZXbQ2fNcW0IdFXNHAJRDt
         q4JYSeVMkNIOh3Z3LFujgd3GWvs9kgPnamsKEiVvKySnM99MfX7BqXxjVLQrDM04jRAr
         4aNOT6Wc3jx7fxTJ5PiszwnIEpvqXHIC2p/8Wu5neSdfkSvJlZ80cGr2xnlFOSDdWiXu
         Ympx5OnFWllmKpY++ioWDTjrGKnDVF0rkahiKDTKnwKinLEuM7fPzi2NleIZuXnyNV32
         gQT9wDHs6n+zDC7G2D7gDoN6aE4LM8hWIly9Pi7IsMGvlzJ8kNgNOBbgBQdIhXbOHRXs
         E2vQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798836137; x=1799440937; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=B/V/zHJQXGzcpRq5UGXQ8tgqsFD86dV+yyl9r8lxTirpWV6dRctPpEwaZzDTBeL3xn
         YJfDTT+5fv3+eHeQ02xctw2oD/b//ZxgNRjiFQi+4TP5SfV4FAdfc5AlMsWxkPhZjItM
         dbLBtBAaQGLvRkn2ouuVXtf5H9FamVeFOtx6xqoLCz0zJvqmlcUMXaMXZpVfm0IKogHz
         4zU4ioB5TBHWAaNhnz6VU/UfIc29wiYNim9pXlS87qfZa+toPbgfFE6YRYdyoJKSAQYh
         z4zfk/icjEuHMNXjmPp9IgG1kAs+wLb5ofg8GedcOSZfcF3yRQJvBJi5rGgtr9qmVyv2
         AJIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836137; x=1799440937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=TKRQkA03SWXjqMjENUug11iscZA0wGfO2h8s5zTJCPAOpKQeYXDEzNeVFoygjVZT9/
         9uT1qQ3HutdMaIzEN25fRoDtiPeKC4/KdUERtrIeGaPawV1kvg67uNUU/7G5Hjr2K2ig
         cy0nC0VYODhtmdo11tSAkPD5w613W5LqliWUoB/4yqhhwQUpGps/hCEU9nbUGbk00z13
         SDue2XD7II7vzgPtJ7ueEbdlsaGdYFlgAr+S5LXHVL/7O0G7jfNoHr7HzS9eWocu5QFn
         64Lhv62TzNNeZIa8FU7I6NKpTjV37zdrxs0ke6s1uK5k2ygjXsbs6eCIhseftQ1tw0T/
         Sxhg==
X-Gm-Message-State: AB4q+uFwiEOYb4PHjYMRBqP8EPKkSo7rhWyfS5Nl2kJz72xPDC36v20h
	1apxQWEf7cB6ooEnh5Lc+cVJ6GEdY34DWURoGGOjnIRtwLGxJDm0RwyPiy9d4yN7q7IgZuZaylb
	SGeEGYY/Ab1uOTmj3liTFNUy34Phgjq6sZgXg9J3Sgw==
X-Gm-Gg: AZFdTZfjplrOZIx1hJQ8EWztxrWmBXYV0xMekmIhlp3pfggZQWIk4D8u4UEwdYWM5Ky
	sE6vupWypV1rPqrgqQrt6hzm8jaRscttrYmDnco7zgJGs6ZhZsTacC0HvDCm1CTGHxEA3EU61uK
	WmRnxEjPz8UGIyT8IB3fB3QRn7hiHyB8tCi1t5efB66pwGXHobXeBiqcIDmxFF/oIGRTrGeLbCL
	+rC4/C8biC3LiQEGrG3EbJruGWkoFh033t3M+oBEdBWCJNwrJngeRqBLRdSetcCPQr0hXPRWQah
	Bu3JW9JePKOfEgNTjbi2990qq55un9jdN/HvMtxvuj0T2uIa1SzNCHHep8ytMRaAS13KM160VWx
	5nE0khh2mBB/tUVamfOJTDiNiR/S5uJUqaJSwyN4LE8Wi5vqIiDay2U8Xjzo=
X-Received: by 2002:ac8:5716:0:b0:560:2320:8ab2 with SMTP id
 d75a77b69052e-5608f3d4b67mr541338741cf.1.1798836137416; Fri, 01 Jan 2027
 12:42:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231193341.8077-1-gargarnav2007@gmail.com> <sashiko-outbox-294977@kernel.org>
In-Reply-To: <sashiko-outbox-294977@kernel.org>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Sat, 2 Jan 2027 02:12:06 +0530
X-Gm-Features: Aa3M54qSmdob-UKdHXi6VshjcG0MVqqFpptfi2Q1vBLDMH0id6qsFXsBBXeCpe4
Message-ID: <CADNP_kr1nAW-jTTQKS_x2jnGiLKMrCC0iYh7NwxT+xeNKy=pmA@mail.gmail.com>
Subject: Re: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-hyperv@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>, netdev@vger.kernel.org, 
	sgarzare@osdev.it, bobbyeshleman@meta.com, Michal Luczaj <mhal@rbox.co>
Content-Type: text/plain; charset="UTF-8"

> Should vsock_deassign_transport(vsk) be called after the vsock_addr_bound()
> check so that a failing listen() does not tear down vsk->transport?

True, but I think it's harmless. An unbound socket only loses the
transport left over from the failed connect(), and the next connect()
assigns one again.

Moving it below the check would fix the bug just as well, since an unbound
socket never gets to TCP_LISTEN. I don't mind either way. Stefano, Michal,
do you want a v3 for that?

Thanks,
Arnav
