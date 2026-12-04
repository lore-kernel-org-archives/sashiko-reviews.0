Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401343;
	b=4jxNyOnE5Sy/sd3oNQf5paWSRhQOWqwudkz/l8C8AFxFE1g+a89NHbrpBcRu3wPdR6P9
	 6MfrnZvIm4RAW7IrXu/E17Q0r+xlaK267Wt+LYOxw9OOP5WCGiGPaO98UgnIbygBkfTrB
	 8CsBNZ7q566jeCEnXkoZXpXsc51BE4BgORavykadL5dk2kFO4ZbD1CWR75Gc2ucdnsU42
	 dZL5fzZ65qXZlg/xobybM96vaQJEUdObttTOsU7XOzeXrXaXs8CT0a7OacWYLls2x2dA3
	 dRJ0ysjHEAodkKYGwRfJ1XRnC1sSxGvS3YBcz+/GaU1OAc1VODNgqoaazPx/b+uBFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401343;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=00VTiXQsl6Wlw6BPWtZPNDRE6ET7aFG+alsPR5COJtE=;
	b=fxNZ6NO2MdwvyXM7PxMvisamStsWHQ2oolWX7cfqeoWJtMYbF/vtwIe7WOG+0ynQVS2Y
	 QgSk0mRuCn5nhW2ItzJvxEVf0nlr84nVWajRbfFchJKNvk6zfex2xTdnf1cM3dgH1L26s
	 qjqMzOJSaFa/NeQJL7tUzUJFy9CQqYY5wJ1x+2GPJDho1auMhjfqZPw7cZE9YlI5oqU2Z
	 xz5n/HCPzNSOLDbkwc24uACcG6sLivfDRMdWQpdPBi9NoUnhomfk/FnT+2IOMVNY+vPj7
	 SC3NJxoO7N/cM05AxwYHvWz69h6AZj/jUBzSu+aiUengAY4mXyB+rkwQb2qUevkwHAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ipMwziid;
	arc=none smtp.remote-ip=125.209.209.75
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F23606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ipMwziid
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401340;
	bh=VCAA7vrJQTAVoWX2/Qg+dKj3T3jiG8DeQ9B6FBjiYNo=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tS6s3wLxdOB/IrxSkVuMJmTLgBOVhBjWVhBBTr9F58mGCzNvkD8Pp9Rn5TgB12PI+
	 e4n0YmI4nnJeK2aZfzTRMbDnegdYhjaHjbRe0/s6Ch0gLWJqI7C6EJGioMUxq+hHpO
	 zBMCePm0NCPcpCWnoFwx3G1FCWpTlJT8SAdiTE9hlQ4llxnJTAImX9FFc4uI4uEHxD
	 J7OkeZOMK1SmfcKYTHf18sLxL4envR1PhC8mDLDbToTtVkJP1yWyWOOHLhD7BZjFpD
	 YTzHIWoXsZUzUdBlvPUmIw4aGGjM3wV0FGi5R+EOt/5nfKXk65+N4AxYvdSAXiMENy
	 r0jsfbE9qAVTQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id N6BFWnmST+20MX3vyyJ-mg
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 16:22:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401340; bh=VCAA7vrJQTAVoWX2/Qg+dKj3T3jiG8DeQ9B6FBjiYNo=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ipMwziidU5XLQvIFioxtiPmD6Vp7InoE25bN78sb2HYKxWpAsreIheWqXUkNREskA
	 Q6F3KYQntxr89vNXy0I5ly/K782awAbSVJuPPTAla7taw0otwAh/HrdcFYC9AfxZsX
	 YNmkpr0pCYRKkXv846MTPsRClgtMAuiyObKfeCR53zb6KCdtZF8d5hkUZzZdjmVqDG
	 ST5pcH0q8ZHYGXdmY/J/nfWzYGp+WSUVvrHjQZXi0nhzJ2B75/jT3KLzJTovCw90OE
	 m7lnUGHeHgiAPsm90VRMH9pyR3StExKwgLT2EL3oXg5qg8lU/pCpe+7pjxSJnLDKKV
	 xxJanc1qpTyuQ==
X-Session-ID: 4Mp2W57WQIeeL+xkbUJv-g
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:22:20 +0900
X-Works-Smtp-Source: gdbrKqMlFqJZ+HmmFAv/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 4Mp2W57WQIeeL+xkbUJv-g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:22:20 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject:
 Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
In-Reply-To: <20261204151755.582087-1-sj@kernel.org>
References: <20261204151755.582087-1-sj@kernel.org>
Message-ID: <179640027323.1616253.15840107925779563493@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi SJ,

> Please mention this is not just one more time iteration, but could be
> indefinite times repeat.
>
> I now think the optimization is better to be made together with this
> series.

For v3, I plan to:

- hoist each converted end before its loop in all four patches;
- saturate both PAGE_SIZE and folio-size advances at that end;
- restore the impact text, including the indefinite repeat, in the cover
  letter and each patch;
- correct each patch's Fixes tag and keep its stable Cc; and
- fold the endpoint optimization into the fixes.

I will post v3 after you and the other recipients have had time to
object to this plan.

Thanks,
Kyuwon
