Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401361;
	b=L7G1CkEwoVVgceUF2EAodlEr/xkesIwf/YAAQqiqdP1A3x6MQ1rNij1FyxdoKIchZqIA
	 eyUNPTO09oSj4yDjLwF5Tg3CY57GgDY1SKeybcR6A8ziYwUjtKqfXGkjXv7NXN5dDZPPC
	 fNWUKjwNkbQmtBcmRhHRGguI36gGN4gdP519Sa4LIwVDZ6d8vf1ODgCGmPZcZesjWeNFW
	 1uah3hAETCqInDpTzK/9REMawRzD4JLWpJDfGU8hm89R4AqqUEzwvin+1AFodMB3JPHMP
	 K2QtQ+bwOsG0WE/ovPNSmxRMchgD5iC0IJTEjXXBt8MM1cto4XbEZR5t/QNMwvs+BTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401361;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=Syx8w9yEGZIA315JDzFVvlF+u0Q/Ypc5kWiYhDpCT0A=;
	b=BT0uI04ctWIUAqYMldeBseEC8pYJWYVxM22ALh9UFoaxeQNf3Ri21RJtQRoQOoceypmm
	 fwEJZCJJhzoLvrHEZQ/IvDaqFP8zSJNZLzwU+0HYUKisZDfnYaVfQotSvhPdczu6TThIJ
	 rZDCSfo+jhf4zwbsQfgITvTtBqoZuB4CTbV7SrORZFO0xbCFzUmawbjs+ggnzggFQ13iw
	 KRXv3S8/T5Q4fAPRpb/BCZzCVbJkt6liSUiliult0yazGRpFeHhlmpzZSL1ve7+u9LRi3
	 LPhsGwYmjC61UFMVDmooMdKqC8Gbd1bebDM1D2mgozXF7HxNbfg+LpParQLVES/AkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yebhX9VB;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="JU0UHiy/";
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6377E606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6377E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yebhX9VB;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=JU0UHiy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401358;
	bh=RQLRAg+1CnDJNQ41HPrD2qw5ZXEKIGqkJRIqbwT2sXM=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yebhX9VBDkG+F6RXiNkN2m28AxsjoUmi9pOKmRDsQ+kzox5VlpB8Th2wkIRSTobvw
	 RsAJNmhyygDfdGzZ2qgk4cx4fS9MM/0eplKfjpQyuyQopOBmy82xkYIwSnqhpRrS+q
	 SkJ2JloMZcO5nsXTfAVOhn7VrO/FdbuVUHBKDPICu8b845MWf0MA9HppuSnfJWaLsQ
	 CT9f/EYWupkhwJA4eehYqRbl+wN9Qrq6IpjiiP3qcluQ9jrMdLJw+aStoLgp+SEkSv
	 FvFm+pfRl//Rn0Wz5bLrUqCNYnDMa8rJS2/tqPhBInHUe2P7iOEiKrj/QzSLIxsGFM
	 l06kGez6eSbWQ==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id qNEnagadSDunR7k+RUI1gg
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 16:22:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401358; bh=RQLRAg+1CnDJNQ41HPrD2qw5ZXEKIGqkJRIqbwT2sXM=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=JU0UHiy/lCVFzBlYKq5M9tdcclEIjzsx/+XEC1N9yYXanaErgN4dFeSMdGktaSfSg
	 clzF6jPi3HhOLogRG4mX379M9NnS1q4bYSRGgRqCPkUAMTz7QguW1kZGZxjv29sPYV
	 LRnueUPvwZfTvKkO3TehInQcu/vTUCcfXvKXe2Bd4y8RFd7lgr2XVa/2XsFE5+4n6v
	 da3QLV+yAlhYcGHWaha85WfcfJhFGdBX4YHWSbj3eVvguNIhP272H0T0ItGxCb9WFU
	 WR6zJFHF3YEzq+DJIPSmKM6TRIxl6ZBey/9rxA2zjsQYOobzvyct4nEmamjUhihayV
	 FejymgbqwS3sQ==
X-Session-ID: 82eookqQQvOMPesXbQYgyQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:22:38 +0900
X-Works-Smtp-Source: grnrKqMlFqJZ+Hm/Fxv/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 82eookqQQvOMPesXbQYgyQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:22:38 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/paddr: calculate action walk endpoints once
In-Reply-To: <20261204152021.582244-1-sj@kernel.org>
References: <20261204152021.582244-1-sj@kernel.org>
Message-ID: <179640027330.1616248.9095567383034625177@skku.edu>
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

> I think this is better to be made together with fixes.  Please refer to my
> reply [1] on other thread for more details.
[...]
> [1] https://lore.kernel.org/20261204151755.582087-1-sj@kernel.org

Agreed.  As I replied on that thread, this change will be folded into v3
of the fix series, so this patch can be dropped.

Thanks,
Kyuwon
