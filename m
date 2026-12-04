Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401238;
	b=oyIZOY4n0IITyIwkjhUg9Ph2BzwNMwZkrBYIRjs3UmpCAegrOirUoS7tMb6Ke//JRl8s
	 /MxTyGYK/eGU1ZbWx+HoEtzvNDrKJzqa5wRwHUO2BcFc+Aw+vx3lXG1Eo8Rf2OiwQnFXU
	 zWmhxl/VjeIU9bOZQ4Ez6hKG4pxPQ0mU0mpeiahM68056EaA71N9AC6bZPejQOi2fiHHq
	 p655ESpmlxZywlfdHPcGc4qbLCvfVtNC3SKFVcNoKPkLeKStdkJZDyIAxmCL/5jnLI9mz
	 rgWqwptTaiWRn7jg+pvvBU5NgyvCZ7xCOC9rWC167ZhkcGknDJyCt7EN7S+Pat9+opg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401238;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=MHltp9qeAKbKYGBGJt5L9LgMZbiVX4ahKPjwFsT8Agk=;
	b=wv6HBEfJ0vQAMcJd50AKeJBXFilI/7mfdVw7mq7wORC8G/7MDlJvUpvGBWjCEs7EYrPw
	 AVOif23lX4L6sF3J6KKqoDxuBofPEDVBIOBw6cfj0u4tcgoxkmBL4y9l3G0QdD3uW444A
	 IU8EOyam53Ra/+x56/6hywvP3jrqw3l1ari17lGUEBYvDHYTB7K9GA/roAdGHWqNh6uYx
	 Pu2yvI9vdDGRUF6CzMj/MlOMuG8DGGwNZAgeUNXMY1JMtiV+rDMYJc1bqscZB/EN1u1Dt
	 58BoAH+uK/sir8q006C5XN5OMYcG0YpWeWuyxG7P0eScGQf61t0O/U3GJ9su3O4n3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EEwhdJr8;
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3389606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3389606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EEwhdJr8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401235;
	bh=ZDt5w3wovnXYroxERdxRJaxuklngCXDN9JSat4S67gU=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dYHqSSwv8ssSFAmdeF35tcd/cBpWw8sJSgTX0HOBsqU88GqSXlcd7pWCh4xlJZ3ue
	 8Y7AwWrEMfM5+l+jYuItgfA+EMK02hGVMb9QPxuFBQF1cjJUGp6tYlirK1LRjDphdf
	 7s3+PiWrnmZIxbD74i0/SDc1N50BRNYB96ue9218kxUiaCenz1fgy5LjPMl4gOGsW5
	 5NZhuHz6efCOCiB3PSLUMuIFX29kKkXUeG2mIk9swwKZUxHL+ewTyQhqjixYDSsg2r
	 5EgaVa+vYnyu1tVYu1tbcUHPBKOrXqxHip5GP/nnPI5xbcuPd5JYSS8J9NlXo0BSW5
	 K15tRQ/KG3j1g==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id k9wbI9RQR0WkpOl7zDRkvA
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 16:20:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401235; bh=ZDt5w3wovnXYroxERdxRJaxuklngCXDN9JSat4S67gU=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EEwhdJr8pNxT8mmmzVmlW5L6OT9GTAkbYFot4yTwLHR24Zs0lX3rWi8KsoGzNwj3e
	 tWwua3U9DFuH13Y0S2f611Nf2tRqBbKKH8vyuupUZWNOOYsKefVQW7xPB3D4kQLdZ7
	 u/Z2MEgGq5fPJs1Ol28RH4KAodivCmfpK/e1H3aNeE0kXupmtCFcslvAVhw7rXg68R
	 7HrQy2/Z58dqcjHur6nJ65Osjjx5JSuztuFw0lxZt37f+76yT/IxTPdoqRS4PM+yYg
	 k2Da/u6VZYorX7OEYb3EZ2lcT8LA+xpLXSKMTidecKwkfcBmT1TuRWaaS2E4yEDS32
	 UpNktjvRqv+mA==
X-Session-ID: wIqUhKx7TH24-HkbZPma1A
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:20:35 +0900
X-Works-Smtp-Source: g9KrKqMlFqJZ+Hm9Kq2/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id wIqUhKx7TH24-HkbZPma1A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:20:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 damon@lists.linux.dev, linux-mm@kvack.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, Quanmin Yan <yanquanmin1@huawei.com>
Subject:
 Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
In-Reply-To: <179639861328.2.7469336170758098705.b4-reply@b4>
References: <179639861328.2.7469336170758098705.b4-reply@b4>
Message-ID: <179640027316.1616251.1957224361713597076@skku.edu>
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

Hi Aveline,

> Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
>
> The original pageout loop already advanced an unsigned long cursor by
> PAGE_SIZE. v5.16's debugfs init_regions kept the supplied end address
> as is, so the cursor could wrap even before addr_unit support.

Agreed.  Thank you for checking this.  SJ is right that the previous tag
was too new, and 57223ac29584 matches what we found for patch 1/4.

For the other patches, the origins are:

- 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
  introduced the earliest affected LRU loop in the shared walk's
  lineage.
- b51820ebea65 ("mm/damon/paddr: introduce DAMOS_MIGRATE_COLD action for
  demotion") introduced the migration loop with a PAGE_SIZE advance.
- c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for
  DAMOS_STAT action") introduced the stat loop with a PAGE_SIZE advance.

I will use those four origins in v3.

Thanks,
Kyuwon
