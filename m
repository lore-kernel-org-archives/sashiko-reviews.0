Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531991;
	b=rEjTyjCaVZhyro7QzyXhditzx9LyABn1B+AQxZcnCTEfwslZyo47FfISb/RB10S9mdAK
	 j1BrieFMr6zwKyJFtGkXRyv7WGaO0BY3IWkm0+E5S1JCClJrUXlx2B73IBxeKaNkiNBWi
	 xRjPsoFbVrnFYjQI5E4C5jilHfoOGgtBruQdw0jWHdKYFi9rtsT3Dz/VQglXNeTZ0sRzZ
	 hMiId3dORlFQvTDXFkm+9qNSVnM2IvaHkCkHxPkC8jAFM0/EYVAX928Eps4chJKWKJuCg
	 zludrtu2J09fvrYva/wi6D5msMFTtznB93ejNqKtsCS2wfbbUcomS33ScvaqIiTPB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZAHsSteCRfO+7aHNIfJb6r+aBa1+Ja/MamxsYhADz+s=;
	b=lO0TxCDp9WfxF7gJIH0Yq1QfTsSiddP5i28L3Q34/NCjSVayGlhMPLDZatEeOW/x7qyg
	 YEl/bC+32Nq2EoaTYZJHdywPLd4rWY0IdnQIGhn9ysXJEt4RGi8OSZUr/Gb5vGa1GJSWo
	 icgGoY4fgDZc2oggmcggXr+Kt7fKe83JePTmIfQVaTS31g5ZGpQEIWv83PlOXUv+oqiLY
	 QnCWUof9PP92d4sFOv5QddLSk/Mxsl95neOhtB+M8osoXgfczW2p2FTqOplXQSjJYwiej
	 0Qn1jEeYee+sb/iTasxjANmoBQf4wyKmob4JifmyPmlDYjvbkwLYDGOV3g/N0Do9p3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gY/YSkJR";
	arc=none smtp.remote-ip=74.125.230.196
