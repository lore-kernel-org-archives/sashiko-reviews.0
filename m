Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815211;
	b=Ppd0nbQ7gf4MHPL/7dDyx205bQlBgzVnT9orKAG4LMDTtNg1BZFDrFVwQjMQWMvGJ3IP
	 GX/pfNI+HelhoobgAlf4/A80Rcc5rso4UOLdiR8rYiqT64pa7ngtt2dh2w78hWER5pgcA
	 3Pg+5F1XUuTbqYVJHXehGQwdcFru4fl+Ft0vCiyjRU76JAKXIRPQirns6UEjE4FRCNIOf
	 EJYS77IfHzdYA3sGTpNeAZ29Q1/YI5OjVcJomjGQjHuYkrXl2OY4PpIi0KDHKGY9Iq5kY
	 eXmG39yhP1cRQilbKs3BAdtOGSTC1TnwY3o8NUklatG/AeSTq91ziUQ6CWR1FZhdvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815211;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=Lj+0xdAcY028kZLXzsmxnBTSsWK51qkTsCGdMS4QHaO56ksellj/J7qgZnC6BAc8L6hH
	 ALGepCc5drBSUgg3RwN68y6/qDuBAbATVeY3eOQ1g9kbIB04PwBCejWbU2QPbn4bzSShA
	 IEIn8NjxjAw8lBe9E3uQyGHuZSXKU+E8Tbcj23sVTqqLfP3toFEQPd4tRvF2jNykb8Xb2
	 wkVS4M8VlimMp0vilEHlh4Ls+74+tqD+cjgh47HZw9ifkeSjc+YxaQJVkpKweOc7f2eN3
	 cdOQk6Lr+NoaM1+V9Go5VdckcuuFQbX3ESmNSRcvMHbsvQmyrHqamOLunj1owKPPdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bnE7HAyA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD5606A334
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CD5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bnE7HAyA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=bnE7HAyAmj1wXB6Bw2mt6f63H+I6vzg+OckLPToXyo3Y+v5ROc8cLjdhGBDs358VvhPmAI
	d++qxLhxvLc4o2DJlWGZqKC8YVewC/NwCv1pidqAJgRAS3AVHsmKxDUP0r1yiVPrRFb62e
	IO1FqtwPecDrQy3LC2sX+LaF64AML/4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-347-bxEIxYuXPvWyfY2dirHDVA-1; Wed,
 9 Dec 2026 11:20:08 +0000
X-MC-Unique: bxEIxYuXPvWyfY2dirHDVA-1
X-Mimecast-MFC-AGG-ID: bxEIxYuXPvWyfY2dirHDVA_1796815207
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 66A09193DE25;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 17E01195605E;
	Wed,  9 Dec 2026 11:20:05 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before tearing down the main VSI
Date: Wed,  9 Dec 2026 12:19:56 +0100
Message-ID: <20261209111958.1145471-4-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256174@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-10-poros@redhat.com> <sashiko-outbox-256174@kernel.org>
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
X-Mimecast-MFC-PROC-ID: 9yxXm--8vzzMUZ98HrbNO1pANCyEsfYpUm6xzp4jsUY_1796815207
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can calling ice_setup_mc_magic_wake() before ice_unload() allow
> ice_set_mac_address() to overwrite the firmware WoL flags?

Without the patch the function returns before it sends anything, for
every port. If the Manage MAC Write that bonding triggers on
unregistration drops MC_MAG_EN again, that port ends up where all ports
are today. It is not worse than before.

> While vsi->netdev is still registered, ice_setup_mc_magic_wake() also
> reads vsi->netdev->dev_addr without rtnl_lock() or netif_addr_lock_bh(),

ice_suspend() calls it with the netdev registered and without RTNL too.
The read of dev_addr and of wol_ena is the same there.

> Calling ice_setup_mc_magic_wake() after ice_unregister_netdev() completes
> and before ice_decfg_netdev() frees vsi->netdev would avoid both the
> NETDEV_UNREGISTER overwrite and the concurrent netdev and ethtool races.

Both are inside ice_unload(), which devlink reload uses as well, so that
means splitting it. I would rather not do that in a fix. The bonding
case can be handled on top.

