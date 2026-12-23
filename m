Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797989223;
	b=aaR+AG2abgLyeWzG4rKhvOhlcR+L+zjK4y6mGmZv7xXjfTWQ6jsqupPu9owsboaUv5rP
	 Z2LeqsSNiAvhCISh5zVErXz9giesguq35KQJdaRXOK6Cg5Yz553N9cH0z7K7+HhQ874CA
	 1cQwekfCZzxRxzKfnNowiTx0SW8womI5rugWAoTQZ+oGlfxRyxQdU18S66rPNbSWUhOx0
	 dRD4pu2jncaVZI2xwl/dWcslNQSPcs6MO6p9NSolr+VeVszH8DKavoiczz14aZ1TBs6x1
	 HthLl+f7woavwyvKv8eVQus+Bx++39UyUh9vVOSxUYNNFZLqMNEv4dB/yyWnvlK+AqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
	b=E/AR0h8NO2kyEBijAlz/mzotY5p2IafTbUEe8MsfDHOVtxFn33qUIHEInG5nCVCjqlBF
	 j0h16uxCAVrHJwPNx1gJJxLFARmm0eMtOnJylutyWHfddPYJ/TdWZ9ZQFHFp4mKvDWBEp
	 N7VaskeWZoF05ir9E9pj2vq0ajECHGj4MtkO2JSQqk3fUE2WnzCGPLYB4j2krZe2PAAdm
	 0HZOlDxON1y3qlgkHcIserbcL4dRjj58+YW0nns2pho8+Pr5WluDp/aJooZcBCLmqCjyB
	 wUjwkgbtlbN53usFEwGLApLOa2SmplrTHlNii9cOF+ZC10Fxy2K8UFs3KwewfIyU+Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NfQdAYA6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC10606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 01:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NfQdAYA6
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so22215a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797989222; cv=none;
        d=google.com; s=arc-20260327;
        b=Le8M1Pa3vDro/eYhubz0ki+q+hQWiyG9cI6MNX7sU5Kpx4xbfVgwJne3ilynafaShU
         3hWGgSsTjczcPNmX6pKok898FrwSZa8mEPozVcC6oNFJXsRZoJLB3iJlAyuOWTvaQiRG
         ffj40COyGhM8tJD6ENeO7pzbiPu/TKuXwuNAyff7KgFTnM5AdV8Pcw+wsKsXrO9P5cYK
         LvBQNkWOauPzY/s/7YG+eiU08w6lq/KeQ5cQnCZEKC1ZdD2adOx9OTUSFs7BunvLwVyJ
         5BnZz3DsP9yJqiXh3bFNO2tmSoA6iA6V0mVImKu0dwlImOgBhpq5k0Ki2wEncgY4S5l/
         IUhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=ny81X3BzbaaNXXdvbW+ZtEQtysJSlo9SjfDcmPOCcWBu7E19ZzBSYYCMxLGq3MAFcy
         0a3A+mjbG6I3QLUPS+Z4kML0qG4ngT4NYCMc47sXngFaTgw4sYUX3/PSzh9Vb6q8lBuz
         Fh5KVv95uqpm034AUv0PZwd5UjCDKvFfvHqq35S5dPrwWIJWUwEU+qTCh/TkGyWEzxrG
         9uxmPXssy1nJjd3PyPf/5RRMOHxOrMD+8QETdbA178/JcOSL9Wj2Pxr8DxGl6GcWe1Pl
         vXtXFvRphR04iSvYdjPi9uhcimeDVdVy3WvGwONp3yXVgWyksRF4OA67wX2NXLPkB1Mg
         iktg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797989222; x=1798594022; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
        b=NfQdAYA6CVn6mAb25qGjZBrG3tfYfv7BSvekhm7viMp89K2mFCkHEycg9hzsEOEzVb
         yEtDzoLQHrXW3GLja7K3te2zTV71v54X9G6WG/11o/FnubnJz9P5OpV8Orbm6jXPBZ3d
         B84pD5mmbKBxWrQpqcki9lYT/WFsWYLyv7izW9t0eC2Spd6hKykR1k9LysYCqBdg+n+5
         3glwegqkT9VSuqh+Ve1Ggk80hT8O/5Sf6JS6aZFat7aVSEExIyuwUvmGHaDslX92tfQn
         2JRYycVPCA0+Lt9wyBZuWNxH1KlRJZFalc5bKp370KUgtVySfkXGe66kkgCm6h5tqeK8
         GlRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989222; x=1798594022;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
        b=Am7rL4TzSguNzeuTlTZil8sgeozE10wd0n5VXjgMFmMw2hYIu48K+0AAmx9PUZdO3+
         PGQdbowy7uD42Befk4MR5ZLklZ/QLVMPHkd5bgYkHZGdQPRDeCfW/wiqQQjcu99yc5nm
         g6qsA1LrHzCacfa9N9iw2I4xeGDD10VxWkQCyeKdl1Raf+NhyqPWJUysUtHlftVvC89u
         ALftUC+6KQbRiwr0Tx2TKhlzHKetBFKkHnyaxwii/RHXuR0Z88xvj8cfr3UUA7GLTokv
         uuRQPiJeatJ8pOTvgrArcs8Jjh/OQY2/vwqCqB2bBHMDJSP/ySvxkK4yKm0md9+HDwXA
         y8Vw==
