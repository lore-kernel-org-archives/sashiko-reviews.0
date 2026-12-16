Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408734;
	b=sFsnaKoUj6uKu+rmg6GWtntnbd9ARpzJIH4gm+EtYYWGlJFDyjePHxJXiGnWYZeF7CSr
	 LgeXnNb9+qWjoqzGu0rgXLgZLs4bWtLvxvym5JKPOJMhNTici2WRZg7xmYP1xviSEZh81
	 li+tRQVMizr0NrnHcA59HAhPylITPgYo2xv4Y+vjRf4zXW96Ej7PV7yWlNyJfx9mmA/Om
	 BnFa6++sJyJ1hlnupF3R0YtSrG4ZkZWFITg3tElErrFp1X3J+W62cOaFt710NONEXMsku
	 2CGa9fiOuVfbapp1eHGciCVdKtxpZzEabLSzBoW9YW+OZO3dRuEYsORjECx4F8z6zsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408734;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
	b=1OJphIlFKQa5iOXkHmH6kxKj7+4z2p/MbEExSYQ6n3QmdtF9ZY5Md4LgAUybYgI0Y7mf
	 MZR48mRYc+qfzNyzNnYOR0vVUba27utAEh0OjfDCwApew7hvGDc6CkfsitbrlfiZLMZIt
	 I/0gBkVkmfz4jvLQuF2gLsFZdbqDI5NBzGGUUEHKv0D3zYAqOEBHodxxkFGl77knvvAji
	 6sicFab48rEwXyAtJf9EWyTxQhbiS4IcCzBHIbMYvvPBxbHmx39OJiZpPmjcUTMZTArLF
	 y55YYo7pElrmvdTGtsbhP+GwKBEyULSvBC6iOX8cSfsX6LAv0+upHnnspMrcvMJmyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWELiq4j;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FA260A2604
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FA260A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWELiq4j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
	b=SWELiq4jDOFwz7wQ/pgWhdyCGxbOVuKkSBDbxPCFF39tic1nB5QGwZcHo2uLT/vIh5BrwC
	OyWAZhlB87tdZJmUMQM/yRUKOZPKaaGn6CbhRsY+seHGbgB8rCHpfdWzbuiC+vJWi6iCex
	JNSjpMVL5AtgtOKCWSviCawMKWHM8N8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-58-UYpEYhPONEigeN-w6OnMCA-1; Wed, 16 Dec 2026 08:12:07 +0000
X-MC-Unique: UYpEYhPONEigeN-w6OnMCA-1
X-Mimecast-MFC-AGG-ID: UYpEYhPONEigeN-w6OnMCA_1797408727
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso1065146f8f.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 00:12:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408726; x=1798013526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
        b=gc+ThgJM5+EInQS+IpPGLSBe45ALqycLaHofzFTWeeSyMdpZzlFtiswM/jHJtiLGdJ
         WBYhF83FywDaw1EF/X6jS9XkknzCt3RT23+DRxN2N1HO5TzNWOuMpz67Hrzif+GWcSrH
         8hgr+nFS8HJAgZuu2iqBaMzMnINNTWh6mCkBhzaZgTsg9o616txL3sX2igYeEm8wFmBl
         tguzlJcl6YUwT8ThRcQ8yAPEiDuRKQ2Pi3i+GNkQRlZQbwI29NH1ySebSxsBmJstqDon
         TInaDkrxncdTifB1sILYohNkZiHcwLKwvuOdsEZBc6XpAqKEccgfkHKxfegpJYUGBNUJ
         HzAg==
X-Gm-Message-State: AB4q+uEN14puSgQ620ifEDV0TyurqcYySZxxPs2FkJ9mpNfUUZIhdu4E
	b7+gKH4nNEMCql1yxEYs79OfAukHE/yA8XnHd+OwX6iovwPKTi6depTmSM1j+645WehO9h+lWDg
	F3izrAtBr7HcVlzds11g4dpchZOZg5ajCw371xKUWl1l55dLcr0eki1QgROC6MatYaqDiFlkEhG
	8msuvrzcUM0zynQpJVtmgU7+h1fo2FgTK0nzTTRMNOnre3zmRYqCf6Vw==
