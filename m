Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136387;
	b=PT56q8IeKL5O3BAbI7f/C+HLn83LjtGM5Zc7bdpSKrwqdfzlL9hqFcgxivbE+5VAgFet
	 Llltoyy9s+8GNq0IOgqML1cqqhmlIW+nBlSDv1PBU1sCEpj6qrlCcDwB+7dam2Mt0YRgY
	 Uk7jrJ6fn5nyzPRjYgQthuimtl7t9WEtxyuLTCsHpgp7VYoCtzZx9wQ+/5YNsYWshuT+2
	 mBdLQqmz99RGUpVUfIQhRm7hwLq7Ay/s9ZJ02BnaZ5ogZCF9brySskim9ZuP0m6cT6NwQ
	 5YBm9wcZw5kZ/6zL5bWevmqmBFde+7bL624LzstUg5xcSHFe1vxp9qh7Xa9eOuOjMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=letFWxc+7DCIC8tgraUdLBGZdU1JH0I/px4iDy1+8WY=;
	b=cVrfdqbMfQYWj26XhC/qCPmRgWM+D0yWJ/3t6LudD7mVgfk0upbGTpfd1AJ0yVD5jGOH
	 v3SKsJ2GO5Qv4Pb0r3peWtAdOyjn45+Tx1iUl0vlGn313iLN7H12R4UIrfx+y3JsEfNq4
	 r798fRSdMbMgOzjB3kic+cMgGNQmntnWPm3lS2LgLzL3ZUYKJO5S6vAq/dQ6dz+XcMQPl
	 Pg1jm8laPReKd9j6J3U4UfZpPP8OEmronDXctDUc+/FoplWRHKJAkRS3xtFnsmG6JfKZ0
	 b0ycOt14egkOiVg1TFEF4Bmx2p/THZI3OBcT0iQapvdZIeBWtkoUBOBm9TZeB9acVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gmXVbXWN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89721606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 18:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89721606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gmXVbXWN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce28383aso1886738f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798136385; x=1798741185; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=letFWxc+7DCIC8tgraUdLBGZdU1JH0I/px4iDy1+8WY=;
        b=gmXVbXWNU9NW6y9jYknf/IAh57ql/OegFBoxpBDnfLGc+hWSD3t0uNV6iY/RnK4vPC
         FZG2Z3XEP6bl2BAuBN5PBBPNcMLDGjLIhmKv3hO+UpO+FdWTetlaZtZ9AWvTRVgkvIpc
         sF7p+4IGRz+WtFVhyopLgekjT44j/JQm2uisLB9v86oPft+M4bFF3ttYOZ7+U+LYU4zl
         0Zq9AXsapyKEztZQUOt9MPUqg35FpCvzh1M8Bja0GdDE7UZ0V4KmMSA/7fVxW0hbU+D8
         sue1koKuGobtLr1eLmKuTOjP9o+z0LbtHWYiru+IGyVX1J/C7UhIMqsd2ruq7ts2eFP5
         mMgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136385; x=1798741185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=letFWxc+7DCIC8tgraUdLBGZdU1JH0I/px4iDy1+8WY=;
        b=jiCXguVZsfDup9gHAtrBIFBhkEFINE56XQO6dAETXbb2CvMeMiCDquucjiuuw5O9uT
         4CGJGPT++MlD3vKBurB7tR7oRcc/x5//zGMRrxJdUGqTs0YoRflLbEB9bqs+H4jm9lb9
         enchXuJ3rEat/RXPL7kL6/d2FqMy4w9PjEmwfS4LZVe2Ht7Hzhiuo7nQHGJ0+jCvruRc
         5klPDz7ozMeZBlvz81oXfW8Mf+HUDtvvzjkGq2YY2jU5fht84MLpXsJ4gNYOmcN7zv5Y
         jtIFIA3vQ65zYt/AVIdMfx/inGcXDiTbGiwCuDh3fV0sohEtNFb/0M5iPGIkYvN4qI7E
         aW4A==
X-Gm-Message-State: AB4q+uFch7ETkf+CPITJJUNiiY6BBBn1Pwyak9+MI63RW6bF3zgPmPfq
	wAl+apyJmZ3FZA27mFVLlX0RcUNiQL+fhB1LtgSsHsvRwxwxaDuDP63yIbs1RqSaNb0G8CKFEOp
	V4akg
X-Gm-Gg: AZFdTZeYTIn0dLdtyTEPFwI9F/dgBLVQ7f76TKlIpomv/fpAqIa0gYvR0njW6TE2Bzg
	hR7K/L36T84hYdWjFLA5GC4O9IqAG+hTemzn+7m+scJXWUKtJDTvIhBlcIE3gEI4Dfpa+JrtGDM
	QiCxjoMUA7vbkx53003o5w1aU3W6fTWoHNnpRrj4AWOGSm6s8zstLWy7BtbUVK7x8d9wz1r7Gln
	ztP7/+p1MhP6Qm35/ibYniBlTAHQYKNr5enc5oFqIiN42sr9BN3Z99miEcgtQ8mUGDXNGbE6+Wx
	H3ohrOhh8LInTW/jDTHdsqEwlUFzlV/TXQC3f+wbjmyaYWdxuRjkV1gAv6B8iR2QnJ01VVGOPI7
	6GNAWdREDlBOyxBIag0p9M3AUM9hFcKfXs13RMPqwPfNkXECpvXByXkoy5ZHz45rFoRKOj6P3uL
	MwILtN065UEfNTuScvn5PM+CrAj3RYW2Q/iYMUgl/CaeGtDXo1PAEU1ZG7CLGTMqN+PEBagde0A
	NK5BSqAGxKmqoX8r/Hqh+ReO+NdA4QQ1Z3QQjyvepR/EVrvhVd76vU/esfCuI5oI5BlNaorSAon
	vxEonjXLajFOe394AL/JJkK5k4PQIHG7F2QRsfjblSxUgo90xmyLeAhjBdbc13lxIwEBw2zT9rk
	vcR3c
