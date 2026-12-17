Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510700;
	b=XYOBtK39mZhb0+cvVcoXU7ARZnXNkDwea9d6PLbMn/B9ERd1WuS9qDwgbZPAc7HRb3zl
	 Jmno5GD5/SCpmH+qmj0r8pshfB5Sbi8J1kJdXnb92x+r0tGZI07Be0fR2V+d6V8OfpJDC
	 LX/Zk87Str/nHVj0PfawJA5j96w8N5Kv+pgLfOwuEgCudV64YCgbcaahzPLPlxauHeGb5
	 AkfoDCSYqllExpIiY6WOfmTF+rzQFuJVF/oWIIJWBaO5vbeeQjMbGkGElZqV+SfZEEBNT
	 rcXcJYMAIBkS0Wxp/CgaT5FaJQWM6qBUiKYx+qRgTynSe9S92h/JD1NLyyXbD45JFZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
	b=nZkempK6sWIOpnhjSj/E1HQmF3rLF/yn9Q8gdwQJe+xrJAFnCafSDYyrbibAvuNPp8Tb
	 fj05Z7NYj7BA9Yy4jEySh0BvgJOxeq5BkPtUnEm+H8zxzoXFMq+BFHJz4oeXP+di10Z26
	 PcYyT3oNc9AgxtVcACT6kG8WsIvV8ZcScaIqn3LPzeVu7C9G7VRxpQ1tBK3b1grslJZ9L
	 sZheMUqxfCTcapbXsB/H9GuAbiHeSmrCYZ9yK4vNogTsZLRRoX/we7PwcOd2MdzNNeUKf
	 VsbCyGeLKZ7DlnZr7Ay/XpRscbbf5Zn7Est9PU/sDdegjMkEI8Jm+29biPiaDjd3WSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQDDKm2b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F064B606A33C
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 12:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F064B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQDDKm2b
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c35e4760b6so12562a12.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 04:31:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797510698; cv=none;
        d=google.com; s=arc-20260327;
        b=hXImKAZOwp/u81K1MW+Lfxm/z3XkNim5NeqjnE8FelvWSWvilcmkkc9psWorGB+CTg
         g9Ml3s8UeirTW0I241Y6vm6KEOiKKJpw4/Pi2weQ8nuA37zQzbvricPbzx1cef7h7HwS
         INg2RILHfqGxtd/xFbMO54CKlaCzK64jKnPWm19DugF4c7zevwKKw++0CRYjY7MOHlI5
         XzzhbKidbhbAvoPjVH+t6LOQqzhd6JDrztrO6MU282ZOCqshEVelkX/+HgtIxik348jk
         IE6WR7eFFxSio5ddBE+5hMve+5lQ8Oo8omUWPKMAOpmydVSVCRbfgy1OBCIhjYQvDhJb
         26Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=lyYmpWvrrG0z6uTy1NlkL5+dLNRQ9403lyJCoBQga6Mh2+pTZWb2x0lZ4NGTdkcCwV
         e4PisShXzX/nsXpA8Ff1D2QZQB55A6gkQzWe3olctKm0XdDKQccJ+pobGYURC9dKiGqg
         u+qno+JvMlU/JEQDT3+vEUaP3/MAui2dmJXUaH6tyzeilKrlhOng7uQctk/AeKsklnbT
         nMQmIKees7ehmOxqDnRqqP0DAZPlNaIxecWpalGEtH8da204g6t0fYinRIXOCnHp6FA7
         PisvpAPT/XAiQatAM+KRwdVfjkVq0kfCHBNcYMgS/aIsN4/mR++Gv1p45NrNv6IdgLVv
         esNw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797510698; x=1798115498; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
        b=FQDDKm2bMr3kEA6Ks5nHRdbc5AvvWkUomSCF7nP80SQeIDf9JA7utrAOzyC4gSB/R3
         e9XH9Wh8fpj22oOoCY0Ly2aPoNOlxBkkpEFvK5ZXSsqWdDOWGLdvKGgZf0uuG27FfRhT
         ckS33EdJ5mZcsjESqZG6APfAOZ2eyY6oVl9flReSYYR1jU860gfob2oo6dql6goSRcLn
         QwAbXXZRXSceQar5aUsV62ckPG99Ov9loQxhAHjjwTHypGGhQFJRpY3wo6GFeC1r7s+o
         JQjDOQdFF0xD2C/J7gHM4kReeLx8B2CasjkADteznae90tsdsAE4ymLAkc4+Gkh0qHtN
         51qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510698; x=1798115498;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
        b=w9CjxOHWoTas3h1FVilwrLJdHPkYOAmXQ6qRcPHCZUiVX4A9tjcP5zxUXte5wMGK1r
         AHbUy1A1ZtfX1W0eliLYmsPeWzqNdd/lldT/ap0kniZlnk643SDidfehG++IsiGUhFU1
         Ftq5JrB2QzHuNOgdhhEy2N0bOsE9o6SRQHYDj4artiTcYW7LuBa8EwlGJpQ9J5b/DZIM
         6NVNMs8/LqbG5z40UosZrrXjsFIHu1ZAxuScFLPdav9PyPym8Lf077hAdq0TbR/gH8L1
         NMuGCxGWrc8AoPZmkd3MfTyGxRxxeLb38cBk/T13ZpwdzdEp3JJV2BdW4TPEzG4lJa4w
         9Mlw==
