Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021708;
	b=tR34ePUk8n/QG0w3fVPj13Q/6c7SqC0gGjyKPgulp7+sQq+I34aBs5FgHyC5dxvwBvqY
	 jrETCUfFhBy7gybEXQ5Tj64yqCRKcxXC5jlg5BkkY0gBBHILmVdxY3s1uwYYQrIDVXiZu
	 cGiaTTbR8N49Fv1Nv3Z8zm+oRm37AFQn2PP2gYB+zOCxrmqnhsQBdEtJSYvncVpU1jod8
	 HMPuXSF9fIOjpaweoo6rzXddYn9w5bkANgks/GFL0vNnc4YDxY3Z25aPEs1Bm/JBtUCNz
	 3uZwh5z755xty/iMdcoHnfJ/PWWqpUvKF/vZ09XsGx4Y/rFQnHJMCu/0rVSLpqv1pFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
	b=O8Ay0XyDKz4OTI6QwpiEZQB4DZ+ObtFye3qzqBS1wx/k8czDWf9a1C2cf+Qkqq46Dp7U
	 xzn3gLSgSonelMX3ufW2YVUzJ4Wzy5ZV64kcMb+rHGUfZk6t2TCqRAxuNTDsfsQuVcR8y
	 xvvKN+TXG4p78+IwOWVQCMS4QJKjnMjrAEXsKpP9VvQDYqrpG8VgXsxQ4794GCjNVLBbj
	 MxPVg1C6K+1aMvhgAv6DG0Y/q+MHfebBK3prBXLtwgytFTBl9OrwiBwc6y1KkLt7kNs/f
	 S+AqFTlsZwXfsW30T9Zuk551CK5or6zPrcqEpuuG4XCZnw/AwbZrcuIXD8eABmp0Jfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPU2xmiR;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF72A606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 20:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF72A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPU2xmiR
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dadb25d08so417839d50.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021707; x=1797626507; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
        b=JPU2xmiRBxXGX5kWgKo8Cfo2hnu24wf2AJ5/zjrA42dJXOTrZpBdzlb4ql9FescBqO
         1kvlwqWro0j6glwpNaiExPxX/hKpCd6bdq6I+G2Ep64guQy2/MonCUtrZNLxyk/HQi9b
         e2urySCh1ofhRsxOjynoywKnSucnWIWVYwF050Flym35vFWLy+yetaJC7mMUk1zTk3k4
         Os6XG+EVYXWV30pOzdEBxNE6XALQjZXW5Kfs3P5KlZmQDyuayYLGc2HwYrypNGJ1s8Hr
         dzGPju0NvmXPJImBNULwzCwE2BapMe3mfd4sT65SVgVVOj2bJYCtiOjQ1wGN5hzefmFR
         AHdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021707; x=1797626507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
        b=KFiPwOLF0ntZRAOPQjv3cSaBQBFFZPsntPgH/CqX0mXjTxEqwjk/F9BZjsM4QEcn+0
         djGRCfXYE+C7ljqFbPVfEqG42WKP+tOdIZ7SP/7rgs3jD+cq7N/+l8Iv2Gc6X3ESjKue
         536bgnCfesotf/tT50sWDyCGJYdvWE9deCQ+0TbymolEmtJcKUZVjBI71anfZqUXMnfx
         otTt5d7I6jFARmIQm/zcA0jgBL0NqAktCohrC0jiYXBJ0hE8vykj8Qi9jIio9j3KrtmR
         XvwWXpT/stKxYaLGDstaQCdavsOWOR8RagoivfXJ9suMuLQGPpWUpXnt27Ub5hP3lSvZ
         oIXQ==
X-Gm-Message-State: AB4q+uH1EVq5nomvTNy9Ds84gaWPhtOTB7bq+vph916Ma973h5MxauTC
	SN8m89vgoymLm37z02TMd1vOPE2Fsw4bKTMp0dh1Og6cvpC7IOBtO6PaMHPRlC4D