X-Received: by 2002:a05:6000:2409:b0:4f1:51d6:938f with SMTP id ffacd0b85a97d-4f151d6964amr4120012f8f.12.1798136385025;
        Thu, 24 Dec 2026 10:19:45 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm17109075f8f.7.2026.12.24.10.19.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:19:44 -0800 (PST)
Message-ID: <4661b5ee-0a71-4a89-9e42-b56ca5dfe1e7@tasoulas.net>
Date: Thu, 24 Dec 2026 20:19:43 +0200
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
Subject: Re: [PATCH 3/3] RDMA/rxe: Complete over-length SENDs with
 IB_WC_LOC_LEN_ERR
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-4-vangelis@tasoulas.net>
 <sashiko-outbox-279780@kernel.org>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <sashiko-outbox-279780@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Addressed with a changelog in v2: 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-3-1f7e227d54ba@tasoulas.net/

On 12/19/26 21:16, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] RDMA/rxe: max msg size check in rxe_requester() breaks UD
>    C10-93.1.1 handling
> - [Medium] RDMA/rxe: rxe_requester() max msg check misses u32 wrap and
>    dma.resid bypass
> - [Medium] RDMA/rxe: length check before rxe_wqe_is_fenced() breaks
>    fence ordering
> --
> 
> commit 2b71a0d2463199d9374261d44ac6014bb3bcdeca
> Author: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
> 
> This commit adds a check in rxe_requester() to fail send WQEs whose
> dma.length exceeds RXE_PORT_MAX_MSG_SZ with IB_WC_LOC_LEN_ERR and
> transition the QP to the error state.
> 
>> diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/rxe/rxe_req.c
>> index add15708dc29e..5a79c1dd3a496 100644
>> --- a/drivers/infiniband/sw/rxe/rxe_req.c
>> +++ b/drivers/infiniband/sw/rxe/rxe_req.c
>> @@ -782,6 +782,18 @@ int rxe_requester(struct rxe_qp *qp)
>>   		goto err;
>>   	}
>>   
>> +	/* A length sum past the port's maximum message size is a Local
>> +	 * Length Error (IBTA spec 11.6.2): complete the wqe with
>> +	 * IB_WC_LOC_LEN_ERR and let the error path place the QP in the
>> +	 * error state, so the wqes behind it flush (Table 83).
>> +	 */
>> +	if (unlikely(wqe->dma.length > RXE_PORT_MAX_MSG_SZ)) {
>> +		rxe_dbg_qp(qp,
>> +			   "message length exceeds the port maximum (local length error)\n");
>> +		wqe->status = IB_WC_LOC_LEN_ERR;
>> +		goto err;
>> +	}
> 
> [Severity: Medium]
> Does this break IBTA C10-93.1.1 handling for user-space UD QPs?
> 
> Later in rxe_requester(), when payload exceeds the port MTU on an
> IB_QPT_UD QP, the driver intentionally emits no packets and completes
> the WQE with IB_WC_SUCCESS without transitioning the QP to error.
> Because user QPs bypass validate_send_wr() in rxe_post_send(), a UD
> SEND larger than RXE_PORT_MAX_MSG_SZ now hits this check first, fails
> with IB_WC_LOC_LEN_ERR, and moves the QP to IB_QPS_ERR, flushing
> subsequent WQEs.  Should IB_QPT_UD be excluded here?
> 
> [Severity: Medium]
> Is checking only wqe->dma.length sufficient when the WQE comes from a
> user-mapped SQ ring?
> 
> In struct rxe_dma_info, length and resid are independent 32-bit fields,
> and downstream code (init_req_packet(), update_wqe_psn(), and
> finish_packet()) consumes wqe->dma.resid rather than wqe->dma.length.
> A user WQE with wqe->dma.length <= RXE_PORT_MAX_MSG_SZ and a forged
> wqe->dma.resid near U32_MAX bypasses this check, emits an oversized
> RETH length on RDMA READ, and overflows 32-bit arithmetic in
> update_wqe_psn(), corrupting wqe->last_psn and qp->req.psn.
> 
> Multiple SGEs summing to 4 GiB or more can also wrap 32-bit
> wqe->dma.length and evade IB_WC_LOC_LEN_ERR unless the SGE lengths are
> summed in 64-bit arithmetic.  In addition, wqe->dma.resid >
> wqe->dma.length underflows unsigned arithmetic in req_retry() on RC
> RDMA READ retry, corrupting wqe->iova.
> 
>>   
>>   	if (rxe_wqe_is_fenced(qp, wqe)) {
>>   		qp->req.wait_fence = 1;
>>   		goto exit;
> 
> [Severity: Medium]
> Can placing the length check before rxe_wqe_is_fenced() break fence
> ordering on RC QPs?
> 
> If a valid RDMA READ or ATOMIC WQE is still in flight when a fenced
> over-length SEND is fetched, jumping to err: calls rxe_qp_error()
> before the fence clears.  rxe_completer() then discards the pending
> responses and flush_send_queue() completes the earlier valid WQE with
> IB_WC_WR_FLUSH_ERR ahead of the fenced WQE's IB_WC_LOC_LEN_ERR,
> violating IBA 10.8.3.3.  Moving the length check after
> rxe_wqe_is_fenced() would preserve fence ordering.
> 

