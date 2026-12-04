Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420434;
	b=Wv1hfEBgyWeR71tKW6w3wCNrJi+G+DBEk/esn2/GMAU1MgQ04wggL/9i+bYtAdKWNyb8
	 MRBqVxeWQO/jEVBHq95cyojyIeRl4ZUvBWGt6oFJ5AMZYLM146Xu+1Xd9KZ0W4vXsYqLN
	 g2LsPsDZYGjKpHoxXiQLDLUxwvyr/WqzNDGFFz9Fc9osgYE5Y89WnyRtN338oZBmF1SLA
	 1MsCEnD7RMhs/lpVQHBciih7quJ83hMk//bUutExkAp/R5gIDu1Qyqzj6Z55FHrKGPz3q
	 oqZIlrO/jrSP+TSdFWTrquMwAxpwIhef7NAHiedleU0CtuJImlim58ODZFLH5/aTYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JPqsv3jHUB1AxXbIEJEYQmjq45Td+D0eXfMHDMaoEOw=;
	b=5EyXQAfRuduqh8zhMqYtYGqmCB1/m1FKK67WlAAAemvXcA7rYHb3jeXE1WChvhHm7a7G
	 MjzjIbNdu4ecfcAiblQI4dKJILO9NZ1/7oUUk1adMrsUEBkCm2ulG10C11zGFWuDkZmBS
	 ZQwIGhr2Ac63tm9K2NrruSu5HFwrMpZizwTOrvnXh10wP8XL6BekVAlwPMdQ852yXqHDi
	 kfWQe2nSX9FtJQi+DXEp2gKUcb8GkbYz8ZH38HABAclUfaMcogcgS7UM52IaL8TNr9aBE
	 rjmunDdRvUrNlOBxL//+iXKKkgT9KpH+w27egHINh8oOvw6I4O+L9PpIhAi4j+5hSWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLia5eFB;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68735606A6BD
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68735606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLia5eFB
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so3231071c88.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 13:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420433; x=1797025233; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPqsv3jHUB1AxXbIEJEYQmjq45Td+D0eXfMHDMaoEOw=;
        b=BLia5eFBKdWUYmYuqi2L8QP3ddI/i6PBC0u7sPSmY18KBeWj1tBQMHlCi5YgZhDKUU
         6A72ii3OFfCMSgzm6HrtbTPg9tHVPugUNyEczTwiEtDvq+IRwLJfdB6ZiYkaAaeRd8TA
         dWdPEmrFSOrLyuyoKR0ce0pTiT7GLtrxYHa70ZeaRPkyOeV2UDZF6i7q/hH2WpOMrLH8
         ELKgiiYjWRh3EUQGIepCTEH+69JxZgskVLOAzRCa2RZpssFKuxsHLQMCDvECtTouLeTH
         GH2RFP0wM4TBdo48Qc0MZoCygB51zyXT1q4ytE6d5ddTnUanlY+CRl7k/K3+glhp47kf
         F9LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420433; x=1797025233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPqsv3jHUB1AxXbIEJEYQmjq45Td+D0eXfMHDMaoEOw=;
        b=MXmmvx5V8yfBbgy7FIs5iD9aID04FL87T0mfaXlm7KWr4e0CAH7iB2tt1bBNHkaGZz
         KWCieov3QeXsjbiCc0nkfJnBJJTIKN5zPsqWjBzV8Ylzoq0TYwiu5i1yMuAQ8/8S7kjN
         K5/i5KBHghHQXD/9Nl3huvdARsGL8VrCtYNIIbi3XcuN5KjEUQYtcVdcdkX1CDl+tC8U
         XYYnGJKh2pIB0GvIIs3zSmKa99zJPd+tCs50ytklZAdlVesU79i+EBErC/9p6A61waOP
         1RGeiz4JLJ8YVG70k4ncoLFxGlyM/zWyQN3JYfbVkHCCCOHpSCzhKHRU0RwIyOXTa5LI
         ps3w==
X-Gm-Message-State: APuU4Z+n7XgnJqMk0KzFXoG+WTA7RNxgcAPjoK4opW4YRr140SNwGPS6
	5smsnY5O24gn2DIstN1yrjGxIJk7Gx0m0B4FdPojejId1SP77OUunlrv9xY2ud4gCBA=
