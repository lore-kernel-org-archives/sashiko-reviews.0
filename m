Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602574;
	b=mGrPm61Qa6dufByUu++qFxDZl5K8WkJVitNjZhgIdlEMnOk5Qh+34ooSku1uoccTYAPE
	 JbgV5j1ovTC62EjBmeu8MJ5f0BC5zRmVrQ/X84Q07LIxJZjXFpK618SsodRoDTc+FWW5w
	 e4/hNf0D2c7nbEDM7rSZjqrWJaoRhXeX/tKjxcacN2I3IAgSaLmBwsJoCiAuYoHeIleOb
	 XynI0nSooAiibvdcHg0ddewCUb/GqhOf6ZnbRDgaF/soDUamfwFa9aEDFG4UkyyHTJULU
	 Nz9/btyNRAy2Wc3tku+/oPwb2RliTaHXtWwRyXUdsfMSEF4VtWAeJkDjP77K5TCDWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
	b=UwMfCeYAlHPo8xSgZXgcwG5Z8HVmULkn145Zf1toGdt5kgBKY/F1bYts+DmfcretfP1T
	 6R48v1Oqwrssy9NAjYZiXrm7HvX222l8LBygQ9XVWuL28sEIVZ3b16Qhc8ZkUVJ1fv6Tr
	 qBv95ddcEGULqJjKZoyhlLHAKDglDVd1oiLLkX1M5HImlYs6c+Zaz1gZiks3QMSCaqccE
	 0FsP2yWqqi4RmIjwNSAg8s4Qd27iC0lhZeyttCI2Myt74ex0kbg2ThoIiRV8auV5G1YlB
	 vLhWBmV/mNpj2cnhUdrKVcM4jhlSGE4nh4b24eKesu9Tu4UahKKzgL9OeZr0OdQqW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUVMrfDJ;
	arc=none smtp.remote-ip=209.85.128.193
