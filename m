Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899011;
	b=PYqHvwyYsCG4UZepW8aCk9oNRwOVs4apT6LgB9P39Ak+wxxwT5K+dSPPe4RjAq2/YKy2
	 hMZ6D+JUATZ4IIyHnufJy3L15rGrPNgTBX/JgIk4EqGzV7+CpI05fR10jFzsuxomNLVlE
	 pl4mCZOVUYb/VSjyl41rZsdq0oyJJZTqD9pYdBUACVxEM4V4PsTaYfz0oTWb5VYmSVIJm
	 0un7C45Hn58v84xw4KE3xlmPPomCA8OousOO54VoIBWlBWj1ui3RJGidx0OfIxVCWEsHU
	 bNgV2XU2UDyejOMEAVARBvezgTRp6/ld7Azi8oKdyvTcZGMNJPY2dgUKZ/K0ikxJpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899011;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CKQoq70SzTX8ZO6TvIcr6Dvae3CJR1zllp1FoHpE+9g=;
	b=o9WLMPqgsqKUXaRDN4BSKaWRu2IaT6JGfUI5Ka+Jdo0yzQeyvujHUeayyM+pDvq+UWVZ
	 LG7Rbx7oO5HpAAWYemLUkDxEjq6pWj0shWldj44cE9uCTFZky/iVy6xof+/wkDoreuDEU
	 Sw0oDbQz2L0XatC8VSMtvCRvb1e7rUd9iDAQD7p5QNsaJM/NyOsLWBHK8g776hU3JSWEK
	 4c6Un7ogIRUBGBw86AupK2TDQZhxRAYCMvmMo+WX7+Zp86GddaL61FZH/FX16FDQwRwGU
	 zjXvf2aVGdTEcJT8h6reatq3+prag9+Y2pEKsKpcPEoTTrUBiZkNjZgjPgJbY9BlhPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GW+E8IXf;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D2E606A690
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D2E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GW+E8IXf
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=CKQoq70SzTX8ZO6TvIcr6Dvae3CJR1zllp1FoHpE+9g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796899009; v=1; x=1797503809;
 b=GW+E8IXfM+Gw1Zf1WYiQc2tE1zWJndSV67t3dijcCKttusxRrWM4gzumjdnoAzTMYHpQDrQ+
 D1OXDHUyUM07w3DRF0e0T8r4NjzkvaEs62Cq8LjiPZTTFPLAf6aReu4w3wxRpEitKihGCr1AHAP
 msvtrEwZbRzX5H4BKc/dq4PE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 672300071fa24cf8;
	Thu, 10 Dec 2026 10:36:48 +0000
X-Mizu-Trace-ID: 672300071fa24cf8
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9266e87.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:36:48 -0800 (PST)
X-Gm-Message-State: AB4q+uH9XB9uVEbC1FtWemf+qBNcrMUDJ9/GXcqBr0T+yHpC2ryrkcEt
	xtS2F2M8Wq0hOQ7RbSaj8i3CHN0Sy976fgkZE6LU2mjSYAeX8/Mw7EiCUo9MzKlriyw3KNeAztI
	59975ImmNF5dM5CMAO259uy1CFp76zr0l/yZYMRUR
X-Received: by 2002:a05:6512:31d1:b0:5c3:90e1:12ab with SMTP id
 2adb3069b0e04-5c46add7666mr98670e87.3.1796899007490; Thu, 10 Dec 2026
 02:36:47 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-18-fuad.tabba@linux.dev> <sashiko-outbox-260613@kernel.org>
In-Reply-To: <sashiko-outbox-260613@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:36:11 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyFEdATjV5jRYsa8AtvAieY_qs9axEpEY_EoXST2MVSzw@mail.gmail.com>
X-Gm-Features: Aa3M54p77EKWE8gYSwiTRdSuoTDcp4pplB3URGO9SQjeORXv7oeuGrB9rb6eWVQ
Message-ID: <CA+EHjTyFEdATjV5jRYsa8AtvAieY_qs9axEpEY_EoXST2MVSzw@mail.gmail.com>
Subject: Re: [PATCH v3 17/18] KVM: arm64: selftests: Add pkvm_sve
 vector-length test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 09:04, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should this include asm/sigcontext.h and use the public sve_vl_from_vq()
> macro instead of __sve_vl_from_vq() (here and in test_vl() and
> test_migrate())?

Yes, sve_vl_from_vq() is the public one.

[...]
> [Severity: Low]
> Can GUEST_SYNC(0) clobber p0, p4, or FFR between the two asm blocks when
> the selftest is built with SVE code generation enabled?

Only with SVE code generation, which the selftests' build doesn't enable.

[...]
> Also, the second asm block lists p0 as a clobber even though it only
> reads p0 and writes p1.

Right.

[...]
> [Severity: Medium]
> Does fill_sve_in() leave the upper bytes of ffr_in permanently zero
> whenever vl exceeds 32 bytes?

Yes, it only covers the first 32 bits of FFR.

Cheers,
/fuad
