Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136202;
	b=kFUma1Upaf8cyIdKeYSK63YEdmpP8twFfH8RVx1ZN7FAltpy5cTQC4U8R5kqffFQtID+
	 PRiU3f3Jlkmqqwny/0d7dQTzu6xeuK0aXG7qqAEiskcYSqbwc7bxKpSP0Y2t0Fu+rW98c
	 afAavwTcGs2UkuYSFizCf7FVejcRkfSoKClcWMLOU+V4Fi6xrWPsfsw5AoR+X5OvTUj9j
	 /hugkMaKqXMTyeb/bFWW9txFaMbHOCid9fKPt47wXqdWSfAHbNKdNnidjUGXNUYaqzjBA
	 vfWCeN2EZgvNU7kWGjS9YCT4jWfx9bRckDT6FneNagUznN5Yxt2gRwIiUnX0ejs2ZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TLOxQS6fYYZNgFqyQsdrA8Ta0jgKQ4Ovy/CgW7y1I7s=;
	b=5SCDDHHRW6ggPJbx+/7UgpofI4RY3GT39W89WA8bxhymHBRr9dt42L+Sm2M1gbW1djdM
	 AeWvxomFXZsU3F4lPBaxTGZUr/SOkqLuzyuHoGQhfnEyzv5d58/Q+r+aoHlmDpVRseV64
	 f+q/JsY9zble/lgujedMmMWTtT87CwzS8WutqgusaMomQCHzPNCR6GSXHXRjYbJijjwlu
	 MlzWHtS6FKJccH0H5aMtv11jUSiZpPhEPEl4BxQZ64BFhuKYa2NB5s9ZCssjxfSy/wcZP
	 wSj+k3iOC21GAvnHTf9Ks3HcJ1eRboJwdX/mO2XTGL0mirYORpKx4D+kfmNe/idUJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NzBwdRZM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE978606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 18:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE978606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NzBwdRZM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so456336f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798136200; x=1798741000; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TLOxQS6fYYZNgFqyQsdrA8Ta0jgKQ4Ovy/CgW7y1I7s=;
        b=NzBwdRZMBsjCeUJasqNzO/j5cGOP8+bpp5crG5F+rHPt1TaoWbyEM2ZgOASaR0DHHT
         8WbChSykjsfMk4eyWLXcOfONyrVWJwl2w8ZoGyo9dBq4gORt0I6F9z7XmCq7h57JkOM0
         aAGV+NHMZPkXAfQnwENvGiN2iFQ6StOoTCp+u+BhBS6PLnf7b1cE1XS6iYyYC6rn7hKM
         KBFOEBS7gwakGs7e02VBhHNSHM6cfgE4AEywJB12bXEkNgvrirdBAwsGAPhrggTVZnMk
         e6dMXqQhRrK9B3wQ/iDY+a94ewrfRpAs1cX+Oe3P9fnZ07aASNElISUlDwlJiKLgNyP5
         oQrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136200; x=1798741000;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLOxQS6fYYZNgFqyQsdrA8Ta0jgKQ4Ovy/CgW7y1I7s=;
        b=RcGb2gZLzPgljdEIn6EJ4xwqMjP/6DsQzJ0qd2crhI2XWjtn6l7iaf4U1UDe1gPzlw
         rPf5m8dNw36cxjk+YL5dPea3tyGyl57MRPLP5VTph/MF21gB9LUVDxVxVdkB64MV7q4w
         Hj0fg1T+iTBPlLox/Zk7U9yPZFg9jC49qprUMMOYnjrYbWgDdARu5Jj7uePZikXNRvWK
         /H/7EIrsqubEFx0vonu1P0zxYLK5IeQdoL9BFJfC1uHKqmEEvHpk/kZrXrmkINNJP32C
         XpdoLW1eIMQ4mNP9ZEER8PoQBY21cS1uPfVIUw3gdqWXJwEPctGYaXrlKXUgtJ3zaeFQ
         DtFQ==
X-Gm-Message-State: AB4q+uH6vBAMQbe7WfG97YN5CAGoXzkqhsmwEyg3x50JndpgTjUBT63N
	y7LwdxgteZ49B/iMGpZhWVtVBy9Zlse3VwMDtTsw//0jagh0tplAQ7VYtH10frw9iCQq4VXlpyN
	2MlKr