Received: from mail-yw1-f193.google.com (mail-yw1-f193.google.com [209.85.128.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A449606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A449606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUVMrfDJ
Received: by mail-yw1-f193.google.com with SMTP id 00721157ae682-8b7bf894fecso5872407b3.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602573; x=1798207373; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
        b=xUVMrfDJu+VNcrA+RJldjWRInVPMfAv4lvrYnG191bO3QWvHzkb+purCsy6hP+eKK/
         kKkVmLbGGi7ZpczUz2P+czWAJ22B2hLQ6R+vjSWnxtNEGGOsWPTDBoqNQ3YULWkkUvDX
         2eXXpBMygCFbFS4KrqABjZ4yvt3dEaj5hwAqXHkRxU+isrNFrj68eBQooLmvldnvSm4V
         8LTeBzeKpC0Fk6bvmAVxfj1V5ldMfW1XgPS2kIvX581qh/+k+MvU+rOWBS63YTOhY7Eg
         +5ZJBypFfBc/xhIp2RLLYV7RPwB9AYqH+htWem0lIG3YRIeEcFhT21657HsFSgRrcNSR
         Isbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602573; x=1798207373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
        b=t0MWdavwdpQX5ixlGAo7xAevCYOkesErHzMA53qZww9ZPLnnhJUu0DZSmdNjwDtk14
         W43M7SNj1vQVYvN5vmHjEbEScaGhxv6uKUh7EQaCabKFK27HDdOXe1n+xe8NRdMKkzF3
         jFUWXl1YYF+pWwF3xTJycvBBJ1xgt89wP5s/L8w0PKEuglmlGq+Qei/jOnsfK82NSmyY
         ScUun6SR3XK1eKHuaeeKnZDZwvSywgna/YfhMd0a2EmegAH3Yaf7p7YdtJVZmH/tanfA
         kDWXoYWAZCRUUkANMceJNByJMwY3IH3dTtxM9D98O8JBSQblscnWnYDbiVRikSAaFAdw
         E79A==
X-Gm-Message-State: AB4q+uEeOHGs4kPzZxfDFtKE1tBKdNy4hcfQw7jpNZrhyzD4/WF/lQi8
	OIOExM5nlaQAppnKrW0s7nnSwFEtgyes3oXyrd7bHSW7745pu3K9U4/9oZEGzgpFQ3Y=
X-Gm-Gg: AZFdTZco5GZexP2pP1zjcZ3PrrHwgMVX+ZOioC+yBQNvxI+xkCplimYX/ehPcFNNLE2
	JNDcFm/Bh014SW55kYj7EEvOaS/jqoL51v7mdm8IYTCtAOnRmzMl40Rn08+WyIhWcbBM3n3Gnwb
	oTbI9f1fZrb9Qnb+P5TzKPNq8MdlS7aPnnvqkNiFBHqLZLmFzFomkBlCndDOB+tWLWfeIkxSm2N
	tvzz/vsJYvpklVFTrU0n+fKSvHGCztznHk3dfBsioYVl/RQ+q6TowdAu/z7OIJdGeSuOKgZC3yk
	hCcpHX7QyolnxNWWBn6AFLMuQ6azCfU0WJEjL0KWjzKnN+6BVtb8h0MMMyeUEh8xC+rSOSY/P6k
	wbWqsHvyGwQWVW/R9GhqeEXw/YWryvDBPThN7Ch06NwIs3vldYqLf425o5U6frGPegOIjPhT8oL
	DZkNCKbJ/2+Ml0taQ1ZMSwWbMl+rsoU0+5kJsijHshGKFnWxtSzfUJs6PrijmpsOKb21gwRgT9r
	AibrP3G+GsUf/dNsb7g9d9bJRAUqsxe2Ko8G8j6wFXHb1bEAj+mqD4pmzavIz7pMPPJau+yha+o
	DPDMLmMiNCHAfmdDOHbZQbKrcBK2p1jVnYDfGHJQ6TI2Wy4HhByMbgitMQLg/YZtyPEOfB6jDrl
	vtg==
X-Received: by 2002:a05:690c:450e:b0:8b3:4dd:5fb5 with SMTP id 00721157ae682-8b7ce8a7ee4mr29753857b3.27.1797602573045;
        Fri, 18 Dec 2026 06:02:53 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm54077957b3.3.2026.12.18.06.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:02:52 -0800 (PST)
Message-ID: <cfdf6de1-55f5-4980-892c-c37529826628@gmail.com>
Date: Fri, 18 Dec 2026 09:02:51 -0500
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
Subject: Re: [PATCH RFC net-next v3 2/4] tls: let an in-kernel handler perform
 KeyUpdate
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>,
 David Laight <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-2-e45efc101fde@gmail.com>
 <sashiko-outbox-277784@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277784@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Should the kernel-doc for send_key_update() and struct
> tls_handshake_ops note that send_key_update() can sleep and
> temporarily drop the socket lock?

Yes. hs_ku_tx_record() already handles it: it clears ku->reply before
the send, so a request that rx_record() takes in the meantime is kept.
v4 will say in the kernel-doc that send_key_update() can sleep and
release the socket lock.

> Does placing handshake at the cache-cold tail of struct tls_context
> pull cold cache lines on every SW kTLS transmit?

I measured no slowdown against net-next (9 rounds, all differences
about 1% or less). I will check if the ops pointer fits in the
read-mostly cache line for v4.

> Can a concurrent getsockopt(SO_ERROR) clear sk->sk_err between the
> two loads in the ternary, causing ret to become 0?

Yes. v4 will read sk->sk_err once with READ_ONCE().

> Can sk_stream_error() in tls_sw_sendmsg_locked() clear sk->sk_err
> and hide KeyUpdate send failures?

sk_stream_error() clears sk_err on -EPIPE for every kTLS sendmsg()
today, so this is not specific to the KeyUpdate. In the case
described, tls_tx_records() has already called tls_err_abort(), so the
connection is broken whatever key is installed. I will not change
this.

> When rx_record() returns a negative error, does leaving
> ctx->strp.msg_ready set cause the next read to re-decrypt the
> already-processed record?

The connection is already aborted at that point, and the next read
fails too. But the error code changes to EBADMSG and the decrypt error
counter goes up. v4 will finish the record on this error path.

> Can a remote peer bypass the 128-record ctx->empty_run burst limit
> by interleaving KeyUpdate records with empty data records?

Yes. v2 counted consumed handshake records toward empty_run, and v3
lost this. v4 will count them again.
