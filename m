Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798657819;
	b=kGjW+bm9Z3cUvEsNrs9LCloEa7KMhMskZSuVGrS5fYzMWT/G6VYzfeP3X9058t/UYpWp
	 EK0/UdHqYiaGbkLHX16eHgtK6jPzQqqgLuvNbu2IWe6TnQWn+nf6YmNX2Wc8kPA9BoxlV
	 27b+U0fd66X3R5hqSInNjK2La0ah8RcUQBGRt7NIE2FGTBIfMXOWmLf7GQtzil7GYq7yk
	 oaqvG+97Iwa6G3R5k5bqyJagr88Qc6IERYm6k3mKE2dZzbXoRJmVV+NT1atFly/g0HyG9
	 W2BoaWY5iBsWdg7RYmjfc1hScl7ul+jpB6ODhUgdngKGOayjHN18RYsU2TEsoq/KiSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
	b=KimaPrvRT0HHj+iW58vLNiH508aFkbheUueerKLdGRENITOnp+mcxoM0b9sk5317QK+7
	 jps8toJ+PXzrnmSHffyy7Kd8Lfqy6tjBh1Txfmz+gDTX6LQ/fGq1RCJjxKzOaXMboLM3U
	 XyZc0OWGBxo2sEu1PNf+cCki9itWqrMrWbFrUvMgFwkXPNZ8nCkJ22ORdXPETlZI/wBgJ
	 3JD2GdXQLzXGN7JHD+On9Ach21VPQz0EBvv3hIkmOTHAA9tQic/ehHqvh7GHnWx2bPcVM
	 f1QoThCZwMTDJehvuu7u7wVk4VlkCqRZOlzTuU+dHZCjrHFqf/rn+PHg52jgSL5Szhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9bV76fz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D5606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9bV76fz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so5931188f8f.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:10:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798657818; cv=none;
        d=google.com; s=arc-20260327;
        b=a9gHOyy5lvaoubfM5F1taIDsogPrGt4BWCSl4KkNSuoZXPOfSVEot70lXsN8kdNSWt
         ggAOnZI/MzBRfkne6rg7dePuR0F6geWpRup3N1HyX9+nX/3Q2G1I7ko3aXAS9DpXy9G9
         4Z2dhRUYUJ7nZ1h8EDX8RdHIeLsVn2YPy9oVvQq4Caw7M0zrnQosYiAmtlp4kuVDfgI9
         z5oAa07RKDGiAnc93mLQghZpmgpBeOM0DDkQoV0XZE8VVnI6KCBC3uTuqOVRf8O/hDwD
         QSRSRE+xL6+Vvt7atH402gofGpTtMc0L+P5J8nblmiCjLRdFQrAw9beDoM7LO9l/A5EB
         Bq+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
        fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
        b=ZrP5dDBUEpbrp+hlwNc45nBLCLmC9ogQdJw11KZXxwHgPbvtArXVojgpAW6l25Cl+W
         LpUMeKxPYRZUMnqtmdLWEcieQEpvFTcJgu8/UnAFK4yF1Zq5kyqb0LWqus3JUovkAIln
         PttOwBQj2lBujD7NAEgRErTeESViI6w6v63xOZINzxNnctE2HMdBn4eJjFvu1juFLmR4
         E5ByLg1mTwN2PDZvReAjF4zpLTd2VyHufxZWmD5FwgdsTVZjX7pJt+fYydT5krUUlwj0
         1ANqdzqwFFtjLk/Jxg+exe7DxwzkuuV2Zr4UOL4H9ZUQRpF8SSLmTLc3SDQM3pLsJi1U
         GdeQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657818; x=1799262618; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
        b=N9bV76fzJujIXL0P6o/KyTQ++k8+zXoc0C3edllLFKwI6HFjW8i//Gs3VlfMsWhoDh
         Wu4UasKPX3jfuNiIWTdfl4RBTUf6V9uH2Aq6x+6AOpd3z8TQsTYXl6k6i9I+fWsD0vVe
         Tex9ztWo0GjgaJjLFCW/2qetCGQNAWVI9mhM96NVWCSEM1e1N+x0yhHmAiOqDq/scVKD
         60z6R+kq/9MPo3551AtHw36JlALtzt/xrhQdpWr7/SWZFC3BI3FS28i7bWjeiMCvBTsT
         1nF7CVvNKS2IlpGyOrUSfpC8aLF0eDN7dGg/t0YGF6djHBvufKUpUFU8qxF2jM2v9/X0
         kMqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657818; x=1799262618;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
        b=M7oEpj6kVLxEcsnahUpAp+12K0iRkTq0WAwOvrFi7Smo15Vgcx+Oq0YKSaLWUc0qME
         CXM9VcOV71jTiQvTtGYVzfNfaxADSpkSdyckmIlZFKKPQ2YHlxoZ44ctbdgqEqVUe/27
         mme5FxxfhmKyHGnrMw7e/BPSw5FOpsaw9EUZQWFVXDWoy9RcsH4v6I1DmFSV4v8tqGhe
         pamIi1szToVBIFU236dFUJnqqkuJ26tQhhi+ZrEcnrQsrynG2gD6Qda3CHaX+3tqmrbn
         FuwNvUQqm+I7VLTggN4yww9KLl4b23nR514hO8gbhI1BzJJDIuXo+M42KvCVlzaogUlX
         VGyQ==
