Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798896910;
	b=vUp2+5Uo8OI/wzhnoWPGZ0lFZrVxBub9MIuTWPTV+pYJpvq1/5N21lBIdMQ59M4ajGEY
	 /VsXuEGexEJOIGrVUF3UjZdon33gnUn/e1IqKe85DrbEVU68vADMbFTnS4FCMzNLtoABr
	 gMgqC3nP92hKs4RXt8jpWhx5A50WU0lTR0+KCyD9KbsP0y8aLiBErJQD+Elx9q2zb7O3z
	 07G2guUg/fpqU++yJTOdYM21ISQ2BvEPh5URRTPnvqfpyYqSHl8SHm97CtKDayiW6TCz9
	 F9SNaKRru9n1aq+vybIHvkm9L7VAVpuE7Ee2snbpBEm2GzDNfoa+bAzvXDEW2klxuDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
	b=z4XREuhHduRhzB8hMzIIpO7QLbpbzihbnsLKklI4AL4JXRyFhiyYns1GZstDUD9BfQdC
	 S8tzdEIgwQskTY3L3nMi+CNhHi8jXjwUlak0sYh5cCCoYmqdX2A7wPUF5FzkBfOZ4ZT09
	 uQyDMyONvVoZVtysaIRBwCJNwg+m8n9S0r8c/k/WqHqlIX0SeT0Fkhk/blKxGelNHdBLD
	 Pmi6s7C5Do6DlljUfi2mDol6HE8+iJz3jEBjzuyl17f3RHMDLFA9w8r0+dnjPIC2ICJ9H
	 zTyHntdH2uiDnn7gmcj1QCReFItlPvm+50e/GUT9kH8WCXCs3CbkCNorU3zcXz93c5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1gevFPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F1B606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1gevFPb
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681e3bfaee2so7727496d50.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798896909; cv=none;
        d=google.com; s=arc-20260327;
        b=d22JdzTk88doQcrr7PaVymxHGP2697QQBVk6bXlCa2wBGiEpd5JwQg9tf9WphEho+x
         OKtPKGusD8YF748qCGEOLzZSPdAlFdjUOK9Jbt6UmpbupFh+3m7/rfFn8To1akGoBtmv
         c+3Juy5MaABzzuEnClANSz9mIKxEPHMQuMboAMT+45O9qdoMBcWok1uLYDScqh0j5x2/
         vtcqTecCq7MInBBrJDXkMCbVDJwTiTMQuWlntC01JnX7rFRtBgfjQtCTH7+UVtAjXjCu
         kVH4g7b9Zotoiry9Ijj9UmI2TTtYQaxB+7FsNDvZCCrq365gAX4/Jworl7VRID8UtKwl
         U6kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
        fh=YriQdl2X5LbjnnAYi4/QM2X/6MpOgfc+mGWKpf8Terk=;
        b=h47+uta7Ju9usOIShBCM4xorvq4RtQCKs6zIfExPSsJ7Cr9AL4XQkTubmkI4lfxavC
         AmNECdhZ21aaRvQnqmldv3hxDxCTQh5rYyPkGM/DlzhI0SzeF3MvlnQ/sHBA/y3PS70P
         s7Bk+YFSdljXsTSLsNp3p53RjYjUbdw03/XwOKX1aWFu93CdXKIC1w5I7sOaUWtYsvOh
         /mltxo7nrnKxdF1GVvmCtXiksa88SQmbdI4v1XrWHNLkAwusf60VY8waX1m2sGZvHeZL
         j3Yt2lUtiGN6jkFuMqIXVz4MvJxxd5d5gDTC/Lu+9Lt/mz2o8DaISXbh2ZLGip8j1PRV
         7VIw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896909; x=1799501709; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
        b=a1gevFPb+Hdp4IUaqg+BWZTNWzMDuJTscnmFRH8IfYs/aFrEfv+EiIYfiqr+x7L0ME
         Cp3iDVaoCmVKU7mkHdHQCHx28nLNnvXrjb2XD+cao37LK5h2YUQGlZo2JOUoEDPu6vgx
         FJCnx1wsZW8PHQk2TM8tFUIJ9wK7RaECg8wvNQ0X1g8bM9DVidYU7TAwTjZPw1kK+GKP
         IJNyMsUH2XsgbpGUPw374NDQYUZtTeKfiI4ccYdLc2gCdPD7ADi98PUbE1CyTU4RTGNa
         x3QvdUoljlAm68iUgmSQHiQlcm/5dpaf2kJ6NTF0Ne/zcauH15vboo4jT1ZXbMQ1QniU
         yF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896909; x=1799501709;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
        b=bC4E8yY0JBhCjnisCk+3vVUzXLM4+qlS2aIEY2znQKVTMFnCRomlKCLdGmIU3W4Muy
         k53GFBURO9/L11csbDo1o1c0mIz2AWSuCh5IoGbaxBIS01qA0VzO9IKIBSjOM65ctT/h
         bTG1ixBdcQXI1+m+IjIVXrTm0TJS3ly0jevL68dAAEN6xgFnESArpxfRMA2XUrhwDUJl
         cY0FuTog5B0VP7T6ZJQDxyjQN9eLVIcbIFhI3jN5/aEpA2WvctV1UXcNZ7XLH2z6W4Rz
         MzavR+7+eUDhgWWmHbdX3niJ+Z42AsBcZnaQEu5Cz9ColGdRUfbioI9yGJv+diGGGGeR
         PBug==
