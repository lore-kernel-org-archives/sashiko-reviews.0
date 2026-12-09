Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815210;
	b=I5HOCtz2aM9CfIBzrgewAFWORcrJi6VAYkWaGFo0Lbo+tjdqF5jjmYkGOZDu1r9Bdrub
	 2kQ7/hscWz1lEDgh0YLZApAPJz8Fc3yxlWRR3HLlpWIP/3AuH6DDTdGHDbuqLuQ86lHjZ
	 QRba0FlYCuiQcGQOxdr5hnlgesyVKC+UUgWy0Z41QJONjo8pEVkOI4W7YD0mtMmQzQuam
	 T95WkNt93C/XTCxbJZVbj3TknEXWQNwDaZLnjO8JapUce+L1JW66Bl+FTWjLrn9TinaZt
	 49Tj4cwLUvDrXfqOpdUStbsqK1QfHrHXBYgdpUr9o6F0oxhx2RzTMbrn47oKK/B/UlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815210;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
	b=ipnmUkro7Gzv+faXAKjFB/DHBc2QSViRQ68USUxG+JwZFTF+FC1WANyVHODYo7X3Kkjd
	 mkG6bPEfTL3PT940oBGXXpR4ShnqZZ+OmMh/kuIiAmeyr40lR/tlSWyAeAjUwTga/gr9I
	 0nB6waIdULznivYGQMW2AZRzdAghcUW8SrmQVriBh3pKluzN7xhmxlRHDllT3R6EFQnSB
	 Rcj1bgi/06gg4bOmVuPzGuFFEw0Myj3YVLgMXoUKF2NpE09WD2ZO5cCHRrreUWuv1oTjZ
	 ONEOlwiy5A/KDTtOqAIx6Tg7NHzKyvctj45HuXn6y5PLWNYuC736KeDMEDX21aE9jEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjzjUK19;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580F1606A69F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580F1606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjzjUK19
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815210;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
	b=GjzjUK19d6kFE/QP/Rrt7cdr7qookgED+n2LocSWYDkBLWE53/NI1BFef9o4K2u2bu5ChA
	EoQwl/Gj4YTB5z3ygSc/vdKA01hsB7+IkwGtpD0MJxuCMCXvWcUfKSCyOFLcHc/K9B6W2e
	5acmI8xpZL0LAxD2hyt00gMiIW62fHA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-578-STNX-3xCNJeai113BJsh4A-1; Wed,
 9 Dec 2026 11:20:03 +0000
X-MC-Unique: STNX-3xCNJeai113BJsh4A-1
X-Mimecast-MFC-AGG-ID: STNX-3xCNJeai113BJsh4A_1796815202
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 217A0180886D;
	Wed,  9 Dec 2026 11:20:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D7C0C195605E;
	Wed,  9 Dec 2026 11:20:00 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or global reset
Date: Wed,  9 Dec 2026 12:19:53 +0100
Message-ID: <20261209111958.1145471-1-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256166@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-2-poros@redhat.com> <sashiko-outbox-256166@kernel.org>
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
X-Mimecast-MFC-PROC-ID: -bzl1ZVRCKhzGDRGnyY5Z4Dpak1iTdJIfX1kSFspaJg_1796815202
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On Tue, 08 Dec 2026 10:22:01 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Is udp_tunnel_nic_reset_ntf() called too late in ice_rebuild()?
>
> Earlier in ice_rebuild(), ice_load_pkg(NULL, pf) clears hw->tnl via
> ice_init_pkg_hints().  ice_vsi_rebuild_by_type() then replays advanced
> switch rules via ice_replay_vsi() -> ice_add_adv_rule() ->
> ice_fill_adv_packet_tun().
>
> If any VXLAN or GENEVE rule is present, ice_fill_adv_packet_tun() sees no
> open tunnel port and returns -EIO, aborting ice_rebuild() and leaving the
> interface down until driver reload.

This is not new. Without the patch hw->tnl stays empty after the reload,
so the replay sees no open tunnel port either. The patch does not touch
the filter replay. It restores the ports for the parser, which is the
case from the commit message. Replaying the ports ahead of the VSI
rebuild reorders the rebuild and needs testing with offloaded tunnel
filters, so I will send it as a follow-up.

> [Severity: Medium]
> Should this check !ice_is_safe_mode(pf) before calling
> udp_tunnel_nic_reset_ntf()?

Will add the check in v3.

> [Severity: Medium]
> Can calling udp_tunnel_nic_reset_ntf() without rtnl_lock() trigger a
> use-after-free on dev->udp_tunnel_nic?

Correct. utn->lock does not cover the lifetime of utn, and the stable
trees before v6.17 still have the ASSERT_RTNL() in
__udp_tunnel_nic_reset_ntf(). v3 will take rtnl_lock around the call,
the way i40e_rebuild() does.