X-Gm-Gg: AZFdTZd9zl3kYMpi7Kpy+mjuN70hQIHjBQ8WX2/E7XmWHmdHtv1XDNUmL6SqTt5JTyg
	3MyiF4cIfTHPPr0mbHzqtH60dbovFqueaa8mjuANxsBpY68lqqunGOuppESMmovnjlm/R5A2nN/
	/kNHgftG0+YNLfkOjQvYkwLBIRxqJYakjOZTbhN7G9g2yLxujKOHrzkKh/Svwod4ftdSsuoQI6F
	dC5Rotyo1fpyBY+w6h22o2mHhIJOJL9Jy4YXcejGcf9d//bzIniocNvw3c3WEDSL/xnbSeoPWqA
	iE97cKeyQt3ShySxwqihflNpqmL4d91yzeDsPr0jKlAnOEmt/4DFrp/BiabUNzrV0uPn4ryL0gi
	HWJyb45sbzuH31EYCjjXeeqejGBvl4KP4IJBlTSuiDjTFgLFOU4INnYfYJ07oi+ICd5ZI8oWbCq
	vFNCl03zar93N5WO62cvzg6U9tQC5ERqBqfR2Zr20is4YZX80RIJm2DCb8zHbkJ/xIsj1S1Eszm
	deUWUzPsCdrTWH17BSVsdKuxxHvbMhSX8VUsooLd+6Pq35l2Vd9gXJEfEAnVkj6exOr9d60bShq
	y6gwJnDTO128A8urQIr/AHWee/O73/PyFmAfZoSnHn5WEfWRQ5KKvTrJBYaeo8/BabXIYTNxZEq
	ug9+W
X-Received: by 2002:a05:6000:41de:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4effb7a2484mr18731034f8f.3.1798136199098;
        Thu, 24 Dec 2026 10:16:39 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm38693000f8f.57.2026.12.24.10.16.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:16:38 -0800 (PST)
Message-ID: <cc4c5f9e-5b68-49be-986e-a122c838ab1b@tasoulas.net>
Date: Thu, 24 Dec 2026 20:16:37 +0200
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
Subject: Re: [PATCH 1/3] RDMA/rxe: Respect WC statuses when flushing SEND WQEs
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-2-vangelis@tasoulas.net>
 <sashiko-outbox-279779@kernel.org>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <sashiko-outbox-279779@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Addressed with a changelog in v2: 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-1-1f7e227d54ba@tasoulas.net/. 
Clarifications inline.

On 12/19/26 21:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] RDMA/rxe: out-of-order error after WR_FLUSH_ERR in
>    flush_send_queue()

This is a false positive - see below for reasoning

> - [Low] RDMA/rxe: plain double-fetch reads of user SQ ring in
>    flush_send_queue()

addressed in v2

> - [Low] RDMA/rxe: commit message and comment contradict
>    flush_send_queue()

addressed in v2

> - [Low] RDMA/rxe: missing Fixes trailer for commit 98e891b5e4d9
> --

addressed in v2

