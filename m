Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242154;
	b=R0zL6/StPLwgUkF6VxuvQGHW6e8/BYBjcXCpG8c7NX28Ly5AE52KaC9XdrrJQNFkwoJ5
	 oY9SsLpQo5t8SP8NDjCypF3Trg15XdJQuY9WR0oF74aqCmT9kvZugN49xJiSIVLuL4trC
	 j+PrtsZcqOB0E0nrAz/mkmyFmcdp5x1Iwgr5pPXA80RtUQRan15fv6n97UcFKncadyNeq
	 Y5C0zYsEQH1KW/XLVQpymabvIFjkcUt1ORH5dFihoAC4aK9qZ9awJ3umTiSV5M1G6toPb
	 QJ7LYrqNnI1AbkPBYoaEdvZitWxUSzH0B25gknwX4iZ2AcP0qUV2CDvz4jqrFQykGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242154;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aDT8+YfPQdzAnA6XUNO2bpo9LPASZK3f9fF18ztF8z0=;
	b=diCfz9otIw0taZ94TtjvYLK3TpwjtmuI1hkxcct7J8cP9lS1PNL63cjJ5TK5e72/0nnl
	 Ro/g5oN9Jg1+NDl4Nke2aK7v0C68u3lHMvelt7bwMe3rdMyJW4G09jqQcvHMbHE+oDPty
	 +Hjo2B+OJLOe8gXiVPTgPub/rHvpqFNje37FIAljsTimdblHfZAH5R/HA1B7XheeTPSL9
	 0v4MdLqQzhLwDUPJsJUnvXotUw0F16bl4tuMLpgx0OyfMdgdKwFUU2VOXjAhgz4WyITzX
	 CtmNueEDQ8dXEjYiqZwuoVFHjIZtpKcBjTq1dBHSRXf7+tc+6UsOLgdOXkFqsZev/vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXPjkQFN;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC80606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 09:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXPjkQFN
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7aidt6LmjNAFuVFQ8EyN5lCgvlf7GZN04F/y3/mLm5M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797242151; v=1; x=1797846951;
 b=MXPjkQFN/Txx3nwI+c638YwZ2R5DRszSsbo4cYAvlWGTuL+f9sxv31CpC00yhwzuVIxcr3lD
 ZTul0KTRM4cyxPNNCgTxaYlBovSfxB4AW1tOJgFKPIbrmJjpofyYT+q3OYjZqO/J31LVp9FzumB
 /t6uUFQbSW4Hut2dh5Hg4fek=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1fca4545dba2b17b;
	Mon, 14 Dec 2026 09:55:51 +0000
X-Mizu-Trace-ID: 1fca4545dba2b17b
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10344e87.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 01:55:46 -0800 (PST)
X-Gm-Message-State: AB4q+uFnunMknChJwRXzqaN2lrMRzzmYr+axYVPkuTaNHi0p4nuy/Kvz
	EcA/Pq8t2cZ43/3QxOvn8VOLOqNMz6pyEISzZTJQ6zS6pMWF5cxnudZUb7svzgMDuTRbYj0wbLD
	Xgtt/7GyaXN4GYJvXXLHw6KiMZSbf1GFXnus8dx2A
X-Received: by 2002:a05:6512:1048:b0:5c3:a525:759 with SMTP id
 2adb3069b0e04-5c513301abfmr128384e87.31.1797242145587; Mon, 14 Dec 2026
 01:55:45 -0800 (PST)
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
 <20261214093625.3652669-3-fuad.tabba@linux.dev> <sashiko-outbox-268211@kernel.org>
In-Reply-To: <sashiko-outbox-268211@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 09:55:09 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxWHezpL258xH1GeftEnsg5P_1e2LvbbehOMxwPGB0N4g@mail.gmail.com>
X-Gm-Features: Aa3M54rNY9fg0_IkRw5-Am3W__QmboeiJ5Vl7tcArra8t2LlIWkLtX-CFjxOLOg
Message-ID: <CA+EHjTxWHezpL258xH1GeftEnsg5P_1e2LvbbehOMxwPGB0N4g@mail.gmail.com>
Subject: Re: [PATCH v4 02/18] KVM: selftests: Allow arm64 tests to create
 protected VMs
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:48, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: selftests: signed %d format for u32 shape.type in
>   __vm_create()
[...]
> [Severity: Low]
> Should __vm_create() also update its pr_debug() format specifier for
> shape.type?  Now that arm64 tests can pass KVM_VM_TYPE_ARM_PROTECTED
> (1UL << 31) in the u32 shape.type field, it reaches:
>
> tools/testing/selftests/kvm/lib/kvm_util.c:__vm_create() {
>         ...
>         pr_debug("%s: mode='%s' type='%d', pages='%ld'\n", __func__,
>                  vm_guest_mode_string(shape.mode), shape.type, nr_pages);
>         ...
> }

No, that's an existing debug print, and it's compiled out unless DEBUG
is defined.

Cheers,
/fuad
