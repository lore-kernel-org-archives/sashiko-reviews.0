Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243753;
	b=3uQTQDJY91Jf/xrMs7ZBP9dbIVE/WuntstdtUpXHVTGDQzEPNUtGErM7GeGiXlGVg/66
	 sIpEV0tWEULEvO1sIW3EI0VcWnZCXXWziGZP965l/EiTJEMt9HakMRipFxa+aFDwH6lzS
	 KCtI6PAWME3SFaAqNUDi07SKDt76+kIG5N8zirpbrqJRT1obGeVMWr4xakGHd1J1jdqnO
	 /veODctBOZxr2CgquFEvoMKyxWU6egzJr8ja0gTjrlLUTuLd/GzgC7XvtlpMAn9ExiDld
	 wY5ZAsT4VtBqfeV+xYrEt/gWcD1ljkYdvMQ9pyj/JfEEI1HA/F8ZPp9Rzpwtg5oAGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7QYQjlhzxyBtJgD0qeQJidhSElsAq305RVIyVcUdmgo=;
	b=niLC4T0xs1cZ9BM7T5cK4XxGG+ssaJR8BT5z6AUdu88GdM2NGePqUeHn4lDIYfh8auDQ
	 yMuel7CfSujwut0FEzxEL0IvtBdS2VJvsp5ZkihWmd7x65jy4zad0L+78YlpKZTpvKb6s
	 KS94Lzi7DK1heUWkBIl+4wGRw2zHT/6pidxV6osDCe3GcRrpNlCs+Jb7x0gKQ/98BXTus
	 HiWNuo1ASHVrKxa1JiIUQJeL4EkoO8O4C3eeDu2yJELLKMzJyKlRpMBBTu1aN4zgY1DiH
	 aAMhViU+/l9MVttwnEAlY9XZa60GySJuyoG/RqJJHgG/bjVBONQh5Uuuj7Xe6V0Fa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DZVCRIV3;
	arc=none smtp.remote-ip=91.218.175.88
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6A4606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DZVCRIV3
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ew5h5FvSojB9GHtxlTQ1LFRjxSY58s2g1t4A+iyvqI4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797243750; v=1; x=1797848550;
 b=DZVCRIV3gxrKp9eq4Lu/wuq55gHVWQGwEZCZgJ50KPiEZ1S+pBmURjpAOSlrCskqIx0mi8r5
 MWoyTEGjdA0Aal1a70q64RdqORNOhYufGlvq164rfUBt5bZFyqMcfBX+Vt3v9HAxT+V6K8vwBaL
 XSPLxqLgzRwEBHR/2xsCVkKA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8ac2aef65867bb39;
	Mon, 14 Dec 2026 10:22:29 +0000
X-Mizu-Trace-ID: 8ac2aef65867bb39
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10484e87.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 02:22:29 -0800 (PST)
X-Gm-Message-State: AB4q+uEU8DtD053HnY4ta6xxNEbRvlBkTXmzz8LRgjuUEP3k0AkIp4wp
	ywbj4m/5AE9D7h1TCoJU43H4PLI1elEEDPMfnuARmPgv5lQG3o199VEv6gbB4uh0KrIRAeniWvv
	qxYFqeyqYcVjxIW8Knxt5yz9WxWmeNT5NZFZkze/d
X-Received: by 2002:a05:6512:3d8f:b0:5c3:8538:f97 with SMTP id
 2adb3069b0e04-5c5132e33b6mr144713e87.17.1797243748729; Mon, 14 Dec 2026
 02:22:28 -0800 (PST)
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
 <20261214093625.3652669-16-fuad.tabba@linux.dev> <sashiko-outbox-268235@kernel.org>
In-Reply-To: <sashiko-outbox-268235@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:21:52 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyM_YMRJ2wzxibV55UktBpdGjbj=7aoCDc01axdaUkJRw@mail.gmail.com>
X-Gm-Features: Aa3M54oAdyV5gAchi8ZZFVKZaB2hFLQvytHxJrt6Wqv6gOHm8RiQwxdKG7yyl5M
Message-ID: <CA+EHjTyM_YMRJ2wzxibV55UktBpdGjbj=7aoCDc01axdaUkJRw@mail.gmail.com>
Subject: Re: [PATCH v4 15/18] KVM: arm64: selftests: Add pkvm_lifecycle
 teardown test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:54, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: unsigned underflow in run_vm() masks
>   VmLck drop
[...]
> [Severity: Low]
> Can unsigned underflow in run_vm() mask a drop in VmLck during vcpu_run()?
>
> Both locked and pkvm_host_locked_vm() are size_t.  If a kernel bug unpins
> pages during vcpu_run() and VmLck drops, adding the wrapped difference
> shrinks p->locked so free_vm() still matches at teardown.  On the first run
> in create_vm(), wrapping from 0 also passes the non-zero p->locked check.
>
> Similarly, locked - pkvm_host_locked_vm() in free_vm() wraps if VmLck
> increases across kvm_vm_free().  Asserting after >= locked in run_vm() and
> locked >= after in free_vm() would catch both directly.

The wrap is correct. p->locked is still the net of what the VM's runs
added, and free_vm() fails on a mismatch in either direction.

Cheers,
/fuad
