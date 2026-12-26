Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798291254;
	b=hP6a2Mzq2e0F2ySqXVpWCMO0QLNFtHhKstp53gFpG8I9v57bHbG4ojnAf5nFfTGihER0
	 enWsHEFOAOLJ64bT1il35eW+b0jNENnjqjvCf+iUwzlA/+VYOSn4zaz9A6L8HK+poU04B
	 0bUfHnaGJduB9XF3H2nmnu2eBjUg0nKP5CZIMNhpsUpNwcG32YVNwkFKyH5xDyNmUjm/1
	 X7jfSRypLqlt7vHZWnzwm2xmIX5tWLzZ8/0S3Mn/mUbirNKteT1Cz5TYjK2Oyc30YMGMK
	 lakkifLPnYqfpv3JNfg04x1ExD4O++Di7iX9XMqEgKDsbgS+XCDoyFa89Iqhuyn6yxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
	b=C8h4a8nTvaqEJADjIUqFgCVD75GLh+wVdlvQ9TCu9ePJCzSjDiOfUSj4dgKbJr06Pa6u
	 /K0vk4qbkffRCFTGOrvoU0NNMx185oG6AAUSZUK+JnKAS+9bW/glM0HXXFkPWjuM1H7oi
	 N9CnTOBlRarMGuymJdbnqQxePrrg3kJeXqc3pjJuRNTFXNAdjwq1nw0cMHJjW4Y0Qd166
	 nXaR/uLTFIg19/hLZjphuRWfq91gLdb6dGeS82rOk4tVp5vEeDuR7v69hesoSOt3wkVx1
	 wfwC8bH8QSlD5S0J9NlY+clDLOsG9lRk5p1+IwubxJgUiUx4MB4geh3zaXu/Q9DoeSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTfHGcqL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3443606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3443606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTfHGcqL
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c45f65f6afso2141951fa.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 05:20:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798291252; cv=none;
        d=google.com; s=arc-20260327;
        b=pCtAHjH6v/9oz2htHIA6iyqeSpBgw23SBtCXIyCyZI43t/wTCjGE0tKaHdjvDq7YQz
         AM0uciG56vfDU2W5ysL4JP3AedBZyo4JOrc9D8IqoAnBE4HLTATOm25GrgfyWdBTt/Vl
         KdnW2oZjACreWwA6f7l1aKyrIJF3NSFe2PrFLHK3CK3htojdHaMOgtuUXKjheI9ypeXl
         EVQK1z9spIJCWDttBy0bHNZZt3etr6pZosUD8mQ4QM+ZEhLwZJkap8MkN/Hz26p/dHVF
         QaXSvNcIiJT7nuYC0h7wFwMvi7nOpr1M1JGQ0jXuHSNKgJv+xbY0wLaiSZnDoTBmoD9M
         +oXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
        fh=fItrUtV5UsY1KSNx1ZNnzv3miYMbODbRRQWQ18AP5Zc=;
        b=KPctJQxMoNxn5DIwDbOY5amXTfrOLgLvjK1HxaYJ6P5/pXfvwMZXytoAOCemKW4RqQ
         LiPHhgZdIK4H3bu7cV8bXJaMOieS2ncqv8CDjKv6DQX/TdvfPk4giqA7M8poPN36gxXy
         Nloa3kURdOsxjaTESpIGZrCeuf1+ggv2lb5fnzHQvNrEslLDFon6NHIK9G/7+kTV4Iye
         t44zMLyhXRA+sZyHOMZk46XtsLs2XM7TQRIIXv1LgWh4qeDcrZaDwrQyNFOncDK3qtM3
         4zW5TAkjyPUzRAQEelvAZDK+I4vCoHPgX92HiNo0Dio9+pJWF6fnY8RPiUseeIFVDYn9
         OLnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291252; x=1798896052; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
        b=MTfHGcqLn7LQ4fPW1allukkIcBLbFfNmAs6V3OW6PZjDkbluHfvA29wWGIUKBa0TWP
         wfl32vmzVlbOr0GOvT63PijgS8kPfN72HqRtbm4oH4Hn5x4E8rwR0TyDagAxM4/vdXsm
         8Jic9lkXcfgYZCeut1/ryVaVkyvIWQBdJb9qrs4rq5T2nRIm5EttL/BaSAPK522fZT+r
         cYuolR1WbOQ2+epMQHPADq+B/cSlvD3tkpjr//CQPYTLQ3BXWNuiVD4PDrib/aztrdux
         XWc45rUkHHHgFdVQQ3b0ykeM7bOCgOs+mjBfxmVx2i+bftrBpYYASxE3ek1MOkEZGj8C
         5GCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291252; x=1798896052;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
        b=N9S5FgwW3vX7cvJASMy+D86i4EbG2TmvmWB4hYGTu5y4o4f7G07cMAa8UvJC5FmkkP
         UF7Yp2s8w8MllmB+kI2m7z96gEApk/0QaiR06gSIczJBfcC1ELIjUZ3aMBUUARF2Dade
         8yxhuJKZzdJjshORJW6kZ1DUMqJkSbnllDHnjTwpHEbUtJHEZ5Wlo+p3xZZbc6VVigiw
         PMM33RNMF0c1em32YhYj/ck/RRfOXzGOplg0MSMx1sozZdu/ZSCe9Q4x5Z+OogtOm50/
         uIKovMKCB8yxv02UfUG0WTRj3TAmTOw81NXCdjGWIWrrUJUA2Wlb/VAKdPoSr3s/6W9f
         D2rg==
