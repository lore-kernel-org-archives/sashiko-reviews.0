Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946040;
	b=xDzU2e+lmT7+gt3q7mJ6HSoNZ5DNQ+vvs21Hg8PEn6gAI2wUj5sy20W721HV4JnNyYfT
	 uLLLUPkgVDhUb6OBFEUWGr1v76FA93OiGfrkzmW38Thb9iTMXJlzZnK6I9cebadxNS4yf
	 1WKF2cStt20J+p2XXRey7bIN0dDIQ/u2nqNr5u3fSnXECJvZ5MijVIvNAtO4g4cngcRV/
	 Lta6XHQAWHctdgm2CBHJBe0cfNCGz48Tus4piI+XsZBPSufzG1SPnbBulTGKUb+Nf3rxX
	 IALjy+l0EamSR9btWrkZUtWXFcHBRoufHVdHxIEpHSlo7Shfs8DESMffiuFF3GPAwXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946040;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=GIxXMCZwveDZMyuWV/Y3m+RTNTHDiebPGL9vdzkbRog=;
	b=s2rPRh8pu7otXr4MZdB/Lw5R1FEv4RzdRUp4pD/90Z8zBE++6+v2SaOyxYQ4keO+ry/Z
	 caMI+ZbXFaayjpEdnuZDclW42OUDrizU5tTRYtGXU7/R97bkJz41TQpTIuQUR28PqYX5i
	 dgS5bpBAPc4szbMKjcFVKqarmh7vkuSDl8apkTs15n8ggtBdeNZK5DF7F6Zgow9OM+R8h
	 Jlv3bIBqADJ9pQRQTLlJbOH2LrOioAhcMPVrUV4aM5VkyT1FJkXA59lVaM4HG9cH4n1yN
	 IaBoV2Gdz61Q/5MEv0MVMtT3l1rgdcdQ2HZXIFd98RFKd4/Km9eChxLEbfQLUHnmF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iYEYZDey;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DFB606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 23:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iYEYZDey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796946039;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GIxXMCZwveDZMyuWV/Y3m+RTNTHDiebPGL9vdzkbRog=;
	b=iYEYZDeyW0dlGjEJGHhQdwu3fjnt/xqZ7djFH0RWfAMY9HYkHCNRjcj4UqJgErs7HdtpOd
	MyhShD4dmN3aW3YBqnvkA9R1X/Qj3KFUPUM2RGMf5FpXseEzClXn/JxnWTcZmYpo3McbZj
	nRqR+skaqiE22IUaOgiqk4EtE5Eajbs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-499-NfRS-pw5OJe-2F-OjyBAPA-1; Thu,
 10 Dec 2026 23:40:36 +0000
X-MC-Unique: NfRS-pw5OJe-2F-OjyBAPA-1
X-Mimecast-MFC-AGG-ID: NfRS-pw5OJe-2F-OjyBAPA_1796946035
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B441019560AD;
	Thu, 10 Dec 2026 23:40:35 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E7D0C195608B;
	Thu, 10 Dec 2026 23:40:34 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 1/2] bpf: Add kfunc to read user floating-point registers
Date: Thu, 10 Dec 2026 15:40:33 -0800
Message-ID: <20261210234033.2616527-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-262181@kernel.org>
References: <sashiko-outbox-262181@kernel.org>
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
X-Mimecast-MFC-PROC-ID: LsERfQHkT7G95p9iZEibAcmYi73rmqvNgoqiPAVRQDQ_1796946035
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

> Can bpf_get_user_fpregs() trigger unaligned kernel stores when a BPF
> program passes a byte-aligned dst__uninit?

Yes. Some getters, such as riscv_fpr_get(), store through membuf_store(),
which does a typed store, so an unaligned destination can fault. ptrace
avoids this by reading into a buffer from regset_get_alloc(). The RFC
used an aligned bounce buffer, which v2 dropped. v3 will use
regset_get_alloc() as ptrace does.

Derek

