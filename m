Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458852;
	b=hwjhp1GPCiTEK7SqMa+MysXn0v7cwuqknM2EgLBuSM/enQ24iRPuordosAWgs68Pd8yV
	 1plJxE/kz1Yzc1teHsRgJk2+MNfq64+5fxuxY+qJcNSqVqREoadplcAi3yWEc7BLt3Lbl
	 Rq2VLwpIlpM46gQ+AkZfkT4uBodLTMQ+veHBFxLe9u+TjqVF41yqcxAZYK8rlTAtshtIV
	 HkE/X0mcZVxLSzv0HpcLLrt4YN8YaN0Tfd6vsmc1qJygjAFX0jwHzKCKYpYTfsdNVAQ+6
	 oMHw8WkCmrgxPPXQ7JqeiegUqCKFq9kgQ2d6kILTc5wcRRbpmJr5s/vJn8QPi5eGCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
	b=u8Ii3dOuwM70lSbT5Rnnkc+ZqxkCjs9TYpTpeGQJT2HZLn6HUMHtr+6T51I592kdE12H
	 cRNdh9tfKfUZ3TEQh13GCC+zlIUSHBswiuBuvD9ENVYRuKsAeUJT8OghQtPs2hgTpvgcm
	 c1eo3UlxHs44nh9LF4tbHb4eIfLqiJ7M4eTO1YuBKZIjbXMoGqx0igrNBKM/fv57uZcBQ
	 48s5iPm0A7tdblxlFTy6czejJB9asgKrSa/8nAZB60XpR8GYZG/Hi30u26PZ5vTwS+nh8
	 olcJR5ZiWnVxQ98V9W28BmiwJlqpEkrhhHDnefCqfKqz9osJeaiICaxMZ0d0F2KEXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIq78P02;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DE7606A330
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DE7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIq78P02
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso2712781eec.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458851; x=1797063651; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=BIq78P02lPWgTLXQAre9VbfCKbR1WEvfYdRp3sDOU+dyvGG2wAisLmljIuFiDuLx5u
         t152Gy+1lgNFg7wU2zHH1fyPW8e0Ao9hrQSu8JNOVR0Yeac7+wMp5e9M54+v8TPr8hus
         75xlvAr2aBixWnw+ilcYunvnN0BUhDBko4tKjAEwNcNyBVAEYD6yUDpgwhgSU+14BGCW
         NgxEn4u49IBvacYLInh9XsqWkElGwNRJUK31p/9/6tnLm6mp7mGf2U/bCJkPBUwj73Ef
         P/0HJ//42cLA6vM0eJHIUHYWGBJrrYQlRta0xPjUS4EvgQGRmo2PUtHNehPRmK3+0Ba7
         aNcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458851; x=1797063651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=L9D6Y0MF4h1HNY3S9YUaP6z137/zS2xeEDuylfSy9SI1azCKWiEZEngKnTCDdb3g8E
         Q1d7bKp04mGFVOdjDsbQFCydkGSCyxLWWZMkVJxl3YMAixTuA94yuamwmIh/oA/6ZvOz
         WA3ik6vedAU3a6QcPkZS+sJxpqDqmbAxaYlEXQ3XcG3fkGxONarEEN7NKPg3B1i7CtDE
         tmLL0lWj5H0prud3ZdirUhO8yncSxU+MgS/pRdtE+2V1ZeJ5PL6csheStgfnKY1P52I7
         El5AxGTZY/MR/gOJCIb+upArpSX6m3ekC9g83qFsb6CMlzeisAT0074i/Y+8CCZr4DqR
         gFeA==
X-Gm-Message-State: AB4q+uFFwQes+7w6GJHPoiQJfgznFVtHweo6IjWlGTCShyxWvjG9QM6R
	uKcLvIRP5mpNXFlh+Mzw990wc5Uyp7B+GjGkFekBY38R1eQLgfOOu908266gHoPt
X-Gm-Gg: AZFdTZf8s1E5BPazC5WwOso8jgiCvzHA9Hg29kj1CvMrD0nhmnjKH1kq3hJFx9EfoJ2
	w6ajZ16gzHubV29yvEzzKqzoOXfsXdL4Gyz6esdO+C5D3F86I8sY7ihr6q7wDcbvu0YOtoZ6Pkr
	tjW1rDJ7Js7PU5YVu45x+IHkR/LLsTSnhtqAO4YYzkfWNC6iPIkdsS2hyH/1JtErPsK4J+2zJe3
	jyvNN8+vw226qKDa0nKvHFbr7nuk8sLUHjxC42i2CBHej8zJ5GCbk4USJsP/zLkegY4L4Af4UmU
	RuchFjysXSziWNJTB/mnM3JjiPoFyYdLcHASzYKaTveB60XkiqCaponL6FhNVseCp4iZSzkjdrM
	A0TmXKN/cYw1y2Cz39/Mmh9qcZpKz1268Msp8g9fVHtgUq1S+B2QfKBMN+tCCB08EnsNpF7WFAa
	2pLujmnaXFtrgJLsghsOG4BCdbNZEMUva4xyk+c+q4O0aLotdy/CZJsWrEeMJn0nqcZ/OcO1hWX
	KJ1/b0zDztkVRJM4iGqNHLrhiyXLlWW5TUjG8LmVbu1UN1LA5JFHh7kpG3LoQyyTmPdwdVddqfb
	BJypMrRu+yQhYfIH6FtwQTTSAvJJ1pldAAoMcIdEu7v26wiCZx8U1UEn2AErSQg7vGE=
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr4240010eec.13.1796458850918;
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm16340708eec.26.2026.12.05.00.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 1/4] tty: hvsi: fix stack overread in hvsi_version_respond()
Date: Sat,  5 Dec 2026 00:20:46 -0800
Message-Id: <20261205082046.2596854-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251156@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-2-praneethb2002@gmail.com> <sashiko-outbox-251156@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 06:53:13 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this be fixed in hvc_put_chars() instead of working around it in
> hvsi_version_respond() alone?

Yes. hvsi_query(), hvsi_set_mctrl(), hvsi_close_protocol(), the
hvsi_lib packets and hvc_poll_put_char() all pass less than 16 bytes.
Please drop this patch. I will send a powerpc patch instead, which copies
count bytes into a zeroed local buffer in hvc_put_chars():
"powerpc/pseries/hvconsole: Do not read past count in hvc_put_chars()".
