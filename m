Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088142;
	b=w0NOj7ccAzQ0TXVQ2016uPyCwpbtMsq2c9Rh72WxqiJ7neeJCJqrcwORe3nJwKDz/nFo
	 CiAg9cefpOLnxstBzDIRjnYplzAcvcNHYdtfv1FjL3nwr8XvYZuVP2tsb05amu3hfI0Ik
	 344Anjs940+P1p3d2oquMz9y8k+AUNVgH24+JG3Pxb9HKrHjybFzAiI2jvq+mDyww7ZdW
	 3UbYr19zLRoUNivm9cKhf0IgHHhgZxXs5wu91mPkP+AYxmoWMyUlyMDiV0lrX6SNgRhWI
	 Obcue1+FPSwfrbfQOQmb6OXoulsZGEXtF4cVg6NjFdVn05YVrtzNKKdltiMWYbBDVwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
	b=zDRwrBwrYt93TFc+tQRHW5p/yBbcfeMn2CEsLqiqAuPCG7DSxGKWnhAsV3XEHyHvV5h/
	 K0B/zjub8yGX7y/AuUxOZVomyKKT2chAa1xMnxPFEPzVOlXOV4JzXFWD+nrqVGGDRq+/j
	 /N09b1xbXbeaqyleLAX+nd9qqGxkhDVS++CDD4fhN1nMotvG0Tm42OE52+R46wzxY7fp0
	 vAY9A2Rxl+XdlEkLmDbMxZWYj1cOQ4aQerMshTt1r9PullqZ7foxJNT8+Lt4YZHYs2NWF
	 pQONnCdIiUoYzaQHMCWwEjBBXfchjuJbc6j1yPRCOffjwRfBbWZJQ19pnQHs6pRKPeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYUv0dNy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F240C606A31D
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 15:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F240C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYUv0dNy
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b502b9b702so19701797b3.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 07:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088141; cv=none;
        d=google.com; s=arc-20260327;
        b=REkJI6DJXCTFlhBMudMj7mPgDG8OUDQIf+OksfKTRYWm0ijueQG3Gd/WmV0g17iUJO
         1UMVhPHKp+IK5phFf4DlXLdJ1DelEhc+yfj0m4hSuocd+Ye369JmOXsDDLxl1wo9TSpw
         FsSD9QM9VJ1NNfHZBxx/8bP20Y3s8fdofwO0hAaojeeSL+LBPcA1XNOvSWVnLNm2Mfrh
         gJBfBP20Fe3LeHJcYkRWpNWcwVsoBwLyfc9Z3WnzcaNwFqSD+GKOJzCkV5oWDTvkXXWD
         vvFZu/PuD/MWc4KdqH9GxnGXYIGG59GRPBht7yDQhdfiFtbkp9l9xKSON4jOlmi4aCDb
         wO8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        fh=5CWabaKvQCg1zF4Sn8cfXRvOfdblScB100BGWoroaGY=;
        b=i8NqvW9eq/jslk3c5mKsW+ZD0e7jYz1IUZAN25TRA1OjerRWk6gyB6Z1ISnePRwK8j
         SVRS1UCjGKE6vIjlOZt+n1HYqsQs7W9EHxrb0prUTSultnObqVx4gmwm5vyBdaDkTm7G
         rDEM67DG19fjX/qI9va1sSjg7y/LwrKjssZYEJHAYo4R16JjTaEdQKXxthKDdVnaMZ/1
         NzA1TNCcuD351DBDNI2+1e8R5MSJMtrcAK5L6X0oh3Si9xBw6K92sDJPxdQNx+nfEmoT
         hI0FmWTKoJVK3y7HQlBirq5ZB+uOKcBPiT261wU7LjrK9KhOB70QpeytLUlXcTOsdCnK
         3c2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088141; x=1797692941; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        b=VYUv0dNyRCMhONAcReefYyGxqkA7LLWboKva6T5ifV4QseeSceyKqKkJ1um5UB3Cz9
         cP3ev9q6RFWHJX70gFamMuIJ5aBKIkNcz09fJDoiHXGN8HW0G9f+YiSVvPZGzEkzXPtY
         0k8ctBdE/GbtDItwnRG8PIgDYCs2IJ0E/XF3S194GqjIdykyChWLna1hM4eKVNqRntw3
         BtHMaRxpqEGjMnsbN9eWZzebjD+tdPyqhsbkbYyP7wi9KY22iSpfHIEe4S6DMM1kvo2D
         8cchiBb+dHy1OBCn8Ikk391+PUx/rAKwpyb9gp2RquzRjuG4uHRy1yZbRTg2tszk3EWG
         oYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088141; x=1797692941;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        b=ruXkMoYSxvaumNi3Wge2EBr7JNRW/YKtjKKfyw4KVsG27Mze823A/JhKMRDmQYFudP
         iYBu1HTOz5JrVDG8iZL2t1VMoHKD8KPAZCMBu8BF6J173KTUMQ3eg8Cn4vAtHJugFm/9
         7sxB61zIVbnFyFM1LXlUS/gwNUzRq5DnEYiFOHArDgoeasKsKaoY499t1u6eNgx5xop+
         78JQEuspxyiSdfMTHjyMig5MhmQieC4yg8FCRpw0aVYN0pSwtqUkaueib10PoPs+VzZ7
         VM4ExAseQOtNGUaAWQBQ2B5SdKfORFlqnJVo6oBFVlJgYm0oWt5d2xRHqiTDtoSh4o/v
         ISeQ==
