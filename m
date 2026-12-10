Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946042;
	b=GzboHpU0/6PbEF2ZVq6s86qJ74v4aFqZMJuGNkILBNqIyBFcrAikJn3nknyXxYXkd9E9
	 H6p3hVVfBONR8r7TkdDE2rRAO9bQ28Smm8u3avg5rZ/psoge+eU5uKu/n8A+Ac/QtiHoT
	 yRLmOU2kIO7p6h57N1oKBPyIU0aB5f62PrZT1AfOphL0wt6+Cy3fHTOiQ9caXEj1dPxpq
	 tR+HW0HzH+1TEw0xpQv73ogsf7GEdGKJKI/2QYQRFeXD0gMo9EJo6JRJKqg1sLw7EHhjC
	 /6W2IFG0k6zIr8/iooI0fxXYHnY3NvebHcEB8xrRIroPpP20UuZ/Z49HK3ixDYxapAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946042;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=ro4gQ6nV36lg4SCW0gd9JPh5pAH37FrgKR50aYFQIFo=;
	b=ydjOsKEKTetFif7iu6n+vNA9Pv3iPZ5wyko4Dfcs099jQXSEBm7vyX2dKTKa9kHoJERK
	 D7LlidVlTP77JiSjM/SRrg5VxYWLSDVSunNFNQAqRaVJXQy/TiIN+fUXh5vxo9W4UMZHe
	 qF2OEG0gZflY3P57dDnZ8tdFmidpo83m0WvOXWDoWSw/0OxPZdQQHBjob/oykK2ULRyNm
	 bquWie37RtXMt9NFIIvJI25JCDzAh4ogm6WQQ9Tu+wxIQ8qMM1AHvuHTbLd3SzX97MVqT
	 hAunJroUSevFwf4EcNEjQBGut4WvQb01KTF9FswHqudgbajVUIGKO3T5n5KjP81NWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCSBJTEK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDA7606A33B
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 23:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDA7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCSBJTEK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796946041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ro4gQ6nV36lg4SCW0gd9JPh5pAH37FrgKR50aYFQIFo=;
	b=QCSBJTEK31tqaEbf15gS7H9EcVcxDjLRKehRarmW+p+CnKb8BDMmkTUnn8gO/oSn913TtC
	H5Iho3Vc5Lm3n8ntWIF+HP5rrTPLTnN/6qRwCFbo+lLQqEFrBrnnAiBQ5bDOiUYi4V2b9f
	OmVAM7OLfnM8jKgJiW6gkDWbxDzi3tE=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-584-UHQkeZpRPsiuXp4Tt2ukDw-1; Thu,
 10 Dec 2026 23:40:38 +0000
X-MC-Unique: UHQkeZpRPsiuXp4Tt2ukDw-1
X-Mimecast-MFC-AGG-ID: UHQkeZpRPsiuXp4Tt2ukDw_1796946038
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C9BE41956096;
	Thu, 10 Dec 2026 23:40:37 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 049C81956086;
	Thu, 10 Dec 2026 23:40:36 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 2/2] selftests/bpf: Test reading user floating-point registers
Date: Thu, 10 Dec 2026 15:40:36 -0800
Message-ID: <20261210234036.2616538-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-262172@kernel.org>
References: <sashiko-outbox-262172@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 5onZsrEzKzDrIlwUn-D4iREK9_vgI2qu_SYRG6ay7I4_1796946038
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

> Can subtest_async_cb() observe wq_done == 1 before the stores to wq_rc
> and wq_val are visible on weakly-ordered architectures such as arm64?

Yes. v3 will set wq_done with __sync_fetch_and_add() and poll it with
__atomic_load_n(..., __ATOMIC_ACQUIRE), as the ksock_wq test does.

Derek

