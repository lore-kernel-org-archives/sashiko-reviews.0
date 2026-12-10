Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913072;
	b=INjnCxcLpJYurXABnQgpzTL07+a2m3JKa/coZs9BnbzZwPp4LTsdNqQk418OyjzVWxAH
	 CxkdBTuf5r1oc/rLmfpW+DmAsNb+i0r3lp3TD2Ud3pwKInITF6iyiiJHBUm9Ffq/UnPv5
	 OpaLxTx+9wgfX6eqWT51mQ/mYY+iB+bsCfPrtfnvJtfhx5s3lJyP4RxUmMiW4QhOATBD3
	 87J/b8lMpD9OZsjo1HCa5Sl6/ny86F/qkjjaXoe5vXgV6udQKAuTvKdXnaES3FCcOxsZd
	 9mJx/9zPhybqFYK66pU/TTo2LW8j4XJBgf2kjd+gZFBWvywIcAm/Ju3MSjNN4F2adRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
	b=kXDrAQYjAi85kkeGFW6HaI+JwEHdzR6hkoTltAE6ZCtKnv33+Dbr50wuhAlunMZrnKEK
	 qVktiIytXSBKpRoRZA4lbnBFLdeMHRi3Te6H7gZZYUOfvXcY0NKcGtas0wNo/dCDHzc3m
	 FKVcqUkJb6I9ELj12iRgVTcJduJ1laPgH1771wXZmrLO1hLE2Ny8Y/6cxDmGUEM1huU4c
	 LXjM+i5XdBxsWyHr8hKfxrPFWql2OTepDi5UeQFOzcfP1m7QXwvz7V0rn6rXYQesEthv6
	 NtJ/T8+hicthKD/kuON3IOkSXuKLSAwojtJ7VsxypypmDCHso+JCC8zSD9bxntVdUZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkw3ZdC+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA851606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA851606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkw3ZdC+
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ac9e15640so2207564eaf.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:31:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913071; cv=none;
        d=google.com; s=arc-20260327;
        b=eZzmaOpCa1prRncsXIK39gfRqiIOGcbBmF5vjWM4brA4EZ16CnlWz+ophuFjQ8VHTc
         kS3m93ohZsIvYf11qtqRZ7KwHf8ve0ut/YsVZi2VvT18Cvy/8zH8LY8e7W/kLFba5HEv
         5eLHMitSAnXcpAJRi9AM+WkPf81fHUIq0aMoIR00XxzmZvhzjmxpcF1MxmqePReOQqcW
         BXISqnKIFNfPXhQEzK6xQlCyku3qT6AEEI4FTwMbnxVeFt3lP8dsXmSiPBM51GhsUpIa
         fanj98vlFMayrGvp75ubkRultBJRv/2OxBsyhd56bQ6C7jewZaK7ZZme1P8Jw7J5bnij
         Y2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
        fh=Ut8PbJpHzCycCc6i/3l829KxmPIN5jzD4LJpTN5Thxk=;
        b=hgkx/FSFIKxA99A/wzMzZ83Hxc2sGgA1HddTJ2rdsb0qgMOOiDhGImyFlsxlYpjz+f
         QmVxYbCxesFeBuSKZG85R9P0MFx17vjoiJdDdYe+PYEn7T29DABSqBUEd3mDz4H+vARe
         gu6Clo2YwY3j39ZU59HfEbNHFzPennLYj0SaK7ocLAKr1k3Owg9beX+CvDXPqzmLH/rB
         5JZ8Sq4Fb71+DcxRMom6ODnhOzFGP1q1mva8VC8G+IlvuD10NLbbizCl1i8BIrSz/fNZ
         XxIt5j3jWgxGc8g+Ia8obYHHzsxRq+cX7LSN0Y+24fik0iaNYORzPHvhuahxdYiZQ6Xm
         E2PA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913071; x=1797517871; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
        b=pkw3ZdC+hN6cJwEh9EYclLN1drieyhFV1oWC3S5yFgfLCSQIPHB4OHn4A1xRevBoJH
         Ac/3mtq/+RZja7Pc4C8BDfnCLiXMlzkCoiKfgYKHhpmQBA7oTeWSQWS6jxNp2hgDqd+7
         lT1C44peLjTqo9u43uHNJgcn2J7ehOLy3idF3oJti+6VSsZe/5D91T7/Q7PZ5nB5Lp40
         qAIMjDhF/7vEt4zgBBQCaJiSfIV5MslCGwXeLsez0KIOKEUJF/ljZydhdJ+4bFMk6OB0
         e9qB4BOdwM0ddsAp+RXh/RDu9wX05MDnnhpIh3z8IwfcDp3UNA3CSDqiougU4SROsIcS
         /U4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913071; x=1797517871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7TjljV/VdxYEvQ7dVxgBTaIreMyXlx+CIKfGxktExk=;
        b=UnzXAjkM5MhZBS+a9GwaSwXST1teh0BNFPeTf07k9YQuU06S/WhgFIsY/SJUHG8jF0
         wdPhKJkIWxSooB1TbmeHTivHe9aCLIFnT8A7xyd3fZOO+DVu5eZIpdo0NDG1Fd90XDpB
         sAWeUl5Bs9AjAS1EugQ6a2ppS8jzBmFklXJaGOjaayQftx3wkK96ptxK2RudQywbgL3Z
         /3xEBb3MKRbKRgYrP+VbQcT4C8CiQd0GiT4fXk84jooGtFCE29UQTHCvGdmD5/QknBoT
         1TpsILKr0qm0uKmMDL1DfVh0SkWAz81dGK8L8LfojHhfdXdu/RdQUOgIh/np2PElRvgb
         kG0g==
