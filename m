Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975697;
	b=AP+uD62zeFs2ON/nehicUKLFQDanm+ClPnBKlqjw4o/g2Y3biuu1zH8qTzmwNiQlUlBL
	 J71eD7iz297bHjQ8jd1xum91NOUTzNNtFtbjDpVR++L7KgX6ZD3Bl/BSFTxle4CZoWTAT
	 2GG4zBZIHLXxXoP8QgxWPd22J+BFlwqP2vnm50hriuHlvlKX0F3ni7MUNeX2vVYMU19LC
	 MRQd1U/aIml45wGbUj6dKk+y3JTFfzy2XmoZmgoNLlKgUpvz8lwEkQQxkKoXvSm99Ftzg
	 1fKsQxos47PJu7v/fQKCjeAQ6IEg2daydjalJiQYr2+f3ObLTvyQhRmD5p9RejTq+8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
	b=ojm25xPZJkd059wIkV1Um0tmdeo+U0X2rERzwraIG2YtxcKQCYTIWv173cS5cPCfB0BH
	 i15gZkXxAwedyrDYzSFnR9UIH1iZqzJwDj38BiNbp2ar+6/L7HJLpY4q1jf4l7biAZ2Fo
	 7c4MI9axvb8lYyS3lz+EiKG6BipSdrtARFekt3Pypf35+aPPZ+vWK2efBu3NnyXg9je9b
	 i4PnAqrbv/yoc+3vsLYFqfGVyYck/aREDBcB9ZC2mjxWhC/PbmVb2OLqEMS646b8Z9waH
	 UOskevxiUj3525iVbBqix40LEFo9/1Ov+T4r8tH1nZn4QvzfkRSwyyiIxMsUGeme+7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmJ+78f3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D06606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmJ+78f3
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8631e07b756so397389a34.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 23:54:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975696; cv=none;
        d=google.com; s=arc-20260327;
        b=MbLAV4s1N/OEV3dvAixwBpToF0G4M85JYjqlBSao0al1kaA9P59RFPsNlHAbUMYdGp
         lKj1KE5fqHNX6cuONgIa1Ydk1fUniYmhzJOxR245Odw44ASdREotESYWizJIseLcsODp
         sVZz7xikWUeOrx2mAUaCHZu5YrUuJb7OYuz9AbZyJXH4QAJS28kF38BP8OGBWDLD2T1N
         bN7Sl7xwetaTGv9eA6FMNQFqnQmg7k4P0x2rXwAE47TvlbHsgywXIZvR6ZJYxb9C3D6U
         ML1OrYLWEjIHFN5C3evH/VgweaP0aF6fjUDcymzoVNu+vig0w8IFtlWBBUO4F+6AlJy6
         0mXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=RoRn7ihfTPjGh6eZOVTCw4xtFY+JY2T2u4yjwrL6tWj+i49fMP65neTyAtQe/NErnH
         6xMfzLbH9x/zQ/OparjwCUT0+cgiL6un+6O1hnBzuDDV76A9LDOxgeE3UAdCf3EIZxin
         8acGMsUM0CBLVUVPCGLBreKBOKniVNuCMAZ5PuIsPgM8wJi/Q2mppmIc00sxFa2C6q4A
         cWoB2FfEAZs2xucbbIj4XUDasP0pX79Y9ftwkvbSs+0UeIKtT3zUj5RmibR++6xeHhkM
         w6AME4jHDTmZxcEBmyO8yEfulv904907+N71mlGUUL7MKBO+/ky0C0S/JMrbLYxBxoha
         z7CA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975696; x=1797580496; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
        b=nmJ+78f30hPf8LqnwXVi3IRYxZj/I372EeuruP/TdZp+Mbr8gVHWVBuSsYYJLs+eNC
         l5por9ZuA2VoMDRQ9eV/lrZjtyODAEQN79O4icdynDMDJoO2GY2YrTypPmJCnMWtDqhh
         foGyx9rAHG3l1FWg/xT7iNEtzFbWfAS9Py5An5yqRb4fd4u68/kqX4mw+EavYC1DuKZI
         763kitBLO5j0DvHZg+P35qj8ZpsCmbekMzJVQt9EabBiYWAhKjUEI5Sha+Y6gSwWc6Sd
         Id4wSslz+eQagkgpcGnz2vogz05im87wUa9eQhNxwUGCdJUNqiiDZ5IsouNLhXwFtr8a
         TWyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975696; x=1797580496;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
        b=gHJSHaeqwChDJGrzVrVJCXhU8q2tfWcy2G6CKf4YF1fI+g/ASiXHEAIruTlxSlJVML
         aQJNllq+pHBUVMR4aE8DKIx41UCtzEVQQLdz475fUf+mskPBF9tyNLnbBl9IRRQhybwE
         lhFw9zKDub+/I0jUd0Bk8nHcEUbYpTgYlss8wg3r/q7haXgcOK0FhxBLpCtYWCZ6VG4y
         ACkcA3b7Mq7PGsIxMIe7tf8/t5uZXSEqXco114NgJzB19Rb/hSSszy4H9HLXD3V87R2Y
         PpahJ6PbqxMC2LWFKI8QW5KphegfCNhs1D8AQjdkFOnSYxh+ItojFYT7cR0N7fPuyRYp
         GPBQ==
