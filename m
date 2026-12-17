Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515442;
	b=wm3JlmypKiwqO7H9XGy+kYI49xoU0zX7czN2Qpa40dicOO+h4dPSzv6iY7wnJYKA2aQO
	 b0X5c+M+TF/lN9eBL1xnouo/xd1Se9U9yCUNa8cxgr0P6AFNNd0G43DWn8b0qJwDBxE0a
	 KCoDhbpygmRtutWXjU+tHfJ2LVIj1ZSYLY0y734QSM3gANW96oFQY9D6NUZW0vGGaGKfl
	 SmfnE09V5HHC/ZkEt66ym3mnkEzzEzMIGkgszNHiV0FlLMwjifOWTaZWyWTQMiBUgXxVp
	 5B5kdu22Vdm1pAoTixACuUNDnz4TyzUPZLr+dsBIT5YncWhfoZcWGJWx+UBWiw1Ez+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RfzgpBnWRTTdGDX4zTXgHZS3KxhGwmPX/Q4qWtX6evs=;
	b=v4rs01/N9skqxmKhfzfEyBRBuQB2FjMduJHuGThrAsUw8pw8AkfHDs98QLErQXNpmeVc
	 mEBaH7RW2FNPgFSFOjNzYaR26pGVH837LswfIB28oGFbymLprt4B5HX0aJdm0RIVL8nWW
	 spQ8vSVwVsxbaae1t3WiFj/G3Ritrb9/qginCMIdzREmrI+T5e1zvpYpH14RctyetD0g9
	 do/WZ5kvlyFKWaZhI9dIbXgnWA213aXA+BUoooKF9zAh+StNjAMgnNRirH9KWEaTVycWC
	 YiSyIfS+tvzNJ9MDAK/cVwJUMpMqp11Flkyr7OK/yxy+suKjlHsWXaFwseBiy1DBlTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEsch6Xp;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F844606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F844606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEsch6Xp
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f5574bcc63so4638135ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515441; x=1798120241; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfzgpBnWRTTdGDX4zTXgHZS3KxhGwmPX/Q4qWtX6evs=;
        b=eEsch6XpemQoq+7aiyVYnOai5SlxoAy2Cq8HPG4AuUgYyGRUW7pioH8IuYQbZRznAT
         kvfBSOEmEDMZ+tgaGQ+537Ys48KTE/KaDb/yOCsHs9UiCp2hbxtORi4xcFT7/rJJM3d8
         jZpjejoliFqbSOQh+huYOTyOlyhB7MDe3zGg5tckiazjZ5PVmJZ833TZ5ur+avwqkCK6
         aU3Nvkpp7JXbJBtJ+taHD04ptfyZcvAkmj2YQJ2VG8oxavSRYXRaSECDguCB8+hEUkGG
         5yJECtDDZYfoRLgWgC6eubRhSSKbf6urWK5eseP9ocpweL68QH4s+uWHPemL9cgnVE6V
         bgaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515441; x=1798120241;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfzgpBnWRTTdGDX4zTXgHZS3KxhGwmPX/Q4qWtX6evs=;
        b=owdcZ2QTsBWRorkiBf0+Dlz47bsEhhBgi9oemgW5guqBeJdF2hjP2y6/Z76HCm62eq
         bGNbn13Wgwqo1NeV6IznUyvIUsp55SrTS29pCeYOs4ayn1xeeoKAiZ0Y4HlzQacgVUi6
         odtgPSeG9jBwoycpf15KuUGaKgLKja1viUZgG1wvG9aOj2bTN0VLKNMdUqNFZOxxIApr
         ovGfoX1DfCeWqBY3l8/Jhj7F1HyqhKtCsIlUIc3QHPLENcEESh/2PkMUlaeBQ4xkhv7O
         YZer7kJqMP/DG2+bSsZEPS3jI9E9++WMrD8hmbmdN11tRhH7s+CnMoriaWh4b1RBSjBw
         QF+w==
X-Gm-Message-State: AB4q+uH/ICMAAGPef940IqGVnOKdFooDumcSSFcn8LbyTUAaSofqrtXy
	jgswoN+WltWbHnadoWQ/PHxozWLHcxEKVa1+He5N/FxbcmH4mlqnCtlS+OEfV0D1zPe7BxWtheU
	7f++z0Q==
X-Received: from plkk15.prod.google.com ([2002:a17:902:c40f:b0:2f0:447c:4e71])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c8:b0:2e4:adb3:c776
 with SMTP id d9443c01a7336-2f548a2ed5fmr20286375ad.24.1797515441181; Thu, 17
 Dec 2026 05:50:41 -0800 (PST)
Date: Thu, 17 Dec 2026 05:50:40 -0800
In-Reply-To: <010001a283b287df-b04c5967-53ba-4686-bcdd-3527f03a8ff0-000000@email.amazonses.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
 <20261217-kvm-msr-filter-fastpath-v1-1-0b71a18a249b@ahmedabdelfattah.dev>
 <sashiko-outbox-275085@kernel.org> <010001a283b287df-b04c5967-53ba-4686-bcdd-3527f03a8ff0-000000@email.amazonses.com>
Message-ID: <ayPosHeWqK0erOzy@seanjc-mac.roam.internal>
Subject: Re: [PATCH 1/2] KVM: x86: Apply the userspace MSR filter in the WRMSR fastpath
From: Sean Christopherson <seanjc@google.com>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 17, 2026, Ahmed Abdelfattah wrote:
> On Thu, Dec 17, 2026 at 10:53:05AM +0000, sashiko-bot@kernel.org wrote:
> > In addition, every non-fastpath, non-x2APIC WRMSR exit hits the default
> > case and returns EXIT_FASTPATH_NONE, where kvm_emulate_msr_write() calls
> > kvm_msr_allowed() a second time.
> 
> Right, that second lookup is pointless.  x2APIC MSRs bypass the filter
> anyway, so the check only matters for MSR_IA32_TSC_DEADLINE.  I'll move
> it into that case in v2.
> 
> > Moving the check into the MSR_IA32_TSC_DEADLINE case avoids the duplicate
> > lookup on non-fastpath exits, and caching whether writes to that MSR are
> > allowed in kvm_vm_ioctl_set_msr_filter() (which already synchronizes SRCU
> > and kicks vCPUs) would keep SRCU out of the fastpath altogether.
> 
> I'd rather not add cached filter state for this.  What's left is one
> SRCU read-side section per TSC deadline write handled in the fastpath,
> which is small next to the VM-Exit itself, and every WRMSR that goes
> through the full path already pays the same.  Happy to do it if the
> maintainers prefer, though.
> 
> I'll wait a few days for other comments before sending v2.

I think I'd prefer to retroactively disallow intercepting MSR_IA32_TSC_DEADLINE
when TSC_DEADLINE is advertise to the guest and the local APIC is in-kernel.
I don't even know if I'd bother with a code change, just update the docs.
