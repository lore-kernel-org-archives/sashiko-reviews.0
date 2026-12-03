Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273323;
	b=f0mCpslxyp6nPjOKacQocRsWbOtQc8T+ZJFz/d9KlqSzxKEyKgUxz94N8VKM5Krexs5S
	 eHNPkmSjdIlSKzhU+XTZOtPtYUmppuNlsC4lJ0vbRDiIDS3BzFG/TEGQ7HzV5YMfOjcYc
	 XdOopSQIJchl/Ky2TUq0uJOEdDyRNTWVla7JYbb6RBua9+ZWheOL9KlQCistgXWWMIYle
	 /HTWHoy+HPqJsCF/iAw85JiGRKvz9is/eJ+4dxXMJbvx3SV0WPRzabdPqpK0CgYwC7MC9
	 vzsa+khXu/jCFeTo88iMxFKImZJ4Zai8jnKcGpVTqZs+Mepv/RBqTE5akH6e+YmPlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=FVCX05C+ncSCpqPQgvy/Y5NaaMaixQH3nQPmCx61hZM=;
	b=xHn08U/ZQ2AfHK64zK0aSZ5N83Oi+hbKs3JpkV+jGto7O8mkVNSFjqyF06W8Q3yMeU4B
	 2kyfluux4Z7Frx858h8Y3qokcd2kVyFJthWVS1w1Xi/J3AkWGX9KrLyySDmPJQTwUmOim
	 JDunIUl6xfjdrA6dRMZOaG5YcekCqu9/F32JVYKwBrA5Vwf1Neom41uK645MOttF5UpOM
	 7uzFpSqqF46JVG7wnivKphp4qOigI8aHj+nE8q1N8NM24LGruPghtBGdoxesUWW74QNpJ
	 uNSTSyGVHLXLmu0XI1xJKFR9vkRvMAGvuj5H59BYOxIY8zO6HTEZlASKS1R3+f42bbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEri26Vs;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC00606A330
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 04:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC00606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEri26Vs
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04f61282dso67124725ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 20:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796273322; x=1796878122; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVCX05C+ncSCpqPQgvy/Y5NaaMaixQH3nQPmCx61hZM=;
        b=oEri26Vs07cn9TF4r3NLsKFiIj81vdTfjf7dwIbUM/t/jq76YSOTPPappwGExB16L0
         p/G7gb1/BDr7s2L8kP4hqLiZOdb9BT/l2koMnfAzYzqgBw8fNHdPmtzD5fAHzqWIObLL
         rLrr2tYvmTmYfiYuMXfmReAxs8cg53Vqm5cJbQVSL4+XVQITdOoqUxWTTnqQspSQVSfu
         Rk7wolGv19U267DianfppGuzxjs3J8C4ToA6CjOA/hvEU9qmCgi05irrTuugWBanON1D
         CTTFfRVVGmYw26o9PXaVDPQScsQJthnZZeJ/eZYyMU6Oo9JxCvhal8zknIB4xGBWbFyd
         ax2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273322; x=1796878122;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVCX05C+ncSCpqPQgvy/Y5NaaMaixQH3nQPmCx61hZM=;
        b=R5S44safEgbVBfQvK/X3kjRqqJgRsgin9Wx2u3nB4FkvDe2Uq9wZlUwgjiBSR0b261
         82NKXMa1+loefDq2k4R9QIrryOc18zDnGDaWAQNfyywEJrv/w/bnX+K1T54iN7daVHP/
         h7oQksDSF4fHcqpUyADEYXa/quU1AukepslYcY5nlyBynPpzODnaqjdY7Am7Q7VxuxMn
         CQ1j1rHnjsu5ns1qd2yxCmD56zqz6mTKI+WkBPHMvZEanIlZhPCvTgQaS2RBVO2EQrJY
         F9VVEFrcJO0jIvnO14QiPMhkjMF6FBc8cMrnSAd4MR+iEgf1Y5M6S3xKFcEmSIl5k7HD
         7yiQ==
X-Forwarded-Encrypted: i=1; AL+hErHO+4F4FFwKw8UWCSh6dhSpa2X65YRvO7yEZZz7n37P2ogGs6h5E3KQ1FXh6ddUoDJ+4jfCNj5n6mOqnjN8gX4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9NgCJt/eldmUKE7WJzNnvz1n1+VUK7yk9enO0OfjxKoGINvgwl
	isO2A620QGv07BxmLnHyeYpJPsuNn980nzstiVBj+0WTOHrrvgfskL5rmGKTIg==
X-Gm-Gg: AZFdTZfl2p/WRG32G31ZiSaSM9xnzDtd6rpWLPV+Qz+Tsm4x9s65g0v6RIRz+I2p3yO
	AD32kI8Z8IMlbiMWlmF6m+INUEi2+qXhysUe5FFs7dsB9x6oGebfKDJacXG6+c5Dj4aA2Pyvwqj
	yGC4SGcwSyv7Pu/Y7vczVqpcKwl1MjQEO/6bRJYmBAv5hH8Y8Ywwr35NsyOPGTEmh7F7i9m4SeF
	X7DMvqIIP22tFEyXZKD9/Z+Fx8du5hL0Kb//FaVOgZe2/0Dfte+y4jef8oHiXLv6yZ93SlF8Rmd
	EQJprLBGs5DjSMSuLobGRaBBivqEuSFCNAqMviQ1vxTpW5koz7SKT3EsTynFDCtCf4G9Ag/vfSe
	XVJMIlNGhoXSn3e/hhi2hNVy3uXbloph3BXqxGUXiCD2GxNKSB6oYgos2S+WYexpe2evtkUKZmD
	rXQNMUdzjgF4grEJMJCbWeJhwrWcA+g90Ue8d602gW1Ct7n0z8ljZF3mKxaDlAgDmE+1RMYo7Uo
	CJSXPIAthvbsZFJnVsqEjYj+xs9elOzmcqXE1Dfw3Nmgkr+h0i0GQ4KG++N+4lS6yZNxsPmiFo3
	tDtnL2ZU4+wNQlgMMn01qd9mkAqskE/SVFGNu12OuITdHPLGFvpBA3z37Ok6kgXK1vK0jSEBux8
	oMZKyGy3yB5ImKhU+riY8PM5VBzOyNkxiS+250IpMs2/ABZhWu3OAj0Y=
X-Received: by 2002:a17:902:ec82:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f03f17ce3emr458297915ad.9.1796273321854;
        Wed, 02 Dec 2026 20:48:41 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm213471875ad.58.2026.12.02.20.48.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:48:41 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:48:41 +0000
Message-Id: <DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com>
Subject: Re: [PATCH bpf v3 1/9] bpf, sockmap: Fix copied_seq updates with
 strparser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>,
 <sashiko-reviews@lists.linux.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202143337.400831-1-jiayuan.chen@linux.dev>
 <20261202143337.400831-2-jiayuan.chen@linux.dev>
 <sashiko-outbox-246031@kernel.org>
 <a93e6c37-fa15-47fe-925e-995361884755@linux.dev>
In-Reply-To: <a93e6c37-fa15-47fe-925e-995361884755@linux.dev>

On Wed Dec 2, 2026 at 3:40 PM UTC, Jiayuan Chen wrote:
>
> Alternatively, I'm planning retire strparser with sockmap in bpf-next.

I don't think we're converging.
My bots finding plenty of bugs in this series too.

Pls send a patch to disable sockmap and strparser for bpf tree.
Let it rip.