X-Gm-Message-State: APuU4Z/2YcM9KYPNghiZC0fqAgW3OjGOKVlFucDG7T9KXZPZFK/Lq0b2
	JzxB8OLkGjeIRRCRz/0jJYMA6nhVT8a/0t4978yr532N90TNt8X8cuN2oNfrAVZH1ZAwtxS/RCc
	PrwL3MQqWXit+8DRrA2FaarnDnZPa+qDzHGnouPIdww==
X-Gm-Gg: AZFdTZeWT2Uut7c2tVrh9SSX5O4W7IGVgS96eDFoLAbV5buUoKGLc/7XWZMneKKrkBe
	ysqfq0LNEj1Qfae2ZN9RRmvzpmKT6fwqWjURHWXHn83JEeSLoFGRf3elfsWP9bA3rGNk+Dz6wVk
	0Tb0hFFHrYlrwcdPyiYzIkiX+w6lTz9Wavmzq3lKRlE8XGXicuf6NZaD9V+1LjAWpkk7C0mTKPQ
	gs//HJtQq3HC3pStQJQ/YPAZ2cPxUR3aDg5UotjV8nz5WKcXO3G14bu7k2F+Lro73dOBDKYBj3N
	NWCJ3un+J1zY/6hz532SRTChNZ1dPlNX9LUlCXCsV5luop6QBs4CfY9cJj0OpbiWo3yxb9aNGDF
	88vXXBPrRdtFNLMH861R59RRjyHZ4P+/RsvRjFVg4DDyBj4S2sDRZUBP2753BCJqyOVs9JQ==
X-Received: by 2002:a05:6830:4c0b:b0:81a:adf1:ae71 with SMTP id
 46e09a7af769-8645be14e76mr2247900a34.4.1796975696387; Thu, 10 Dec 2026
 23:54:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211071834.3327922-1-dreamdiagnosis@gmail.com> <sashiko-outbox-262800@kernel.org>
In-Reply-To: <sashiko-outbox-262800@kernel.org>
From: Eishun Kondoh <dreamdiagnosis@gmail.com>
Date: Fri, 11 Dec 2026 16:54:45 +0900
X-Gm-Features: Aa3M54pm-Ypo5VW5bZQDkXJMC3AW4Y8ceBzrFgiF69IZp_7XUAKKKMxQDDB0sQU
Message-ID: <CAMyJkEKiYs+O=pA=FbAka4eO2RAGRNG2mRsXFFLrD21w_sirFA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2] bpf: Report RCU-tasks quiescent states in
 array and hash map alloc/free loops
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] bpf: missing cond_resched_tasks_rcu_qs() in
>   array_map_free_internal_structs()

Right, I missed this one. map_release_uref runs in process context
(the hashtab uref walks already call cond_resched()), so it can sleep
here too. I will add cond_resched_tasks_rcu_qs() in v3.

BR, Eishun
