Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815210;
	b=vpMIHdAeRKGJDrtGfdIyMVYxFJFj6kSTgczfbupe+GVs0+AT0y/US5Otp5ZsqCHhmfJM
	 WqH2tLsmhPEfSJsRrt8uVVAaEm0ZBosq090N0ajfAK/XUvAQEbJK+UdDdyOEptANOIgMt
	 L0zfwTW9kCO3+fT1N2CdchfoZSeI8Z7Fm9T0vOLyRLLW/TP2X9jqxtvFMCQ/ciy8N/rsV
	 H0kjODw34n39cltpvqA8gVjwK6laT6pFEIuDGVvaR3mDcpyGUatvGjr8n9Y4Gpu2WqPSj
	 6XJTFKDDuKbTWR1Kxf02Am6dY42ovCC7TSDOYKRzL5+jFR19C7Q+9CSnrdhkcbs0gyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815210;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
	b=ot460QxZH17Q0mEGk3NfGfwXRgQM3ZnFfq8TuOYAfP/C571ESXzz1Ybe4JJ0qeAQZeM6
	 rxOJ0M3dwmI/+GN7Cgpj56wt8UI000DwkWJOu59gQ+N/4PqaKl1UG4PaTdbN4XNkWsMeN
	 UZ4s4OOaqStWBEcHoIaeTvW2Z88V+lfVaHKw62m/rsqTR02GIAANihJMQ41MtuW8L3Lq2
	 jx2RRby0xtuRpyqkGhANqcN+ADPosjPfYMWepCsxEqutU3zRHWer6x8T+jj8W8yC5IARh
	 4DTDGp74AQIRBNZEPQKUXfii+m/12OOkCU66EnlrxUVDmofumzpaBiC9Lfy+e1msQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ciUTHSqD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612D4606A681
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612D4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ciUTHSqD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
	b=ciUTHSqDH+9h/C+FMCLRmjheyxrcpU9NNBxSt2qsDShzbhNc7yaNPcBA/fkJDWrGgJWN2v
	W8FjVLNhQON3gyAwkSED1tUunY66bDy4ztpwgf3NzlqnhGsLE/iTj3H34wd0hWXXMu8BuM
	v3w2nqXTG22tPqMjRbmiDIYJMW734Qs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-21-kfk4aslJMIm-zxDl0u4PsQ-1; Wed,
 9 Dec 2026 11:20:05 +0000
X-MC-Unique: kfk4aslJMIm-zxDl0u4PsQ-1
X-Mimecast-MFC-AGG-ID: kfk4aslJMIm-zxDl0u4PsQ_1796815204
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DFC8518015CC;
	Wed,  9 Dec 2026 11:20:03 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 92550195605E;
	Wed,  9 Dec 2026 11:20:02 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a netdev TC change
Date: Wed,  9 Dec 2026 12:19:54 +0100
Message-ID: <20261209111958.1145471-2-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256169@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-5-poros@redhat.com> <sashiko-outbox-256169@kernel.org>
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
X-Mimecast-MFC-PROC-ID: sF0bpFM4dDyYXVCQqquzpn7DcfbMNq2VeAoXXTpZroQ_1796815204
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On Tue, 08 Dec 2026 10:22:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this race with ice_vsi_rebuild() freeing vsi->tx_rings?
>
> During a PF reset, ice_rebuild() calls ice_rebuild_channels() after
> ice_vsi_rebuild_by_type() has dropped vsi->xdp_state_lock and rtnl_lock.
> ice_rebuild_channels() then reaches ice_vsi_cfg_netdev_tc() without holding
> vsi->xdp_state_lock, rtnl_lock, pf->tc_mutex, or rcu_read_lock().

The race is not new. ice_rebuild_channels() runs from the service task
without RTNL or tc_mutex, and it already walks the Tx and Rx rings of
the main VSI in ice_chnl_cfg_res(). ice_vsi_cfg_netdev_tc() was called
from there before the patch as well, the patch only adds the loop. A
mqprio change during a PF reset with ADQ active races with all of that,
with or without the new read.

The ADQ rebuild has to be serialized against ndo_setup_tc. I will send
that separately.

