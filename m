Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517551;
	b=f8hQITqARYoTYs+UsYFYwzIOgs8wzE+AZRN7P4R8oD7/fadCx0KHRQV0l/w8Kw63eDXq
	 Et7uAofDs0wBoorjd8FosnTluK2/vpB7ry18IB2hl/usm+9RWG+yMExr3Ox7L6Lm49J95
	 HKo1rvNLHvghHWNJ2AEDgTzXAQD+vtFAqDvPLF+eaSq1IBdJBio966ZBYopybPBVIvZB9
	 xGpFUGhr/m3CyGpRR38mAPGvMB5s4MKpkHr9vcB1fxNFnSoSAGppt6VP6fD1CCzogT8TJ
	 HNg9CdGp3UYS/sjh3bb2j7gL2BeooVn0UG2SlHzzRrY6dwOEuVi6rohwXDywoG0Iang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=11jSdPJ+hR8H9NAQvQBPRgvanl7cOU7/dBUkDVbsjGM=;
	b=YmLOOvKHipyQcBhu/trkIhDaxvvi42izFoenbV3QQpmZA4d+Y00XOvIi2SeZ/dpMWkjA
	 K9IRLhvRzd/j6lzIUrNRy6f1feUx1qk/pgnIbC/NRiJC0SDWB9ZBGvXtU5ifdRhngwkUb
	 3cAC/psSng1dpu9yLP2DruQuG9m07CzUw+0l83DZinhb1hhHD6TqAZ7zE+nfwNScz4vIa
	 YiRB27AAZkmfCYVGhfbG7TYcNiGzzoGzuizoeY1+cj5982WYypF58GyaW8v5wNX2eS2Kt
	 9lM3F3zYT4Uk5SYkASIikVtyorORstIS8KEBoglwxc9ZWLbbxNJzdi052PFOwJMos0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=nxAm5Bc6;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67971606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67971606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=nxAm5Bc6
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f0464dd6b6so4990515ad.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797517549; x=1798122349; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11jSdPJ+hR8H9NAQvQBPRgvanl7cOU7/dBUkDVbsjGM=;
        b=nxAm5Bc69MmOp/Qu0D6Q2EWDJYUA1ND+KxBSArT3tiPt4EBHf1s3bmUtEZbQ7/aN9F
         u7FNRr4iUSv1VxjKRXQRGlqJTv2bRON4ki5epx0eWduhu93qXQtVuwVpn1ixUD8ucgaR
         tZwR7SPYo6MVjLL8+hdK/GiUXYAJocjOvmHgRliXtncdR703mYnVWJEUSmQ3C9JWLimd
         lLUnUKOLwwrmVqHDNFHruYmKpGsSYW+zqpL6CXWQnClr/hzQfQ2ugt2fdbgWeUl39wTU
         WtaSXaRA3PjZMh4dv2D42mfbBLFT0I60q2WsfXKSvr4jqn4+0qaTYyVKsG7bH26enbX9
         T/Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517549; x=1798122349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=11jSdPJ+hR8H9NAQvQBPRgvanl7cOU7/dBUkDVbsjGM=;
        b=qIIEMHJKvk7NqzHEzG9zWJ+OD0hZMthfE6JPz9lPSqUM83ULpnJFmjDpIBnTEdeTzK
         1BzGAb/rkDqQ2rhoWe52jrJGuSgT4wEzIJvmgMB0qKttukLh4Cu22UqnXelb9LIDEsF6
         3KJknJqCFFX2kuoG2HQhxuDOzPezcVthAh5VzazVQwfqjsYMOsNLnrla601ElpJSGADx
         gkUF28UHQkdVzVUV5HyepUpWPz6k5FTywyACxv9MZkGqIGi4bwKH9X4cBBHsRea6/wZa
         l1WkhrqhtV1KFqeSVbVxuq2LVuu0IGZZVsjrp6hBdlQz3SnRKyy7KESC7sS8oo2GntQ5
         R+vw==
X-Forwarded-Encrypted: i=1; AL+hErECJnFPehWeZtC2Umqyobk5jb/tycs4pii3A+qvbVwLx3m0F71/suqZr3BoRC98VOkHf5Dmr2K3ub/2T+xrWiU=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+LZhzC01kdWC1LFWJLzrv/Xo886jvftYYLOAEhQRC56HXZ4ez
	nFSJ18KkO0ipzFhD77zHzI5u13Or5VQOu11pU2pKmWOBahbL7EzbYOhcAJCU200YKsAsUZCN9ls
	WPvBj0kkda3sRuZLW/cbo5ycneYNtCjvfBrpe
X-Gm-Gg: AZFdTZfjb6ngkbKHDRhQVGX1w8nU0xOv7k+5Fyj0U5b8i05cqSg4RhpDMFaM8yGuvB2
	wJmR/eIa4CxFSeaaRdW3RGZzVUOJgQOVHmEd/TyjmvRBbVGMQjo3/pMZIB86pc6EKippCo0PJk3
	X64FK5mDWBJHyyPdvNtIGA9BiJ3Va3kSfLXwNdxPsBn1qVBPa1qnNigBRVGUg7ytgcVEolaa+yv
	+6J+suyLT2alP5628Y0F9zvJXzInVdewSYvunVoYMwJ+FSI1LwkkV3oXpE8+27fPBaYGFtWTbe4
	/AWQ/joAYiTzfOC+pcwiC3pGNHp0GCG94IGNBYqzu2W4Dd0gjoVfGPQqT0ZY8E2+dCn1iP8PRW1
	4BLgRAPBtyqS8sY+zu+YdYCXwiHUMe0IAIguHgkDJXmJLpG+tJQ==
X-Received: by 2002:a17:903:384c:b0:2f4:fedf:62bc with SMTP id d9443c01a7336-2f54927302emr19509335ad.50.1797517549449;
        Thu, 17 Dec 2026 06:25:49 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509cc712dsm3852025ad.48.2026.12.17.06.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:25:49 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D0EB634068B;
	Thu, 17 Dec 2026 06:25:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	tmenninger@everpuredata.com
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP route lookups
Date: Thu, 17 Dec 2026 14:25:48 +0000
Message-ID: <20261217142548.771249-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217141839.GY32164@unreal>
References: <20261217141839.GY32164@unreal>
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

> Given the number of AI findings, I'm not comfortable accepting this patch
> so close to the merge window.

Understood, thanks. I'll resenda fter the merge window.
