Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960132;
	b=vrW7IHtWfOcgU9vyCEe89xsehI7p3qem1az3sY8zbvB9uanpsRxrvtLM0d8u+03nT6y6
	 EMXFwjvz+nwxyRavq3fUl9TSeuuDLPs1C3zSVU9Xxn6fO+bpqWrFWcrKZCYtANOrd/yRe
	 Ywl7nAT8/eZDpc9GBZ4zc87wDZInmZ0Rz00fRlv0vtPhut9CmqvPVYk3w5L+tc/37ALZN
	 D1zA4rTLJU3HFeBhwP9MsRe8riV8aECSM+chZnUPwjnN6nV+pjDPHcL8ENwol6y3AR+8P
	 BvpHeoK7tgDxsyv7TT6g7eIGiBrJx+T8SEHXlqQA2Dc/6LP/lZLm6gORyTZ1D1L2CsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=dhBCAw1BJesZ4vneOOfr1BtJPvIabSOA/RBCENXFyNA=;
	b=RlJ0xRuEQ9uNb0HRdQdc8OHMEtVPIri9Ivqas14VBuD4bADM+/SxOkYKieIXlJFgldWR
	 dZBD//OTimmEFdZC23RK6irNjo8+6J3A32RrdWzYxU81e9ezlF6Zv2Ar22Y3uslcoJ7nY
	 Wxm2nZ/cY3nM3kETskNp4OMiSHw4Rt08GfXKOl1lDJOhzD/pGPw6wM99TPzi5booB52CA
	 /KPoe4OOJIw3I1rN0b7iHI8Y3gSZGJBAjZBo25CdUzq3BXUfIMqJbeVz1UVwCDvQ2cHnk
	 75GMFTQR1OitKQRpSa3HENiZnrAe0FIT73/aXJks2BnlDdRBTMleNtkFfbTUEDR2Tzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cf8p4j98;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317B0606A68A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317B0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cf8p4j98
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so9955685e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 09:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960131; x=1798564931; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dhBCAw1BJesZ4vneOOfr1BtJPvIabSOA/RBCENXFyNA=;
        b=Cf8p4j98N39fHuRctpNJMQQWUk6+qon7iK+K1b5GOEkYPxODzl7MC64L3FsTZtt4Qs
         dMzB0fkaCNVgdjrHJ+oT+ojM5PbMHuXDg85huZCVsVY2+4Xk1sVmKnvjw1GbXCwfiJV6
         yJi/WTLk6GYYPNyjbiu5SRxhp0CT3FCKHYzbveCd4wY1Lwha7CxcbINA/vcQTo0ZzbbN
         WDe5F2d5kyjnTgpnKT8Tg9za8zLMEyDRH6zUyNCmjGLZMRys3I4Aan+iHzh7b3mvs99P
         KkhbwyfWrfeP75LBndPuhayHHkWx8RgEn3Jbb1I1yOkK/vsirZa9Nv1mApn8AMW5a0rN
         QlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960131; x=1798564931;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dhBCAw1BJesZ4vneOOfr1BtJPvIabSOA/RBCENXFyNA=;
        b=0StzrjYBM6hx+4DGW7XN7CpipfUwEfG86Rddr39xlQudTiLZGIGBIUTXP6BiVhRvVd
         ULQk+VmMOTnbba4gyKPS+ZN59DVFF/fPPV2r4kxAnXW7ZAX7WJ20N0XWYKRLq7jQ58ax
         m4aFw42hLN9Ui2npfOk3+3TeWxN/PVGE/NMoI4oXuGHV6oVTfuLSQz2RXplQ/78cRiNJ
         Fsmm/RJMOQx6l2IB7dY5Zq5twlzbSdBgruFUC2GWtzwoiS/2sdbKo4iElyUMdccGOUyu
         VUzePidBpyx3B/LpnTne+UM1C92aTqa9CXmNo7HpSMiFlsHmqNymNb72qLMTaLDXErNX
         8IRQ==
