Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853676;
	b=cL+xcZJlszVhumtS+mg8Bg1B+gvyJ8R5meCgv+y4NsOF1+BfbWnkghb6u/SQy8Sl5mCI
	 beqJLoUNaNAa/H5WHdq6G/QLxUMqxtzJBi1tvXQlRgGk2lNkygt8qhynQV7jJuwxxN06j
	 9oYzAQbhZPtyVXpQBVm2HKRzv/eMNg51r8qwqeoXUOykB19TJjs+QAmmKXl1zCfxcrdQi
	 wE/cut6IpbUSxUsvzt5+y8Tjyo1uMDXVACABuFSZabPm/N2a+VODRPvW113q8p5/87p5V
	 Emn4Tv4p0QPQajF8T6RgOotUpIVDqhg/ShlMpXLugcy3zKQtaUywQwTIh3zvgXL8D6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853676;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Q/9+XWsuC+pZAjLO2kLIyGVtVNBVNm7yNufYi/196Oc=;
	b=UU7YFCrZcehJg6IbsH5KO2uzpoef2cSjPu3hbv493A+lwvxphzR3Gaf7HqjFOeu5p/4x
	 ZI8/lWTxA3Zkdg5dww1T0Y02wnNBradfYwQBXltWKpLRJZEANTSqwz0eg5yvgl4wsuREb
	 qeKWz+k/RxuN06HheIIC71PZJWya6MXvANySFysTAvQnIXYYWeDHsOCNLr4MK+7t28VFJ
	 JgLmc0DyUSJ4g8PhEX5et5BBpPvm1UGeSX0TVc55+p6CAcDP2Qr68kIHC0waFjKKo8ae7
	 JVChqxV8oV15i0zRnNUFE/m+c1Dpp8YlZfZGq3J6X1Y8vPKK07rgZM+S64yHvAV7wjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gou6jAd8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5860A606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 22:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5860A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gou6jAd8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796853676;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q/9+XWsuC+pZAjLO2kLIyGVtVNBVNm7yNufYi/196Oc=;
	b=gou6jAd8u/qrb0Yy2SPR90EVjbUfMO3f0vJfRziMhx7u870Hogcmt4Phqjz9tLuZWVcJcN
	J9C9+NZ/ps+1qy1O43sS7wpdtgtDdr/E3QIjOdIJFzVRIQG5o+z4HH3eqjfXREHplWMpit
	Hb7UOJkDjEd0w3p13S1tvUEtBZfabdQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-59-_Mkl6aINN1K9Y9_vvrWR5w-1; Wed,
 9 Dec 2026 22:01:13 +0000
X-MC-Unique: _Mkl6aINN1K9Y9_vvrWR5w-1
X-Mimecast-MFC-AGG-ID: _Mkl6aINN1K9Y9_vvrWR5w_1796853672
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F3B05185FE73;
	Wed,  9 Dec 2026 22:01:11 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 390B41803A92;
	Wed,  9 Dec 2026 22:01:10 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [RFC PATCH bpf-next 2/2] selftests/bpf: Test reading user floating-point registers
Date: Wed,  9 Dec 2026 14:01:10 -0800
Message-ID: <20261209220110.2510323-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-259384@kernel.org>
References: <sashiko-outbox-259384@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: gqcM8-4YkadbalojZ3wAm3pKJFfysjH31IN_8wEcTzg_1796853672
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

> Does uprobe_user_fpregs__attach() fail the whole test when kprobe.multi
> is unsupported?

It does, but the BPF selftests config requires CONFIG_FPROBE=y, and
other tests attach kprobe.multi programs alongside others the same way
(missed_kprobe_recursion, for example). I'd rather keep the test simple
than handle kernels built without the required config.

Derek

