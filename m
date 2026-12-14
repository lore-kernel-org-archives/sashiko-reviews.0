Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242465;
	b=tgbqzPg5ukdduAzOEJ5lLdrIISPDX+QFij/VBMwocQ2JDxRY40QvR5dZRqI9A6rOFDk2
	 CN1guafLD2X6QQR2TLmZ7QOygy7kdeiZdJrUnt7+nmfbhhRS5nm/PWGMmTImpZApr1qan
	 FZ0eagoU6cC9peTvlzS58+VGDROVj2q67LNG4PQt8k+wriUcgelf3EXHOrKBixH0o+jVO
	 KTDsSF8vPNqDDLlFuiFlOnvA4EjJellkAAvpyu3YAzwgbwaQkK7U/PzItHNrinTxZuw+q
	 PL5JFTTMhrZ7biHP8mXiJipiTYyC9SfEUQXcvG4vwGIhmVtpZIhspTObPyYEL8SCZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3leof/a+DCE76ov8D5g3qj9Cd5S9iLO+hl3m/sFmhww=;
	b=t8Rg8v3k9doLUjrxqamD5t5nOxpLHJBOrhvCBip7kgA5SOmisMhAvqmqN1DJDAaQlMgG
	 BUhXfqI+SUkwyFnGZZElAYV6pGhPPfFij8xHRyOc2LfSNvFx1JTx/d0B/KX3ejbk8TNCu
	 y0NtVfIhYzVnF3NkXf519arHYG6Y0F0XfDu9J8QSkFbidKiW8sL5Z0swZNn3574MMtDGV
	 0ra3ymO+S7Rp5rWkZZmOTdL6c1BwyqqQK+mQW+HhWcrEZyO5s9cbyjvs/FmdWhqrxWMFg
	 0EFe1rs8txrExYjirHv968G8ikqBeZxbVQbuBgJUIsYO1aJx08Q2cip+7MKwbqZPocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=udpa2oWG;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3374606A33A
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3374606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=udpa2oWG
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BarGHwLxxxqkLTdhvXu4xteJFzwGQ3044ABFlK8tkIU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797242462; v=1; x=1797847262;
 b=udpa2oWGAK5ZNpOVb1e+qwiBvmWrj++D/EWOuMpkUjfaBby+u6ioJfTyqHUD3wBGwMaKzbLk
 rcxzwT4RD6uGCf6elfJXraa+ZHnx/GTT/4kE+b3UYRSxH/9yskUmQB7EHQFB/oCKumicYpspXDt
 /IK2lVnwqT9lADjaelxNdV3s=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5a282c51004d1029;
	Mon, 14 Dec 2026 10:00:50 +0000
X-Mizu-Trace-ID: 5a282c51004d1029
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso9384e87.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 02:00:49 -0800 (PST)
X-Gm-Message-State: AB4q+uHFosT4IjJnV/PWbE1xXMkM2UKy0d87mEV3fRayoasAMSUf7tXU
	wuev5Y/gzTv/CZolC9dI2RLRvvf1RQiQD82DN9HkzjRnkXi8H0hIPi4iHe62ODDFf4FQY6q4J6X
	kcEra/9wzZFA3HRpivixWF5B5iqMdIYXZv3YfIZ5N
X-Received: by 2002:a05:6512:31ce:b0:5c3:8561:de42 with SMTP id
 2adb3069b0e04-5c513379733mr117429e87.26.1797242448777; Mon, 14 Dec 2026
 02:00:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-15-fuad.tabba@linux.dev> <sashiko-outbox-268238@kernel.org>
In-Reply-To: <sashiko-outbox-268238@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:00:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzaONr1WNAYWA7cuZ+vL0+shu0LS26UJzLfKHz=Ay5cXQ@mail.gmail.com>
X-Gm-Features: Aa3M54rG8wn6-ZQmTNXVm_AfIVl7wFbYXgy4moPdeYtTJr9qHQx6309S9jMOwf0
Message-ID: <CA+EHjTzaONr1WNAYWA7cuZ+vL0+shu0LS26UJzLfKHz=Ay5cXQ@mail.gmail.com>
Subject: Re: [PATCH v4 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:54, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: double munmap of DATA_MEMSLOT in
>   host_munmap()
[...]
> [Severity: Low]
> Does this cause a double munmap() of DATA_MEMSLOT during teardown?
>
> vm_create_with_data() registers DATA_MEMSLOT with
> vm_userspace_mem_region_add(), so kvm_vm_free() -> __vm_mem_region_delete()
> calls kvm_munmap(region->mmap_start, region->mmap_size) after host_munmap()
> has already unmapped it.
>
> If an intervening allocation (such as in pkvm_host_locked_vm()) reuses that
> address range before kvm_vm_free(), the second munmap() silently unmaps
> that live mapping.
>
> Also, when vm->page_size exceeds MIN_PAGE_SIZE, DATA_SIZE is smaller than
> region->mmap_size (DATA_PAGES * vm->page_size), so host_munmap() only
> partially unmaps the backing region.

The second munmap() is on an unmapped range and returns 0. The test
doesn't map anything between the two, and DATA_SIZE covers the pages
that the guest wrote.

/fuad
