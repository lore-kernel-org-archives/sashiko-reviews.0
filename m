Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663218;
	b=RgH9rFhvWawBQYJuC+iQoPmzp1WNxt5EpKdhKN6IZQBZnfARVUB8/T+bOJWpiBtlz93+
	 R3MJQ2JY1nLpnyU1Eu/F1oNDiNvd1Pi2MZcA7PFjUmJkcuxS3vNET0HdrG3FqRwEv8gyw
	 NHI49RzlAwmjIlac9t8MoTBuEapqjpYPXZ1ScCfVD5XDhk/Vw7a9QFMkwNBnsjRi1eYgI
	 gHveQfh00Ut9wcG/I/Y4htM4ggxqMQzgzipcorEl4nHaxzfadIkQyaq/+NIu4k5LBzHUT
	 crF5kXdv0cKMuzhZsfdov40+zYJTx2MymbC6Z0u9ncrRk9cH7TLD/AY0lvdVMjIWVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
	b=BplON4jqbzGOvYSRNCjQcZ4AygOVLBIPg/R6Ryfj+UoHh8rEAiMZj93y85TVFIagwFax
	 ZL2HIsFsgBBpYet89y8v5OsRIV8s9lAt2JNy9eiWl+3MFAd2/ax+9FUAPvuQMkS3vplaQ
	 ja4epH66CxvbtjpHa+8IDjywiVMTlRDdPAmsABS/o2AAaAm8SdLAVAAZdZeI7m4xZG8+L
	 g4MgLxRw7PKWStTtQDW2DPErFbUeAt2wP1+FtVU/GqLak5vGmEggx8/a7Q+a7RdkdK8nV
	 djLoZqig0Ld18Jfb7WvoPA+3KBiuiBCmZXN+yPbuN/PVXuFfWqIefwLiQCYM7+p0i3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMV2QR5a;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FF6606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 17:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMV2QR5a
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1692665a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 09:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663217; x=1797268017; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
        b=rMV2QR5a/F4JvFoeIUB5E3sroOrhHzME7X7MdzQ5k/UisW6Ch5i0T4EF0B6O/Y3oTN
         6yidAZoHRR59LoESqShMEBSdSkXrx2M7YiLYQrHF/aI6BzEHRLSPwiW20duvFjNXxaNH
         DWsOcZC7EWqOLTE1VHF7SJB2kzzLiIpK2cazWgCyiRYiMYrJlPkp4xV0Z+jcAnf7Hvli
         FA6KEyJrqtojQgfmNtJUOVsED60nZ2pHORM/Qj4Slrpq8DBOsxzS2filuRtgOCIUSSIF
         BwYCfs82LaK+0AtPW15bSd/ih6qdZeMikq8jcktp2Q94d2TokdHqtyR53kn9OmubIMz2
         OKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663217; x=1797268017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
        b=MTy8fTdu1mPQ0A7oNr6kJQDdskmALUJQn8bq7UAFlh4QOb2n7ni3ikryxZ8Tmv05UB
         LQ9WZZBWI8B72P6XkelSRpr22z/05FOPTsH7vRmkxoy1Zgp+sLGkDrTYIeQwO8LyKIlW
         sa5o5gHslRnKChvtZRm23Wn68fhSl9ukzpRFYQRDg6crpJkPX59g9V0KEShSHL92yASA
         duPBrpPEdPI9/KFbvQiKOptK7aqVp45zYnB4rFCGUrroG9YI968JJHiDDTAZNr2IXePT
         z5oiMusi23Drl/t6mLCBi3oUc8lYhm0XoQf0eo9JqN8/dLEd7gYAcZncY3fn9VrOG5xj
         v5TA==
X-Gm-Message-State: APuU4Z/XXnljEHJaxh0tFDUZrGigHSsfHB+qkQIfqrH+kXdqVvt/VZ0W
	wi1oxUCXG7O8r1f25scBoA3tVBMcACpNA+R0rh2pb/wcM+J2DWOApESMJ5Pqkw==
