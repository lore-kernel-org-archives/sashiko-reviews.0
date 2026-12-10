Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877351;
	b=UCMUVdEagPmFWxQSo/0I317N2BHdgclVhgc5wAHAf8sdMmY10NZF/kmglo1IlnjKt1Z6
	 vRc+OD2a0BPcO9ZKLjYVbgFLuPnUWRN3p+RKUT2gA33ThqO441DVyb5Kz98KVRCTgEWDf
	 RjKUEUBo/NqcCs2ms/nG7f5jvMKjX5qBczVaEL/uD2yKjVlFc8IuHIgHkHhBWatQC1POy
	 QU5fjkKUBB/fiDo/4s0LOHNjUtbLe0bRn8+Y5+A5oATx/dKr3kLQmfwc4KobnHc16oWkH
	 iqiRwCBgThqRdN0+PZSQGsCNxs4v+ti94ZuMM7zWvMHttDJLi/40Vsg29fnMxf4eT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yaC+1BXTS6U3K3o4AvGKrh6j9icHGmRNMDWFhk0zDU4=;
	b=n1ZC0ASqTimNeWswB5ocq/tvhOZ2f6eidBAwYrlulcZifZr3xtdv/p00PSMgj0KXk3TU
	 OwQzPKgZwH1xIrshKu/m2PAXYAcT1Qf8QhJMmP4LpkdVCjzywheudnP9GA2jJhgN8AAfJ
	 6a4EvcsmPUCwOz4hHAV03vLg+nybq/G3f99DfYCzIaYKFclpKArznyQ+pwkIcaGot9Tuv
	 qzWubaqabYNylwNA1nzTnBQK9Yc4OFBfmKH98qULbypvEeIAQwk+Td2RgZZBB2S8vk7yc
	 +VYwQV1jjfDt7BMpTu4aOs8I1BDqWkeQUeIApyfQmCIs4W/Ccz7xSOqquP0sFDIgszw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="rovGf/ji";
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB6B606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rovGf/ji
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=exwazMb7oOt8N0RcpVvMhl6RLHlMB84p0treZySw+s4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796877348; v=1; x=1797482148;
 b=rovGf/jiMvWYCbjPuyMkWpnfxMSvDrbr2WoibHfVN1cD5G/3a/91iRDDI5a/T9LbJsWEbT8a
 3rMeV0jgGmuMdv5QO+5QvhPz8qeZmRO9izSPokIhRkHoL9jdFxcwKfnYhjizkhuqfpwjDzc1Dma
 R/6KhPFdiTB3BUijJ/GFB57g=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id df8a9d946552f8eb;
	Thu, 10 Dec 2026 04:35:48 +0000
X-Mizu-Trace-ID: df8a9d946552f8eb
X-Migadu-Flow: FLOW_OUT
Message-ID: <c89f4908-c7d5-4007-a4a2-946ad8c32474@linux.dev>
Date: Thu, 10 Dec 2026 12:35:40 +0800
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
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>
Subject: Re: [PATCH 2/4] selftests: cgroup: stop sending uninitialized stack
 memory in tcp_server()
To: sashiko-reviews@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Haifeng Xu <haifeng.xu@shopee.com>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-2-b433dc24dcbe@kylinos.cn>
 <sashiko-outbox-260003@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-260003@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/10/26 10:45, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/cgroup: static const buffer in tcp_server() placed
>    in .rodata
> --
>
> commit 947d4b696be551995d327501f3256f685f9a1fd0
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
>
> This commit changes the 1 MiB write buffer in tcp_server() from an
> uninitialized stack array to a zero-initialized static const array.
>
>> diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
>> index e91bd6f452a1d..d1619b25c1165 100644
>> --- a/tools/testing/selftests/cgroup/test_memcontrol.c
>> +++ b/tools/testing/selftests/cgroup/test_memcontrol.c
>> @@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
>>   
>>   	ret = -1;
>>   	for (;;) {
>> -		uint8_t buf[0x100000];
>> +		static const uint8_t buf[0x100000];
>>   
>>   		if (write(client_sk, buf, sizeof(buf)) <= 0) {
>>   			if (errno == ECONNRESET)
> [Severity: Medium]
> Does declaring buf as static const put the 1 MiB array in file-backed .rodata
> and break test_memcg_sock() on a cold page cache?
>
> tcp_client() snapshots allocated before calling connect(), and tcp_server()
> only touches buf afterward in write().  When those .rodata pages are not
> already cached, faulting them in charges up to 1 MiB of file page cache to the
> memcg without increasing the sock counter.
>
> Passing values_close(current - allocated, sock, 10) with a 1 MiB discrepancy
> requires sock to reach at least 4.5 MiB, above the 4 MiB default
> sysctl_tcp_wmem[2] limit, causing test_memcg_sock() to fail.
>
> This also bloats the test_memcontrol binary on disk by 1 MiB of zeros.
> Dropping const puts buf in .bss instead, avoiding the binary bloat and letting
> read faults map the shared zero page without charging the memcg.

Yes, the analysis is correct. "static const" puts the 1 MiB buffer in
the file-backed .rodata section, so faulting it in from tcp_server()
charges 1 MiB of page cache to the test memcg, which makes
memory.current grow. As a result, "current - allocated" is larger
than the socket memory actually used, and test_memcg_sock() fails on
a cold page cache.

My earlier test runs did not hit this because the test binary is
normally already in page cache when it runs (just built or copied, or
unpacked from an initramfs). Those pages are already accounted to
another cgroup, and a page cache page is charged only once, so the test
cgroup does not see a new charge. The problem only shows up when the
.rodata pages are cold.

I'll fix this in v2.

-- 
Best regards,
Hongfu

