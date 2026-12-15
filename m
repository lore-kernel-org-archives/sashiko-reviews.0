Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368013;
	b=pFqxILSrd/IM4QnM8lMl6aERdO1IaPCbMfbXupS819sOB1ZPMTa+vn/z456tzsBHLdaW
	 tdE6BJXTx79pKl1KFooXoIry/5fqCd+Yw0YNuZcys87gZsX83n1lFHg4vmWmxl/5nGaDJ
	 4kp48oA3ukCQ6bAYwSJu7Zd980962Gc+4dxcy9Bpjy0xRBFh4BVuA0hAXwb4QM8FBZKSb
	 N27iZayDCWmq0XWxG8pz2aftiN+r6d9kjGiTVpc198zL0eXM2HSRyUh//Wb6+ADHqL21h
	 6cWMRqbRi8F4KMCRSZZkV5RBTzXwMt1WD5zJ+8Zie7FnEXerAaPf689aufBAd4zZpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
	b=Ssv+S0u1MGMAevNGuGYEyMY5CtEpPzp/SoO2lpEPZYddggOLkmRf4mmWFpU7rgKcGqhT
	 A+hjnv0HCqskruIyPgkyDp/oRMviYHO0AScyViZzMmytTpshVhubUNNJLXtsZLwho5J2T
	 4cQk4sQhRUuEWY135PSB6h+ctjTGmoMdZcJjw39yYQlSZ69C9TStUjs+D7ffHgqucvVzO
	 c5judpcDfCl9MqRdlWfXUgKolcwCbwRYOsLZ7TYfq+l7N5dxYR1sS7m/tMYGnmeN8+NdE
	 LbzCjrfYzqzz7IAGG8+Os3QtiUd5cH13F44AL3dLZCRUahVlE1WMia68wze2yUVl3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdTbAlfV;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187FE606A337
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 20:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187FE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdTbAlfV
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b16539e0dso1614702eaf.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368012; x=1797972812; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
        b=AdTbAlfVaSY/lfH+O7s6M4ZbicIv1uSQxiC6gjeArVzw5n8aH5ADScoIFYgKqVOtHB
         dNyLhE0iJ5fu8a/3kuFhWOZfxK79NNEWHWW9vMThEZ2weQs+viIg8/g3IABycjao4BOO
         4OpHoz23zT1ZSrKyi0LD4d1Q+lOuOE2FytNGXsmY6j6/5DZttaz55WPAK+Mf5c08ZFDc
         Obyfpkhhx39m/s+uyjAr4sIXTr0Jhxecd4FhIE3gZyu1VMQZzjWdMTw0Okrk880KlO0t
         ehnMf0+uIuPRrvDXhvN0xVMI5GJhkCQ3fkYoYeeSgnRf7mWieFKgSR60yWJ9HAp4IvT/
         1xMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368012; x=1797972812;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
        b=MtjwePziD9bDTVkmCY5cd6pPAluo0SGHAfUthsCtGn4i9JGoDgrKN0XW0PVW/PWOFZ
         DwrkxCbCpObDkd3usavaJDndQmrsYCEG19krFKYreojVTLXepm72rRtegSbvmVZB13Cz
         8yx8PvvHBGPSPIB/N+MpsBDhl0k787SmURnEZ7Zo02Bdy2+n5fZLVrpeS1N7E3DTVPko
         KlnWBCZiaBzB+vjTvkxXShwyXnkjIKXWIn46uAHZZhvjSgJUpI9KARLeBofYJLIzR/MT
         qIUXF/dx9dk0QUc91u12YD6LAKl42YshGASb3o99VCGmuyJde0SHK8fNn1szUU1S/BG5
         S7TQ==
X-Forwarded-Encrypted: i=1; AL+hErFbGOZDh6ogRAsTcu5vCIC2I99mmDq8vUBOMYN6NOZSJFUjtHIVSf3L+F1ec7BpqG6kkbXjDTOjGtDqhIHFvRY=@lists.linux.dev
X-Gm-Message-State: AB4q+uETc7B13gmfxae3y/ic187BNZGyA1q7IA+dvVzk628B297+B9NO
	y2slPvUK+NNRaeGkbrFI1hD59at8Vi+pDZ+c6wIaF/KMjZejxSpOQa9O4jBeBaHupfT4xV7Zumq
	88+kdikdaAZ3dNxR6O4HVEmqHFg==
X-Received: from iomg8.prod.google.com ([2002:a6b:7608:0:b0:9c7:a54b:cec3])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:338f:20b0:71b:bfbf:c524 with SMTP id 006d021491bc7-71f690b993cmr290193eaf.59.1797368011917;
 Tue, 15 Dec 2026 12:53:31 -0800 (PST)
Date: Tue, 15 Dec 2026 20:53:31 +0000
In-Reply-To: <86bj6nueww.wl-maz@kernel.org>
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
 <20261209235357.2232994-1-coltonlewis@google.com> <86bj6nueww.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215205331.2438450-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Marc Zyngier <maz@kernel.org> writes:

> 3 appears to be the least wrong option, as it doesn't result in a
> DoS. You can always account for the memory allocated to the reverse
> map and nuke the whole MMU if it becomes too big (for some definition
> of big).

Thanks. In that case you can merge only patch 1.