Received: from mail-qk2-f4.google.com (mail-qk2-f4.google.com [74.125.230.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129AC606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129AC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gY/YSkJR
Received: by mail-qk2-f4.google.com with SMTP id af79cd13be357-94ca767d7a3so62481985a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531990; x=1798136790; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZAHsSteCRfO+7aHNIfJb6r+aBa1+Ja/MamxsYhADz+s=;
        b=gY/YSkJROc26xYbsUhAVvyIKPVk0H5L5EHq8hmKpUS+cPJt7U6OFTrdwkw7aujwId/
         UozCzY4cOaU7YX6SdhU/kwLhhNdY957LGHLlmEunom56xBHWd5TMeFD/mcbumKcJ1B5G
         vihezM7jKnUT1Nw5RKOhH/2gjMNfPeYtIl8BxrvL09Qy0LxC0sswGUL6oh9tTkMzPjx4
         b4ODGln5Py6U9N93punC53a6eqGkablGJno8N/bN3IOkEK3af7norv0Juhn8tp603zn8
         XRm1a2Y+4JuJTMN9ieiT/jvVczy1crN8jH0KaBoFKQ2yxfvG+sS3tYgO5V7ZDZFz+2vc
         WMUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531990; x=1798136790;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZAHsSteCRfO+7aHNIfJb6r+aBa1+Ja/MamxsYhADz+s=;
        b=dvjn70mt4MzQOAvmu9xY6rRV+/xhgxpoE974bSUOvfXJevlzuU1NybbVfZqWyByK5k
         OihGD8o6KFEwt5lAzdXUdvOiOCFtRc6CdIDlcL1GjbbQfKBxV9m31iQoKWWx2TVL+WlY
         Yh8oawSraY9zb6EHd6lk5JpqbjBX6bbR36hmTOR9AZMGV1+GK8u29DdmsdixJw/Zseas
         kiO/cr4w8XhmUmzBLwjY6QSCJwCoezL711OUxSlPfuDmQssOGKlTwNe1BXIC1YpgiqWT
         iEZUOueE6dEv+6ZKjAVMbPikInrz9xSgWyW5RZQrhcQAboSAe7hU8qawFHTD0tVEhSUW
         BVtQ==
X-Gm-Message-State: AB4q+uG3vmGv3eKtbj4O4ePbvukH2mIbC5/06RjfFrVub7Wl/CpY/TZW
	LR78Nx7p4OYrdS+ZEWPrd+Vbd1klmde4xp4l0s8McQ8v8svjYdIeoR/kqFFlYzptisg=
X-Gm-Gg: AZFdTZeqRykmJOSFZkhoCxUCC5F1DQlLo2asNfVdHH6uuliWxEd1L/ZDrqJVuGkWJw3
	UtJJH5jH9cmA6eaPx9FnCy85XS9ZHHU/2mwSZyRwAcrENkjIS5OB/tKVr2sls6iUP6yPcsYCzFL
	O/im92Mv7RAK97pztA3jkFZ6yJ7vGHURtB4CCnFIScti0b4pHnGy4Pdl8HC+LAp3ZzRzcuvlZLU
	QIk4oQoTJ2cEUNZOPRKGfDNwoMSHPicy84WmKadKcLwdYVawd//eRSo1IUlgdNwi5FkgQK/sdDK
	9J6cdVXKI3GVFinsGNswkizkdCfdJIo0i2yrOXPPthnTpwWqkUAL21HJk9exEJo0Jyz7qLD/q3Z
	soBzZdPFhz1schizV/IIBScRf5lFGb8NNgh9HFNCLdZh0/eJ0nEXpGNq6Wkr8O5NYYRpc1w9Ohj
	y/i9dUuwVTRzCx/cVYUALZrhp4jIIIy5QzmKfMXweIxSojt2xbIybaRoO0ALYLPOqn4uxj69M1F
	+p6aEpAJdy0jTeicPJqk8BxurGWCE5j995quA1tIvgRGpf8023IsXyt5USDcDZJkXpBQCgzHMfP
	Yikzfm5vxzlg6Z8d6DWkBjpzsiKABICaVtqQKj+wdVrQ9mIAr2XYIgcsEGeVV1D8APbr9M2ed7s
	H/aYnQTV9gmsN9bRqrdIolBw76Fqx12o0e1Qjh/uXTSKW247T5mYb6Odzjw==
X-Received: by 2002:a05:620a:a19a:20b0:94e:5de3:c8ec with SMTP id af79cd13be357-94f1394328bmr359271785a.71.1797531989909;
        Thu, 17 Dec 2026 10:26:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm470144685a.18.2026.12.17.10.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:26:29 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 34/36] selftests/bpf: Test typed arena casts and registration
Date: Thu, 17 Dec 2026 19:26:28 +0100
Message-ID: <20261217182628.306128-8-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275823@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <c06c0ee3942d8e6833abe05cd67680b59a529e41.1797527076.git.memxor@gmail.com> <sashiko-outbox-275823@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:50 PM CET, sashiko-bot wrote:
> [...]
> Does calling typed_arena_setup() from verifier.c break permissive
> BPF_STRICT_BUILD=0 builds?

Yes, test_progs does not link when prog_tests/typed_arena.c fails to
compile. In v2 the declaration is weak, and the verifier test skips when
the function is missing.

> [...]
> Will verifier_typed_arena fail its __xlated checks when
> /proc/sys/net/core/bpf_jit_harden is set to 2?

Yes. v2 runs it with run_not_blinded(), as verifier_patch_list does.

> [...]
> Will these __xlated patterns fail once compiled with a clang that defines
> __BPF_FEATURE_ARENA_TYPE_CAST?

No. With a clang that has the builtin, test_progs, no_alu32 and cpuv4
all pass: the cast is r1 = arena_type_cast(r1, ...) followed by the
64-bit load, which LLVM does not narrow. The patterns do depend on the
register that the compiler picks, and can match any register if a later
clang picks another.

> [...]
> Should cast_arena_pointer() and cast_plain_copies_arena_pointer() be annotated
> with __skip_without_arena?

No. A clang without the arena address space cannot build the arena
selftests at all, since vmlinux.h and bpf_arena_common.h then declare
the arena kfuncs differently. For objects built by GCC, v2 skips the
whole test in typed_arena_setup().

> [...]
