Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604742;
	b=2PtPFchVAR+/jm5CLT/jd7KxYbqw9KMus/FI434YWqtkxOCOhIdK9FD8t4x52VFDIFxq
	 WgJgbt/TggxrY81/lxKuMkQOHNTxUNdu+PjO3CwhTnekrcPrkQAtXp6vIIgkd2j4iILRw
	 94P0KMWzCI+zWY7hUg2BJaLq7AuNBjWTxHmrganUedfSCC1mE6hd8dM7kIbbopojHox1J
	 sEzrv/xiedUrAPMAEPBTYoMZ8sPb5kuE7RZ1ae/iV9SVksJS1ME9BvPlII5t9WaMVklAq
	 8O47cTN0uYJBlNciRFRTVxtzgRxYC5JL0Qf1WKHRhErKBiFrLYGKIQtWxeBRN9zYsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604742;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=Jbk7qRN4ccILcsvEEet78WLDELJLMTK/O+hAyson6bs=;
	b=PmSuchGoSbH7+rB8kcoP8ANAfuX22Znqrh1/KoOv74sLuhPQQnXcHPpfVfCa6nlDlvPc
	 +WdtHFIX7T+LL+LCPQ4ztA5hWxWgZztiJJQPsutL2B1cze5yy62OFbpEtro03SMOtm3K9
	 n1aVVTOqNntMnJq15KWgGO3RP5PfU0QrlDSDVsayPur4NeTRFWgwFKbnPk7Rmfio41clC
	 uhqi8UOPzu+p2ZeUKw4vy/3dIiTG1jjdpmWWUUd9H9wppWCURPxdS4JrcHP5X9/9L7fpq
	 geQ15XMSGYVcWRC9RY31qMZhcOA8C0JaQMMEytercMGLkpYwhPCtM5VFNYq8oXOfWnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vr5h2aoq;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25829606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25829606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vr5h2aoq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7A4564E41A20
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:38:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4AE7F6044E;
	Fri, 18 Dec 2026 14:38:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 41DD9103C1017;
	Fri, 18 Dec 2026 15:38:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797604734; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Jbk7qRN4ccILcsvEEet78WLDELJLMTK/O+hAyson6bs=;
	b=Vr5h2aoqUlbXhY2X6QmDaHEZ9pQl7BwKJ6+GsGUYjqHIldIkNOovvDY2R2onKgVevc+TtA
	q/I8IksuuQnaKLiGPuq18JiFDnV/ibnYFH+LqCE4EuisVqLBSUz1OYsDcGS/LRCMhlOfiv
	/kHzV/BXNgLHkDZKMgmbkvdESc0AO51chibgGjyeMaRF+SdLV1Jb7Cobq0j6njnktgatLP
	/YN7tQZjc5upNiG5P1iNrjauihL8yfGsJEga9qMcZJ4CKUiy9L4wvjQoi5vr/Jbvt8vjMt
	PfkKY8ONQGcxJnqoKk+QH+WrvEk3QuVJWDWFO9GLvzsUYAJiPF3elx696lkJtA==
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
Date: Fri, 18 Dec 2026 15:38:52 +0100
Message-Id: <DNNXP1SL9AN0.3NM1TXU5OMIK@bootlin.com>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>,
 =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?=
 <alexis.lothore@bootlin.com>
Subject: Re: [PATCH bpf-next 5/8] samples/bpf: drop the tracex4 sample
Cc: <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
 <sashiko-outbox-275560@kernel.org>
In-Reply-To: <sashiko-outbox-275560@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 17, 2026 at 4:23 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] samples/bpf: commit message misstates tracex4 hashmap key as
>   caller IP
> --
>
> commit da3253e4ed9ea6e5640b06a4ba235b8708a78665
> Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com=
>
>
> samples/bpf: drop the tracex4 sample
>
> This commit removes the tracex4 BPF sample along with its Makefile and
> .gitignore entries.
>
>> The tracex4 sample hooks bpf programs on allocation/free functions and
>> collect statistics in a hashmap keyed by the calling function IP.
>
> [Severity: Low]
> Is this description of my_map accurate?
>
> In samples/bpf/tracex4.bpf.c, bpf_prog2() keys my_map by the allocated
> object pointer and stores the timestamp and caller IP in struct pair as
> the value, while bpf_prog1() deletes entries by the freed pointer.
>
> In tracex4_user.c, print_old_objects() prints live objects older than one
> second rather than aggregating per-IP statistics.

Yeah, indeed, I may have mixed up things here while writing my commits.
Will be fixed.





--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