X-Gm-Message-State: AB4q+uEfM/bfNJje4nReyiLfPKthjxBf6Qke5gvMu3tj+UW0Szky40Wc
	DnteSYuTBAYRVKUzM9mXQkjI0WQkwFVKVN0cCnAqMBeRJNVXTZZqt8vP4qTlJfRBkKBSXX+/WCH
	lKqMYzbC17g/R3ME2rMRCOG8G6z0TdddkLnhB1+Q=
X-Gm-Gg: AZFdTZdeMyAZwPHOF4GswKvJ2AKpVfCU7qO3zEXlJLGx2xE9Xzqjp2/Koa1VaqB3o/i
	LqNMYh4mWaon4WsmMG3af3Ztjx5DJc0xdJ6+BTIWklNuU5kkyIHTnLYkHKxMY1R/FxfLiz11bSN
	CKi4arRboP0ZZjlB64Afvqq7pk/oyRHfm/X7fHlBiiI495s5bOdXP9qyvC5lnPd80onfZ4i6ZSm
	5YVw1hwulTZ8nS5ZYU7t9GMfMJM+KQ2gBmQAeuCG++FwjtueUAiCkgNLnTJHcL3Vy90hfsnpvqW
	t17q+ZiUFlCvXeSuFwIuIoxOlZKvrY7cU6jbryTFdVfuc9aykA486tHUZb+VQcFqTjIexOAsFXH
	OyfllP+4tyvpletvd/iKuBGaaiLTMmFwwl37Z0usuNojWbrbtnLWFUcg68naXdMwR2Vu1
X-Received: by 2002:a05:690c:660f:b0:8b4:da4e:ef2f with SMTP id
 00721157ae682-8b7726fb81fmr5659617b3.30.1797088140957; Sat, 12 Dec 2026
 07:09:00 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <sashiko-outbox-259192@kernel.org>
In-Reply-To: <sashiko-outbox-259192@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:08:49 +0100
X-Gm-Features: Aa3M54oOx2DtyXAuHj0qYkPqAJxfsoTCApzuCedVd4y-riXynZ61PKWqdKrN6Rk
Message-ID: <CALcvxfFirsqW7AGMLiTR7t5ebtZyVER=oUXSL83fUMMUNx=4Gw@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 5:51 PM <sashiko-bot@kernel.org> wrote:
> Should maxim,power-up-delays-ms and maxim,power-down-delays-ms use a
> four-element items list with per-entry descriptions instead of listing the
> rail order in the top-level description?

Will implement in v3.

Warm regards,

Michiel