X-Gm-Gg: AZFdTZdJXLzlvN8g5bO5G0+rnIrnhGC4QG0eZ2rwqHvUorK/MpUd5SV/RD0Ydi1ZwKK
	YV2BvbowXWvnkfOkYRH93Yi077R78LtLBPMHE8V9sSMP/TnlbW3MNzv2/9zkhIp7+EvRE6Jslxq
	bYfVOrP7UjkwHDNpT2YjOTDMztXXLgdiwGl8MpdexfOR6jzo+0idbjRMjmzB4AjAfBKp5Uankjc
	5kOLx5uY6O7Vf6b9M9SqN3OdEkTvSeAbFMgVIrhw3RDk+fDiGV1CrUivhyYzBUSB51DR/8Y7XV9
	AluCgECQ3amCQMs7QCsc6rUW/a3WiRY/uV6uRokAfhse4GBvBpoNxrhL9BE3LtZpoDMYM7Yru6a
	jpSVxYjCKKvVRHZ8Roqkv6CKNKlwj+4nSLkTw/SaTZ0KgxSmsUKhMpa1c/y0+pw==
X-Received: by 2002:a05:6000:26cd:b0:4e4:e549:2317 with SMTP id ffacd0b85a97d-4ea7ecd26bemr2539500f8f.10.1797408726490;
        Wed, 16 Dec 2026 00:12:06 -0800 (PST)
X-Received: by 2002:a05:6000:26cd:b0:4e4:e549:2317 with SMTP id ffacd0b85a97d-4ea7ecd26bemr2539413f8f.10.1797408725842;
        Wed, 16 Dec 2026 00:12:05 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e8c5sm3961350f8f.18.2026.12.16.00.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:04 -0800 (PST)
Date: Wed, 16 Dec 2026 09:11:59 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: sashiko-reviews@lists.linux.dev, Michal Luczaj <mhal@rbox.co>, 
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayJGHRVDJ-4Q4jwv@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <sashiko-outbox-271911@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-271911@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: k5ivhrgM8HAzF4VcyivxmMk8twdGwKDJeXZn9485g3o_1797408727
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 02:48:02AM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 5 potential
>issues to consider:
>- [Critical] vhost/vsock: TCP_CLOSE in reset_orphans bypasses
>  vsock_connect() guard
>- [High] vhost/vsock: missing Signed-off-by trailer placed below
>  tear-off separator
>- [High] vhost/vsock: TCP_CLOSE in vhost_vsock_reset_orphans() strands
>  rx_queue data
>- [Medium] vhost/vsock: sk_err ECONNRESET with TCP_CLOSE causes
>  inconsistent recv/poll
>- [Medium] vhost/vsock: lockless sk_state write races with recvmsg() and
>  sendmsg()
>--
>
>commit 00e46cb89929cfb3e748db26cce5bf552e669d92
>Author: Bobby Eshleman <bobbyeshleman@meta.com>
>
>> vhost/vsock: do not use SS_UNCONNECTED for sk_state in reset_orphans
>>
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>
>[Severity: High]
>The Signed-off-by trailer was placed below the "---" separator, so it
>was stripped from the commit message when applied.  Move it above "---"
>alongside the Fixes tag.
>
>> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>> index 88a310390eb0a..fd224f7681d92 100644
>> --- a/drivers/vhost/vsock.c
>> +++ b/drivers/vhost/vsock.c
>> @@ -789,7 +789,7 @@ static void vhost_vsock_reset_orphans(struct sock *sk)
>>
>>  	sock_set_flag(sk, SOCK_DONE);
>>  	vsk->peer_shutdown = SHUTDOWN_MASK;
>> -	sk->sk_state = SS_UNCONNECTED;
>> +	sk->sk_state = TCP_CLOSE;
>>  	sk->sk_err = ECONNRESET;
>>  	sk_error_report(sk);
>>  }
>
>[Severity: Critical]
>Can setting sk->sk_state to TCP_CLOSE here bypass the once-established
>guard in vsock_connect() and corrupt vsock_connected_table?