X-Gm-Message-State: AB4q+uHSiiZJEz/fN9fW1GZ+usXCJdGajNmHf6q6lXJtn+zFsb6a7XiD
	+2C3eeaqwSEMKToTAjyTChTzN7KP+PMkGWJK3Y7C/1YKFKvDV7TDG3/xSz1dzZ2iurrUxkFbHsk
	fMw12WxaHvpT2ITQSSl5TCt9FCIBdv0fFPlVAtTA6a5+RqlUpcR5Cx1hwfB8=
X-Gm-Gg: AZFdTZd6R5BHTVA2aY7XIaIlIRa373EwQZzpTn8u+UF+wjRvbx9H3Bs/7C/FulpSZav
	2mXCXY4g8qJPJeIRJ0D1j5tLdvS2EVaMsWmETRxhVGZul1f1fPbmpBTKRvjNNb6GUrcW/jSZLQy
	+eOIr9mVCFQ4iWLdmJXqsaFyGPgGDSARsIVNsMmvBaub1Ma3YY04AV4nVEwd91JAvhh4PKu40/G
	+ZNyinLVVZ3jMUAdxyooYnj5luOQ1n3vHNMfLPEmlokxjmZJNgY6r/XnEHqeKZJYtTm1KHrUd83
	dyKX3ah6icK3QuTrm6H2Rd0izOx9lYwubwwdRvHnRHbdv9MXmbynVAxD78LaR4wekxLjT0Gv1b4
	Ykmvvx3Z5hG17T/28kzQMKKqSai3WG66EdU9bZ2k9onXvlLYIK214To2Zog==
X-Received: by 2002:aa7:cd43:0:b0:6d1:8eab:f4c5 with SMTP id
 4fb4d7f45d1cf-6d29262c449mr93079a12.12.1797989221500; Tue, 22 Dec 2026
 17:27:01 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-10-powenkao@google.com>
 <sashiko-outbox-284311@kernel.org>
In-Reply-To: <sashiko-outbox-284311@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:26:47 +0800
X-Gm-Features: Aa3M54qgTnIGAzcXosqPFAY5TupBs-eCjBbYQ5FShVEwBGXs_xYdOkgZaPUXMaE
Message-ID: <CA+=0d2bnkJdMZeg1rO==iHqFc2Y9uGQ_22LMooq1KByvLxA+EQ@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] scsi: ufs: core: Schedule EH and fail retries on
 resume error
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:50:59 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is this unlocked READ_ONCE(hba->ufshcd_state) a data race against the
> plain writes to hba->ufshcd_state?

Will read hba->ufshcd_state under hba->host->host_lock in v3.

> [Severity: Medium]
> Can ufshcd_force_error_recovery() race with an already-dispatched
> ufshcd_link_recovery() and leave W-LUN PM unrecovered?

Pre-existing issue; this patch does not worsen it. As noted in the cover
letter, a follow-up series retires the lockless inline
ufshcd_link_recovery() paths and centralizes recovery in
ufshcd_err_handler().
