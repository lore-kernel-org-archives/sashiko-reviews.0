Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604875;
	b=qY7eTacK0aYU+vF6VArl6kBOLcwhomZt6Yz+4clZh866WFcoRX09iBqOqQsHtuMY/1qb
	 SyRudUZyZZx9KB9/im4dKwaAja659MEXlRqyJ5LsjoEj5r+DJU9/9RkwgEPGCgsg2UijD
	 lRuvGTCrjMTfQA14GbAiYaweNjwE6IjYhLOFZumtXQHVphYKvaClUt8SbjXybIiMgjCGa
	 Tw7B3oZc34lPYfXy1woCiG93Wo2XWm+S1TjqViR7sNBiusJcqoAp83kH2bfo+KwqAX5DR
	 7XIqZqQZUHdmUcT8xfu9sPjp7T8LW2Qd0RDHs/tEElKnvCfkxlfRVGelEBMo1gsg58Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604875;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=XMZFb8Am47Ksfgep9gbLq4OCqreyuorGiE97tj1jYZQ=;
	b=G1CZnumSUNbROeGUORVd8FltqmtpFaYunrMDuD+YadljvU9JVNvSUkiT7sRL+WtVnDxU
	 xxQHFdKRv7FX78XEqq7Niwfmzni6qQXr9+Nd5oD/xuW6xoAjTKPyWAnbNtO6BsRpeNac7
	 bY9Uk4kxniYvmDTmnq2L+AEKPtpbXyKZzmnB6Xgut/yRdPD6qaAqxbKod+gFRn2VETl2u
	 61GzcnYWxuJnwXLsvUAs6i7A0MccpQMtW0UXwaVDhhN+KLZFbooItzobNviZfQ31efDD2
	 t5a8ZGQ7TmK0U5Zc6FhaVUgWkkHH2sTpMZo3gzuOUGltg/vA7Hr/dvgkQMYe2d1j0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXDclZtx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A7C606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A7C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXDclZtx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2F2F74E41A20
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:41:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E9DBC6044E;
	Fri, 18 Dec 2026 14:41:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 11402103C11C4;
	Fri, 18 Dec 2026 15:41:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797604868; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XMZFb8Am47Ksfgep9gbLq4OCqreyuorGiE97tj1jYZQ=;
	b=NXDclZtxIXDccrL5nGwj2U2PIwPHVzSZWYeJdqqLaWG15SPeq1Px2wjRviQekk7CA9UDBU
	ubuhdVq7+8XFTd2mqGTZp2dCdpFHC2EOTcEyRHbNIIJaYRa28sPRPZC4+rHP21Za2KBGN0
	rVEncjyenSLTdaHZMjVRdpBMnT/5VtnLApbeMFUEUS8NOfJEasd2aRZxcjNW6XY/SZapaY
	ioBzEj8yNej8dzhYUZXoqRgoR4CASHeCvV1PT8vp97KZD7OZjJKLYWllHgHQFETtEfxJdM
	Gr6qMqxxYx3s4tSbUjJ9NPw3qEZ4lmsfXvKLTkexJc7dnZCRU1jodRyblKeZBA==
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
Date: Fri, 18 Dec 2026 15:41:06 +0100
Message-Id: <DNNXQRHGCNJ9.2M9M8GA0TVH88@bootlin.com>
Subject: Re: [PATCH bpf-next 1/8] samples/bpf: remove already dropped tests
 from gitignore
Cc: <bpf@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>,
 =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?=
 <alexis.lothore@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-1-561ac9b1a3b9@bootlin.com>
 <sashiko-outbox-275562@kernel.org>
In-Reply-To: <sashiko-outbox-275562@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 17, 2026 at 4:23 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] samples/bpf: incomplete cleanup of stale entries in .gitignore
> - [Low] samples/bpf: commit message omits tracex7 removal from
>   .gitignore
> --
>
> commit fd319b4f1563a068d1a8b8067fd5ce1ea52d7232
> Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com=
>
>
> samples/bpf: remove already dropped tests from gitignore
>
> This commit removes the tracex2 and tracex7 entries from
> samples/bpf/.gitignore after those samples were previously deleted.
>
>> Remove tracex2 from the .gitignore file as it is not part of the samples
>> anymore.
>
> [Severity: Low]
> This paragraph mentions removing only tracex2, whereas the diff removes b=
oth
> tracex2 and tracex7.
>
>> diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
>> index 298124e90c041..b5b2ba63bea65 100644
>> --- a/samples/bpf/.gitignore
>> +++ b/samples/bpf/.gitignore
>> @@ -28,11 +28,9 @@ test_map_in_map
>>  test_probe_write_user
>>  trace_output
>>  tracex1
>> -tracex2
>>  tracex3
>>  tracex4
>>  tracex5
>> -tracex7
>
> [Severity: Low]
> Should test_probe_write_user and testfile.img also be removed here?
>
> Commit 118740b87015 ("samples/bpf: remove obsolete tracing related tests"=
)
> removed test_probe_write_user and test_override_return.sh alongside trace=
x7,
> and testfile.img was added by commit 14846dda634e ("samples, bpf: Add tra=
cex7
> test file to .gitignore") specifically for those tests.
>
> Six other stale cgroup sample entries also remain in samples/bpf/.gitigno=
re
> after their sources were removed: test_cgrp2_array_pin, test_cgrp2_attach=
,
> test_cgrp2_attach2, test_cgrp2_sock, test_cgrp2_sock2, and
> test_current_task_under_cgroup.

True, and true, both the missing test_override_return and all the cgrp2
files will be dropped from gitignore in next version.





--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

