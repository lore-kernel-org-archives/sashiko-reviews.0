Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860439;
	b=c2v2NS6opUMoAXXz1LpnPvBLUQUO8hJHzgnP095N+QHHUu0T/RMKykY9VlCNgY6rywv2
	 Dgb4m1igVzm8Ra5iNRmQbAWx1pWt5Z/3Dm5H+WpEK7KCbBuIwnFUIPTiSBLMjolzp4Tem
	 syosLw/iBVwDcBwd2gMYdCXauAW5y3CaW9NdfflOF2xmDv78LxxSIm2Dhx2JUhKk0hTXG
	 ZCh9l3nV5l32WiWloBScmnSu+RAGnXUJyLFgkqX25OJhH6B031rtItKWMeKnNaq0g0iY6
	 /Z3UnROeV4xkO7ecaMZqMLKFkSJMORlkbHhVKo5MGzly7wTdB/5EfVlXCGGGuZDi7Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
	b=RUGANoHCTR6SnetR4UhI6CyuqorejRAioQ0MBdv4Ooou1OxD8RYT4BGKbUAukZsQo3B+
	 Xt8d38fGrfSoDIeGWRx4+DflR3xeqHKt1rP/uOVaI4RoUMIXshg6qxZxXpS486+uP0ZJ2
	 cnt1TV+RmPHC/W1lktkTXBGZA6dP1DpUIsXyym6gDapJfU+ABd2oa3BCgdyhaFy86XgOO
	 BXkDxjYkA5krcA+MEe32zYIiy3jsWPgDhvwE0oefrbSPDzKN7o0NiTdeEp5EPbRjINnfx
	 /stw1mToVFGwMswObnIroCMLpNisVwPjv5K8eLumuVQ9Gqc29q8lXLPvR9ZjiyyA/Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B71oI17s;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0573D606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0573D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B71oI17s
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab8b4887d4so992356b6e.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860438; x=1797465238; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
        b=B71oI17sdXXVRXFzwErvnFjd8VWyaL4pO1iurqMVdRObTc5GMyAynlWeKuT0ECDRDh
         FiiKUut9I4bk7CkM4U/VJG1stMcgieEykJmFNeaGYMbsG1rYnRY/H/G/oMyOKALILyPm
         Vn+CUySZSTRirYrMVzFRw+8QxU6sS2PbF4kS3ahRNMWNapNo9ENA8h6WkZ2qyF0J4PJ7
         gKmOWMeMdgEtGi8flJ1IzvoKGJuoCetYGDjuOAXG3Fu4w1b21h/4u6tbAc3d7QCH4aEM
         uvIZj+QIRvBEMIiBLSxOFKQRo5nDOJ60WE71RdeAFsj54+9PRHTdHGJrCP9KPNOO8FkV
         QEEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860438; x=1797465238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
        b=k7u4Z9HZR/D8Z5Eqe3GP6Huho3Nr6qpGw3rZQ3jalhYqThKHD2O/3PnKX17zaci8+b
         mnMCf99jFWvrxnhweGpU+RJ0grdl7aR4qPZCtagB65txYPp/NwZT84MQ4139gM7c4l8O
         6TZtiwUa5dTnpS1vjU+6OB9iiWJNmFU71nCoCHcDjg5Ce5inAPz9ILBTrSjEBlSP0md/
         kFaz/G7ChVQSCOcLVWCXgDaseM3nUOiBjVlChTPu0qCyS5AeaGCPKUohYbVf3Fg7hDqV
         0l+RjOt7rHUi1w17JpvZByZrC5spR7m7Vm6H7FDJUZSDCeFSvN1+zRN3j03NibqXTdvZ
         9cvQ==
X-Forwarded-Encrypted: i=1; AL+hErEw9eL45TV6TzBaBiFgKazBkw4fJzVUS9/yM+DNue99Qz2pUdRBCGjmRbTHNByMdccWNV/fFDKaug6QGb/SMOY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEwL43AnxrB6k20o6QrlHtNZv8kmdiy/EItimWcP6ndGPvcMuU1
	obvxqd7T3kX9mvF3L+GcnPuJ230uizS3jyLHaBYdmQ68/UCndmxy8k4G4pIpFn4m25GbTWsGjhZ
	GohVkRHvKXoS23RZXGbvbzbrYtw==
X-Received: from ioyy19.prod.google.com ([2002:a05:6602:2153:b0:9c7:7259:cd7e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10ce:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57f93f4ffa3mr4287771b6e.45.1796860437622;
 Wed, 09 Dec 2026 15:53:57 -0800 (PST)
Date: Wed,  9 Dec 2026 23:53:57 +0000
In-Reply-To: <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com> <sashiko-outbox-257655@kernel.org>
 <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209235357.2232994-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>, Marc Zyngier <maz@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, sashiko-reviews@lists.linux.dev, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, Oliver Upton <oupton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 05:48:55PM +0000, Wei-Lin Chang wrote:
> So either we take the potentially O(N) scan, or allow identical entries
> to be inserted. Both are not perfect, but other than these options I
> can't think of other ways to deal with this unfortunately.

I see three options for patch 2:

1. Custom augmented rbtree insert on mmu->guest_s2_mappings, breaking
   ties on equal nested.start by nested.last, canonical.start, and
   canonical.last. Keeps dedup O(log N) with no extra struct fields,
   but touches interval_tree internals (__subtree_last and rb) in
   nested.c.
2. Keep v4's interval_tree_iter_*() scan. Simple and uses only public
   APIs, but allows an O(N) spinlock scan if L1 skips TLBI across
   distinct canonical IPAs.
3. Drop patch 2 and take patch 1 alone. Avoids both tradeoffs, but
   still allows identical duplicate entries on parallel faults or
   -EAGAIN retries.

Marc, which option do you prefer?