X-Gm-Message-State: AB4q+uH/Pa2nfBYQDV1Itf8JSZdUfzj2pwKR7Okdw1u1ZnESNPRBkIXA
	Asd3bBieGgcBlnMpJO1RulBxImIbaMchiUirhoIKkKzSXgjn5gd0rm/LD81wEXzn7VEp0odBgB/
	L2coZ/nI2jhhDwFZDkkNaoz9wVQeKcZfSM+TT3bhyJ3s85LMB5JQGeS8b
X-Gm-Gg: AZFdTZczvD8fugLPkMjHL/T+LoLf5tGAFplUrQ2GkLL5Uu61knbAv/CwDRFPUob8oe3
	EkHGXeionG85GQZ6T3gnlhnZdfVPw9vD8RyRe+thibSNe9GkTqfbnNDP81AzUSfSxJazKBwtNrK
	upYdUljGSY5xYvFsQOX8LvnNl9rVspqmHQ5b8BCAQAxu8TdsWK5sckx8vnwEAY09R/8alnXmy3I
	q0x6pFi8LBklO0ak5JCAIl1IZbWh22U9tuqTeWFEUvGF0Apczb+CFanV8L5m+SjGA31Ow8Ha5r+
	vVC/zeYjUEPYJWijIZdLD1KATVsiB6b7xSbJ3IQtHazSY67Ijrp8dwacbNF632JH5sh7FCq34JA
	5l7rkMXgpioOGNjRRJxMsNDv6vEJYu7O4y6sijaOips8hMuyeh2t4apSfTw==
X-Received: by 2002:a05:6402:916:b0:6bd:37e2:d0fa with SMTP id
 4fb4d7f45d1cf-6cae557b9c7mr63954a12.31.1797510697845; Thu, 17 Dec 2026
 04:31:37 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com> <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
 <sashiko-outbox-274852@kernel.org>
In-Reply-To: <sashiko-outbox-274852@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Thu, 17 Dec 2026 20:31:25 +0800
X-Gm-Features: Aa3M54qEIIwjbICBockgF-EttyKCwbXtTk9HS19ZXqNxnRg1zpomsnqLXBz3XTs
Message-ID: <CA+=0d2ZDg9fh2SqpsWvc4aHcrHuDVpWw-2w3t2=WwZsfyWrM=g@mail.gmail.com>
Subject: Re: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error recovery
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 2026-12-17 at 17:04 +0800, sashiko-bot@kernel.org wrote:
> - [Medium] scsi: ufs: lockless pm_runtime_status_suspended() race in PM
>   recovery

On v7.3+, patch 5 disables W-LUN runtime PM during EH so this window is
closed. On v5.10..v7.2 it's a very small window and a failed concurrent
resume sets runtime_error on the W-LUN anyway. Still, moving the cleanup
behind pm_runtime_set_active() succeeding is easy to do if we spin a v2.