X-Gm-Message-State: AB4q+uEGwQHlkSWAHEqX6VUBeNfznSN1e91AL/eD7n3MMaBli/whU8ma
	4UOo35L61BJXcxMDNiP4zsK+qB6xVC887bzYKu81rTIIQlIHtpaVyHOWQPCW6EVKEMsRkeEY7rc
	eAcuSlkjWgUVWYq5CeCfxywD3Wxl7i5L59DEsZLo=
X-Gm-Gg: AZFdTZewjnUvE1fzhFa7tkC46o1yhZHV7i4MV7QlaS0aNt8wvKiDDhBESf6Jh19ia1m
	BUMZ5lzYMln1pI+5EdFKuqUpqI0fOKqHOrPjFHP1OtzHZpfr+rGReSHckwKSGcEQ8Ha704GOJ8y
	Bur9MFzXjRhbV72I0VB3s5gE2B9bHX+6NM9/EI80TtNEGa+obifOhz/j+JWLFLDwE+y3cT7qPVy
	56jVESp1KyiZNuXzLap97i3DtcEMiYZyCopREmGD5jZKgSgHxrb4xWQUhWaIzrWKFjZSBiDhS9t
	NzGLwITYCI8Gkc1OML3vWuGOp2SmxTlj/gz2SFK1U/Q4/9F+a5bVP1o38RQcX6PmBKgxofx9FZm
	2eOh6kz/NnVjnA9lJoXrzsYWeKWV2sDkGEp+e8zSNnZbj2bWT0ZLtrI19YAldJ1UZ/TnyIMmakq
	eHl0IKBdgE9adhaDCT
X-Received: by 2002:a05:6512:128a:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c5a3d08687mr3306271e87.3.1798291251428; Sat, 26 Dec 2026
 05:20:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226123911.17553-1-ankur.agwl.linux@gmail.com> <sashiko-outbox-288944@kernel.org>
In-Reply-To: <sashiko-outbox-288944@kernel.org>
From: Ankur <ankur.agwl.linux@gmail.com>
Date: Sat, 26 Dec 2026 18:50:40 +0530
X-Gm-Features: Aa3M54q_Ds2rxzV4nWFH5EAv7AtdGxXJOjfQ_1aAwB1M52-q-OTU0tbSHrT9Y_0
Message-ID: <CAGdVvy1cDBbM9dLJRWyn2pR2j-Xm8mGQYyhLY8Y-KitMVbUCgw@mail.gmail.com>
Subject: Re: [PATCH] KVM: selftests: Print effective kvm_max_vcpu_id after fallback
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for catching that! I didn't realize KVM_CAP_MAX_VCPU_ID returns
0 on RISC-V, where logging 0 is intentional. Please drop this patch.