X-Gm-Gg: AZFdTZf9M/R5b8Js4mjTZEYlT3LPP8vBHcmxpKLqWNQb3CUehYqF5JLgCyFh+n4qwZf
	6he2Z6mGOusykzB6BrFvk3tYAWzi2ZLxaBSUCXrCyewzWAagU7nVuDzF7y1nlf4wIYrDUfwXMpv
	L/HRdltghbFpp+T83NXyAJBPDW2T2h6a1uYAJl5gUG+jgpWaJv1Wrzl0LWsrfFHi/33q/tzgrsE
	u41FCHm5Pugg/EULPGYWeHKE9Ym2+at1bldIuQJZ38w4gEmYz0s+TZJAIwCzPUpXO3l/4ZZnusj
	4U023M2wCxTkR3A0LODP1piRPjmBwr7XOc9aEc/PHt/4Ht0v0x6ERjSXyAR+d/TeI5i8TqqlBZl
	UYDW2+PtkF74+9U69V42CQSSgnjyiy1Tzmz/ewc9/uuRgzV2x7x9yWfTcP2whqVVPSCEybbrCwC
	/DMZM2LhU8yORxXR8JPKrejfp15QwuUja0AJ9MFXnKLqq3kvJxKDhOpuq+UP6lAQFerPXy3b/EE
	zmnwxgaUmIKPvaY5qNxMFyAe//ksMCQptcG30qkaV9bbr2Q26Zvlh0JYNLWFADvFxIE5kIBliWP
	CwzhOOtNoccuwL8+Yl71Cmin6AhKdG69XxlG1ZEA7jaF
X-Received: by 2002:a05:6a21:4801:b0:3eb:a628:10ae with SMTP id adf61e73a8af0-4156174183amr10578601637.28.1796663217238;
        Mon, 07 Dec 2026 09:06:57 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce15ab37929sm1046856a12.25.2026.12.07.09.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:06:55 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Stellman <bugs@stellman-greene.com>,
	virtualization@lists.linux.dev, kvm@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET
 readable
Message-ID: <axbnr+VfpaY1iolK@devvm29614.prn0.facebook.com>
References: <20261205191532.24016-1-bugs@stellman-greene.com>
 <sashiko-outbox-252763@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-252763@kernel.org>

On Sun, Dec 06, 2026 at 07:15:44PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vsock: vsock_data_ready() misses wakeups for 0-byte SEQPACKET
>   EOM messages
> --
> 
> commit 106a183aabbee899c69c3b97218d21d217c3c87e
> Author: Andrew Stellman <astellman@stellman-greene.com>
> 
> vsock: wait for EOM before reporting SEQPACKET readable
> 
> This commit changes virtio_transport_notify_poll_in() to check for a
> complete message via virtio_transport_seqpacket_has_data() for
> SOCK_SEQPACKET, and restricts the SO_RCVLOWAT check in vsock_data_ready()
> to SOCK_STREAM sockets.
> 
> > diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> > index 1d7d53542724f..8f3daee52d45a 100644
> > --- a/net/vmw_vsock/af_vsock.c
> > +++ b/net/vmw_vsock/af_vsock.c
> > @@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
> >  void vsock_data_ready(struct sock *sk)
> >  {
> >  	struct vsock_sock *vsk = vsock_sk(sk);
> > +	int target = 1;
> >  
> > -	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
> > +	if (sk->sk_type == SOCK_STREAM)
> > +		target = sk->sk_rcvlowat;
> > +
> > +	if (vsock_stream_has_data(vsk) >= target ||
> >  	    sock_flag(sk, SOCK_DONE))
> >  		sk->sk_data_ready(sk);
> >  }
> 
> [Severity: Medium]
> Can vsock_data_ready() miss wakeups for a zero-length SOCK_SEQPACKET
> message?
> 
> A peer such as a guest over vhost-vsock can send a zero-length
> VIRTIO_VSOCK_OP_RW packet with VIRTIO_VSOCK_SEQ_EOM on an empty receive
> queue.  virtio_transport_recv_enqueue() queues the skb and increments
> vvs->msg_count while leaving vvs->rx_bytes at 0.
> 
> virtio_transport_notify_poll_in() now reports readable because
> vvs->msg_count is non-zero, while vsock_stream_has_data() returns 0.
> vsock_data_ready() then skips sk->sk_data_ready(sk), leaving blocked
> poll/epoll waiters asleep until another packet or disconnect arrives.
> 
> Also checking vsock_connectible_has_data(vsk) > 0 for SOCK_SEQPACKET in
> vsock_data_ready() would wake waiters on zero-length EOM messages while
> keeping per-fragment callbacks for packets that carry data.

Unfortunately, I think Sashiko is right here. I think a Linux guest
won't send a zero-length message, but technically the spec does allow it
AFAICT. Since it is a small change, I think its worth doing now.

Best,
Bobby