> 
> commit ed64e4a6264daabb3ed36c6c8fb20e8c286e0e7e
> Author: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
>> RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>>
>> flush_send_wqe() completes every SEND WQE it drains with
>> IB_WC_WR_FLUSH_ERR, including the WQE the error actually occurred
>> in. By the time the flush runs, rxe_requester() has already
>> given that WQE its own status but the flush overwrites it.
>>
>> The IBTA spec requires the work request in which a send-queue error
>> occurred to be completed with that error, and only the requests
>> behind it to flush with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2,
>> Table 83, C10-142). Keep the status of the first WQE in flush order
>> that carries one, and flush the rest.
>>
>> Tested in this patch series: a verbs test that posts
>> a failing SEND WQE (bad LKEY) followed by a second good SEND WQE, now
>> sees the failing WQE complete with the status (IB_WC_LOC_PROT_ERR) the
>> request path gave it rather than IB_WC_WR_FLUSH_ERR, and the QP moves
>> to the error state. The second SEND WQE is flushed with the expected
>> IB_WC_WR_FLUSH_ERR status.
>>
>> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> [Severity: Low]
> This fixes a regression introduced by commit 98e891b5e4d9 ("RDMA/rxe: Remove
> qp->req.state"), which changed rxe_requester() to transition qp->attr.qp_state
> to IB_QPS_ERR directly on error so rxe_completer() began entering
> flush_send_queue() before get_wqe() could report the error status.  Should
> this include:
> 
>    Fixes: 98e891b5e4d9 ("RDMA/rxe: Remove qp->req.state")
> 
>> diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
>> index 2021e7301c8a9..744baa3154393 100644
>> --- a/drivers/infiniband/sw/rxe/rxe_comp.c
>> +++ b/drivers/infiniband/sw/rxe/rxe_comp.c
> 
> [ ... ]
> 
>> @@ -664,7 +665,21 @@ static void flush_send_queue(struct rxe_qp *qp, bool notify)
>>   
>>   	while ((wqe = queue_head(q, q->type))) {
>>   		if (notify) {
>> -			err = flush_send_wqe(qp, wqe);
>> +			enum ib_wc_status status = IB_WC_WR_FLUSH_ERR;
>> +
>> +			/* The wqe the error occurred in keeps the status
>> +			 * the requester wrote it; the wqes behind it flush
>> +			 * with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2, Table 83).
>> +			 * Only the requester sets wqe_state_error, and only
>> +			 * after writing the status, so status is trusted
>> +			 * only when state is wqe_state_error.
>> +			 */
>> +			if (wqe->state == wqe_state_error &&
>> +			    wqe->status != IB_WC_SUCCESS) {
>> +				status = wqe->status;
>> +			}
>> +
>> +			err = flush_send_wqe(qp, wqe, status);
> 
> [Severity: Medium]
> Can flush_send_queue() emit a non-flush error completion after an earlier
> IB_WC_WR_FLUSH_ERR on a pipelined RC QP?

My interpretation from the spec is yes, this is allowed for requester
class B faults that can be associated with particular WQEs: "the 
requester shall complete the current WQE in error, transition the Send 
Queue to the error state and mark any subsequent WQEs posted to the Send 
Queue as flushed" (C9-214), and "In the case of local send queue errors, 
any and all Work Requests on the Send Queue in which the error occurred 
are completed in error" (C10-142).

C9-215 requires that "While the Send Queue is in the error state, it 
must silently discard any acknowledge messages that arrive". So in the 
example Sashiko raised, "WQE 0 is still in flight in wqe_state_pending 
and rxe_requester() hits a local error on WQE 1", WQE 0 cannot complete 
in SUCCESS if the ACK hasn't arrived by the time the QP transitioned to 
the error state; the flush error of 11.6.2 is the one that applies to 
it: "A Work Request was in process or outstanding when the QP 
transitioned into the Error State".

> 
> When WQE 0 is still in flight in wqe_state_pending and rxe_requester() hits a
> local error on WQE 1 (such as a bad LKEY), rxe_requester() marks WQE 1
> wqe_state_error and calls rxe_qp_error(qp) immediately.  In the same
> rxe_sender() call, rxe_completer() sees IB_QPS_ERR and enters
> flush_send_queue(), bypassing get_wqe() and COMPST_ERROR.
> 
> Because flush_send_queue() checks each slot independently from the consumer
> head, WQE 0 completes with IB_WC_WR_FLUSH_ERR followed by WQE 1 completing
> with IB_WC_LOC_PROT_ERR.  That violates the IBTA 11.6.2 completion ordering
> for consumers that treat IB_WC_WR_FLUSH_ERR as terminal.

The status of each WQE is determined per WQE: the errored WQE by the 
error that occurred in it, and every other WQE still uncompleted at the 
QP transition by the flush definition in 11.6.2. 11.6.2 defines 
statuses; it does not order them, and nothing in it makes 
IB_WC_WR_FLUSH_ERR terminal or requires error statuses to precede flush 
statuses.

> 
> [Severity: Low]
> Is there a data race and double-fetch on wqe->state and wqe->status for user
> QPs?
> 
> For user QPs, rxe_init_sq() maps qp->sq.queue->buf read-write into userspace,
> so qp->state_lock does not serialize against userspace writes.  The plain load
> of wqe->state lacks smp_load_acquire(), and reading wqe->status twice lets
> userspace change it to IB_WC_SUCCESS between the check and the assignment.
> 
> Reading wqe->state with smp_load_acquire() and wqe->status once with
> READ_ONCE() into a local variable (or storing the failing status in
> kernel-private QP state) would avoid the double-fetch.
> 
> [Severity: Low]
> Do the commit message and this comment match the implementation?
> 
> The commit message says to keep the status of the first WQE in flush order
> that carries one and flush the rest, but the loop does not track whether an
> error WQE has already been seen.
> 
> The comment also says only the requester sets wqe_state_error so wqe->status
> is trusted, which does not hold when qp->sq.queue->buf is mmap'd writable
> into userspace.
> 

