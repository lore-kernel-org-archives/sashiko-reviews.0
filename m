Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366066;
	b=YpakRoZDtVWCfSXcfYHLChOPy6LcU69Ne1PEULio5Pp6AxqF8MIdDIeui3rNjh/+DkQ5
	 2/mvkZZNarqj3XtrsIbT/chk2+mtuuV6dxf8lM0qOox9XZFuxAOreowkjhlCaHm1C9MgR
	 H/I1Fiwz9ZrJJEZVGcj6Fl0qJfHmUzwgn1F7t1eNoTcUjzhRUNUJIclkqMPUolUzyb0e8
	 7yM6YBdPq2jaHglGWyck28P8rYLR8VOWOm1GWyFvDf6rdA+NB1st/e+O1A/e8VvKIDQtg
	 lrjN5mzWJJhyKDtS75wLR8DRnNmISgV1IVzeLC729yT0v+3irg9c4ctXn8s1SFLfuig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366066;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HRv9Xw1n/b0yWshDLpvw97jETY5QQEObIcxeKVrrNfQ=;
	b=VOfIC4fEHlYrtKth2V8HzsbOQTitWjus8+D/Z3EYlS38DSkTUf7UNdzZgM3Y6yu1DO43
	 k62WgfkjTCF4tQdBNTHGSMH/CMoHbVo4SQk5fypBQyzoPJP4qobwTK5Q+f03i8cmVAExi
	 FROVbqv+TfJgp+BtiGwYhrZkEaAD4JNyCC/pV7BreuJ5RlSIFdXWM9OuscDdtPmvllSLA
	 soj1zIzDjyAVu93AMg7pWxRD6s49jqBfxuoarQsFzoPnn4Bo8kh6Z+f9B0Tat13SAhuZj
	 IhuuE1TZ4WRwV17aUJ4en7t2ucUUhyVOxXfJ/2nPAm1M6CRiUGw+ysH9bt5B/7EHN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbdU9Lwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C53606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbdU9Lwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6F81F01577
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 20:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366066;
	bh=HRv9Xw1n/b0yWshDLpvw97jETY5QQEObIcxeKVrrNfQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IbdU9Lwg4mFBwIcmZmOHU6CRI2CSExy3o0R7fYgOn1oQmvm7xM9TTrE/3FQcgIZp+
	 yFesN1wjR+mb67ymeco1IQvDbI3327qvxo1vqGExSyLV94Lo35gT7q+35B3VShjzjS
	 X/IQGCaHCsFGSIMe6gYxmv8u6oQ4UeWk0R+qcu+OpZZf1PqthazW/KiO53WzyfBW5j
	 FKsSCul578BnhAC8rizJ1CRSC8RMjZaP/7/0Z5NXQf4Os1cxQlb92OdQ105r2bx7Cf
	 88YhuayFoaaW7Wm8X9i7mNS8EwWRqte+lBbo6X5I1WKLZWuMB3uvWV2J/0NO1KNSr9
	 fH2aGuqOMQDdw==
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso586058137.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:21:06 -0800 (PST)
X-Gm-Message-State: AB4q+uGiWyNUScjQDaM5aSWA5DPDVgZ9japJoyOj15j/mmYfAUFuopd/
	B+AvHZiUFyW3gnCo4ctTAxAHeVeKP5HKTG+MyXDxzdgeQXcv8nyOwvZsAXDDzNaiSDnuNyJGiXS
	bz9+11b3LT44jafRYaVjuXZYJkob7/KY=
X-Received: by 2002:a05:6102:50a7:b0:7d8:ce8f:8973 with SMTP id
 ada2fe7eead31-7dbd259f912mr58459137.7.1797366065476; Tue, 15 Dec 2026
 12:21:05 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214200839.47372-1-baohua@kernel.org> <sashiko-outbox-271424@kernel.org>
In-Reply-To: <sashiko-outbox-271424@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 04:20:54 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xPZ5Zd-wk6E1SO7xFWS6bZDwa0LaVYCOB+jDwRxoxJKA@mail.gmail.com>
X-Gm-Features: Aa3M54o7LZ1S-EGyAGOl-fbLH5nidM46oB_drVnkCoIvkJw1iB32Q3PCPOXd9vg
Message-ID: <CAGsJ_4xPZ5Zd-wk6E1SO7xFWS6bZDwa0LaVYCOB+jDwRxoxJKA@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in reset_bloom_filter()
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, david@kernel.org, kasong@tencent.com, 
	axelrasmussen@google.com, baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, 
	hannes@cmpxchg.org, kaleshsingh@google.com, linux-mm@kvack.org, 
	mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, weixugc@google.com, yuanchu@google.com, 
	yuzhao@google.com, Kairui Song <ryncsn@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:08=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: reset_bloom_filter() still called under
>   mm_list->lock
[...]
>
> Should eeb21d22a3e1 ("mm/mglru: reset the Bloom filter under
> mm_list->lock to avoid a memory leak") be dropped, or should this patch
> also move reset_bloom_filter() back after spin_unlock(&mm_list->lock)?

OK, you win.

Isn't v2 supposed to replace v1? It seems you're reviewing v2
on top of v1. You're really funny.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214200839.47=
372-1-baohua@kernel.org?part=3D1
