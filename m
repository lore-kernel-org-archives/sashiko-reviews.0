Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905056;
	b=tXz8XhC0xN/341jJmuOuo9ksV5fmpNvbeE6VxtGzyCpr4SBNHPr8i8I2X85VqWzIGGOo
	 hW0oFZoZeUBDD6TFjpX/vLkQaDVqfDmBvivUPEwZ8eifTAZqVdezSEYQoK4/0f3/bNxpD
	 J2ctqBa7fOy6lWBFhW6xFAVQi4a/TEJ7NLTbdh6nwbAIqGx4XitCjJgANDd5LrWLeGdSq
	 kehlrLCk+NnnFNkeXUq0760PJmSkR1o7rdONYUZIP98uE7wM00SOBg4eHPm3VDIlgG9b0
	 lgppgsZWB2K/Yd0PTCnDvtD0MhugG96CqH8uL9UqA8hId+FOPIVqHspBH3YJ+dHO1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=fxwZSSlE8HG6Sx/VBdQHCOnXZgZpleWcIM86HfIep50=;
	b=fvVzpadtPcLarsjHXdtUSFKQPYa3jy6dzHoZdCitI+O8pyIba8cDiMPlgf2o+bJi/5NK
	 AS7H77wxYwcy+unSVV2NCKRMumZr2KwqStZf2LPxWq7Q0uClYhxKzePd3AimfbbCf9JEV
	 d10AMOdlhfzrat8pQ5iA3VLDp4SX9olDnak5qHPfKgHvxY85prX/P/KLbZVyIz8TMNyku
	 t7XBke1a8y4SkdOHZ7TGJfeifV0PBRTT4E+LChZFGVYPrqZARlVaNAxrJRJtMswy0CQDA
	 TGZ3OQ6a2QBsDjO2V2H4dgEJja+n9PfbZ8xK9OJ9O8zE9eHVmeNMHb0bf2NgVT6XSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=goqVaDZ2;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80342606A325
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80342606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=goqVaDZ2
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlWtN3DLLz8Xrrn;
	Thu, 10 Dec 2026 20:17:32 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796905052;
	bh=uD/pco3QnwU6kHKZtTVgIpSFo1SGl0mOrzIFcLHHMhY=;
	h=In-Reply-To:References:Date:From:To:Subject;
	b=goqVaDZ2LXG++bDU7zvQ/t0w38JVUc7bPqAvl/x9MOEuXWSAb9yRir8zRmQYtPq2u
	 gcAdPOQuheu5zrkfTlAQ0anqbdHNtWku1UjKM/pZoHog+OnQNsocC9X7IK/LB1Pw4e
	 HdEnJfuTLdH52KI5JgTgEgKg5JsFM93JUIqEXU+o4RXtez7ob7Y888PqjBzmNRR1gQ
	 9cY2o+oabnpSCpDkWE9gPKk5/tUFXAzgJs/TowybVPxDYNdho5O/oSec1nVdqp/tnK
	 iNq6jWAVCXwSoErl/oYho8/He4t04/MZwKAcAP9kjd0i8l2FGUs83RhP7+tEaQC9v3
	 NFa3axHP66UFQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BACHN4f092648;
	Thu, 10 Dec 2026 20:17:23 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:17:26 +0800 (CST)
X-Zmail-TransId: 2afc6b1a9856263-4803b
X-Mailer: Zmail v1.0
Message-ID: <202612102017264672Q0CKUcviAl-EzhBFaDdR@zte.com.cn>
In-Reply-To: <sashiko-outbox-258945@kernel.org>
References: 20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn,sashiko-outbox-258945@kernel.org
Date: Thu, 10 Dec 2026 20:17:26 +0800 (CST)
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
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbnZtZXQ6IHJlamVjdCBhbiBvdmVyZmxvd2luZyBTTEJBIGluIHRoZSBiZGV2IEkvTyBjb21tYW5kcw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BACHN4f092648
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 20:17:32 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A985C.001/4jlWtN3DLLz8Xrrn

> Should req->error_loc also be set there alongside req->error_slba?
>
> Does passing a non-zero length on nvmet_check_lba_range() before the
> zone alignment check change the status for unaligned SLBAs in the last
> zone?

Both are valid.  I'll drop the ineffective error_slba assignment and
pass 0 as the length to nvmet_check_lba_range() in the ZNS paths in v2.

Thanks,
Shao
