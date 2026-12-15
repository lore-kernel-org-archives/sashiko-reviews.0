Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374754;
	b=yJ+MKzAJK7N2ptz1fAHmqPQZuRcIjjlvtuEy8VUVnuXykESmJfrTq7DSHCXQoSj8FhUk
	 wDdSlirB6gVgbYF+cWGmdl4y6WDdmYXeplbnpG0gZvO0I8/gv3cxXuaU+ouNrCzIka+dN
	 0duGQSRbMt9YVaHu6XnJSInC0w9awOh6RygAgrC+P4YkDMMJq79Fat0zvsaAJakBwoYOw
	 lkisukwszpx/RNbXtC8ZG0MutCU8pk53W1SMWLUEd2+dvFZ3GtJ/pzbNch1SqdKH4c/Fk
	 LcRrVi/o/UpbCo4CP8vLJH9Yl2Tq2AOsd1VGo88saFYmQVgzERZYOCBxV0bOm3Dm01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GnF+vZszxm1IBx0v1vohXVVDs+/T1Dk/PekSgkHTqN0=;
	b=hIlhRY4gCZx7sWX/vUBBro/Fx8B300r0Lv67gP8PnI4SkOdVy+JnaGZRomRrXHl/ebs/
	 0UmqXr0O7q9O0JvVMlA9nZy5QtDboUk+sNRLFjqymlIGMI/QwkpXIS+R6v74t2DfRqExZ
	 8xhvO2dO023VtOohG0Xv6c9Y1HIN8JL1rt0HlQeYQmN1Cv86/SfB9tYVwvjzPbh67/iuz
	 oPfwJc4hDL1dy4C00d7ENC9oi7N8e3cnwTyWqZ8315CGSMxlXso66nJ414MfV0EYPPqvu
	 nFmPzCZ9q36NvZ8zsSv/D3+EwFs9mIychU8JR0hypThkQQn0jLrkx2nLbq0Xd25sqjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="UgzJKF/T";
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA96B606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA96B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=UgzJKF/T
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so560631a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797374753; x=1797979553; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnF+vZszxm1IBx0v1vohXVVDs+/T1Dk/PekSgkHTqN0=;
        b=UgzJKF/T2pmuwfVhAwGw6uf47pvDtwLed+E5H+CpaJJ2mhwb6IOBgDqpVqv/yhuSHX
         90Cdh73p12Mnh0exrDgUqYkxMNZcOWZ3yxtcyx4O1BiMhiN1BJBgxpkziuj6qmIxkxqk
         dbocZS/4MhmisuwFaotxCeJqFPXZ70gIXjSIEtDJL5DLB8LdINqLpCibpt25QSTG9kKP
         qnLhWt+apJOCgdKnHSIJPm/pNgh2P8Iu1ByQyLYNm851v2VmcODmnLD/sVHwmZEnsXFy
         MyFuPrBdAG4t+CBQfnGrf0kWkMHg5gt1uuakropFRiOMoEvLfLMlgNimQtrUx0PIkHoe
         xZjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374753; x=1797979553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnF+vZszxm1IBx0v1vohXVVDs+/T1Dk/PekSgkHTqN0=;
        b=iT+xkO10n6me9WkkoWllpd4HPND5zaUTNCHOGRDon2VkIaJhN4B0r/oXi7u52icwbm
         v+qU74qnr0eUK0jSKidFmr5sJGLPvG6K+545E5VouKW7GTjUAvV9+DNizYe8uy881s0s
         GqtBLYQKBGC6d5x6Gfb9iLuUaVvFi1qvOpt1iKUdAEK9X9Zd/X73K4dngl9cPB40psuY
         XdGbiheFHOjPC3JnEX52Bvm5sQ/yDn3mCfj67PZQdWU2r18N9Wo2GM/WqZNsLs8jQgmn
         O8fICrfBKEExiDas9uVsb1LAQVSX4nRzBqagLM/Xc+le9Fn01A+LMerBP3myLTW4fIMl
         ScJg==
X-Forwarded-Encrypted: i=1; AL+hErFEFfqCge6HDMc2MRjvIAkBGEqO+RXjU4+By4herVKOvDEArU2GdHZVWSQqkvUld9l4dMekLdFPy8dSRa4tcvQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZfExuMD2Ty3A0X7PFuIoOZaZtmcp/cHMmnylQtY2TexHklB4Y
	ar53fGjeA9MJmQuQtpsVLHGWb/gyS4MTrOAQh++jZNqrPIo3y/7lI7EPhDIJI775A/zuT/FIvbj
	x5Sp7QVypXu2xUXCETYNTOIn3QyZNIX3CutHp
X-Gm-Gg: AZFdTZfR133PwXJw343n/sUb8HSm2KA/yi28k0I849Zw+tJPKZy/iKJ6lTXpCivHIlt
	RWw1CdOmX/BzOUbLhOcbtimOuzBz2MYjvnQwEtIENCp2hh6uaWmT91eo1gma+8S/qQeS1E0WO0R
	sqwWokqChFay8GA0AyOslQpAjipFTuBMhc4KYmNIRpzWHcx1azbswTZLVBqIS5fFUPsevhvg6k9
	BQw3PuRcJsAj5mluxT/pE7obBOWVVsLc1lkIYoyvThn/g12iW1R5jJxqezM7vtI/roLL7rxp+3H
	zxq5F8+GCbYNtdk69yhg8suQzO8wBItuMbuaZyembnaPTCShywDJCea1LBSRquaoKvcBwAJZnDF
	op9E7ec9zzFXKEzakLGEY4G/aW6mRPv2zGP0DoDFEEXFvIwEBQA==
X-Received: by 2002:a17:90b:164f:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b94ca6979emr60243a91.63.1797374752828;
        Tue, 15 Dec 2026 14:45:52 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b943a3bce4sm504483a91.6.2026.12.15.14.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:45:52 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 20357341666;
	Tue, 15 Dec 2026 14:45:22 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: sashiko-bot@kernel.org
Cc: linux-rdma@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	tmenninger@everpuredata.com
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP route lookups
Date: Tue, 15 Dec 2026 22:45:21 +0000
Message-ID: <20261215224521.3840657-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-263554@kernel.org>
References: <sashiko-outbox-263554@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> - [High] RDMA/core: addr6_resolve() breaks IPv6 nexthop-group RoCE
>   resolution

This is the IPv6 source address selection problem raised on v2. Ido
confirmed it has always been broken and will fix it in net-next as a
follow-up to his nexthop series.

    https://lore.kernel.org/all/20261208144734.GA1087364@shredder/

> - [Medium] RDMA/core: sport in addr4/6_resolve() diverges from iWARP
>   ECMP lookups

This is the iWARP route lookup mismatch raised on v1. The drivers'
lookups already disagreed with rdma_cm per destination before this
patch. Leon agreed to handle it separately, and I've reported it.

    https://lore.kernel.org/all/20261203201026.GB31440@unreal/
    https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

Both are described in the commit message and the v3 notes.

Leon, Jason, I'd ask that you consider this patch despite both
findings. They are existing bugs that are known and tracked, and this
patch doubled RDMA read throughput in our testing with ECMP across two
ports. If you'd prefer IPv4 only until Ido's fix lands, I can resend.

Thanks,
Tim