This seems fixed now that we have a2966c7be52f ("vsock: only undo 
SS_CONNECTING when connect() fails") right?

>
>After VIRTIO_VSOCK_OP_RESPONSE, virtio_transport_recv_connecting() sets
>TCP_ESTABLISHED and inserts vsk into vsock_connected_table.  If
>vhost_vsock_dev_release() runs before vsock_connect() rechecks sk_state,
>TCP_CLOSE misses the guard and resets sock->state to SS_UNCONNECTED:
>
>CPU0                              CPU1
>vsock_connect()
>  schedule_timeout()
>  (OP_RESPONSE sets TCP_ESTABLISHED,
>   adds vsk to vsock_connected_table)
>                                  vhost_vsock_dev_release()
>                                    vhost_vsock_reset_orphans()
>                                      sk->sk_state = TCP_CLOSE
>  if (sk_state == TCP_ESTABLISHED ||
>      sk_state == TCP_CLOSING)    <-- missed
>  sock->state = SS_UNCONNECTED    <-- still in vsock_connected_table
>
>Retrying a non-blocking connect() on vhost_transport followed by
>shutdown() clears SOCK_DONE while vsk is still linked, so a second
>VIRTIO_VSOCK_OP_RESPONSE calls list_add() again on vsk->connected_table,
>corrupting the list and leaking a socket refcount.
>
>Retrying connect() on a different transport frees vsk->trans before
>vhost_vsock_stop() and vhost_vsock_flush() drain in-flight TX skbs,
>causing a use-after-free or NULL pointer dereference in
>virtio_transport_consume_skb_sent().
>
>Because sock->state is back to SS_UNCONNECTED, listen() also succeeds
>while vsk remains in vsock_connected_table with a transport assigned.
>
>[Severity: High]
>Does unconditionally setting sk->sk_state to TCP_CLOSE here strand unread
>data in vvs->rx_queue?

This seems introduced by mistake when we switched to TCP states.

Should we do something similar to virtio_transport_do_close() and change 
the state only once nothing is left to read?

>
>In __vsock_connectible_recvmsg(), sk->sk_state != TCP_ESTABLISHED with
>SOCK_DONE set returns 0 (EOF) immediately without draining vvs->rx_queue.
>If a guest writes data and exits before host userspace calls recv(), the
>buffered bytes are lost while SIOCINQ and poll() still report them.
>
>By contrast, virtio_transport_do_close() only transitions sk_state when
>vsock_stream_has_data(vsk) <= 0 so queued data can still be read first.
>
>[Severity: Medium]
>Does leaving sk->sk_err = ECONNRESET here contradict the commit message
>and leave EPOLLERR permanently latched?

Pre-existing?

>
>A SOCK_STREAM thread already blocked in vsock_connectible_wait_data() has
>passed the sk_state check, so sk_error_report(sk) wakes it and
>__vsock_stream_recvmsg() still returns -ECONNRESET rather than EOF,
>unlike VIRTIO_VSOCK_OP_RST which does not set sk->sk_err.
>
>Meanwhile, a post-reset recv() takes the TCP_CLOSE early exit in
>__vsock_connectible_recvmsg() and returns 0 without consuming sk->sk_err,
>leaving vsock_poll() reporting EPOLLERR indefinitely.
>
>[Severity: Medium]
>Can the lockless write to sk->sk_state race with vsock_connectible_sendmsg()
>and __vsock_connectible_recvmsg() and return spurious -ENOTCONN errors?

Ditto?

Thanks,
Stefano

>
>vhost_vsock_reset_orphans() runs under vsock_table_lock without
>lock_sock(sk).  Previously SS_UNCONNECTED matched TCP_ESTABLISHED, so the
>store did not change an established socket's state, but writing TCP_CLOSE
>now races with lock_sock(sk) holders:
>
>CPU0                              CPU1
>                                  vsock_connectible_sendmsg()
>                                    lock_sock(sk)
>                                    peer_shutdown & RCV_SHUTDOWN == 0
>vhost_vsock_reset_orphans()
>  vsk->peer_shutdown =
>    SHUTDOWN_MASK
>  sk->sk_state = TCP_CLOSE
>                                    sk->sk_state != TCP_ESTABLISHED
>                                    return -ENOTCONN  <-- instead of -EPIPE
>
>In __vsock_connectible_recvmsg(), the lack of barriers between
>sock_set_flag(sk, SOCK_DONE) and sk->sk_state = TCP_CLOSE also allows a
>weakly ordered CPU to see TCP_CLOSE before SOCK_DONE and return -ENOTCONN
>instead of EOF.
>
>Because vhost_vsock_dev_release() calls vhost_vsock_reset_orphans() before
>vhost_vsock_stop() and vhost_vsock_flush(), virtio_transport_recv_pkt() can
>also read and write sk->sk_state concurrently.
>
>-- 
>Sashiko AI review · https://sashiko.dev/#/patchset/20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com?part=1
>
