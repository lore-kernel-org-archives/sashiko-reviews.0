Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463229;
	b=q6ab6gyywpTOE+8nsduV8pDG6dA08KbiX/bBTSU7pGr6Xu/oAz54fPDWCxtxhbl9WBBQ
	 g8jTxbwWH9NwQItHHTiJdWt+ZUq/qguqAHvEgWir2J0/d9g0xdK2rQysiW7OPxcMNl9EK
	 pthuteYtMq90VtN9bq1LN1LMIqlUALANgiB+MCWRIkKf/SmqnMmCClf2k2qceJttSj7x9
	 Wuy19dEd6ZrXCFJKpcpaj96gSlNNlmOPyyt3D3DHO//hmRCgDDhF//i88y0+eRwY+UYKK
	 QeapkDaPyu6DXC7a/1cBW29pmjyetv/1+IXE5HtmSCU4Pv+qJWj5xHh3q+mNORfS/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463229;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qjk+UxzKhfPugx4pyQHBwGZXIcnmukfGC/u4YB/8grU=;
	b=W1e2f7SuEwXPc93e2mdWy8m/A2KPnuMxyme2tashBEGIixFsgB5SrtUcvJLoN3whzy2V
	 M5KuGFv36xxN04RI4XhfO6DVodcGvTB2RfcNv1vyi9oCqx2iZkft7krUz/dNUriWVcv6U
	 0/h38WFoycl7Iu8C3xD3X/7O/ZnpHBy7yqPyQ8Y92Duu/v8vjBarXOsfbFBdxTpZERLGO
	 SZeP+Ve9NXUY4TUMPrr66gDCGaaTOc31X9UAFJiZyOyU1LMMplxDlYvd0q0RzTOVInmYc
	 O8pAP1dj47QL06771aCE8qSqzXlz2h4/nUcMMRZcT9PjkzB7MbiKc2UOj9XOX/I6sQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aeNbLQUb;
	arc=none smtp.remote-ip=95.215.58.75
Received: from out-75.mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AE3606A699
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AE3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aeNbLQUb
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2zUwRJMt3cyZMGR9sKMxwbSPTDXvP49TWTpA4rHz62U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798463223; v=1; x=1799068023;
 b=aeNbLQUbgDZSDdImb3UCL3qf+PKjMM40PP8Auz/xmQTJkIICE4pFzhnB5j6A+u64X+sdWBD0
 6guimfQPkCjVgBx0D9mHOLqDgcuGywNrhQdZXOZoTv+IXy8u53gzZDQ0X8wr7WTqFHNliU5SIJi
 ZZ6mI+p3p6s/ZpZrrKL8MEcU=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c839514c5cb4e9f2;
	Mon, 28 Dec 2026 13:07:03 +0000
X-Mizu-Trace-ID: c839514c5cb4e9f2
X-Migadu-Flow: FLOW_OUT
Message-ID: <8af28cce-ef5f-41cf-9f36-4b5a0c5b5bd2@linux.dev>
Date: Mon, 28 Dec 2026 21:06:59 +0800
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
Subject: Re: [PATCH bpf] bpf: Fix family mismatch between socket and address
 in bpf_bind()
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261228084543.312148-1-jiayuan.chen@linux.dev>
 <sashiko-outbox-290166@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <sashiko-outbox-290166@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/28/26 4:56 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: TOCTOU race on repeated addr->sa_family reads in
>   bpf_bind()
> --
> 
> commit f5ec117771da1d25646ea0a9bb5b536e4d402774
> Author: Jiayuan Chen <jiayuan.chen@linux.dev>
> 
> bpf: Fix family mismatch between socket and address in bpf_bind()
> 
> This commit adds a check in bpf_bind() to return -EAFNOSUPPORT when
> addr->sa_family does not match sk->sk_family before dispatching to
> __inet_bind() or __inet6_bind().
> 
>> diff --git a/net/core/filter.c b/net/core/filter.c
>> index a89c777a3da6c..5b2c5932be3b0 100644
>> --- a/net/core/filter.c
>> +++ b/net/core/filter.c
>> @@ -6273,6 +6273,8 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, ctx, struct sockaddr *, addr,
>>  	err = -EINVAL;
>>  	if (addr_len < offsetofend(struct sockaddr, sa_family))
>>  		return err;
>> +	if (addr->sa_family != sk->sk_family)
>> +		return -EAFNOSUPPORT;
>>  	if (addr->sa_family == AF_INET) {
>>  		if (addr_len < sizeof(struct sockaddr_in))
>>  			return err;
> 
> [Severity: Medium]
> Can a concurrent write to addr->sa_family bypass this check via a compiler
> reload between the family check and the dispatch below?
> 
> bpf_bind_proto declares addr as ARG_PTR_TO_MEM | MEM_RDONLY, which allows
> a BPF program to pass a PTR_TO_MAP_VALUE from a shared or mmap-writable
> array map.  Because the reads of addr->sa_family are unmarked, the compiler
> can reload it after the check:
> 
> CPU0 (AF_INET sk, inet6_sk == NULL)  CPU1
> bpf_bind(ctx, addr, addr_len)
>   addr->sa_family != sk->sk_family
>   /* reads AF_INET, passes */
>                                      addr->sa_family = AF_INET6
>   addr->sa_family == AF_INET
>   /* reloads AF_INET6, false */
>   addr->sa_family == AF_INET6
>   /* true */
>   __inet6_bind(sk, addr, ...)        <-- NULL pointer dereference
> 
> This creates a KCSAN data race and still lets an AF_INET socket reach
> __inet6_bind() with inet6_sk(sk) == NULL, hitting the same crash on
> np->saddr.
> 

make sense, it is double read problem.
> Copying *addr into a local struct sockaddr_storage (and dispatching on
> sk->sk_family or the private copy) would avoid both this TOCTOU race and
> further reloads inside __inet_bind() and __inet6_bind().
> 

Is this necessary ? 
