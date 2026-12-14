Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272845;
	b=jbpLNwZbsP9YJCJF2g6HCZO2mq1Oy/azFTnDuXaWkhe4dpbezBGrTBVT6fdhB0f4WVI6
	 fZ4aWVLFg4vxYfgYchDVySxlFFYk0EgVeyLwzW1dNy4Yjkz4BeBxANvFkVKOoAoqu/ERY
	 by/uSN7GI4scJM0SUg7n11qQyfw2JRIdEOobn6CagQIydRByWy5f5WP0/tgVPIMUA3BBj
	 qz3IvRWn4D3SQn0c4LM4LdotpxmZwbs2g0eh3igExjzv4TGDWYKPQqYR9c0z8cIoRUel+
	 hh1/AyHApETzKMVDR3b55yb68nPPPxIkoWXVl+BwAjrtM616x1H4NUb/IVhQ1mTbPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
	b=Yr72P27sZNYVFWPzUOiO5JlFxQCNdfC5rYA+Mh+JXQKCbWbB/AgFzkmpCC69r0qyb6+1
	 cddUc6sZjXn8YxH9QMPrclN3naI4UBTUbEUr15r628vB2rNQ5HWa/WEcLvfPS9G93q5CD
	 +2Mkh4tbmwJihFcoZuAWS5RJNXfUVh8tV6biGdLBX4iZ4+fzhVNy1KOHaCrhup1sFWWhY
	 DXG0gV3putV6jGqFTPgbwkz8NTWp4Av2JQK3qnqFbp848ynuvgFAaepNDqfrb4Y1Ny9ke
	 CSqwhLv25+udcVzyNVGyqCgyghTIkOJc6+ZOF11LuvL5XSjqEM49Kxd78gdC3wdNIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpVU7yKi;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EF2606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpVU7yKi
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so28941245ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272844; x=1797877644; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=jpVU7yKijf548IhvCGenejVEhuhj3e8O9WAcGJeq5KClhUuZ8IHouTQe0VTqXXh85I
         azuvF98bx6YK+wsgCGAEb+llMaJelvH2AdHbIULBBKhiL8KXSIG4f+mgObvFsX+JsPFZ
         F6vhJtlst7LBSAcl2o76W4P8iOpKbUJ1NePRFHt3jU8sCOf65rB4ALB6GrTF+G2RQNiY
         UfFr245tmSJHYKeJzFj2kEcGGeZRuYU1ozrKZ1LtfUiR73SeJKG9QAktFNMf2AVgTx0x
         3D2dLXFcHQHqqFK+NsnLQqLtlj6o7Jy8YgF7ZohfJJyOB8iKlfra75ffde2rtU3vLJM9
         IysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272844; x=1797877644;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=eP2CmVtADYa6Vrfw2mwivhzoUScTctV+QOrxrOMFbddg5ui4/NdVMnBCKkNxElVZ7M
         LnOgvDxXzONSPQT1eI7Mq6SDBp7dosfFNZllLf8xzYmw+Ogsvdn5oRJHPf+xQPG75PbY
         1kUOZH/dVeSQTs+7ReUMS9iaHBkSB4dptdSgeZ+Aiohv63j816NuUJBd5umMwxD2Q2yc
         JxyS8JCNdmzvVLDpgRSBONg0F3Mutp+db3ViP8o49gzVQcKd1ppW1EkOqjxF2bduyeIM
         CmF1D2Wru6QE1IoG0Kyt9KnM6y4R4TtwcxZhK40BHWiTUPejH7xckAsh85YkIFozOl5g
         fRlQ==
X-Forwarded-Encrypted: i=1; AL+hErEQq9DU8gbo+w3txYrBSiGDJ5zMrKbDn/yalEI6JPlnxlF/oU2lyWdcIwv3kRNhmsvmG+rzYVtsGI9I4OuuwdU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8oHbxmMxNFRoE53Zs5BlF+3Oas4KsQK5fjveNfaaBHGues9hRa
	3U1n8afGh+hAuc1mmDAQER50X0gBcbpn3khuRDQWlNo+G4XHmKO3KPaW
X-Gm-Gg: AZFdTZcHrqqjt00TIVILka9p9NRiSnJbRCmRtSEmWoEWyssT2qjbwuLmNuZGTSwn0Ik
	eiUSkUFBvubZESxdMV3rN1uRW6d4QAL9+grM3EeAz7AcJ7YLsb+++KE9InvVvpgde6LJs3rMYCB
	lcDZttmFplekIvlzhnw3ZiYOXhDxVNVMhkFu05ffDE6y81sIIHYBnYyFQnWKzwg3rxMKu8j5hrL
	hEO9R/jzZGIWyK46Q33hTP5hKNMRBABpqs/VlmEiUaMUOf25mZuDNDOKR6EuXGerMo0mnwbPR3o
	L3JuWuFf5G1Hixr1+MXxwGpzCZvs27BJvgTWwX6V3D1SM6OxiRrvnY0ANhdGiqxkucBIBVkVftp
	eeRcMujcKA61RVJmR/nAJ3VG67XxSDREeeY4xPYdjlM3ZbDr/n6d7YBwC+xi4gwCviqryPwk3a0
	BAhP6/FnyEXLl3biNUtiD0PV6rFRLgGpjavc6jwWaAo+L8icLQLPwfy5v+KAgSs3fs8u/2EEWUX
	5d8iRu1rynybbQZbOWjm03dR1OhitE7PWuIX27EmkFLHaMgXPX3SmW0MS17I3msPpLBa18QtQpw
	iA5MLrwG4C0DbzWoL+yvgM2nIacebJDo8UI/vgpI6jIb8Y6yXOzpaCZUGaGVV1FczhpI4vXux8v
	jHTZQAz/spYuIzM2hYjYVPvz1Fz67hb9YsxwD3lniTLdRJyRX9ICEq8UaARHUdmODyOjOIsAk0K
	xz/mEgNv0=
X-Received: by 2002:a05:6a20:431c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4234181518amr6165535637.43.1797272844141;
        Mon, 14 Dec 2026 10:27:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156930.101.11108558616599302603.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-3-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:34 -0800 SJ Park wrote:

> Handle core filters and damos_access_pattern together in the central
> region selection function, __damos_valid_target().

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
