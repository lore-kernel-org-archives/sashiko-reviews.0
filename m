Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297381;
	b=RizXmHu+Pz/vuKFzyl2lFMfvVQ2wwiTDJJGXTX4neIqhil9d47kLKZ7zidpiBzzGARsx
	 5VyrsYnujpih27uiwkU46kdw7OfqLLHfatPj+GvTN8R9mDadKjU+anvDCyT5RJYMjmQn7
	 TEuuaARvWfhu8j/r/3pPfXsdUH57SgJulh/KK4t2mfbHYn1iLo+Q3tV9uZd2Bvdz4M8gV
	 BuI+y+vodb4PUbvUDP+fWkRYRpQzIYaBaZMfWIQDoc1jPTyYOkyfCmySeAJvCrzzlXmJW
	 NmoIc6wSY0cP4ju40XutNslXfUhddWJsquim32GCEzc0o3hfk/a+KBBTimhG3LiSyTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297381;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5izLyqOxLvcfPta1E5ISsZ89scSS4vl3csXhzeEG+Q4=;
	b=Y3Fuwe43EEC3NYlVto8MSzwiJzT0pyHKJu1yHEQKjFprtPTBCKpvawEQjh/eEQJ7Pg/u
	 81N2N4EHxXbTe7RCoGsXGQgoBNB1QFjWhMnhIUieW7leGDKe1zUgGny1BMZGJcyvy6fd5
	 S51ltF0nEkHt5p/FUHtk7bNmj6eutgryywK1yKXbOZ5r/eMvVnH+LRttbEFqJQlvwD8Dk
	 AXEURHIBw35qkX/E8hEVC8A1cD9JwmnHjegWvL74/j0lKRo72OtmCerEqm7TaCnyM7wYw
	 FnK6zK4YLlHpIVswzBuqtuXYGOiEha07Q+u0GZSTbqUZr3KYtMD66WFFAMZb70IGQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qStRy4WK;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD9E606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 01:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qStRy4WK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=5izLyqOxLvcfPta1E5ISsZ89scSS4vl3csXhzeEG+Q4=;
	b=qStRy4WK4dvifjzbnyDTJyAjmcFNRzWrK7h3v09w2wXnx1v/fVlnbJzacLxyBG
	xWbFI7HANAflhkn8bXWooi5cysf/H76Xb+RGyZXbeM7ut72g6I3zijaT9Izy2334
	zYOMQkgVXroZ6RQQScOjP/dlooY8lMZLtaKBl/s77EjLo=
Message-ID: <951da74b-a5ac-42d6-a836-494a1ef9e95a@163.com>
Date: Tue, 15 Dec 2026 09:16:06 +0800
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
Subject: Re: [PATCH net-next v1] bpf: unexport sk_attach_filter() and
 sk_detach_filter()
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261214023106.57225-1-clementwei90@163.com>
 <sashiko-outbox-267672@kernel.org>
Content-Language: en-US
From: Rongguang Wei <clementwei90@163.com>
In-Reply-To: <sashiko-outbox-267672@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3HyDXlCBrDXsVOw--.13603S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFW8tw15tr4UCFyrtrykuFg_yoW8CFykpF
	Wrua1UAr1DWFW8XFs3ZFZ5AryfXw1kWF17ur1Ut3yYvwn0gr18uw429345u3sxAr40ga10
	vw1jg3W8X34kZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zK2NNhUUUUU=
X-CM-SenderInfo: 5fohzv5qwzvxizq6il2tof0z/xtbC-Rg+qWsglNg-RQAA3P



on 2026/12/14 10:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] bpf: unexporting sk_attach_filter() and sk_detach_filter()
>   breaks tun.ko
> --
> 
> commit 6a83caa385eb1d506b43ce5fdb365ad45bc9d316
> Author: Rongguang Wei <weirongguang@kylinos.cn>
> 
> bpf: unexport sk_attach_filter() and sk_detach_filter()
> 
> This commit removes EXPORT_SYMBOL_GPL() for sk_attach_filter() and
> sk_detach_filter() in net/core/filter.c.
> 
>> diff --git a/net/core/filter.c b/net/core/filter.c
>> index b87e99ec74411..21c230428a499 100644
>> --- a/net/core/filter.c
>> +++ b/net/core/filter.c
>> @@ -1566,7 +1566,6 @@ int sk_attach_filter(struct sock_fprog *fprog, struct sock *sk)
>>  
>>  	return 0;
>>  }
>> -EXPORT_SYMBOL_GPL(sk_attach_filter);
>>  
>>  int sk_reuseport_attach_filter(struct sock_fprog *fprog, struct sock *sk)
>>  {
>> @@ -11797,7 +11796,6 @@ int sk_detach_filter(struct sock *sk)
>>  
>>  	return ret;
>>  }
>> -EXPORT_SYMBOL_GPL(sk_detach_filter);
> 
> [Severity: High]
> Does removing these exports break modular builds of drivers/net/tun.ko?
> 
> Commit 615814dda475 ("tun: keep the socket filter on the device") is not
> in this branch's history, so drivers/net/tun.c still calls
> sk_attach_filter() in tun_attach() and tun_attach_filter(), and
> sk_detach_filter() in tun_detach_filter().  With CONFIG_TUN=m, modpost
> fails with undefined symbols for tun.ko.
> 
> This cleanup needs to wait until 615814dda475 ("tun: keep the socket
> filter on the device") is merged into this tree.
> 
The commit 615814dda475 ("tun: keep the socket filter on the device") is
already in v7.4-rc7 and the link is https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=615814dda4752c03c7b5d1a942e6051c9d1ce97a