X-Gm-Gg: AZFdTZenME1qptChYU+26rFvODjMO1co9d0h6nVd7mo+AHtTlv/gwvB0lfJwWrxBbiW
	ebWNk90+IAcA5QyHNGYJsHP7UbsuHBGiQ5vVAP9k9V+6dVM2nYjjGxLvl3TwURCsZ/ihNb05WS2
	BrmPO5VDK8vi/UJhyt6n7acRNHX8VKBztHMKvongUvY2s+GAas4axseDRGB3lTmNC8S8PUcnxdv
	NaTBTJAsK2thpKpz70OvnUErsKIrAIizBdYoYKRiAb0fQ8NJLIhFdnL25cb2xOy/MVmbr3pZP9Z
	4oiGp3/TSUL4D2H8PzBErCTtf4fopdw8n9UKBRtYp0lFq2EYhEGj1p3/bUJz80KPRpdIdOoKTma
	L9zs6sTyU2jPYh3a9FqHaap/MfqD/y2WWZOeOoaWQu8oYBXR/JzYkog+Tc2SnbLikIie36cb/nZ
	yDxdPT2nqUbLryNND/lMZ6hkNzKB3Ak3ULn53mDouk28yMG68GxKSmI820t8cu4gr8xoxzviPal
	2WecobuQb14N8jWtCYKClkmHIOPHlll+J87Uy1oFESjBC00wQJlO3hFh5DuC4ug5kCNBAJomB/I
	bfslsUBIlnmcSYZLhdWLGftZT70WLExfiFcZ
X-Received: by 2002:a05:690e:1698:b0:67d:9fef:d60c with SMTP id 956f58d0204a3-6804fffdb3cmr1737529d50.17.1797021706856;
        Fri, 11 Dec 2026 12:41:46 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680508248a2sm1783232d50.3.2026.12.11.12.41.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:41:46 -0800 (PST)
Message-ID: <68a1dc23-0866-4fa2-afa6-fe0b6880821d@gmail.com>
Date: Fri, 11 Dec 2026 15:41:45 -0500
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
Subject: Re: [PATCH RFC net-next 2/4] tls: let an in-kernel handler process
 post-handshake messages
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
 Alistair Francis <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
 <sashiko-outbox-264376@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264376@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> - [High] tls: NULL deref in tls_hs_rekey() when setsockopt clears hs_ops
>   during TX wait

Correct. TLS_TX and TLS_RX take only lock_sock(), and
sk_stream_wait_memory() releases it while tx_lock is held. The race
needs a user space process that calls setsockopt(TLS_TX) on a socket
with an in-kernel handler. The kernel consumers keep their sockets in
the kernel, but the code must not depend on that. v2 will take
tx_lock for TLS_TX and TLS_RX, as TLS_TX_MAX_PAYLOAD_LEN already does.

> - [High] tls: consumed handshake records reset empty_run and bypass RX
>   burst limit

The handler consumes only KeyUpdate records, and it aborts the
connection after more than 8 KeyUpdates in one second. A peer can
therefore not keep the reader in the loop for long. v2 will still
count consumed records toward empty_run.

> - [Medium] tls: cold cacheline reads of hs_ops fields on every SW TX
>   data record

v2 will move the TX state into struct tls_sw_context_tx.

> - [Medium] tls: failed tls_rx_handshake() leaves strp msg_ready set
>   after rec_seq bump

This is the same as the existing error path after a failed decrypt.
The connection is aborted in both cases. Only the error code that the
next read returns changes. No change planned.

> - [Medium] tls: tls_tx_key_update() drops tx_hs_pending without abort on
>   tx_record error

The error is not lost: at the record limit, tx_record() returns
-EKEYEXPIRED again at the next record. v2 will call tls_err_abort()
on any error from tx_record(), so the error is reported once.

> - [Medium] tls: tls_tx_key_update() ignores fatal TX error after inner
>   sendmsg returns len

Correct. v2 will abort the connection unless the inner
tls_sw_sendmsg_locked() returns the full record length.

> - [Medium] tls: zero-length TLS 1.3 handshake records bypass
>   hs_ops->rx_record()

The full_len < 1 check is in mainline. Such a record reaches the
consumer as it does today. RFC 9846 section 5.1 does not allow
zero-length handshake fragments, so v2 will abort the connection when
a handler is attached.

> - [Low] tls: tls_ctx_free() invokes hs_ops->release() without socket
>   lock

Correct. v2 will release the handler in tls_sk_proto_cleanup(), under
the socket lock.

I checked these by reading the code, not by testing.

Martin