X-Gm-Message-State: APuU4Z+XrrmsYiMOOiEotiVushC95yCeizsGh8KQ+b1aFCHBbI8diH99
	jJCr80re9nAaIKqFBaYe8aRhqmn4jYGwCB9049lDAgH+QrRhwOQKVGc4rVlKfn3211BFvPbYvlN
	XHFBgi9mJDBahiY5mYWXV2jKMT7S/w6JT8X7S
X-Gm-Gg: AZFdTZe8ab+d9kFR8UNGavxlUl9RQ3chg7Y7HG23gqIY906NeeSJf3k6++RhWlo06ac
	EetDLPOEli82HlxURrp0Uq4ppHcuBXgEGBpm0PgrsECGGmlQVHgGhpx5Q8d6zagGeQ/hn76k96k
	Ej1pLry+XNbQg5/2ba2in+fQY+0DiupLG+jy0F7tBgc7h5ilcyyu4rkURFB4f5B/1V687JkH2K7
	zgmsjkTI0Ol3u8MLON+p6XH54euTvPhb/EiKeuAzhyge4sLfLRyjecHIgii1NKak/A0S+H9btXJ
	cNZ8eYVfQCDAAwEXXC1jklhBzRn5Ycv5BdBvY9ZEB5DJRKKiYgNYRnj6nCVqlb27N3m/51FPvPL
	hV8cVwRDHAgPXpgSHlQf8P/HbfB1ZW/x03CqZaijvIAv/3hFgPccG3xZ7cjAKWg6FrN+cJLJnMp
	s+peoL1Ja4k2drQkHxf3Xo9QZfW6zKjzDa8zU5vDef6dkREAaIVMu5ANOG
X-Received: by 2002:a05:6820:1388:b0:71a:fcbf:248a with SMTP id
 006d021491bc7-71c29a17c91mr5207865eaf.32.1796913070457; Thu, 10 Dec 2026
 06:31:10 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
 <20261207-e100-cbs-uaf-v2-2-0bc54dff5d0f@gmail.com> <sashiko-outbox-255422@kernel.org>
In-Reply-To: <sashiko-outbox-255422@kernel.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 23:30:58 +0900
X-Gm-Features: Aa3M54o5nbgygqNXFUq9jMbPeOXCLp5NlepYDmjoVfZx69COJoxt8q37wKuWfTk
Message-ID: <CAGAB666i4knVSmKmzQ_8wRb6XVWbYg9zOhNRsWMkG+YncvvO4Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 2/2] e100: fix NULL dereference in
 e100_tx_clean() from netpoll
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:57=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>

> [Severity: Low]
> Does e100_alloc_cbs() actually hold cb_lock for all updates to cb_to_clea=
n
> and cbs_avail?
>
Agreed
>
> Because those fields are already NULL and 0, this will not crash, but it
> is a KCSAN data race and contradicts the commit message.  Dropping the
> redundant unlocked stores or moving them under cb_lock would keep the
> locking consistent.
>

I'll drop null set & move cuc_cmd into critical section.

> [Severity: High]
> Can e100_netpoll() still unmask freed interrupts and race with e100_up()
> and self-tests when e100_tx_clean() skips a NULL cb_to_clean?

I'll remove e100_netpoll in v3.

pw-bot: cr
