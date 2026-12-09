Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813393;
	b=Ia7RgcaakMFBevmp8pa3a9I6FDF1zEo168SNmKSGNYS6oRh8X4f0r/v3/WcEd9d8m22m
	 1eibbsNt9lqTDb7jkruMhm2OwzXmL1kNpSiK41+dyhyhIr64jasUSgyCklnYpEUofr21+
	 eSLSxL3Kos2VO71ejq7FRuKFG3drGhtY0sNrLQiElvhiAVqGQ6G/8+VNSxIBr+uVEDZEh
	 OEwIdGH/+l06pWOd74yuRqNsAdsKxbuI+9QcBxRNHamK1ybiSbcMSRIjE5pXMS0qe3o1N
	 PfF2j/v6c0R04C2Jh78xWBQ8/rfj+XN77Zmv31MjKP75GaQquSxMhzEdWp3tXxKzEDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=sZQPMqr9tkGix+s7jeSaOoaiy6mJXKe7mYdvQZYn/04=;
	b=W1jOUCVudjSlA+e8k1pRzIJynTJmBa+OQIv1CiTS22h2zXWI6Y/SqJ8ezDVDzomzZlfI
	 +fc65rorK8gEOYVVwWD3OAcyBLhbuIhr6pYOJJvyuRfy3PLW3obYKgc6G9IVfiRntI/ew
	 25Hw8iobj6pSQPG87sw7I6b0yJLugx+Klt1KdhT+5WFPIb+2WiGgYSGs6DNP82GBIJraC
	 oH/9uw1Tsc1IWALS7GF5Lo2f60RlRak2KgOGAIRrJFLVlVvQ7Oad9Pt1fnjh1rJah9XMB
	 hDTpR9quFWxxgdFx42U0LAHfmvc3rI/XgP2oJ8mP4d34TRS5lg8a1338rWmqxH3hKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tJgMES52;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA03606A338
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 10:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA03606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tJgMES52
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jkszY0bQHz5B7RV;
	Wed, 09 Dec 2026 18:49:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796813385;
	bh=Ul39iStEkBVg5uNelze7GDBtH+ARXABsHqKaQPsKJLs=;
	h=In-Reply-To:References:Date:From:To:Subject;
	b=tJgMES52AjvfgAWHMkrmx8kvhduZ2NHcH8gFxknHfJiXJlt5vvc8yEOGJ2xZ2fz8F
	 o47bvRB0wcj8s4CVHNMEhcWOhdpk9CCr2nxg4CnA5sYOfEWLwpuPK3jCEkYhUOzPOS
	 /Kyh8FUU39rAu6vynnWhlBw9XVq+3oIP0hApq/Uobw6VKbPOz/jBCrMtuiV0PPYn2/
	 6x5VWpCrpKZDuTyBh2U/BPlEFuAddHzM5iKu9bizVv/aL5JUbrfRXUGSvufq+FNfwa
	 T9T+cQop1qw8qZ7SNdA6ykHpxTt6bkCcXMZMn83NTGOygTKErOGUYQohr6YprDsjZ+
	 lu30PQKYoXFfA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6B9AniW1068412;
	Wed, 9 Dec 2026 18:49:44 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Zmail-TransId: 2af96b19324a039-c468c
X-Mailer: Zmail v1.0
Message-ID: <20261209184946987IeUjLXzhAhmjdaHQqIU6R@zte.com.cn>
In-Reply-To: <sashiko-outbox-258535@kernel.org>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn,20261209182625362SRTsczUoqeY1BSdPUbyYY@zte.com.cn,sashiko-outbox-258535@kernel.org
Date: Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-reviews@lists.linux.dev>, <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAyLzJdIG52bWV0OiBib3VuZCB0aGUgcmVzZXJ2YXRpb24gcmVwb3J0IHRvIHRoZSBob3N0IHRyYW5zZmVyIGxlbmd0aA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B9AniW1068412
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 09 Dec 2026 18:49:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B193249.000/4jkszY0bQHz5B7RV

> Should this call nvmet_check_transfer_len(req, num_bytes) instead of
> open-coding the length check?
>
> Separately, the commit message states that nvmet_copy_to_sgl() failing
> with NVME_SC_SGL_INVALID_DATA reports a retryable target problem.

Both are valid.  I'll use nvmet_check_transfer_len(req, num_bytes) and
drop the retry sentence in v2.

Thanks,
Shao
