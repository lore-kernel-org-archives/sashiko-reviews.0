Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815216;
	b=Tym0ZYLwlAiJ5Bvyp6gusuVOgejc+EVwgSZSFrvzrWIPOg+aLPLWAv17bRXa/HxkIYAP
	 z3pvh+agP0dSHXVP9YORJCF9vdhoSeOb/eRJ5U6Dz1nCdXLQRPKRKqGzlhqGJhJTvaSTt
	 wll3A7NEBlg0H34bJpDHgK77HfoFvURv5CYpcXf6nIA+SZgq1Avd5HVgYE8bYygDu1qVC
	 PMeaVISTrS6DeSKJSM4SiTRUlq/26q8U90w9tlD0rhbRtwtHcOV0oR8dnyq9s1bnHspkq
	 9uHaZsimhWP1BbxsVlWWsz5GBAe5/iiwp+wbeQQiYJqP/uFfWHSH5bICQL05NQaGqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815216;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=VC1v+i8U9DooqaTANyR8ATL+wqOv6AC4PV8nFPJ6ylvwLIkXpN1u50KCtJzRSWjahMyj
	 mlZOmYPjaTTk0qzj7JhF6PV5zt30zs5BnzpwpKn0YlhHOHLFzqOTiSQfFTLquHX9tynbg
	 S1LGtm9CGY7CTGXbo0Wn/Bnex8xcr84eZGa8MvWP21Bvpi9xR8sgBRUenE8niWhK4Vz0F
	 rAE2lc8BN57NLs/uWJC8J+R7pkj65KgImw/7w5ubpS+wXhDmlutj2bZDTH9nZiEvA6Wu2
	 KSgjW142w81JQAuLoerZimlkmocu4xdhe90HSHBCwO7TdOmMuo9E/qkc6SuuMM+e/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M2+3Ba78;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587FF606A68A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587FF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M2+3Ba78
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=M2+3Ba78oEB/M8r1Iv4xmu+vjd6XDDtO7ZcwVXfEHv2FdVHUuaG4PevULVxLATUJhlpvvz
	OOP5Tg5LPMieu3orw/xlHWlzsflFXAxLho/uiwBcZ9Uu4xGIalO9PEOktBPFWc9cJRfY1N
	zIc9rk2bWBz6YF0VSDVdnVZiwd7ECmA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-UxUKal15MCW-UrqwBXZKyg-1; Wed,
 9 Dec 2026 11:20:10 +0000
X-MC-Unique: UxUKal15MCW-UrqwBXZKyg-1
X-Mimecast-MFC-AGG-ID: UxUKal15MCW-UrqwBXZKyg_1796815209
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2737819D2598;
	Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D9F84195605E;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
Date: Wed,  9 Dec 2026 12:19:57 +0100
Message-ID: <20261209111958.1145471-5-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256175@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-11-poros@redhat.com> <sashiko-outbox-256175@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: LhiR9ty9gYVD-qPAG_WkorwwUPGTmHri0Pjxlwp_JdQ_1796815209
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to plain
> u64 introduce 64-bit load/store tearing on 32-bit architectures?

tx_linearize next to them and all the eth_stats counters are plain u64
and are read through the same ICE_VSI_STAT() table. The four fields now
behave like the rest of the VSI stats.