X-Gm-Gg: AZFdTZdWggag7CtB5kvRZVHavZOs2UYI4EE7ajA5Kly6UbRbylDIY3toRxkMs8CSoni
	0cAjEbaghjpIKDiiTR/Qxrr5m/YHFo3GB7lw0fJJTk/lIrbhplGpvJjFqpO8G+BTTPXNUIKi1Aw
	0DO6TwmWNQ6CBPC2Gh/d/JbfcNSgvsoHuFpIOylB2l2+8ZQNwEmTGVq0iO33hMnZdlPTvwOdKnN
	4krLid/iyq+yVYtabS3Ya+j60dGnvAHajoBQFSXK2l/E3elCjHVrBARB//cGNOY5tBssxAtwsNC
	gvVSwJBqQfQPsU8wyqNd6L0S73ZBJvJNG+UdyRifN9kTMrPMd8MjPxtkG4JzJnESaPgGNNUXlG/
	QwFe37+RB9kjLzeVh52NlP0ReUF54vSeuw76ROLM56YzCGD4kNXgB65iAH25h2cMxyPql/LSql1
	y/tKwFeCWhvNOKQyQirUKc+iRGspbKNU/uYdZ20nbDMOdb3QriTS6k6fniG3CToeFU5K9StJZju
	Jj7zFeEirXDYa9lXsLpYAsBTOoXAMBTVn3TPHLBfbVNxyLcRn0FUgrT/oCdHDIge7bzagJwzQJt
	q3L2A5MUiRgle+PC3LrRQkDB4AmfXjp4+nBQzfRo08aomCDp2aT6ROGnK79/du/O
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr3146043c88.14.1796420433352;
        Fri, 04 Dec 2026 13:40:33 -0800 (PST)
Received: from ?IPV6:2a03:83e0:115c:1:15e7:543c:f32a:fb90? ([2620:10d:c090:500::6:cdc])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm9554031c88.15.2026.12.04.13.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:40:33 -0800 (PST)
Message-ID: <ef54ef58-9575-4e67-98cf-ed78656ef8e6@gmail.com>
Date: Fri, 4 Dec 2026 21:40:31 +0000
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 5/5] selftests/bpf: Test sk storage lookups
 during TCP transmit
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
 <20261204-sk_storage_prefetch-v1-5-ea52fb48b52b@meta.com>
 <sashiko-outbox-250612@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-250612@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 8:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: scheduling race in churn() can fail deleted
>   assertion
> --
> 
> commit c50686a666890adca4b04b7b43ac8b9ddda340a7
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> selftests/bpf: Test sk storage lookups during TCP transmit
> 
> This commit adds the sk_storage_xmit BPF selftest to exercise concurrent
> sk_storage map lookups on TCP egress while user space deletes elements and
> destroys and reloads the maps.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
>> new file mode 100644
>> index 0000000000000..9e80011e6630c
>> --- /dev/null
>> +++ b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
> 
> [ ... ]
> 
>> +/* Delete the elements of cli for NR_TRIPS round trips */
>> +static void churn(struct sk_storage_xmit *skel, struct pair *p)
>> +{
>> +	struct bpf_map *a = skel->maps.sk_a, *b = skel->maps.sk_b;
>> +	__u64 end = get_time_ns() + TIMEOUT_NS;
>> +	int done = READ_ONCE(trips) + NR_TRIPS;
>> +	int deleted = 0;
>> +
>> +	while (!READ_ONCE(stop) && READ_ONCE(trips) < done &&
>> +	       get_time_ns() < end) {
>> +		deleted += !bpf_map__delete_elem(a, &p->cli, sizeof(p->cli), 0);
>> +		deleted += !bpf_map__delete_elem(b, &p->cli, sizeof(p->cli), 0);
>> +	}
>> +	ASSERT_GT(deleted, 0, "deleted");
>> +}
> 
> [Severity: Low]
> Can a scheduling delay between the main thread and ping_pong() make
> ASSERT_GT(deleted, 0, "deleted") fail spuriously?
> 
> ping_pong() runs continuously in a tight loopback round-trip loop without
> coordination with churn().  During the second churn() call, ping_pong() is
> already running at full speed:
> 
> main thread                       ping_pong thread
> churn()
>   done = READ_ONCE(trips) + 1000
>   (preempted)
>                                   round_trip() x 1000
>                                     WRITE_ONCE(trips, trips + 1)
>   while (READ_ONCE(trips) < done)
>     /* exits with deleted == 0 */
>   ASSERT_GT(deleted, 0, ...)  <-- spurious failure
> 
> On an oversubscribed or single-CPU VM, preemption of the main thread lets
> trips reach done before bpf_map__delete_elem() succeeds once, failing the
> test even though the kernel behaved correctly.
> 
> Looping while (READ_ONCE(trips) < done || !deleted), still bounded by
> !READ_ONCE(stop) and get_time_ns() < end, would avoid this race.

Agree.

> 