X-Gm-Message-State: AB4q+uGLdG4dTwRV7YBFqKk3Y0s9I42jlmJvzFOwkPZwe7+iQR6qmNWy
	KgL+zxV9Q+e/KHudGOEBshM7e3YUkmQJZYNxDfE3jk3eNBrMfAUsjXqwNU5luUYzozQcpbksQzf
	uxvqyCNHp4Wfe7rQj7Tvzd7xeyiTKMCgsaegH
X-Gm-Gg: AZFdTZd5poYE04qSx1V3fLCD8qC23pNJkLpyOvx90rYBkzi6fqoh8Rbv/vg4ms17D10
	Vx1jbMeWygoqSHPCFfiXoPpNYvNvGNUxKFvLB2iDaT4Z4iz7fyzub3LQWJr/DV4qcpUu+F033C2
	LYnq8eQOHLpyAmennUyrdouZR91KwSPYQ6N8Oo6Gbp1Q9r42a1q5J0J91VLdri56P7n/2h5sWMW
	yyVhon6hcJbgRzJ+Y0B/30pPVsMdh+F1WLztExD2mcqujKeQlRHQMhEBJ780yahRlc4z46QpWqK
	SL7HC2UAhsxyYkS3OCI0LgNsO6iqO6n7uTsCSZYNyn9TSmWHPqrZapIdrU4kMx9lJCQg5HXIEpR
	l1n4WTuqTOpXe4qw7dw2ocdqtLAHwAI8Tw4uAjx0aKDj3ufmpbFTAoTKvCKge
X-Received: by 2002:a05:690e:47c9:10b0:67d:b155:883d with SMTP id
 956f58d0204a3-68208a9d378mr6992736d50.16.1798896909395; Sat, 02 Jan 2027
 05:35:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
 <20261227-pvr-vm-bind-v3-prep-v2-4-fb534da51a76@gmail.com> <sashiko-outbox-289197@kernel.org>
In-Reply-To: <sashiko-outbox-289197@kernel.org>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 2 Jan 2027 22:34:57 +0900
X-Gm-Features: Aa3M54qDlkFnA4dSvE4-XO3Ava6sFD_mTwYeJZM-lT6-ClTAxayYA89AxMWTpIs
Message-ID: <CAKbEznvRmQ5Mcmbybadw4V8DfJm9vtMnAGKFp8S09PcoRcn63Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] drm/imagination: Fix UAF of GEMs freed before the
 MMU flush
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Does adding struct list_head unlink_entry here push struct pvr_vm_gpuva
> from kmalloc-128 into kmalloc-192 on 64-bit systems?
>
> struct drm_gpuva is 120 bytes on 64-bit, leaving 8 bytes of headroom in
> kmalloc-128.  Adding a 16-byte struct list_head grows struct pvr_vm_gpuva
> to 136 bytes, adding 64 bytes of slab overhead and an extra cacheline
> zeroed for every live mapping and every map or unmap preallocation.
>
> Since bind_op.unlink_vas only needs push, an emptiness check, and a single
> drain pass in pvr_vm_bind_op_unlink_vas(), an 8-byte singly-linked next
> pointer (or struct llist_node) would keep struct pvr_vm_gpuva at 128 bytes.

This makes sense. Not a bug, but a reasonable improvement.
I'll change it as suggested in the next version.


-- 
Thanks,
Gyeyoung