X-Gm-Message-State: AB4q+uFMeZ9AzQLbNaUyJdT+6C52ZQGoIaYdKXRD4kPjvnENC2imEWBg
	3DMe1zAgAoebF8M9qMCi6cbootCZRG8tOqqYwVU6jOz6wFDrijy+jd4tTfuZHxKu
X-Gm-Gg: AZFdTZeQ8JP1iX53Pc164G5SMubQ4tnqz57mWgw5ZhiVzHRLhIMSQZVPT8KlSI9s9oe
	Yn1/RrFLQ638DjwAf4jFUInqlouF3P0F6dY/ANH0lgWLtITF/MgAvEWDS2PY0M3cBUnjvVPqI8/
	f8Pn8qf/X8s5LXDiXJtjQGxVe2El53rOoHiPj2jCg0N0dSuwY/gPZf/Prbm7JuETJ9BWx1e+fPA
	9hDSlg1kNlmGVu0vCVKObv0+L6S5sG5Y5buQBSovN5BBP9/S29gQTi4L8syfWoVZLS46Y4CBUAf
	Se82zk1mhwjyqzwOGuBvGVgy4zwD/2TdsEY4Yj1Kna4wXX4YsQ1o102B0e7kArKuO/haSvJslci
	kxegW5kHIhFOZL0pN+x6mBtUOUoyvjpB3r6/RZe+2ugblWrT9hzqnMlkM2tTk+KXV6mQSs+c00G
	JzRZh2DfmIwr+JEulQ4VEYpEe2I3OpffDaZWBdCfheYipnTB/0fW7bo7KDEe8/GOYmTN3RSJ+kx
	C8C5NJSbnsSrfNsvPGTfCZWde/oHHiCLopvR4ibgVXkW2MjF3qUmnQ6edX80t3jK0ateZLI8mbg
	afDn0dyK3ctxHRXcuY1KjzHv75VROwRpMgI87xaAYBywPulCOvFEZITasnBhrMMibXtnkK2lq/s
	=
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdcf8be555mr47625955e9.27.1797960130554;
        Tue, 22 Dec 2026 09:22:10 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm197883055e9.1.2026.12.22.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:10 -0800 (PST)
Date: Tue, 22 Dec 2026 18:22:08 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
Subject: Re: [PATCH v2 26/27] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Message-ID: <20261222.ff55a343d80e@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-26-c52f23f7ce33@gmail.com>
 <sashiko-outbox-198097@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-198097@kernel.org>

On Wed, Nov 04, 2026 at 09:19:56PM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
> > index 2b53596c986e0..aff973ba4735b 100644
> > --- a/tools/testing/selftests/landlock/tsync_test.c
> > +++ b/tools/testing/selftests/landlock/tsync_test.c
> > @@ -152,10 +152,10 @@ TEST_F(multi_threaded, restrict)
> >  	EXPECT_EQ(variant->expected_no_new_privs,
> >  		  prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0));
> >  
> > -	ASSERT_EQ(0, pthread_cancel(t1));
> > -	ASSERT_EQ(0, pthread_cancel(t2));
> > -	ASSERT_EQ(0, pthread_join(t1, NULL));
> > -	ASSERT_EQ(0, pthread_join(t2, NULL));
> > +	EXPECT_EQ(0, pthread_cancel(t1));
> > +	EXPECT_EQ(0, pthread_cancel(t2));
> > +	EXPECT_EQ(0, pthread_join(t1, NULL));
> > +	EXPECT_EQ(0, pthread_join(t2, NULL));
> >  
> >  	/* Checks the no_new_privs state of the sibling threads. */
> >  	EXPECT_EQ(variant->expected_no_new_privs, no_new_privs1);
> 
> [Severity: Medium]
> In TEST_F(multi_threaded, restrict), no_new_privs1 and no_new_privs2 are
> declared uninitialized on the stack and passed to the idle() threads:

(Gets addressed with Mickaël's suggestion on the parallel thread)

–Günther