X-Gm-Message-State: AB4q+uFxM3eTj9SXYrjpVvNxK2S15QvYMdTjUGIY3SJbYiNXSmEWd70H
	lAYQphbnOaPcuU4bXxBxxQ+kThf4eciLw6EeqcgtmhGUUrneNwDW8nIxVFYXGS6tonINzSl7eRr
	8u7Jp4n4baTmc3GaikJ6DfGpubaiS/32LGD/778o=
X-Gm-Gg: AZFdTZc76g/Ruo4OSzTcHhWWWBHVUYDRHEb0JG/m9lGtp4cNWP4fVKPmHv/kvN2M68B
	TMF7BgMTvrRrAQtqFTUQlMW4ZVgpVVoh2U8E1I+OIE189qZesZOmfiU9XhA8XOcHXweAAsR57ML
	uUGxpN+GhZvEiW+Iam1+zEAHPWERO+gcD70wVnePbSpfHFxbFlPwxI0ZgDfNIoJ8md3RYEMfAlK
	xMbNsg0ak3YEsi/gIPMtDcNbiLpZXxETznJSDNwP26NORTc/vW1+GxBFxK1bVgxNyNIKoDSB+AF
	FMDFDo8ARjJU5QYi/FINJ34TjMItCrYgtYder6CU9MHQiFx/xE0r39SK12pgK9ekF2iwz88PiB0
	UYlW1VL8dbS95wgaoWGFxPmYQec94HJD54hNui5v890IIpcKVhEGPaiql1YjXafnYicKFD3cxv1
	H65K/qr5ts99Lr2qci
X-Received: by 2002:a05:6000:2ac8:b0:4f1:5ee8:6339 with SMTP id
 ffacd0b85a97d-4f170d2c6demr7907894f8f.10.1798657817676; Wed, 30 Dec 2026
 11:10:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230175738.261074-1-gyula.sbk@gmail.com> <20261230175738.261074-3-gyula.sbk@gmail.com>
 <sashiko-outbox-293175@kernel.org>
In-Reply-To: <sashiko-outbox-293175@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 20:10:06 +0100
X-Gm-Features: Aa3M54rE_60h-pTcteUzmmgq1L85S7G01NvvF_163M4uuHIUWj8y5H_AwwwxQj8
Message-ID: <CADpv5=1a=m6H-J0OB8MVhK3huoT3wOTDKkp2tzNNqTwXoNv0nA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] drm/amdgpu: compare the userptr pages with the BO locked
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] drm/amdgpu: extra notifier_lock acquisition in amdgpu_cs_parser_bos()
> - [Medium] drm/amdgpu: O(num_pages) userptr scan moved inside drm_exec lock section

I don't think these are worth a v4, same for the one on 3/3. If I need
to send a v4 anyway, I'll get rid of the extra lock in 2/3.
